# Taller 8 · Actualización perdida

Número de control: 23100191  
Equipo: E09

## Qué ocurre cuando dos procesos leen antes de escribir

Con el total inicial en `0`, `incrementar/2` lee el valor, ejecuta el callback y luego escribe `actual + 1`. Si dos procesos leen antes de que alguno escriba, ambos obtienen `0` y sobrescriben el resultado:

| Paso | Proceso 1 | Proceso 2 | Total en `:ets` |
|---|---|---|---|
| 1 | Lee `0` | | `0` |
| 2 | | Lee `0` | `0` |
| 3 | Escribe `0 + 1` | | `1` |
| 4 | | Escribe `0 + 1` | `1` |

Al terminar ambos, el total queda en `1` en vez de `2`.

## Prueba y corrección

- **Commit de la prueba que falla:** [f44c22b](https://github.com/oql1/cotizador-e09/commit/f44c22b)
- **Cómo reproduce la carrera (`motor/test/carrera_test.exs`):** lanza dos procesos con `spawn_monitor/1` y usa el callback para que cada uno envíe `{:leyo, self()}` y espere `:continuar` (con límite de `1_000 ms`, sin `Process.sleep/1`). Cuando ambos ya leyeron, la prueba los libera, espera su `:DOWN` y comprueba `total == 2`. Con `:ets` falla siempre porque devuelve `1`.
- **Cómo se corrige (`motor/lib/cotizador/contador.ex`):** un `Agent` guarda el total y serializa las actualizaciones (`Agent.update/2`). El callback `despues_de_leer.()` se ejecuta fuera del `Agent` (en el proceso que llama) para no bloquearlo, así que ambos incrementos se aplican en serie y el total final es `2`.
