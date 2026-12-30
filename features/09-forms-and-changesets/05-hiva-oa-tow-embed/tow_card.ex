# Forms and changesets · 05 · Hiva Oa tow card
#
# Teaches:
# - cast_embed pulls the nested tow onto the parent

defmodule PhoenixMultivitamin.HivaOaTowCard do
  @moduledoc false
  use Ecto.Schema
  import Ecto.Changeset

  alias PhoenixMultivitamin.HivaOaTow

  # region: embeds-one-3
  # focus: embeds_one
  embedded_schema do
    field :clerk, :string
    field :craft, :string
    embeds_one :tow, HivaOaTow, on_replace: :update
  end

  # endregion: embeds-one-3

  # region: cast-embed-3
  # focus: cast_embed
  def changeset(card, attrs) do
    card
    |> cast(attrs, [:clerk, :craft])
    |> validate_required([:clerk, :craft])
    |> cast_embed(:tow, required: true)
  end

  # endregion: cast-embed-3
end
