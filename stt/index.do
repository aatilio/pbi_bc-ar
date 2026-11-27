/*=============================================================================
 REPLICA COMENTADA DEL NOTEBOOK TIF/python/index.ipynb
 Base: dt.dta (90 observaciones trimestrales)
 Ejecucion: abra Stata, establezca como directorio TIF/python/stt y ejecute
     do index.do
 Productos: carpeta Resultados (log, tablas CSV/Word, graficos y bases).

 Equivalencias: Stata estima VAR/VECM y ofrece ADF/Johansen/Granger/IRF/FEVD.
 KPSS y Zivot-Andrews no forman parte de Stata base. Stata tampoco permite
 exog() dentro de vec; por eso COVID entra en varsoc y queda documentado como
 una diferencia operativa respecto al VECM de Python.

 Referencias metodologicas para el informe:
 Johansen, S. (1995). Likelihood-Based Inference in Cointegrated VAR Models.
 Lütkepohl, H. (2005). New Introduction to Multiple Time Series Analysis.
=============================================================================*/
version 16.0
clear all
set more off
capture log close _all
* Se espera ejecutar desde la carpeta que contiene dt.dta.
capture confirm file "dt.dta"
if _rc {
    di as error "Cambie el directorio a TIF/python/stt (donde esta dt.dta) y vuelva a ejecutar."
    exit 601
}
capture mkdir Resultados
capture mkdir Resultados/Tablas
capture mkdir Resultados/Graficos
capture mkdir Resultados/Log
log using "Resultados/Log/replica_notebook.log", text replace

* Formato de articulo para TODAS las tablas DOCX: sin cuadrícula vertical,
* regla superior, regla bajo el encabezado y regla inferior.
capture program drop formato_tabla_articulo
program define formato_tabla_articulo
    syntax [, TABLA(string) FILAS(integer 1)]
    putdocx table `tabla'(., .), border(all, nil)
    putdocx table `tabla'(1, .), bold border(top, single) border(bottom, single)
    putdocx table `tabla'(`filas', .), border(bottom, single)
end

