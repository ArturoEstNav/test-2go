# contacts openweather api and brings back data
class WeatherFetcherService
  def initialize(zip_code)
    @zip_code = zip_code.to_s
    @default_country = 'MX'
    @api_key = ENV['API_CREDENTIALS']
  end

  def self.call(zip_code)
    new(zip_code).callOpenWeather
  end

  def callOpenWeather
    HTTParty.get("https://api.openweathermap.org/geo/1.0/zip?zip=#{@zip_code},#{@default_country}&appid=#{@api_key}")
  end
end
