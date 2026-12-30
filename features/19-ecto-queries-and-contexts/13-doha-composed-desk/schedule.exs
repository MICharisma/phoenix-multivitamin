alias PhoenixMultivitamin.DohaLeg

flights = [
  {"Qatar Airways", "Singapore", "boarding", 1200},
  {"Qatar Airways", "Athens", "boarding", 200},
  {"Qatar Airways", "Muscat", "departed", 800},
  {"Oman Air", "Muscat", "boarding", 900}
]

for {airline, destination, status, kg} <- flights do
  %DohaLeg{
    clerk: "Fatima",
    craft: "Airbus A350-1000",
    airline: airline,
    destination: destination,
    status: status,
    cargo_kg: kg
  }
end
