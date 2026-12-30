# Ecto schemas and changesets · 02 · Nairobi load card
#
# Teaches:
# - embeds_many/3 with cast_embed/3 for a list of bag tags

defmodule PhoenixMultivitamin.NairobiLoadCard do
  @moduledoc false
  use Ecto.Schema
  import Ecto.Changeset

  alias PhoenixMultivitamin.NairobiBagTag

  # region: embeds-many-3
  # focus: embeds_many
  embedded_schema do
    field :clerk, :string
    field :craft, :string
    embeds_many :bag_tags, NairobiBagTag, on_replace: :delete
  end

  # endregion: embeds-many-3

  # region: cast-embed-3
  # focus: sort_param
  def changeset(card, attrs) do
    card
    |> cast(attrs, [:clerk, :craft])
    |> validate_required([:clerk, :craft])
    |> cast_embed(:bag_tags,
      sort_param: :tags_sort,
      drop_param: :tags_drop,
      required: true,
      required_message: "need at least one tag"
    )
  end

  # endregion: cast-embed-3
end
