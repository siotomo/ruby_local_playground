# frozen_string_literal: true

require_relative '../fizz_buzz'

RSpec.shared_examples 'convert with expected output' do |input, expected|
  it "#{input}を渡すと\"#{expected}\"を返す" do
    expect(described_class.convert(input)).to eq expected
  end
end

RSpec.describe FizzBuzz do
  describe '#convert' do
    describe '通常時、文字列に変換する' do
      include_examples 'convert with expected output', 1, '1'
      include_examples 'convert with expected output', 2, '2'
    end

    describe '3の倍数の時は、"fizz"に変換する' do
      include_examples 'convert with expected output', 3, 'fizz'
      include_examples 'convert with expected output', 6, 'fizz'
    end

    describe '5の倍数の時は、"buzz"に変換する' do
      include_examples 'convert with expected output', 5, 'buzz'
      include_examples 'convert with expected output', 10, 'buzz'
    end

    describe '15の倍数の時は、"fizzbuzz"に変換する' do
      include_examples 'convert with expected output', 15, 'fizzbuzz'
      include_examples 'convert with expected output', 30, 'fizzbuzz'
    end
  end
end
