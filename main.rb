
require_relative "river_station"
require_relative "flood_classifier"
require_relative "discharge_calculator"
require_relative "anomaly_detector"

# Create river stations

stations = [
    RiverStation.new("River Thames", 2.5, 15.0),
    RiverStation.new("River Trent", 3.2, 22.0),
    RiverStation.new("River Severn", 1.8, 12.5)
]

# Historical water-level measurements

historical_readings = [2.1, 2.2, 2.0, 2.3, 2.1, 2.2, 2.0]

# Main menu

loop do

    puts "\n===== HYDRAULIC MODELLING SYSTEM ====="
    puts "1. Display all river stations"
    puts "2. Check flood risk"
    puts "3. Calculate discharge"
    puts "4. Detect water-level anomalies"
    puts "5. Update river measurements"
    puts "6. Exit"

    print "\nSelect an option: "
    choice = gets.chomp

    case choice

    when "1"

        stations.each do |station|
            station.display_information
            puts "-----------------------------"
        end

    when "2"

        stations.each do |station|

            status = FloodClassifier.classify(station.water_level)

            puts "#{station.name}: #{status} flood risk"

        end

    when "3"

        print "Enter channel width (m): "
        width = gets.chomp.to_f

        print "Enter channel depth (m): "
        depth = gets.chomp.to_f

        print "Enter water velocity (m/s): "
        velocity = gets.chomp.to_f

        if width <= 0 || depth <= 0 || velocity <= 0
            puts "Invalid measurements. Values must be positive."
        else
            result = DischargeCalculator.calculate(width, depth, velocity)

            puts "Calculated discharge: #{result.round(2)} m3/s"
        end

    when "4"

        puts "\nAnalysing historical water levels..."

        AnomalyDetector.detect(historical_readings)

    when "5"

        puts "\nSelect a river station:"

        stations.each_with_index do |station, index|
            puts "#{index + 1}. #{station.name}"
        end

        print "Enter station number: "
        station_index = gets.chomp.to_i - 1

        if station_index >= 0 && station_index < stations.length

            selected_station = stations[station_index]

            print "Enter new water level (m): "
            new_level = gets.chomp.to_f

            if new_level > 0
                selected_station.update_water_level(new_level)
                puts "Water level updated successfully!"
            else
                puts "Water level must be positive."
            end

        else
            puts "Invalid station selection."
        end

    when "6"

        puts "Exiting Hydraulic Modelling System..."
        break

    else

        puts "Invalid option. Please try again."

    end

end
