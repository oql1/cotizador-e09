# Taller 9 · Elegir el modelo correcto

## Agregar un recargo

Elegiría reglas declarativas. En `reglas/variante.pl`, `recargo(refrigerada, 10, 0).` indica un 10 % sin cuota fija. Para agregar un recargo del 8 % a una nueva carga perecedera sin requisitos especiales, añadiría `recargo(perecedera, 8, 0).`. El cotizador usa esos hechos para reconocer los tipos y calcular sus recargos, así que el cálculo existente sirve para el nuevo tipo.

El motor de Elixir también puede recibir el recargo como dato y calcularlo con funciones puras. En Prolog, el hecho expresa la tarifa directamente. Usar procesos concurrentes no simplifica el cambio de una tarifa.

La limitación es que el hecho solo expresa un porcentaje y una cuota fija por tipo de carga. Si el recargo también dependiera de la distancia, habría que extender los hechos y adaptar el cálculo.

## Procesar mil embarques conservando el orden de los rechazos

Elegiría procesos concurrentes para cotizar varios embarques a la vez. En `motor/lib/cotizador.ex`, `Cotizador.resumen/2` ya separa la cotización de cada embarque (`Enum.map`) de la acumulación del resumen (`Enum.reduce`). Usaría `Task.async_stream` con `ordered: true` para la primera parte y pasaría las cotizaciones al acumulador en el orden de entrada. Si el segundo embarque se rechaza antes de que termine el primero, el acumulador procesa sus resultados en el orden original y la inversión final deja los rechazos en ese mismo orden.

El recorrido secuencial con funciones puras y el resumen declarativo de Prolog también conservan el orden con sus recorridos de lista. La concurrencia permite solapar las cotizaciones. Su limitación es que crear tareas tiene un costo y, al entregar resultados en orden, una cotización lenta puede retrasar la entrega de las posteriores. Si cada cotización es barata, el motor secuencial puede ser más rápido.
