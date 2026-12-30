# Ecto queries and contexts · 09 · Nairobi cargo totals
#
# Teaches:
# - group_by + having on summed kilograms
# - select map of airline totals that clear the threshold

defmodule PhoenixMultivitamin.NairobiCargoTotals do
  @moduledoc false
  import Ecto.Query

  alias PhoenixMultivitamin.NairobiShipment
  alias PhoenixMultivitamin.Repo

  # region: having-3
  # focus: having:
  def airline_totals_above(min_kg) when is_integer(min_kg) do
    Repo.all(
      from shipment in NairobiShipment,
        group_by: shipment.airline,
        having: sum(shipment.kilograms) >= ^min_kg,
        # endregion: having-3
        # region: count-1
        # focus: count(shipment.id)
        order_by: [desc: sum(shipment.kilograms)],
        select: %{
          airline: shipment.airline,
          total_kg: sum(shipment.kilograms),
          legs: count(shipment.id)
        }
    )
  end

  # endregion: count-1
end
