# show に応えられれば、何でも渡せる
require_relative "expr"

class Receipt
  def initialize(amount)
    @amount = amount
  end

  def show
    "領収 #{@amount}円"
  end
end

def print_all(items)
  items.each { |item| puts item.show }
end

print_all([TREE, Receipt.new(1200)])
p 42.respond_to?(:show)
