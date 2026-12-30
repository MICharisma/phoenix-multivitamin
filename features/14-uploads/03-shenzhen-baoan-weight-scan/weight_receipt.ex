defmodule PhoenixMultivitamin.ShenzhenWeightReceipt do
  @moduledoc false
  # region: defstruct
  # focus: defstruct
  @enforce_keys [:id, :filename, :kilograms]
  defstruct [:id, :filename, :kilograms]
  # endregion: defstruct
end
