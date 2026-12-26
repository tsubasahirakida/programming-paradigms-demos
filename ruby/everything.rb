# 数も nil もクラスも、全部がオブジェクト
p 1.class
p nil.class
p Integer.class
p 1.respond_to?(:+)

# 演算子もメソッド呼び出し。1 + 2 は 1.+(2) と書いても同じ
p 1.+(2)
p 3 + 4 * 2

# 整数にメッセージを送り、ブロックを渡す
3.times { |i| puts "#{i + 1} 回目" }
p [1, 2, 3].map { |n| n * 10 }
