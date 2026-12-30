# Ecto queries and contexts · 08 · Quito altitude tags
#
# Teaches:
# - SQLite-safe fragment("lower(?)", ...) for case-insensitive match
# - fragment string concat for a display label

defmodule PhoenixMultivitamin.QuitoTagDesk do
  @moduledoc false
  import Ecto.Query

  alias PhoenixMultivitamin.QuitoCargoTag
  alias PhoenixMultivitamin.Repo

  # region: string-downcase-1
  # focus: String.downcase
  def list_tags_matching(needle) when is_binary(needle) do
    lowered = String.downcase(needle)
    # endregion: string-downcase-1

    # region: fragment-1
    # focus: lower(?)
    Repo.all(
      from tag in QuitoCargoTag,
        where: fragment("lower(?)", tag.label) == ^lowered,
        order_by: [asc: tag.id],
        # endregion: fragment-1
        # region: fragment-1-4
        # focus: CAST(? AS TEXT)
        select: %{
          id: tag.id,
          display: fragment("? || ' @ ' || CAST(? AS TEXT) || ' ft'", tag.label, tag.altitude_ft),
          altitude_ft: tag.altitude_ft
        }
    )
  end

  # endregion: fragment-1-4
end
