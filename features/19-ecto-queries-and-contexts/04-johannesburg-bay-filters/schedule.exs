alias PhoenixMultivitamin.JohannesburgBayCard

for {bay, status, defects} <- [{"Bay 3", "open", 2}, {"Bay 3", "closed", 0}, {"Bay 7", "open", 1}] do
  %JohannesburgBayCard{
    clerk: "Thabo",
    craft: "Airbus A320neo",
    bay: bay,
    status: status,
    open_defects: defects
  }
end
