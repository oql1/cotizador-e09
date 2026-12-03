defmodule Cotizador.Contador do
  @moduledoc "Contador cuyos incrementos se serializan en un proceso propietario."

  def nuevo do
    {:ok, contador} = Agent.start_link(fn -> 0 end)
    contador
  end

  def total(contador), do: Agent.get(contador, & &1)

  def incrementar(contador, despues_de_leer \\ fn -> :ok end) do
    total(contador)
    despues_de_leer.()
    Agent.update(contador, &(&1 + 1))
  end
end
