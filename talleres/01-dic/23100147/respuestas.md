# Taller 9 · Elegir el modelo correcto

Número de control: 23100147  
Equipo: E09

## Escenario 1 · Agregar un recargo

- **Enfoque elegido:** Reglas declarativas (Prolog).
- **Justificación:** En Prolog las tarifas son hechos. Para agregar un recargo nuevo basta con añadir una línea a las reglas del cotizador sin tener que tocar la lógica del cálculo.
- **Limitación:** Si te equivocas al escribir el nombre del tipo o te falta un dato, Prolog no te avisa antes de correrlo; el fallo sale hasta que ejecutas las pruebas.
- **Ejemplo del repositorio (`reglas/variante.pl`):**

```prolog
% recargo(Tipo, Porcentaje, CuotaFija)
recargo(refrigerada, 10, 0).
recargo(peligrosa, 30, 90000).
```

## Escenario 2 · Procesar mil embarques conservando el orden de los rechazos

- **Enfoque elegido:** Procesos concurrentes (Elixir).
- **Justificación:** Cada embarque se cotiza por separado sin compartir datos, así que repartirlos en varios procesos es más rápido que calcularlos uno por uno como en el motor secuencial, y aun así puedes guardar el orden original de los rechazos al juntar las respuestas.
- **Limitación:** Como cada proceso termina a su ritmo, hay que ordenar las respuestas al recibirlas para no revolver los rechazos; además, si el lote es muy chico, crear tantos procesos sale más caro que hacerlo directo.
- **Ejemplo del repositorio (`motor/lib/cotizador.ex` y su cambio concurrente):**

En `Cotizador.resumen/2` hoy se recorre uno por uno así:

```elixir
embarques
|> Enum.map(fn embarque -> {embarque, cotizar(embarque, reglas)} end)
```

Con procesos concurrentes cambia a `Task.async_stream` para cotizar varios a la vez conservando el orden:

```elixir
embarques
|> Task.async_stream(
  fn embarque -> {embarque, Cotizador.cotizar(embarque, reglas)} end,
  ordered: true
)
```
