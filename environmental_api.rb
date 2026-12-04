require "net/http"
require "json" 
require "uri"

url = URI("https://api.open-meteo.com/v1/forecast?latitude=53.8&longitude=-2.8&current=precipitation")

begin
  response = Net::HTTP.get_response(url)
  
  if response.is_a?(Net::HTTPSuccess)

    data = JSON.parse(response.body)

    rainfall = data["current"]["precipitation"]
    puts "Current rainfall: #{rainfall} mm"
  else
    puts "API request failed with status code: #{response.code}"
  end

rescue StandardError => e
  puts "An error occurred: #{e.message}"
end
