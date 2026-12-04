water_levels = [2.1, 2.2, 2.0, 2.3, 2.1, 2.2, 8.5, 2.0]

average = water_levels.sum / water_levels.size

puts "Average water levels: #{average.round(2)}"

squared_differences = []

water_levels.each do |level|
    difference = level - average
    squared_difference = difference ** 2
    squared_differences << squared_difference
end

variance = squared_differences.sum / water_levels.length
standard_deviation = Math.sqrt(variance)

puts "Standard deviation: #{standard_deviation.round(2)}"

water_levels.each do |level|
    z_score = (level - average) / standard_deviation

    if z_score.abs > 2
        puts "Anomaly detected: Water level #{level} has a z-score of #{z_score.round(2)}"
    else
        puts "Water level #{level} is normal with a z-score of #{z_score.round(2)}"
    end
end