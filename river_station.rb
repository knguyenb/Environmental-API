class RiverStation
    def initialize(name, water_level, discharge)
        @name = name
        @water_level = water_level
        @discharge = discharge
    end

    def display_information
        puts "River Station Name: #{@name}"
        puts "Water Level: #{@water_level} meters"
        puts "Discharge: #{@discharge} cubic meters per second"
    end

    def flood_status
        if @water_level < 2
            "Low"
        elsif
            "High"
        end
    end

    def update_water(new_level)
        @water_level = new_level
    end
    
    def update_discharge(new_discharge)
        @discharge = new_discharge
    end
    
    def water_level
        @water_level
    end

    def discharge 
        @discharge
    end

    def name
        @name
    end


end

