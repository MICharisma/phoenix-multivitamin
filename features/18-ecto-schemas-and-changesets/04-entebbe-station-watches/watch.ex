# Ecto schemas and changesets · 04 · Entebbe watch
#
# Teaches:
# - belongs_to/3 tying a watch to its station

defmodule PhoenixMultivitamin.EntebbeWatch do
  @moduledoc false
  use Ecto.Schema
  import Ecto.Changeset

  alias PhoenixMultivitamin.EntebbeStation

  # region: belongs-to-3
  # focus: belongs_to
  schema "entebbe_watches" do
    field :controller, :string
    field :window, :string
    belongs_to :entebbe_station, EntebbeStation

    timestamps(type: :utc_datetime)
  end

  # endregion: belongs-to-3

  # region: foreign-key-constraint-3
  # focus: foreign_key_constraint
  def changeset(watch, attrs) do
    watch
    |> cast(attrs, [:controller, :window, :entebbe_station_id])
    |> validate_required([:controller, :window, :entebbe_station_id])
    |> foreign_key_constraint(:entebbe_station_id)
  end

  # endregion: foreign-key-constraint-3
end
