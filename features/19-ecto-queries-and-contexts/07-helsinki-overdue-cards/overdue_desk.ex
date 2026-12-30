# Ecto queries and contexts · 07 · Helsinki overdue cards
#
# Teaches:
# - Correlated exists subquery with parent_as/1
# - Outer query filters aircraft that still have overdue cards

defmodule PhoenixMultivitamin.HelsinkiOverdueDesk do
  @moduledoc false
  import Ecto.Query

  alias PhoenixMultivitamin.HelsinkiAircraft
  alias PhoenixMultivitamin.HelsinkiWorkCard
  alias PhoenixMultivitamin.Repo

  # region: from-2
  # focus: card.overdue
  def list_aircraft_with_overdue_cards do
    overdue = from card in HelsinkiWorkCard, where: card.overdue
    # endregion: from-2

    # region: parent-as-1
    # focus: parent_as
    overdue_exists =
      from card in overdue,
        where: parent_as(:aircraft).id == card.helsinki_aircraft_id,
        select: 1

    # endregion: parent-as-1

    # region: exists-1
    # focus: exists(subquery
    Repo.all(
      from aircraft in HelsinkiAircraft,
        as: :aircraft,
        where: exists(subquery(overdue_exists)),
        order_by: [asc: aircraft.registration],
        # endregion: exists-1
        # region: preload-3
        # focus: ^overdue
        preload: [work_cards: ^overdue]
    )
  end

  # endregion: preload-3
end
