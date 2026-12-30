alias PhoenixMultivitamin.AucklandApronStand

for stand <- ~w(A1 A2 B1 B2 B3) do
  %AucklandApronStand{
    clerk: "Mere",
    craft: "ATR 72-500",
    stand: stand,
    occupied: stand in ~w(A1 A2)
  }
end
