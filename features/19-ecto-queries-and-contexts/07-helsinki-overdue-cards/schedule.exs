alias PhoenixMultivitamin.{HelsinkiAircraft, HelsinkiWorkCard}

[
  %HelsinkiAircraft{
    registration: "OH-ATF",
    craft: "ATR 72-600",
    work_cards: [
      %HelsinkiWorkCard{title: "Prop de-ice boot", overdue: true},
      %HelsinkiWorkCard{title: "Cabin light", overdue: true},
      %HelsinkiWorkCard{title: "Radio panel", overdue: false}
    ]
  },
  %HelsinkiAircraft{
    registration: "OH-ATG",
    craft: "ATR 72-600",
    work_cards: [
      %HelsinkiWorkCard{title: "Seat trim", overdue: false}
    ]
  }
]
