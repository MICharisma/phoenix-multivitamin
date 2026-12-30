# Ecto migrations and multis · 06 · Asturias Picos migration
#
# Teaches:
# - execute/2 supplies reversible up and down SQL for a data backfill
# - execute/1 alone inside change/0 cannot be reversed

defmodule PhoenixMultivitamin.AsturiasPicosMigration do
  @moduledoc false
  use Ecto.Migration

  # region: add-3
  # focus: legacy_phase
  def change do
    create table(:asturias_picos_cards) do
      add :clerk, :string, null: false
      add :craft, :string, null: false
      add :legacy_phase, :string
      add :phase, :string, null: false, default: "unknown"

      timestamps(type: :utc_datetime)
    end

    # endregion: add-3

    # region: execute-2
    # focus: execute(
    execute(
      "UPDATE asturias_picos_cards SET phase = legacy_phase WHERE legacy_phase IS NOT NULL",
      "UPDATE asturias_picos_cards SET phase = 'unknown' WHERE legacy_phase IS NOT NULL"
    )

    # endregion: execute-2
  end
end
