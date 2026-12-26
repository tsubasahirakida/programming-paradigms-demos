# 題材A：銀行口座
class Account
  attr_reader :balance

  def initialize(balance)
    @balance = balance
  end

  def deposit(amount)
    return false if amount <= 0

    @balance += amount
    true
  end

  def withdraw(amount)
    return false if amount <= 0 || amount > @balance

    @balance -= amount
    true
  end
end

account = Account.new(1000)
[[:deposit, 500], [:withdraw, 2000], [:withdraw, 300]].each do |name, amount|
  ok = account.public_send(name, amount)
  puts "#{name} #{amount}: #{ok ? "成功" : "失敗"} 残高 #{account.balance}"
end
