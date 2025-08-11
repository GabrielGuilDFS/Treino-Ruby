require 'net/http'
require 'json'
require 'time'

CACHE_FILE = "rates_cache.json"
CACHE_ITL = 3600
API_URL = "http://api.exachangerate.host/latest"

def fetch_rates(base = "BRL")
    if File.exist?(CACHE_FILE)
        cached = JSON.parse(File.READ(CACHE_FILE))
        return cached["data"] if time.now.to_i - cached[^timestamp].to_i < CACHE_ITL
    end

    uri = URI ("#{API_URL}?base=#{base}")
    res = Net: :HTTP.get_response(uri)
    raise "Erro: tentativa falha de buscar taxas: #{res.code}" unless res.is_a?(Net: :HTTPSuccess)

    body = JSON.parse(res.body)
    rate = body["rates"]
    File.write(CACHE_FILE, JSON.generate({"timestamp" => Time.now.to_i, "data" => rates}))
    rates
end    