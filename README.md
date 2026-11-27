<p align="center">
  <img src="docs/img/logo_unsa.png" alt="UNSA" width="120">
</p>

# Relación dinámica entre la balanza comercial y el PBI de Argentina, 2004–2026

**Universidad Nacional de San Agustín de Arequipa — Facultad de Economía**
Escuela Profesional de Economía · Economía Internacional 1 · Semestre 2026-B
Docente: Dr. Percy Alberto Regente Pacheco

**Autores (Grupo 3):** Cheje Urrutia, Siomara Deysi · Chechuaya Sanchez, Leyniquer Denim ·
Colquehuanca Phocco, Luis Angel · Condori Arapa, Alan Atilio

Arequipa, Perú — 2026

---

## Resumen

La investigación analiza la relación dinámica y el sentido de causalidad entre la balanza
comercial y el Producto Bruto Interno (PBI) de Argentina en el periodo 2004–2026, desde el
enfoque de restricción externa de la Ley de Thirlwall y el modelo *stop-and-go*. Con 90
observaciones trimestrales (2004-I a 2026-II) del PBI real, la balanza comercial de bienes y
servicios como proporción del PBI y el tipo de cambio real multilateral (INDEC y BCRA), se
verificó que las series son integradas de primer orden y se estimó un Modelo de Corrección de
Errores Vectorial (VECM) con 82 trimestres, reservando ocho para la validación fuera de muestra.

En el largo plazo se identifica una relación estadísticamente significativa según la cual un
aumento de 1% del PBI reduce el saldo comercial en 0.30 puntos porcentuales del PBI, mientras
que una depreciación real de 10% lo eleva en 0.85 puntos porcentuales. En el corto plazo, la
balanza comercial es la variable que corrige los desvíos respecto de ese equilibrio, mientras que
el PBI no responde a ellos; en conjunto, el sistema elimina cerca del 40% del desequilibrio por
trimestre. La causalidad en el sentido de Granger es unidireccional, del PBI hacia la balanza
comercial, y los shocks comerciales explican apenas el 3.4% de la varianza del PBI a 16
trimestres. Se concluye que la vulnerabilidad externa argentina se explica principalmente por la
absorción de importaciones asociada a la actividad interna y no por impulsos comerciales
autónomos. Como limitación, el rango de cointegración es sensible a la especificación
determinística.

**Palabras clave:** balanza comercial, PBI, restricción externa, cointegración, VECM, Argentina.
**Clasificación JEL:** C32, F14, F32, F43.

---

## 1. Introducción

El crecimiento de las economías emergentes y semi-industrializadas ha estado históricamente
condicionado por su sector externo. A medida que el ingreso aumenta, se acelera la demanda de
importaciones —principalmente bienes de capital e insumos intermedios— y, cuando la capacidad
exportadora no se expande al mismo ritmo, aparecen desequilibrios comerciales que derivan en
restricciones macroeconómicas.

Argentina es un caso paradigmático: su crecimiento contemporáneo ha sido volátil, con fases de
rápida expansión que terminan abruptamente en crisis de balanza de pagos. Su estructura
productiva combina un sector agropecuario competitivo, generador de divisas, con un sector
manufacturero y de servicios dependiente de insumos y bienes de capital importados. Entre 2004 y
2026, cada expansión del PBI demandó un aumento más que proporcional de importaciones,
deteriorando el superávit comercial y forzando ajustes cambiarios, controles al comercio y
medidas contractivas, en la lógica clásica del *stop-and-go*.

**Pregunta de investigación.** ¿Cuál es el impacto dinámico y causal del saldo de la balanza
comercial sobre el PBI de Argentina durante el periodo 2004–2026?

### 1.1 Objetivos

- **General.** Analizar la relación dinámica y el sentido de causalidad entre la balanza
  comercial y el PBI de Argentina durante 2004–2026.
