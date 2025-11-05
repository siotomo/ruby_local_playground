# OpenAIのgpt5系のAPIのclient
class OpenaiClient
  URL = 'https://api.openai.com/v1/responses'
  MODELS = {
    standard: 'gpt-5',
    mini: 'gpt-5-mini',
    nano: 'gpt-5-nano'
  }.freeze
  DEFAULT_PARAMS = {
    model: MODELS[:nano],
    max_output_tokens: 10_000
  }.freeze

  def initialize
    @conn = Faraday.new(url: URL) do |f|
      f.request :json
      f.response :json
    end
  end

  def post(input, **options)
    @conn.post(URL) do |req|
      req.headers['Authorization'] = "Bearer #{ENV['OPENAI_API_KEY']}"
      req.headers['Content-Type']  = 'application/json'

      req.body = {
        input: input,
        **DEFAULT_PARAMS,
        **options
      }.to_json
    end
  end
end

@openai_client = OpenaiClient.new
