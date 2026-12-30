# Ecto schemas and changesets · 11 · Mauritius fuel ticket
#
# Teaches:
# - prepare_changes/2 normalizes litres only when the changeset is valid

defmodule PhoenixMultivitamin.MauritiusFuelTicket do
  @moduledoc false
  use Ecto.Schema
  import Ecto.Changeset

  schema "mauritius_fuel_tickets" do
    field :clerk, :string
    field :craft, :string
    field :litres, :integer
    field :unit_hint, :string

    timestamps(type: :utc_datetime)
  end

  # region: prepare-changes-2
  # focus: prepare_changes
  def changeset(ticket, attrs) do
    ticket
    |> cast(attrs, [:clerk, :craft, :litres, :unit_hint])
    |> validate_required([:clerk, :craft, :litres])
    |> validate_number(:litres, greater_than: 0)
    |> validate_inclusion(:unit_hint, ~w(litre us_gallon))
    |> prepare_changes(&normalize_unit/1)
  end

  # endregion: prepare-changes-2

  # region: get-change-2
  # focus: get_change
  defp normalize_unit(changeset) do
    case {get_field(changeset, :unit_hint), get_change(changeset, :litres)} do
      {"us_gallon", gallons} when is_integer(gallons) ->
        put_change(changeset, :litres, round(gallons * 3.785411784))

      {_other, _litres} ->
        changeset
    end
  end

  # endregion: get-change-2
end
