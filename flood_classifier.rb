#this is a reusable componentt hat could be used for more sophisticated flood risk calculations

class FloodClassifier
    def self.classify(water_level)

        if water_level < 2
            "Low"
        elsif water_level <= 4
            "Moderate"
        else
            "High"
        end
    end
end
