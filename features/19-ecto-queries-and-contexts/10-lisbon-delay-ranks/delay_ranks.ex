# Ecto queries and contexts · 10 · Lisbon delay ranks
#
# Teaches:
# - over(row_number(), partition_by: ..., order_by: ...)
# - Window ranks delays per airline without collapsing rows

defmodule PhoenixMultivitamin.LisbonDelayRanks do
  @moduledoc false
  import Ecto.Query

  alias PhoenixMultivitamin.LisbonDelay
  alias PhoenixMultivitamin.Repo

  # region: windows-3
  # focus: partition_by
  def ranked_delays do
    ranked =
      from delay in LisbonDelay,
        windows: [
          airline_rank: [
            partition_by: delay.airline,
            order_by: [desc: delay.minutes, asc: delay.id]
          ]
        ],
        # endregion: windows-3
        # region: over-2
        # focus: row_number
        select: %{
          id: delay.id,
          airline: delay.airline,
          craft: delay.craft,
          minutes: delay.minutes,
          rank: over(row_number(), :airline_rank)
        }

    # endregion: over-2

    # region: subquery-1
    # focus: subquery
    Repo.all(from row in subquery(ranked), order_by: [asc: row.airline, asc: row.rank])
  end

  # endregion: subquery-1
end
