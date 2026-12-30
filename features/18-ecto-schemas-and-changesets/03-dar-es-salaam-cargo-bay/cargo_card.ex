# Ecto schemas and changesets · 03 · Dar es Salaam cargo card
#
# Teaches:
# - embeds_one/3 with cast_embed required: true

defmodule PhoenixMultivitamin.DarCargoCard do
  @moduledoc false
  use Ecto.Schema
  import Ecto.Changeset

  alias PhoenixMultivitamin.DarCargoBay

  # region: embeds-one-3
  # focus: embeds_one
  embedded_schema do
    field :clerk, :string
    field :craft, :string
    embeds_one :bay, DarCargoBay, on_replace: :update
  end

  # endregion: embeds-one-3

  # region: cast-embed-3
  # focus: cast_embed
  def changeset(card, attrs) do
    card
    |> cast(attrs, [:clerk, :craft])
    |> validate_required([:clerk, :craft])
    |> cast_embed(:bay, required: true)
  end

  # endregion: cast-embed-3
end
