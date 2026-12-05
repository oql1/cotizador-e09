defmodule Cotizador.Lote do
  @moduledoc "Cotiza embarques en procesos separados y resume sus resultados en orden de entrada."

  def resumen(embarques, reglas) do
    embarques
    |> Task.async_stream(
      fn embarque -> {embarque, Cotizador.cotizar(embarque, reglas)} end,
      ordered: true,
      on_timeout: :kill_task
    )
    |> Stream.map(fn
      {:ok, resultado} -> resultado
      {:exit, motivo} -> exit({:cotizacion_fallida, motivo})
    end)
    |> Cotizador.resumir_cotizaciones(reglas)
  end
end
