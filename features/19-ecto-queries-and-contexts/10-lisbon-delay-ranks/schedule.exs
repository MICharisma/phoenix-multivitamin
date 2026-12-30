alias PhoenixMultivitamin.LisbonDelay

for {airline, craft, minutes} <- [
      {"TAP Air Portugal", "Embraer E190", [45, 12]},
      {"easyJet", "Airbus A320", [30, 55]}
    ],
    delay <- minutes do
  %LisbonDelay{clerk: "Inês", craft: craft, airline: airline, minutes: delay}
end
