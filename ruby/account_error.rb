# これはエラーになるのが正しい
require_relative "account"

account = Account.new(1000)
puts "ここまでは実行される"
account.balance = -500
puts "この行は実行されない"
