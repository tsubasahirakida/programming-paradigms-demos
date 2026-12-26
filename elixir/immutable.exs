# 名前は付け直せるが、値は書き換わらない
history = [1000]

# このプロセスは、起動した時点の history を持つ
reader =
  spawn(fn ->
    receive do
      {:show, from} -> send(from, {:history, history})
    end
  end)

# 同じ名前を、別の値（先頭に 1500 を足した新しいリスト）に付け直す
history = [1500 | history]

send(reader, {:show, self()})

receive do
  {:history, seen} ->
    IO.puts("別のプロセスが持つ値: #{inspect(seen)}")
end

IO.puts("このプロセスの history: #{inspect(history)}")
