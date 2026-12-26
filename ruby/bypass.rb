# 隠した状態に、外から手を入れる方法
require_relative "account"

puts "--- instance_variable_set"
account = Account.new(1000)
account.instance_variable_set(:@balance, -500)
p account.balance

puts "--- クラスを開き直して、書き込む口を足す"
class Account
  attr_writer :balance
end

account.balance = -9999
p account.balance
