# あとからメソッドを足す（オープンクラス）
class Integer
  def yen
    "#{self}円"
  end
end

puts 1200.yen
p 1200.method(:yen).source_location

# 応えられないメッセージを受け取ったときの処理を書く（method_missing）
class Settings
  def initialize(values)
    @values = values
  end

  def method_missing(name, *args)
    return @values[name] if @values.key?(name)

    super
  end

  # respond_to? の答えも合わせる
  def respond_to_missing?(name, include_private = false)
    @values.key?(name) || super
  end
end

settings = Settings.new({ fee: 100, limit: 5000 })
p settings.fee
p settings.respond_to?(:fee)
p settings.respond_to?(:rate)

begin
  settings.rate
rescue NoMethodError => e
  puts "NoMethodError: #{e.message}"
end
