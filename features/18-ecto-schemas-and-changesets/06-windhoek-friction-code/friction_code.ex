# Ecto schemas and changesets · 06 · Windhoek friction code
#
# Teaches:
# - A custom Ecto.Type that casts MU codes and dumps a string column

defmodule PhoenixMultivitamin.WindhoekFrictionCode do
  @moduledoc false
  use Ecto.Type

  # region: ecto-type
  # focus: @codes
  @codes ~w(GOOD MEDIUM POOR)

  def type, do: :string
  # endregion: ecto-type

  # region: cast-1
  # focus: String.upcase
  def cast(code) when is_binary(code) do
    normalized = String.upcase(String.trim(code))

    if normalized in @codes do
      {:ok, normalized}
    else
      :error
    end
  end

  def cast(_), do: :error
  # endregion: cast-1

  # region: dump-1
  # focus: in @codes
  def load(code) when code in @codes, do: {:ok, code}
  def load(_), do: :error

  def dump(code) when code in @codes, do: {:ok, code}
  def dump(_), do: :error
  # endregion: dump-1
end
