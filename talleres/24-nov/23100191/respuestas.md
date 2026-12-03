# Taller 8 · Actualización perdida

Número de control: 23100191  
Equipo: E09

## Qué ocurre

Con el contador inicial en 0, ambos procesos pueden intercalar sus operaciones así:

| Paso | Proceso A | Proceso B | Total guardado |
|---|---|---|---|
| 1 | Lee 0 | | 0 |
| 2 | | Lee 0 | 0 |
| 3 | Escribe 0 + 1 | | 1 |
| 4 | | Escribe 0 + 1 | 1 |

Aunque se llamaron dos incrementos, el resultado es 1: la segunda escritura reemplaza la primera.

## Prueba y corrección

La prueba inicia dos procesos y los detiene con el callback después de leer. Al recibir ambos avisos, los libera y espera su terminación con límites de tiempo. La implementación original falla: obtiene 1 cuando espera 2.

La corrección utiliza un `Agent` que posee el total y procesa cada actualización en serie. El callback sigue ejecutándose en el proceso que llama, fuera de la actualización del `Agent`, para que no lo bloquee. La lectura previa al callback permite conservar su comportamiento, pero el incremento utiliza el valor actual del `Agent`, no la lectura anterior. Así, las dos actualizaciones producen 2.

Commit de la prueba que falla: [f44c22b](https://github.com/oql1/cotizador-e09/commit/f44c22b).