*--------------------------- 1. Carga y validacion ----------------------------
use dt.dta, clear
describe
assert !missing(fecha,pib,importaciones,exportaciones,bc,tc_real,covid)
assert pib>0 & tc_real>0
* Los archivos .dta pueden guardar fecha como dias (%td) o milisegundos (%tc).
* qofd() requiere fecha diaria; si el formato es %tc, convertir con dofc().
local fecha_fmt : format fecha
di as text "Formato almacenado de fecha: `fecha_fmt'"
if substr("`fecha_fmt'",1,3)=="%tc" {
    gen double fecha_d=dofc(fecha)
    format fecha_d %td
}
else {
    gen double fecha_d=fecha
    format fecha_d %td
}
gen fecha_q=qofd(fecha_d)
format fecha_q %tq
assert !missing(fecha_q)
sort fecha_q
isid fecha_q
tsset fecha_q, quarterly
* Transformaciones identicas al notebook: ratio comercial y logaritmos.
gen bc_pbi=bc/pib
gen ln_pib=ln(pib)
gen ln_tc_real=ln(tc_real)
label var bc_pbi "Balanza comercial / PBI"
label var ln_pib "ln(PBI real)"
label var ln_tc_real "ln(Tipo de cambio real)"
label var covid "Dummy COVID-19"
local Y ln_pib bc_pbi ln_tc_real
local H 8
count
local N=r(N)
local NT=`N'-`H'
gen byte entrenamiento=(_n<=`NT')
gen byte holdout=(_n>`NT')
di as result "Total=`N'; entrenamiento=`NT'; holdout=`H' trimestres"
list fecha_q covid if covid==1, noobs
save "Resultados/Base_procesada.dta", replace
export delimited fecha fecha_q pib importaciones exportaciones bc tc_real covid bc_pbi ln_pib ln_tc_real entrenamiento holdout using "Resultados/data_modelo_completa.csv", replace

*--------------------------- 2. Figuras descriptivas --------------------------
* Python genera figuras multipanel; aqui se exporta una figura por serie.
foreach v in pib exportaciones importaciones bc {
    twoway line `v' fecha_q, title("`v' en niveles") xtitle("Trimestre")
    graph export "Resultados/Graficos/`v'_niveles.png", replace width(1800)
}
foreach v of local Y {
    twoway line `v' fecha_q, title("`v' en niveles transformados")
    graph export "Resultados/Graficos/`v'_nivel_modelo.png", replace width(1800)
    gen d_`v'=D.`v'
    twoway line d_`v' fecha_q, title("Primera diferencia: `v'")
    graph export "Resultados/Graficos/`v'_diferencias.png", replace width(1800)
}

* estpost/esttab son los comandos que producen las tablas tipo articulo en RTF.
capture which esttab
if _rc {
    di as text "Instalando estout para exportar tablas en formato articulo..."
    ssc install estout, replace
}
* Tabla de correlaciones del sistema, con formato de articulo (RTF para Word).
* Se crea antes de las estimaciones y usa solamente la muestra de entrenamiento.
estpost correlate `Y' if entrenamiento, matrix
esttab using "Resultados/Tablas/Tabla2_correlaciones.rtf", replace ///
    unstack noobs nonumber nomtitle label ///
    title("Tabla 2. Matriz de correlaciones")

* Exportacion de descriptivos siguiendo el patron del do-file de referencia.
estpost summarize `Y' covid if entrenamiento
esttab using "Resultados/Tablas/Tabla1_descriptivos.rtf", replace ///
    cells("mean(fmt(4) label(Media)) sd(fmt(4) label(Desv_Est)) min(fmt(4) label(Minimo)) max(fmt(4) label(Maximo)) count(label(N))") ///
    title("Tabla 1. Estadisticos descriptivos") nomtitle nonumber label
tabstat `Y' covid if entrenamiento, stat(n mean sd min max) col(stat)
putdocx begin
putdocx paragraph, halign(center)
putdocx text ("Tabla 1. Estadisticas descriptivas: muestra de entrenamiento"), bold
putdocx paragraph
putdocx text ("Variables del sistema VAR/VECM y dummy COVID; ultimos ocho trimestres reservados.")
tabstat `Y' covid if entrenamiento, stat(n mean sd min max) col(stat) save
matrix DESC=r(StatTotal)'
putdocx table descriptivos=matrix(DESC), rownames colnames
formato_tabla_articulo, tabla(descriptivos) filas(5)
putdocx save "Resultados/Tablas/Tabla1_descriptivos.docx", replace

*--------------------------- 3. Raiz unitaria ---------------------------------
* En Python: ADF(ct), KPSS(ct) en nivel y diferencia, ZA(ct) en nivel.
* En Stata base: dfuller, con trend, es el equivalente ADF con constante y
* tendencia. Esta seccion GUARDA los resultados en vez de solo mostrarlos.
tempname prueba_adf
tempfile resultados_adf
postfile `prueba_adf' str18 variable str24 transformacion ///
    double estadistico_adf p_valor_adf int rezagos str65 conclusion ///
    using `resultados_adf', replace
foreach v of local Y {
    quietly dfuller `v' if entrenamiento, lags(4) trend
    local adf=r(Zt)
    local padf=r(p)
    local lag_adf=4
    local decision="No se rechaza raiz unitaria al 5%"
    if `padf'<0.05 local decision="Se rechaza raiz unitaria: I(0)"
    post `prueba_adf' ("`v'") ("Nivel") (`adf') (`padf') (`lag_adf') ("`decision'")

    quietly dfuller D.`v' if entrenamiento, lags(4) trend
    local adf=r(Zt)
    local padf=r(p)
    local lag_adf=4
    local decision="No se rechaza raiz unitaria al 5%"
    if `padf'<0.05 local decision="Se rechaza raiz unitaria: I(0)"
    post `prueba_adf' ("`v'") ("Primera diferencia") (`adf') (`padf') (`lag_adf') ("`decision'")
}
postclose `prueba_adf'
preserve
use `resultados_adf', clear
format estadistico_adf p_valor_adf %9.4f
local filas_adf=_N+1
save "Resultados/Tablas/Tabla3_pruebas_ADF.dta", replace
export delimited using "Resultados/Tablas/Tabla3_pruebas_ADF.csv", replace
putdocx clear
putdocx begin
putdocx paragraph, halign(center)
putdocx text ("Tabla 3. Pruebas de raiz unitaria ADF"), bold
putdocx paragraph
putdocx text ("Hipotesis nula: la serie tiene raiz unitaria. Se incluye constante y tendencia; muestra de entrenamiento.")
putdocx table adf = data(variable transformacion estadistico_adf p_valor_adf rezagos conclusion), varnames
formato_tabla_articulo, tabla(adf) filas(`filas_adf')
putdocx save "Resultados/Tablas/Tabla3_pruebas_ADF.docx", replace
restore

* KPSS y Zivot-Andrews son extensiones comunitarias. Se ejecutan si estan
* instaladas; su salida completa queda en el log sin detener el informe.
capture which kpss
if !_rc {
    foreach v of local Y {
        capture noisily kpss `v' if entrenamiento, maxlag(4) trend
        capture noisily kpss D.`v' if entrenamiento, maxlag(4) trend
    }
}
capture which zandrews
if !_rc {
    foreach v of local Y {
        capture noisily zandrews `v' if entrenamiento
    }
}

