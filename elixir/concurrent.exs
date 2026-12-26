# 多数のプロセスから、同じ口座のプロセスに入金する。ロックはない
defmodule Account do
  def loop(balance) do
    receive do
      {:deposit, amount, from} ->
        send(from, {:ok, balance + amount})
        loop(balance + amount)

      {:balance, from} ->
        send(from, {:ok, balance})
        loop(balance)
    end
  end

  def deposit(account, amount) do
    send(account, {:deposit, amount, self()})

    receive do
      reply -> reply
    end
  end

  def balance(account) do
    send(account, {:balance, self()})

    receive do
      {:ok, balance} -> balance
    end
  end

  # processes 個のプロセスが、それぞれ times 回 1 を入金する。全部終わるまで待つ
  def run(processes, times) do
    account = spawn(fn -> loop(1000) end)

    1..processes
    |> Enum.map(fn _ ->
      Task.async(fn ->
        for _ <- 1..times, do: deposit(account, 1)
      end)
    end)
    |> Task.await_many(60_000)

    balance(account)
  end
end

IO.puts("1000 プロセス x 1 回: 期待 2000 実際 #{Account.run(1000, 1)}")
IO.puts("4 プロセス x 100000 回: 期待 401000 実際 #{Account.run(4, 100_000)}")
