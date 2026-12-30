alias PhoenixMultivitamin.{SingaporeAirline, SingaporeFlight}

[
  %SingaporeAirline{
    name: "Singapore Airlines",
    iata: "SQ",
    flights: [
      %SingaporeFlight{flight_number: "SQ976", destination: "Bangkok", gate: "B4"},
      %SingaporeFlight{flight_number: "SQ318", destination: "London Heathrow", gate: "A12"}
    ]
  },
  %SingaporeAirline{
    name: "Malaysia Airlines",
    iata: "MH",
    flights: [
      %SingaporeFlight{flight_number: "MH608", destination: "Kuala Lumpur", gate: "C1"}
    ]
  }
]
