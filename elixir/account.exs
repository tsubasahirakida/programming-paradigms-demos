# 題材A：口座を1つのプロセスにする。残高は loop の引数として持つ
defmodule Account do
  def loop(balance) do
    receive do
      {:deposit, amount, from} when amount > 0 ->
        send(from, {:ok, balance + amount})
        loop(balance + amount)

      {:withdraw, amount, from} when amount > 0 and amount <= balance ->
        send(from, {:ok, balance - amount})
        loop(balance - amount)

      # 上の条件に合わない deposit と withdraw
      {_operation, _amount, from} ->
        send(from, {:error, balance})
        loop(balance)
    end
  end

  # 口座にメッセージを送り、返事を待つ
  def call(account, operation, amount) do
    send(account, {operation, amount, self()})

    receive do
      reply -> reply
    end
  end
end

account = spawn(fn -> Account.loop(1000) end)

for {operation, amount} <- [deposit: 500, withdraw: 2000, withdraw: 300] do
  {result, balance} = Account.call(account, operation, amount)
  IO.puts("#{operation} #{amount}: #{result} 残高 #{balance}")
end
