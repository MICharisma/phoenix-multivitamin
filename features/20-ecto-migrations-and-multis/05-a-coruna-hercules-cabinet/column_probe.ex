# Ecto migrations and multis · 05 · A Coruña Hercules cabinet
#
# Teaches:
# - A defstruct reports pragma columns
# - SQLite rejects NOT NULL without DEFAULT on a populated table

defmodule PhoenixMultivitamin.ACorunaColumnProbe do
  @moduledoc false

  defstruct [:name, :notnull, :dflt_value]

  alias Ecto.Adapters.SQL
  alias PhoenixMultivitamin.Repo

  # region: sql-query-2
  # focus: PRAGMA
  def columns do
    %{rows: rows} = SQL.query!(Repo, "PRAGMA table_info(coruna_hercules_cabinets)")

    for [_cid, name, _type, notnull, dflt, _pk] <- rows do
      %__MODULE__{name: name, notnull: notnull == 1, dflt_value: dflt}
    end
  end

  # endregion: sql-query-2

  # region: repo-checkout-1
  # focus: CREATE TEMP TABLE
  def try_add_not_null_without_default do
    Repo.checkout(fn ->
      SQL.query!(Repo, "CREATE TEMP TABLE cabinet_probe (beacon TEXT)")
      # endregion: repo-checkout-1

      # region: after
      # focus: DROP TABLE
      try do
        SQL.query!(Repo, "INSERT INTO temp.cabinet_probe VALUES (?)", ["Tower of Hercules"])
        sql = "ALTER TABLE temp.cabinet_probe ADD COLUMN forbidden_mark TEXT NOT NULL"

        case SQL.query(Repo, sql) do
          {:ok, _} -> :added
          {:error, %{message: message}} -> {:refused, message}
        end
      after
        SQL.query!(Repo, "DROP TABLE temp.cabinet_probe")
      end
    end)
  end

  # endregion: after
end