- **Específico 1.** Evaluar las propiedades estocásticas, el orden de integración y la existencia
  de una relación de equilibrio de largo plazo entre el PBI real, la balanza comercial y el tipo
  de cambio real multilateral.
- **Específico 2.** Determinar la causalidad en el sentido de Granger y la dinámica de ajuste de
  corto plazo entre la balanza comercial y el PBI.
- **Específico 3.** Analizar la magnitud y persistencia de la respuesta del PBI ante
  perturbaciones de la balanza comercial mediante funciones impulso-respuesta (IRF) y
  descomposición de la varianza del error de pronóstico (FEVD).

### 1.2 Hipótesis

- **General.** Existe interdependencia dinámica entre la balanza comercial y el PBI: en el largo
  plazo comparten una trayectoria de equilibrio y, en el corto plazo, el ritmo de actividad
  condiciona el desempeño externo a través de la absorción de importaciones.
- **H1.** Las tres series son $I(1)$ y existe al menos una relación de cointegración estable.
- **H2.** Existe causalidad de Granger y una dinámica de corrección en la que los desequilibrios
  comerciales y cambiarios absorben las desviaciones del sistema.
- **H3.** Un shock en la balanza comercial provoca una respuesta significativa y prolongada del
  PBI y explica una proporción sustancial de su variabilidad en el mediano plazo.

---

## 2. Marco teórico

**Ley de Thirlwall (1979).** En una economía abierta ningún país puede crecer de forma sostenida
por encima de la tasa compatible con el equilibrio de su balanza de pagos. Bajo estabilidad del
tipo de cambio real se obtiene la "regla simple" (McCombie y Thirlwall, 1994):

$$
y_B = \frac{x}{\pi}
$$

donde $y_B$ es el crecimiento compatible con el equilibrio externo, $x$ el crecimiento de las
exportaciones y $\pi$ la elasticidad ingreso de las importaciones. Una elasticidad de
importaciones alta frente a la de exportaciones implica un crecimiento más lento.

**Modelo *stop-and-go*.** En la fase *go*, el crecimiento eleva las importaciones; si las
exportaciones no generan divisas suficientes surge la restricción externa y llega la fase *stop*,
con ajustes que reducen demanda, importaciones y actividad (Schvarzer y Tavosnanska, 2010).

**Modelo Mundell-Fleming.** Extiende el IS-LM a la economía abierta. A partir de la identidad
$Y = C + I + G + (X - M)$, los cambios en la balanza comercial afectan la demanda agregada, y el
tipo de cambio modifica la competitividad y los flujos comerciales.

### 2.1 Antecedentes

| Estudio | Periodo | Método | Hallazgo principal |
|---|---|---|---|
| Catelén (2025) | 1930–2018 | VAR recursivo, IRF, FEVD | Cuello de botella comercial; los shocks externos explican hasta 43% de la volatilidad del PBI. |
| Matesanz y Presno (2015) | 2002–2011 | Cointegración, modelo de Thirlwall | La restricción externa se relajó en la posconvertibilidad gracias a las *commodities*. |
| Monteforte (2026) | 1910–2024 | Cointegración, ECM, ARDL | La capacidad de importar depende de la de exportar; las importaciones corrigen ~38% del desequilibrio anual. |
| Lanteri (2009) | — | SVAR | Evidencia del efecto Harberger-Laursen-Metzler; shocks de términos de intercambio con efecto permanente sobre el PBI. |
| Zack (2016) | 1996–2013 | Elasticidades del comercio | La elasticidad ingreso de importaciones supera ampliamente a la de exportaciones. |
| Amico (2013) | Posconvertibilidad | Crecimiento restringido por BP | La limitación al crecimiento es la disponibilidad de divisas; el tipo de cambio corrige poco. |

---

## 3. Datos y metodología

### 3.1 Variables

