alias PhoenixMultivitamin.BuenosAiresLedgerLine

for {entry, litres} <- [{"uplift bowser 1", 4200}, {"uplift bowser 2", 3800}, {"top-off", 200}] do
  %BuenosAiresLedgerLine{
    clerk: "Valentina",
    craft: "Boeing 737-800",
    entry: entry,
    litres: litres
  }
end
