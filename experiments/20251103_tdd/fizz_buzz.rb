class FizzBuzz
  def self.convert(num)
    return 'fizz' if num % 3 == 0
    return 'buzz' if num % 5 == 0

    num.to_s
  end
end
