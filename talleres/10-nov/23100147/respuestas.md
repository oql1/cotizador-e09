# Taller 6 · Unificación paso a paso

Número de control: 23100147
Equipo: 09

## Paso 2 · Trazar a mano

| # | ¿Unifican? | Ligaduras, o la regla que lo impide |
|---|---|---|
| 1 | Sí | `Id = 'EMB-1'`, `P = 5000`, `T = general` |
| 2 | No | Regla 3: tienen 2 y 3 argumentos (tienen que ser iguales) |
| 3 | Sí | `X = a`, `R = [b, c]` |
| 4 | No | Regla 4: la primera lista espera 2 elementos y la otra tiene 3 |
| 5 | Sí | `Colombia = colombia` (`Colombia` empieza con mayúscula, así que es variable) |
| 6 | No | Regla 1 y 2: `X` toma `a`, así que ya no puede unificar con `b` |
| 7 | Sí | `X = a`, `Y = a` |
| 8 | Sí | `Id = 'EMB-2'`, `T = 950150` |
| 9 | No | Regla 1 y 2: `T` toma `1`, así que ya no puede unificar con `2` |
| 10 | No | Regla 4: `[C \| R]` necesita al menos un elemento y `[]` está vacía |

## Paso 4 · El trazo

`?- aplica_descuento(8000, descuento(8000, 5, mas_de)).`

Primera cláusula que intenta: `aplica_descuento(Peso, descuento(Umbral, _, a_partir_de)) :- Peso >= Umbral.`

Qué pasa en su cabeza: `Peso` y `Umbral` toman `8000`, y `_` unifica con `5`, pero `a_partir_de` no unifica con `mas_de` (regla 1). Falla la cabeza y no entra al cuerpo.

Segunda cláusula: `aplica_descuento(Peso, descuento(Umbral, _, mas_de)) :- Peso > Umbral.`

Qué pasa en su cabeza y en su cuerpo: En la cabeza unifica todo (`Peso = 8000`, `Umbral = 8000`, `_` con `5` y `mas_de` con `mas_de`). Entra al cuerpo y revisa `8000 > 8000`, que es falso y falla.

Respuesta final de Prolog: `false.`
