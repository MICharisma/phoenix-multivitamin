# Ecto queries and contexts · 03 · Singapore named bindings
#
# Teaches:
# - as: :flight and as: :airline named bindings
# - where: references the named airline binding, not position

defmodule PhoenixMultivitamin.SingaporeHubDesk do
  @moduledoc false
  import Ecto.Query

  alias PhoenixMultivitamin.Repo
  alias PhoenixMultivitamin.SingaporeFlight

  # region: assoc-2
  # focus: assoc(flight
  def list_flights_for_iata(iata) do
    Repo.all(
      from flight in SingaporeFlight,
        as: :flight,
        join: airline in assoc(flight, :singapore_airline),
        as: :airline,
        # endregion: assoc-2
        # region: as-1
        # focus: as(:airline)
        where: as(:airline).iata == ^iata,
        order_by: [asc: as(:flight).flight_number],
        # endregion: as-1
        # region: select-3
        # focus: as(:airline).name
        select: %{
          flight_number: as(:flight).flight_number,
          destination: as(:flight).destination,
          gate: as(:flight).gate,
          airline: as(:airline).name
        }
    )
  end

  # endregion: select-3
end
