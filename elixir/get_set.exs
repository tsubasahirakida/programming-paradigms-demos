# 何も共有しなくても、手順の分け方を間違えると入金は消える
# 残高を聞いて、足した値を書き戻す、という2通のメッセージにした版
defmodule Account do
  def loop(balance) do
    receive do
      {:get, from} ->
        send(from, {:balance, balance})
        loop(balance)

      {:set, new_balance, from} ->
        send(from, :ok)
        loop(new_balance)
    end
  end

  def get(account) do
    send(account, {:get, self()})

    receive do
      {:balance, balance} -> balance
    end
  end

  def set(account, balance) do
    send(account, {:set, balance, self()})

    receive do
      :ok -> :ok
    end
  end
end

account = spawn(fn -> Account.loop(1000) end)

1..4
|> Enum.map(fn _ ->
  Task.async(fn ->
    for _ <- 1..1000 do
      balance = Account.get(account)
      Account.set(account, balance + 1)
    end
  end)
end)
|> Task.await_many(60_000)

IO.puts("4 プロセス x 1000 回: 期待 5000 実際 #{Account.get(account)}")
