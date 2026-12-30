defmodule PhoenixMultivitaminWeb.IlulissatIceWatch do
  @moduledoc false
  # region: phoenix-param
  # focus: Phoenix.Param
  @derive {Phoenix.Param, key: :slug}
  defstruct [:slug, :observer, :window, :cell]
  # endregion: phoenix-param
end
