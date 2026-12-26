# 題材B：式の評価。共通の親クラスもインターフェースも宣言しない
class Num
  def initialize(value)
    @value = value
  end

  def eval
    @value
  end

  def show
    @value.to_s
  end
end

class Add
  def initialize(left, right)
    @left = left
    @right = right
  end

  def eval
    @left.eval + @right.eval
  end

  def show
    "(#{@left.show} + #{@right.show})"
  end
end

class Mul
  def initialize(left, right)
    @left = left
    @right = right
  end

  def eval
    @left.eval * @right.eval
  end

  def show
    "(#{@left.show} * #{@right.show})"
  end
end

TREE = Add.new(Num.new(1), Mul.new(Num.new(2), Num.new(3)))

# このファイルを直接実行したときだけ表示する（ほかから読み込んだときは表示しない）
if __FILE__ == $PROGRAM_NAME
  p TREE.eval
  puts TREE.show
end
