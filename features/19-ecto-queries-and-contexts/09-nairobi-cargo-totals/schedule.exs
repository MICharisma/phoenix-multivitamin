alias PhoenixMultivitamin.NairobiShipment

legs = [
  {"Kenya Airways Cargo", "Mombasa", 1800},
  {"Kenya Airways Cargo", "Kisumu", 1400},
  {"Ethiopian Cargo", "Addis Ababa", 2500},
  {"RwandAir Cargo", "Kigali", 900}
]

for {airline, destination, kg} <- legs do
  %NairobiShipment{clerk: "Wanjiku", airline: airline, destination: destination, kilograms: kg}
end
