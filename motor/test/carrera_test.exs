defmodule CarreraTest do
  use ExUnit.Case, async: true

  test "dos incrementos concurrentes conservan ambos cambios" do
    contador = Cotizador.Contador.nuevo()
    prueba = self()

    procesos =
      for _ <- 1..2 do
        spawn_monitor(fn ->
          Cotizador.Contador.incrementar(contador, fn ->
            send(prueba, {:leyo, self()})

            receive do
              :continuar -> :ok
            after
              1_000 -> exit(:espera_agotada)
            end
          end)
        end)
      end

    for {pid, _ref} <- procesos do
      assert_receive {:leyo, ^pid}, 1_000
    end

    for {pid, _ref} <- procesos, do: send(pid, :continuar)

    for {pid, ref} <- procesos do
      assert_receive {:DOWN, ^ref, :process, ^pid, :normal}, 1_000
    end

    assert Cotizador.Contador.total(contador) == 2
  end
end
