# Auth and scopes · 12 · Arica Morro scope
#
# Teaches:
# - can?/2 with defguard and multi-head permission checks
# - Marshaller can clear runway; clerk cannot
# - Wrong-station scopes are forbidden for the Arica board

defmodule PhoenixMultivitaminWeb.MorroAuth do
  @moduledoc false

  alias PhoenixMultivitaminWeb.MorroScope

  # region: defguard
  # focus: defguard
  defguard is_marshaller(scope)
           when is_struct(scope, MorroScope) and scope.role == :marshaller

  defguard is_arica(scope)
           when is_struct(scope, MorroScope) and scope.station == "ARI"

  # endregion: defguard

  # region: can-2
  # focus: is_marshaller
  def can?(scope, :clear_runway) when is_arica(scope) and is_marshaller(scope), do: true
  def can?(scope, :open_arica_board) when is_arica(scope), do: true
  def can?(_scope, _action), do: false
  # endregion: can-2

  def open_arica_board(%MorroScope{} = scope) do
    if can?(scope, :open_arica_board) do
      {:ok, scope}
    else
      {:error, :forbidden}
    end
  end

  def open_arica_board(nil), do: {:error, :forbidden}

  def clear_runway(%MorroScope{} = scope) do
    if can?(scope, :clear_runway) do
      {:ok, :runway_cleared}
    else
      {:error, :forbidden}
    end
  end

  def clear_runway(nil), do: {:error, :forbidden}
end
