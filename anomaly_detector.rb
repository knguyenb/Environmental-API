#identifies unusually high or low water-level measurements using standard deviation and Z-scores

class AnomalyDetector
    def self.detect(readings)
        return "Not enough data" if readings.size < 2

        average = readings.sum.to_f / readings.size

        squared_difference = []

        readings.each do |reading|
            difference = reading - average
            squared_difference << difference ** 2
        end

        variance = squared_difference.sum / readings.size
        standard_deviation = Math.sqrt(variance)

        return "No variation in readings" if standard_deviation == 0
        readings.each do |reading|
            z_score = (reading - average) / standard_deviation
            
            if z_score.abs > 2
                puts "Anomaly detected: #{reading}m (Z-scores: #{z_score.round(2)})"
            else
                puts "Normal reading: #{reading}m"
            end
        end
    end
end
