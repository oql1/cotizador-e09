# Taller 6 · Unificación paso a paso

Número de control: 23100191  
Equipo: E09

## Paso 2 · Trazar a mano

| # | ¿Unifican? | Ligaduras, o la regla que lo impide |
|---|---|---|
| 1 | Sí | `Id = 'EMB-1'`, `P = 5000`, `T = general`. |
| 2 | No | Los términos tienen distinta cantidad de argumentos: 2 y 3. |
| 3 | Sí | `X = a`, `R = [b, c]`. |
| 4 | No | Una lista tiene dos elementos y la otra tres. |
| 5 | Sí | `Colombia = colombia`. La primera es variable y la segunda es constante. |
| 6 | No | `X` se liga a `a` y luego tendría que unificar con `b`. |
| 7 | Sí | `X = Y`, después `Y = a`, por lo que `X = a` y `Y = a`. |
| 8 | Sí | `Id = 'EMB-2'`, `T = 950150`. `_` es anónima. |
| 9 | No | `T` se liga a `1` y después tendría que unificar con `2`. |
| 10 | No | `[C \| R]` tiene al menos un elemento y `[]` está vacía. |

## Paso 4 · El trazo

`?- aplica_descuento(8000, descuento(8000, 5, mas_de)).`

Primera cláusula que intenta: la de `a_partir_de`.

Qué pasa en su cabeza: el criterio `mas_de` no unifica con `a_partir_de`, así que se pasa a la siguiente cláusula sin evaluar el cuerpo.

Segunda cláusula: la de `mas_de`.

Qué pasa en su cabeza y en su cuerpo: la cabeza unifica y liga `Peso = 8000` y `Umbral = 8000`. El cuerpo evalúa `8000 > 8000`, que es falso.

Respuesta final de Prolog: `false`.
