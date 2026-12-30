# Ecto queries and contexts · 11 · Auckland apron count
#
# Teaches:
# - Repo.aggregate/3 for a count on a filtered query
# - No structs loaded; only the aggregate returns

defmodule PhoenixMultivitamin.AucklandApronDesk do
  @moduledoc false
  import Ecto.Query

  alias PhoenixMultivitamin.AucklandApronStand
  alias PhoenixMultivitamin.Repo

  # region: repo-aggregate-2
  # focus: Repo.aggregate
  def occupied_stand_count do
    AucklandApronStand
    |> where([stand], stand.occupied == true)
    |> Repo.aggregate(:count)
  end

  # endregion: repo-aggregate-2

  # region: repo-aggregate-3
  # focus: :count, :id
  def free_stand_count do
    AucklandApronStand
    |> where([stand], stand.occupied == false)
    |> Repo.aggregate(:count, :id)
  end

  # endregion: repo-aggregate-3
end
