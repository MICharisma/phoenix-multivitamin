# Auth and scopes · 09 · Valdivia Los Ríos scope
#
# Teaches:
# - Scope built from a redeemed magic-link token
# - Never assign :current_user — the token becomes a Scope

defmodule PhoenixMultivitaminWeb.LosRiosScope do
  @moduledoc false

  # region: for-clerk-1
  # focus: %__MODULE__
  @enforce_keys [:clerk, :station]
  defstruct [:clerk, :station]

  @type t :: %__MODULE__{clerk: String.t(), station: String.t()}

  def for_clerk(clerk) when is_binary(clerk) do
    %__MODULE__{clerk: clerk, station: "ZAL"}
  end

  # endregion: for-clerk-1
end
