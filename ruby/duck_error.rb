# これは途中でエラーになるのが正しい
require_relative "duck"

puts "--- 42 を混ぜる"
print_all([Receipt.new(300), 42])