*--------------------------- 4. Rezagos y cointegracion -----------------------
* Notebook: VAR.select_order(maxlags=8, trend='ct', exog=covid), luego p=max(AIC,1).
* Se conserva varsoc en el log y, ademas, se construye una tabla exportable.
varsoc `Y' if entrenamiento, maxlag(8) exog(covid)
tempname seleccion_lag
tempfile criterios_lag
postfile `seleccion_lag' int rezago double AIC BIC HQIC using `criterios_lag', replace
forvalues L=1/8 {
    capture quietly var `Y' if entrenamiento, lags(1/`L') exog(covid)
    if !_rc post `seleccion_lag' (`L') (e(aic)) (e(sbic)) (e(hqic))
}
postclose `seleccion_lag'
preserve
use `criterios_lag', clear
format AIC BIC HQIC %9.4f
local filas_lag=_N+1
save "Resultados/Tablas/Tabla4_criterios_rezagos.dta", replace
export delimited using "Resultados/Tablas/Tabla4_criterios_rezagos.csv", replace
putdocx clear
putdocx begin
putdocx paragraph, halign(center)
putdocx text ("Tabla 4. Criterios de seleccion de rezagos"), bold
putdocx paragraph
putdocx text ("Se selecciona el menor valor de cada criterio. El notebook selecciona p=1 por AIC.")
putdocx table lag = data(rezago AIC BIC HQIC), varnames
formato_tabla_articulo, tabla(lag) filas(`filas_lag')
putdocx save "Resultados/Tablas/Tabla4_criterios_rezagos.docx", replace
restore
* Johansen se estima solo si las variables son I(1) y del mismo orden.
* El notebook selecciona p=1. Por eso lags(1) implica k_ar_diff=0 en el VECM.
* Se guardan los estadisticos trace y el rango elegido por Stata al 5%.
vecrank `Y' if entrenamiento, lags(1) trend(constant)
matrix TRACE=e(trace)
local filas_trace=rowsof(TRACE)
local columnas_trace=colsof(TRACE)
if `filas_trace'==1 & `columnas_trace'>1 matrix TRACE=TRACE'
* Prueba de sensibilidad deterministica solicitada en notebook: ejecutar y comparar
* los resultados de constante y tendencia (vecrank admite trend(constant/ trend)).
vecrank `Y' if entrenamiento, lags(1) trend(trend)

* Tabla de la decision Johansen. Contiene los estadisticos calculados por Stata.
preserve
clear
svmat double TRACE
rename TRACE1 estadistico_trace
gen rango=_n-1
format estadistico_trace %9.4f
local filas_johansen=_N+1
save "Resultados/Tablas/Tabla5_Johansen.dta", replace
export delimited using "Resultados/Tablas/Tabla5_Johansen.csv", replace
putdocx clear
putdocx begin
putdocx paragraph, halign(center)
putdocx text ("Tabla 5. Decision de cointegracion de Johansen"), bold
putdocx paragraph
putdocx text ("Prueba trace con constante y p=1. Se rechaza H0 cuando el estadistico trace supera el valor critico al 5% mostrado en el log.")
putdocx table johansen = data(rango estadistico_trace), varnames
formato_tabla_articulo, tabla(johansen) filas(`filas_johansen')
putdocx paragraph
putdocx text ("Rango adoptado para el VECM: r = 1. Coincide con el resultado trace del notebook; contraste los valores criticos en el log de Stata.")
putdocx save "Resultados/Tablas/Tabla5_Johansen.docx", replace
restore

*--------------------------- 5. Eleccion y estimacion --------------------------
* Antes de estimar, lea ADF/KPSS y vecrank arriba. La regla del notebook es:
* I(0) -> VAR niveles; I(1), rango 0 -> VAR diferencias; rango 1..k-1 -> VECM.
* El notebook selecciona rango uno. Se fija explicitamente para evitar que
* versiones de Stata que no almacenan e(k_ce95) dejen rank() vacio.
local rank 1
local p 1
* Estimacion VECM: lags() recibe el orden p completo, es decir, un solo numero.
* Con p=1 no se incluyen diferencias rezagadas (k_ar_diff=0), igual que la
* seleccion final que registra el notebook de Python.
* IMPORTANTE: Stata vec no permite exog(covid). COVID se usó para seleccionar
* rezagos y el VECM queda estimado con las tres variables endogenas del sistema.
* trend(constant) deja la constante fuera de la relacion de cointegracion,
* equivalente a deterministic='co' usado por el VECM del notebook.
vec `Y' if entrenamiento, lags(`p') rank(`rank') trend(constant)
estimates store modelo
estimates table modelo, b(%9.4f) se(%9.4f) stats(N)
* Salida completa del modelo queda en el log.

