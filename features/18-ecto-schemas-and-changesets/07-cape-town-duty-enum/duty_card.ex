# Ecto schemas and changesets · 07 · Cape Town duty card
#
# Teaches:
# - Ecto.Enum maps atoms in Elixir to string values in the form

defmodule PhoenixMultivitamin.CapeTownDutyCard do
  @moduledoc false
  use Ecto.Schema
  import Ecto.Changeset

  # region: ecto-enum
  # focus: Ecto.Enum
  embedded_schema do
    field :clerk, :string
    field :craft, :string

    field :status, Ecto.Enum,
      values: [briefing: "briefing", airborne: "airborne", released: "released"]
  end

  # endregion: ecto-enum

  # region: cast-3
  # focus: :status
  def changeset(card, attrs) do
    card
    |> cast(attrs, [:clerk, :craft, :status])
    |> validate_required([:clerk, :craft, :status])
    |> validate_release()
  end

  # endregion: cast-3

  # region: get-field-2
  # focus: :released
  defp validate_release(changeset) do
    case get_field(changeset, :status) do
      :released ->
        validate_length(changeset, :clerk, min: 2)

      _other ->
        changeset
    end
  end

  # endregion: get-field-2
end
