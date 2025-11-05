# frozen_string_literal: true

require_relative '../fizz_buzz'

RSpec.describe FizzBuzz do
  describe '#convert' do
    describe '通常時、文字列に変換する' do
      it '1を渡すと"1"を返す' do
        expect(FizzBuzz.convert(1)).to eq '1'
      end

      it '2を渡すと"2"を返す' do
        expect(FizzBuzz.convert(2)).to eq '2'
      end
    end

    describe '3の倍数の時は、"fizz"に変換する' do
      it '3を渡すと"fizz"を返す' do
        expect(FizzBuzz.convert(3)).to eq 'fizz'
      end

      it '6を渡すと"fizz"を返す' do
        expect(FizzBuzz.convert(6)).to eq 'fizz'
      end
    end
  end
end
