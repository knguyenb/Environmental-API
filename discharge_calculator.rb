#use hydraulic equation: Q = A x v

class DischargeCalculator
    def self.calculate(width, depth, velocity)
        area = width * depth
        discharge = area * velocity
        discharge
    end
end