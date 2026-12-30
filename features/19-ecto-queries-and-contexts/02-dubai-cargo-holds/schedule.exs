alias PhoenixMultivitamin.DubaiCargoHold

for {code, kilograms, sealed?} <- [{"C", 1200, true}, {"A", 800, true}, {"B", 400, false}] do
  %DubaiCargoHold{
    clerk: "Amira",
    craft: "Boeing 777F",
    hold_code: code,
    kilograms: kilograms,
    sealed: sealed?
  }
end
