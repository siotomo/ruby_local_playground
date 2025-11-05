class FizzBuzz
  class << self
    def convert(num)
      return 'fizzbuzz' if fizz?(num) && buzz?(num)
      return 'fizz'     if fizz?(num)
      return 'buzz'     if buzz?(num)

      num.to_s
    end

    private

    def fizz?(num)
      (num % 3).zero?
    end

    def buzz?(num)
      (num % 5).zero?
    end
  end
end
