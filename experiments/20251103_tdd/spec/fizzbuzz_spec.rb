# frozen_string_literal: true

RSpec.describe FizzBuzz do
  describe '#convert' do
    it '通常時、文字列に変換する' do
      expect(FizzBuzz.convert(1)).to eq 'foo'
    end
  end
end