* Tabla principal del articulo. RTF es editable y se abre directamente en Word.
* Se exporta inmediatamente despues de estimar para que no dependa de diagnosticos.
esttab modelo using "Resultados/Tablas/Tabla6_resultados_VECM.rtf", replace ///
    title("Tabla 6. Resultados del modelo VECM") ///
    cells("b(fmt(4) star) se(fmt(4) par)") ///
    star(* 0.10 ** 0.05 *** 0.01) label nonumber ///
    stats(N, fmt(0) labels("Observaciones")) ///
    addnotes("Errores estandar entre parentesis.", ///
             "* p<0.10, ** p<0.05, *** p<0.01.", ///
             "Variables: ln(PBI), BC/PBI y ln(tipo de cambio real).")

*--------------------------- 6. Diagnosticos ----------------------------------
* Diagnosticos especificos de VECM. Los comandos varlmar, varnorm y varstable
* se aplican a VAR; para un VECM Stata usa veclmar, vecnorm y vecstable.
capture noisily estat ectest
if _rc local ectest "No disponible para esta especificacion/version"
else local ectest "Ejecutada; vea estadisticos en el log"
capture noisily veclmar, mlag(4)
if _rc {
    local lmar "No disponible para esta especificacion/version"
    local hay_lm 0
}
else {
    local lmar "Ejecutada; estadisticos exportados en Tabla 7"
    local hay_lm 1
    matrix LM=r(lm)
}
capture noisily vecnorm
if _rc local normalidad "No disponible para esta especificacion/version"
else local normalidad "Ejecutada; vea estadisticos en el log"
capture noisily vecstable, graph
if _rc local estabilidad "No disponible para esta especificacion/version"
else local estabilidad "Ejecutada; Figura de estabilidad exportada"
capture graph export "Resultados/Graficos/estabilidad.png", replace width(1800)
* Con p=1 no hay diferencias rezagadas para una prueba de causalidad de corto
* plazo. vargranger es exclusivo de VAR y no se aplica al VECM estimado.
local granger "No aplica: p=1 no contiene dinamica de corto plazo rezagada"

* Tabla 7: prueba LM con resultados numericos de autocorrelacion residual.
if `hay_lm' == 1 {
    preserve
    clear
    svmat double LM
    * r(lm) guarda: orden del rezago, chi2, grados de libertad y p valor.
    * Se conserva ese orden para no intercambiar las columnas de la tabla.
    rename LM1 rezago
    rename LM2 chi2
    rename LM3 gl
    rename LM4 p_valor
    order rezago chi2 gl p_valor
    format chi2 p_valor %9.4f
    local filas_lm=_N+1
    save "Resultados/Tablas/Tabla7_autocorrelacion_LM.dta", replace
    export delimited using "Resultados/Tablas/Tabla7_autocorrelacion_LM.csv", replace
    putdocx clear
    putdocx begin
    putdocx paragraph, halign(center)
    putdocx text ("Tabla 7. Prueba LM de autocorrelacion residual"), bold
    putdocx paragraph
    putdocx text ("Hipotesis nula: ausencia de autocorrelacion en cada orden de rezago.")
    putdocx table lm = data(rezago chi2 gl p_valor), varnames
    formato_tabla_articulo, tabla(lm) filas(`filas_lm')
    putdocx save "Resultados/Tablas/Tabla7_autocorrelacion_LM.docx", replace
    restore
}

