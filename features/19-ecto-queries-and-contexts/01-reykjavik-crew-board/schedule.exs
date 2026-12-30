alias PhoenixMultivitamin.ReykjavikCrewAssignment

for {name, role, posted?} <- [
      {"Birna", "purser", true},
      {"Ólafur", "captain", true},
      {"Katrín", "first officer", false}
    ] do
  %ReykjavikCrewAssignment{clerk: name, craft: "Boeing 757-200", role: role, posted: posted?}
end
