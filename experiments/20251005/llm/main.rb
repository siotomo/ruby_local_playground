require 'json'
require 'faraday'
require 'pry'
require 'dotenv/load'

require_relative './summarize_response'
require_relative '../../../lib/openapi_client'

res = OpenapiClient.new.post('Hello, world!')

binding.pry

p '--------------'
p res.body['output'].last['content'].first['text']
p '--------------'

pp summarize_openai_response(res)
