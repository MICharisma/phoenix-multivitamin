alias PhoenixMultivitamin.{SantiagoAirline, SantiagoManifest}

manifests =
  for {awb, kg} <- [{"045-81234567", 2400}, {"045-81239999", 900}] do
    %SantiagoManifest{clerk: "Camila", craft: "Airbus A330-200F", awb: awb, kilograms: kg}
  end

[%SantiagoAirline{name: "LATAM Cargo", iata: "UC", manifests: manifests}]
