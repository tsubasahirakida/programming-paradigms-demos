# 型の注釈は書いていない。Elixir 1.20 は、通らない分岐の不一致も警告する
defmodule Account do
  def withdraw(balance, amount) when is_integer(balance) and is_integer(amount) do
    balance - amount
  end

  def settle(balance, close?) do
    # 間違い：金額に文字列を渡している
    if close?, do: withdraw(balance, "100"), else: balance
  end
end

IO.puts(Account.settle(1000, false))
