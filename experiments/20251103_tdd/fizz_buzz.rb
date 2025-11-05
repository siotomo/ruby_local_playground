class FizzBuzz
  def self.convert(num)
    return 'fizzbuzz' if num % 15 == 0
    return 'fizz' if num % 3 == 0
    return 'buzz' if num % 5 == 0

    num.to_s
  end
end
