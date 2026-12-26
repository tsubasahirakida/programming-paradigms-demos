# 型の警告が出るのが正しい例。型は書いていないが、コンパイル時に指摘される
defmodule Fee do
  def add_fee(balance) when is_integer(balance) do
    balance + "100"
  end
end

IO.puts("コンパイルは止まらず、ここまで実行される")