| Variable | Rol | Indicador | Transformación |
|---|---|---|---|
| PBI real | Endógena (principal) | PBI desestacionalizado, precios de 2004 (INDEC) | $\ln(PBI_t)$ |
| Balanza comercial relativa | Endógena | Saldo de bienes y servicios desestacionalizado sobre PBI (INDEC) | $BC/PBI_t = (X_t - M_t)/PBI_t$ |
| Tipo de cambio real multilateral | Endógena | ITCRM, promedio trimestral de datos diarios (BCRA, 17-12-2015 = 100) | $\ln(TC\ real_t)$ |
| Dummy COVID-19 | Exógena de intervención | Cuarentena estricta (ASPO) | 1 en 2020-II y 2020-III; 0 en el resto |

**Muestra.** 90 trimestres (2004-I a 2026-II), divididos en una muestra de estimación de 82
trimestres (2004-I a 2024-II) y un *holdout* de 8 trimestres (2024-III a 2026-II) para la
validación fuera de muestra. Se verificó el orden cronológico, la ausencia de valores faltantes y
la consistencia contable $BC_t = X_t - M_t$.

### 3.2 Procedimiento empírico

1. **Propiedades estocásticas:** pruebas ADF, KPSS y Zivot-Andrews (quiebre endógeno).
2. **Rezagos y cointegración:** criterios AIC, BIC, HQIC y FPE; prueba de la traza de Johansen.
3. **Estimación:** VECM con la dummy COVID-19 como control exógeno (81 observaciones efectivas).
4. **Diagnóstico y transmisión:** LM, Jarque-Bera, estabilidad, Granger, IRF ortogonalizadas,
   FEVD y evaluación fuera de muestra (RMSE, MAE, MAPE).

La investigación es aplicada, explicativa-causal, no experimental y longitudinal, con método
hipotético-deductivo y cuantitativo-econométrico.

---

## 4. Resultados

### 4.1 Evolución de las series

**Figura 1.** Evolución del PBI, el comercio exterior, la balanza comercial y el tipo de cambio,
2004–2026

![Figura 1: indicadores macroeconómicos](docs/img/fig1_indicadores_macroeconomicos.png)

El PBI muestra una tendencia creciente con caídas marcadas en 2009 y 2020. La balanza comercial
pasa de superávit a déficit durante buena parte del periodo, con una mejora al final de la
muestra. El tipo de cambio real desciende hasta aproximadamente 2016 y luego fluctúa alrededor
del índice base 100.

**Figura 2.** Evolución de las variables transformadas

![Figura 2: variables transformadas](docs/img/fig2_variables_transformadas.png)

El $\ln(PBI)$ crece con caídas en 2009 y 2020, y la balanza comercial como porcentaje del PBI
pasa de valores positivos a un déficit persistente durante gran parte de la muestra.

**Estadísticos descriptivos (muestra de estimación, $n = 82$)**

| Variable | Media | Desv. est. | Mínimo | Máximo |
|---|---:|---:|---:|---:|
| $\ln(PBI)$ | 13.4017 | 0.1133 | 13.0613 | 13.5169 |
| $BC/PBI$ | -0.0193 | 0.0525 | -0.1194 | 0.0806 |
| $\ln(TC\ real)$ | 4.7678 | 0.2174 | 4.3684 | 5.1167 |
| COVID-19 | 0.0244 | 0.1552 | 0 | 1 |

El déficit comercial promedio equivale a 1.93% del PBI. Las correlaciones de Pearson son
$\rho(\ln PBI, BC/PBI) = -0.873$, $\rho(\ln PBI, \ln TC) = -0.797$ y
$\rho(BC/PBI, \ln TC) = 0.865$ (todas con $p < 0.001$): las expansiones del producto deterioran
el saldo comercial y la depreciación real se asocia con superávit. Estas correlaciones
bivariadas son solo un comovimiento inicial, no causalidad.

### 4.2 Raíz unitaria

**Prueba ADF (constante y tendencia, rezagos por AIC)**