* Tabla 8: diagnosticos complementarios, aun cuando una prueba no sea compatible.
putdocx clear
putdocx begin
putdocx paragraph, halign(center)
putdocx text ("Tabla 8. Diagnosticos y pruebas posteriores al VECM"), bold
putdocx table diagnosticos = (6,3), border(all, nil)
putdocx table diagnosticos(1,1) = ("Prueba")
putdocx table diagnosticos(1,2) = ("Comando Stata")
putdocx table diagnosticos(1,3) = ("Resultado")
putdocx table diagnosticos(2,1) = ("Termino de correccion de error")
putdocx table diagnosticos(2,2) = ("estat ectest")
putdocx table diagnosticos(2,3) = ("`ectest'")
putdocx table diagnosticos(3,1) = ("Autocorrelacion residual")
putdocx table diagnosticos(3,2) = ("veclmar, mlag(4)")
putdocx table diagnosticos(3,3) = ("`lmar'")
putdocx table diagnosticos(4,1) = ("Normalidad residual")
putdocx table diagnosticos(4,2) = ("vecnorm")
putdocx table diagnosticos(4,3) = ("`normalidad'")
putdocx table diagnosticos(5,1) = ("Estabilidad")
putdocx table diagnosticos(5,2) = ("vecstable")
putdocx table diagnosticos(5,3) = ("`estabilidad'")
putdocx table diagnosticos(6,1) = ("Causalidad de Granger")
putdocx table diagnosticos(6,2) = ("No aplica con p=1")
putdocx table diagnosticos(6,3) = ("`granger'")
formato_tabla_articulo, tabla(diagnosticos) filas(6)
putdocx paragraph
putdocx text ("Los valores de prueba y p valores se conservan en el archivo de log para su reporte.")
putdocx save "Resultados/Tablas/Tabla8_diagnosticos.docx", replace

* Tabla 9: resultados de la estimacion con p valores explicitos.
esttab modelo using "Resultados/Tablas/Tabla9_resultados_VECM_detallados.rtf", replace ///
    title("Tabla 9. Resultados detallados del VECM") ///
    cells("b(fmt(4) star) se(fmt(4) par) p(fmt(4))") ///
    star(* 0.10 ** 0.05 *** 0.01) label nonumber

*--------------------------- 8. IRF y FEVD ------------------------------------
* Respuesta ortogonalizada (Cholesky); el orden de variables afecta resultados.
* Se restaura explicitamente el VECM para que IRF, FEVD y pronosticos usen
* los coeficientes finales, aun despues de construir tablas auxiliares.
estimates restore modelo
capture noisily irf create modelo, step(16) set("Resultados/modelo.irf") replace
capture noisily irf graph oirf, impulse(bc_pbi) response(ln_pib) name(irfbc, replace)
capture graph export "Resultados/Graficos/irf_bc_pbi_ln_pib.png", replace width(1800)
capture noisily irf graph fevd, response(ln_pib) name(fevd, replace)
capture graph export "Resultados/Graficos/fevd_ln_pib.png", replace width(1800)

*--------------------------- 9. Holdout ---------------------------------------
* Ultimos ocho trimestres se excluyen de estimacion. fcast tras VEC no esta
* soportado igual en todas las versiones: se registra intento y se informa.
capture noisily fcast compute fc_, step(`H') replace
capture noisily fcast graph fc_ln_pib, observed
capture graph export "Resultados/Graficos/pronostico_holdout.png", replace width(1800)
* El notebook calcula RMSE/MAE/MAPE para niveles VECM/VAR compatible. Comparar
* manualmente pronosticos con observados en holdout si fcast no corre en VEC.

*--------------------------- 10. Diferencias respecto al notebook --------------
di as text "Tablas: Tabla1_descriptivos.rtf, Tabla2_correlaciones.rtf, Tabla3_pruebas_ADF.docx, Tabla4_criterios_rezagos.docx, Tabla5_Johansen.docx, Tabla6_resultados_VECM.rtf, Tabla7_autocorrelacion_LM.docx, Tabla8_diagnosticos.docx y Tabla9_resultados_VECM_detallados.rtf"
di as text "Graficos: Resultados/Graficos/*.png"
di as text "Revisar el log: pruebas, criterios de rezagos y rango Johansen."
di as text "Compare sus decisiones con el notebook; ajuste local p y local rank."
di as text "Stata/SSC y version pueden variar en sintaxis de KPSS, ZA y pronosticos VECM."
log close



