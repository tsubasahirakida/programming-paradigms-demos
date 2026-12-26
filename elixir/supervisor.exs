# GenServer の口座を Supervisor の下で動かし、わざと落とす
defmodule Account do
  use GenServer

  def start_link(initial) do
    GenServer.start_link(__MODULE__, initial, name: :account)
  end

  # 起動するときと、立て直すときに呼ばれる。返した値が最初の状態になる
  @impl true
  def init(initial), do: {:ok, initial}

  # 返事をするメッセージ
  @impl true
  def handle_call({:deposit, amount}, _from, balance) when amount > 0 do
    {:reply, :ok, balance + amount}
  end

  def handle_call(:balance, _from, balance) do
    {:reply, balance, balance}
  end

  # 返事をしないメッセージ。rate が整数かは確かめていない
  @impl true
  def handle_cast({:interest, rate}, balance) do
    {:noreply, balance + div(balance * rate, 100)}
  end
end

children = [{Account, 1000}]
{:ok, _supervisor} = Supervisor.start_link(children, strategy: :one_for_one)

GenServer.call(:account, {:deposit, 500})
old = Process.whereis(:account)
IO.puts("残高 #{GenServer.call(:account, :balance)}（プロセス #{inspect(old)}）")

# 整数のはずの利率に、文字列を送る
GenServer.cast(:account, {:interest, "5"})

# スーパーバイザが立て直すのを少し待つ
Process.sleep(200)

new = Process.whereis(:account)
IO.puts("残高 #{GenServer.call(:account, :balance)}（プロセス #{inspect(new)}）")