| Variable | Niveles: ADF | p-valor | 1.ª diferencia: ADF | p-valor |
|---|---:|---:|---:|---:|
| $\ln(PBI)$ | -2.8783 | 0.1697 | -8.1814 | 0.0000 |
| $BC/PBI$ | -2.0931 | 0.5500 | -3.6528 | 0.0257 |
| $\ln(TC\ real)$ | -1.9542 | 0.6262 | -8.1353 | 0.0000 |

En niveles no se rechaza la raíz unitaria; en primeras diferencias sí. KPSS lo confirma (rechaza
estacionariedad en niveles, $p < 0.01$; no la rechaza en diferencias, $p > 0.10$).

**Prueba Zivot-Andrews (quiebre en intercepto y tendencia; valor crítico 5% = -5.0733)**

| Variable | Estadístico ZA | p-valor | Quiebre sugerido |
|---|---:|---:|---|
| $\ln(PBI)$ | -3.8188 | 0.6238 | 2010-I |
| $BC/PBI$ | -5.0302 | 0.0575 | 2018-III |
| $\ln(TC\ real)$ | -4.4892 | 0.2171 | 2017-IV |

Ninguna serie rechaza la raíz unitaria al 5%, aun permitiendo un quiebre. Las fechas coinciden
con episodios identificables (crisis cambiaria de 2018), pero no explican la no estacionariedad;
$BC/PBI$ queda en el límite del 10% y se interpreta con cautela. **Conclusión: las tres series
son $I(1)$.**

### 4.3 Rezagos y cointegración

| Rezago $p$ | AIC | BIC | HQIC |
|---:|---:|---:|---:|
| **1** | **-20.8016** | **-20.2412** | **-20.5781** |
| 2 | -20.7732 | -19.9325 | -20.4378 |
| 3 | -20.6862 | -19.5653 | -20.2390 |
| 4 | -20.5129 | -19.1118 | -19.9540 |

Los tres criterios (y el FPE) eligen $p = 1$, de modo que el VECM tiene
$k_{\mathrm{ar\_diff}} = p - 1 = 0$ rezagos en diferencias.

**Prueba de la traza de Johansen**

| $H_0$ | $H_1$ | Traza | Valor crítico 5% |
|---|---|---:|---:|
| $r = 0$ | $r \geq 1$ | 49.5871 | 29.7961 |
| $r \leq 1$ | $r \geq 2$ | 10.8164 | 15.4943 |
| $r \leq 2$ | $r = 3$ | 0.0166 | 3.8415 |

Se rechaza la ausencia de cointegración y no se rechaza $r \leq 1$: **existe una única relación
de equilibrio de largo plazo ($r = 1$)**. Este resultado es sensible a la especificación
determinística: en la réplica en Stata con constante no restringida se obtiene rango completo,
mientras que con tendencia lineal se vuelve a obtener $r = 1$. Con series $I(1)$ cointegradas, el
VECM es la especificación adecuada (Engle y Granger, 1987; Johansen, 1995): un VAR en diferencias
omitiría el vector de cointegración y un VAR en niveles no separaría las dinámicas de corto y
largo plazo.

### 4.4 Estimación del VECM

**Figura 3.** Dinámica de las variables transformadas en primeras diferencias

![Figura 3: primeras diferencias](docs/img/fig3_primeras_diferencias.png)

Con $p = 1$ el modelo no tiene rezagos adicionales en diferencias y se formula como:

$$
\Delta Y_t = \alpha\left(\beta' Y_{t-1} + c\right) + \Psi\, COVID_t + \varepsilon_t,
\qquad
Y_t = \begin{pmatrix} \ln(PBI)_t \\ (BC/PBI)_t \\ \ln(TC\ real)_t \end{pmatrix},
\qquad \varepsilon_t \sim i.i.d.(0, \Sigma)
$$

**Relación de largo plazo (vector $\beta$, normalizado en $\ln PBI$)**

| Variable | Coeficiente | Error est. | z | p-valor |
|---|---:|---:|---:|---:|
| $\ln(PBI)_{t-1}$ | 1.0000 | — | — | — |
| $(BC/PBI)_{t-1}$ | 3.3005*** | 0.4440 | 7.434 | < 0.001 |
| $\ln(TC\ real)_{t-1}$ | -0.2933*** | 0.1074 | -2.730 | 0.006 |

Despejando el producto:

$$
\ln(PBI)_t = 11.92 - 3.3005\,(BC/PBI)_t + 0.2933\,\ln(TC\ real)_t
$$

Una depreciación real sostenida de 1% eleva el PBI de equilibrio en ~0.29%, mientras que un
aumento de 1 punto porcentual en $BC/PBI$ se asocia con un PBI de equilibrio ~3.3% menor: los
grandes superávits han sido el resultado de fases recesivas con compresión de la demanda y de las
importaciones. Como el PBI resulta débilmente exógeno, la relación se lee mejor normalizada en la
balanza comercial:

$$
BC/PBI = 3.61 - 0.303\,\ln(PBI) + 0.089\,\ln(TC\ real)
$$

Es decir, **un PBI 1% mayor reduce el saldo comercial en 0.30 p.p. del PBI y una depreciación
real de 10% lo mejora en 0.85 p.p.**: el mecanismo de absorción de importaciones.

**Dinámica de ajuste de corto plazo (vector $\alpha$)**

| | $\Delta\ln(PBI)$ | $\Delta(BC/PBI)$ | $\Delta\ln(TC\ real)$ |
|---|---:|---:|---:|
| $ECT_{t-1}$ | -0.0451 (0.0470) | -0.1354*** (0.0304) | -0.3138*** (0.0985) |
| Constante | 0.5441 (0.5610) | 1.6159*** (0.3628) | 3.7387*** (1.1756) |
| COVID-19 | -0.0304 (0.0206) | 0.0036 (0.0133) | 0.0192 (0.0431) |
| Observaciones | 81 | 81 | 81 |

Errores estándar entre paréntesis. \*\*\* $p < 0.01$. Las constantes incluyen el término
constante de la relación de cointegración, por lo que no se interpretan como tasas de
crecimiento.

- **PBI:** no responde a los desequilibrios ($\alpha_1 = -0.0451$, $p = 0.337$); es
  **débilmente exógeno**.
- **Balanza comercial:** **es la variable que corrige** ($\alpha_2 = -0.1354$, $p < 0.001$;
  $\alpha_2\beta_2 = -0.447$).
- **Tipo de cambio real:** responde significativamente ($\alpha_3 = -0.3138$, $p = 0.001$), pero
  su ajuste conjunto es positivo ($\alpha_3\beta_3 = +0.092$): ante un desequilibrio **se aprecia
  y amplía la brecha**, coherente con la dinámica *stop-and-go*.
- **Sistema:** $\beta'\alpha = -0.400$, es decir, corrige ~40% del desequilibrio por trimestre
  (vida media de 1.4 trimestres).
- **COVID-19:** no significativa; una sola dummy para 2020-II y 2020-III impone el mismo efecto a
  la caída y al rebote, que se compensan.

### 4.5 Diagnóstico y causalidad de Granger

| Prueba | $H_0$ | Estadístico | gl | p-valor |
|---|---|---:|---:|---:|
| LM autocorrelación, rezago 1 | Sin correlación serial | $\chi^2 = 16.175$ | 9 | 0.063 |
| LM autocorrelación, rezago 2 | Sin correlación serial | $\chi^2 = 5.184$ | 9 | 0.818 |
| LM autocorrelación, rezago 3 | Sin correlación serial | $\chi^2 = 14.446$ | 9 | 0.107 |
| LM autocorrelación, rezago 4 | Sin correlación serial | $\chi^2 = 5.153$ | 9 | 0.821 |
| Jarque-Bera multivariado | Normalidad | $\chi^2 = 293.744$ | 6 | 0.000 |
| Estabilidad | Raíces dentro del círculo unitario | Máx. = 0.600 | — | — |
| Granger | $BC/PBI \not\rightarrow \ln(PBI)$ | $F = 0.591$ | (1, 216) | 0.443 |
| Granger | $\ln(PBI) \not\rightarrow BC/PBI$ | $F = 6.460$\*\* | (1, 216) | 0.012 |

Los residuos son compatibles con ruido blanco y el modelo es estable (aparte de las dos raíces
unitarias que impone el VECM, el módulo máximo es 0.600). Se rechaza la normalidad, sobre todo por
los valores extremos de 2020; esto no afecta la consistencia, pero exige cautela en la inferencia.
**La causalidad de Granger es unidireccional, del PBI hacia la balanza comercial.** Al no haber
rezagos en diferencias, opera a través del término de corrección de errores y se interpreta como
capacidad predictiva, no como causalidad estructural.

**Figura 4.** Prueba CUSUM de estabilidad de residuos

![Figura 4: CUSUM](docs/img/fig4_cusum.png)

Las tres ecuaciones permanecen dentro de las bandas críticas al 5% (p-valores CUSUM de 0.32,
0.65 y 0.99), sin evidencia de inestabilidad en los parámetros.

### 4.6 Impulso-respuesta y descomposición de la varianza

Con el orden de Cholesky $\ln(PBI)$, $BC/PBI$, $\ln(TC\ real)$, un shock de una desviación
estándar en la balanza comercial genera una respuesta del PBI **negativa, persistente y pequeña**
(≈ −0.5% al cuarto trimestre y ≈ −0.6% desde el octavo), con bandas de confianza al 95% que
incluyen el cero en todo el horizonte.

<p align="center">
  <img src="results/img/irf_bc_pbi_sobre_pib.png" alt="IRF: respuesta de ln(PBI) a un shock en BC/PBI" width="420">
</p>

Los shocks comerciales explican apenas **1.3%** de la varianza del error de pronóstico del PBI a 4
trimestres, **2.6%** a 8 y **3.4%** a 16; las innovaciones propias del PBI explican más del 96%.
Estos resultados dependen del orden de identificación (se supone que el PBI no responde
contemporáneamente a la balanza comercial).

<p align="center">
  <img src="results/img/fevd_bc_pbi_sobre_pib.png" alt="FEVD: aporte del shock de BC/PBI a la varianza del ln(PBI)" width="560">
</p>

### 4.7 Evaluación fuera de muestra (2024-III a 2026-II)

| Variable | RMSE | MAE | MAPE |
|---|---:|---:|---:|
| $\ln(PBI)$ | 0.0601 | 0.0595 | 0.44% |
| $BC/PBI$ | 0.0282 | 0.0228 | 62.26% |
| $\ln(TC\ real)$ | 0.1299 | 0.1006 | 2.23% |

El RMSE de $\ln(PBI)$ equivale a un error de ~6% en el nivel del producto (el MAPE lo subestima
porque se calcula sobre el logaritmo). Como MAE ≈ RMSE, el error es sistemático: el modelo
subestimó el PBI en todos los trimestres del *holdout*, durante una recuperación más rápida de lo
anticipado. Para $BC/PBI$, el MAE implica un error medio de 2.3 p.p. del PBI; su MAPE no es
interpretable porque la variable cruza el cero. La precisión predictiva es moderada: el modelo es
útil sobre todo para analizar la relación de largo plazo, no como herramienta de pronóstico.

**Figura 5.** Dinámica de corto plazo del VECM: variaciones observadas y proyección fuera de
muestra (2004-I – 2026-II)

![Figura 5: corto plazo y pronóstico](docs/img/fig5_corto_plazo_pronostico.png)

**Figura 6.** Trayectoria de largo plazo del VECM: niveles observados, equilibrio de
cointegración y proyección fuera de muestra (2004-I – 2026-II)

![Figura 6: largo plazo y pronóstico](docs/img/fig6_largo_plazo_pronostico.png)

En la Figura 6, la línea morada del panel (a) es el equilibrio de largo plazo implícito en el
vector de cointegración, $\widehat{\ln(PBI)}_t = 11.9394 - 3.3005\,(BC/PBI)_t + 0.2933\,\ln(TC\ real)_t$;
la zona sombreada marca el *holdout* y las líneas rojas punteadas, el pronóstico del VECM.

---

## 5. Contraste de hipótesis

| Hipótesis | Evidencia clave | Decisión |
|---|---|---|
| **General** — interdependencia; la actividad condiciona al sector externo | Cointegración con $\beta_{BC} = -3.30$; PBI débilmente exógeno; Granger PBI → BC ($p = 0.012$); BC corrige ($\alpha_2 = -0.135$) | No se rechaza (sujeta a la sensibilidad del rango) |
| **H1** — series $I(1)$ cointegradas | ADF, KPSS y ZA → $I(1)$; Johansen $r = 1$ (49.59 > 29.80; 10.82 < 15.49) | No se rechaza; evidencia favorable, no concluyente |
| **H2** — Granger y corrección comercial y cambiaria | Granger unidireccional PBI → BC; BC corrige ~40% por trimestre; el TCR amplía el desequilibrio | Se acepta parcialmente (la parte comercial sí, la cambiaria no) |
| **H3** — shock comercial con efecto significativo y sustancial en el PBI | IRF no significativa; FEVD ≤ 3.4% a 16 trimestres | Se rechaza |

---

## 6. Conclusiones

1. **Relación según el horizonte.** En el largo plazo, un mayor nivel de actividad se asocia con
   un menor saldo comercial relativo y un tipo de cambio real más depreciado con un mayor
   producto. En el corto plazo, la causalidad predictiva va del PBI a la balanza comercial y no a
   la inversa. El resultado es coherente con una restricción externa en la que la expansión
   deteriora el saldo comercial.
2. **Integración y cointegración.** Las tres variables son $I(1)$ y existe una relación de
   equilibrio $\ln(PBI) = 11.92 - 3.3005\,BC/PBI + 0.2933\,\ln(TC\ real)$, con coeficientes
   significativos al 1%, aunque el rango es sensible a la especificación determinística y al
   quiebre de 2017–2018.
3. **Ajuste.** El producto es débilmente exógeno, la balanza comercial corrige el desequilibrio
   (el sistema elimina ~40% por trimestre) y el tipo de cambio real se mueve en la dirección que
   lo amplía.
4. **Shocks.** Los shocks comerciales tienen un efecto pequeño y no significativo sobre el PBI
   (≤ 3.4% de su varianza). **La vulnerabilidad externa argentina no proviene de impulsos
   comerciales autónomos sobre el producto, sino de la transmisión de la actividad interna hacia
   el sector externo.**

## 7. Recomendaciones de política

1. **Diversificar las exportaciones y sumar valor agregado**, impulsando sectores no
   tradicionales (industria, tecnología y servicios basados en el conocimiento) para generar
   divisas de forma más estable.
2. **Proteger las importaciones clave para la producción**, diferenciando bienes de consumo
   prescindibles de insumos y maquinaria: restringir los insumos productivos solo profundiza las
   recesiones.
3. **Mantener un tipo de cambio real competitivo con estabilidad de precios**, coordinando la
   política cambiaria con la monetaria y la fiscal; una devaluación sin control inflacionario se
   traslada a precios.
4. **Fortalecer las reservas internacionales** aprovechando los periodos de precios
   internacionales altos o buenas cosechas, para amortiguar los choques externos sin frenar la
   actividad (*stop-and-go*).

---

## Referencias

- Amico, F. (2013). Crecimiento, distribución y restricción externa en Argentina. *Circus: Revista Argentina de Economía*, (5), 31–80.
- Catelén, A. L. (2025). Cyclical implications of the balance-of-payments constraint in Argentina (1930–2018). *Revista de Historia Económica / Journal of Iberian and Latin American Economic History*, 43(2), 239–277. https://doi.org/10.1017/S0212610925100591
- Ferreyra Gugliermino, J., y Herrada Vargas, R. (2003). Tipo de cambio real y sus fundamentos: Estimación del desalineamiento. *Monetaria*, 26(2), 167–206.
- Fleming, J. M. (1962). Domestic financial policies under fixed and under floating exchange rates. *IMF Staff Papers*, 9(3), 369–380.
- Krugman, P. R., Obstfeld, M., y Melitz, M. J. (2018). *International economics: Theory and policy* (11.ª ed.). Pearson.
- Lanteri, N. (2009). Términos de intercambio externos y balanza comercial: Alguna evidencia para la economía argentina. *Economía Mexicana. Nueva Época*, 18(2), 221–247.
- Londoño, W. (2005). *Modelos de ecuaciones múltiples: Modelos VAR y cointegración* [Trabajo de maestría, Universidad EAFIT].
- Lütkepohl, H. (2005). *New introduction to multiple time series analysis*. Springer.
- Mankiw, N. G. (2014). *Macroeconomía* (8.ª ed.). Antoni Bosch Editor.
- Matesanz, D., y Presno Casquero, M. J. (2015). Balance of payments constraint in Argentine economic development: A new economic cycle driven by commodities? *Revista de Economía Mundial*, (41), 213–236. https://doi.org/10.33776/REM.V0I41.3942
- McCombie, J. S. L., y Thirlwall, A. P. (1994). *Economic growth and the balance-of-payments constraint*. Palgrave Macmillan.
- Monteforte, E. (2026). Lo frágil de la abundancia. Shocks de precios externos, apreciación y restricción interna. Argentina, 1910–2024. *Serie Documentos de Trabajo del IIEP*, (122), 1–57.
- Palazzo, G. (2021). *Elasticidades macroeconómicas desagregadas del comercio exterior de Argentina* (No. 4504). Asociación Argentina de Economía Política.
- Schvarzer, J., y Tavosnanska, A. (2010). Modelos macroeconómicos en la Argentina: Del stop and go al go and crash. *Revista de Trabajo*, 6(8), 119–128.
- Thirlwall, A. P. (1979). The balance of payments constraint as an explanation of international growth rate differences. *Banca Nazionale del Lavoro Quarterly Review*, 32(128), 45–53.
- Zack, G. (2016). Una aproximación a las elasticidades del comercio exterior de la Argentina. *Documentos de Trabajo IELAT*, 82, 1–35.

---

## Contenido del repositorio

| Archivo | Descripción |
|---|---|
| [`index.ipynb`](./index.ipynb) | Preparación de datos, pruebas, estimación del VECM, diagnósticos, IRF/FEVD y pronósticos. |
| [`dt.csv`](./dt.csv) | Base de datos trimestral (INDEC y BCRA). |
| [`results/`](./results/) | Tablas (CSV/TeX) y figuras generadas por el notebook. |
| [`docs/img/`](./docs/img/) | Figuras del documento final del TIF usadas en este README. |
| [`stt/`](./stt/) | Réplica del modelo en Stata (`index.do`). |
| [`latex/informe.tex`](./latex/informe.tex) | Informe compilable en LaTeX. |
| [`distribucion_trabajo_capitulos_III_IV.md`](./distribucion_trabajo_capitulos_III_IV.md) | División del trabajo de los capítulos III y IV entre los integrantes. |

**Reproducción:** abrir `index.ipynb` y ejecutar todas las celdas; las tablas y figuras se
escriben en `results/`.
