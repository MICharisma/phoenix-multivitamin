# Ecto queries and contexts · 02 · Dubai cargo holds
#
# Teaches:
# - Pipe syntax: schema |> where |> order_by |> Repo.all
# - Same job as keyword from, different code shape

defmodule PhoenixMultivitamin.DubaiCargoHolds do
  @moduledoc false
  import Ecto.Query

  alias PhoenixMultivitamin.DubaiCargoHold
  alias PhoenixMultivitamin.Repo

  # region: where-3
  # focus: where(
  def list_sealed_holds do
    DubaiCargoHold
    |> where([hold], hold.sealed == true)
    # endregion: where-3
    # region: order-by-3
    # focus: order_by
    |> order_by([hold], asc: hold.hold_code)
    |> select([hold], hold)
    |> Repo.all()

    # endregion: order-by-3
  end
end
