# Testing · 07 · Launceston tower channel
#
# Teaches:
# - join/3 authorizes the Tamar topic
# - handle_in/3 replies and broadcasts runway calls

defmodule PhoenixMultivitaminWeb.LauncestonTowerChannel do
  @moduledoc false
  use PhoenixMultivitaminWeb, :channel

  @impl true
  # region: join-3
  # focus: def join
  def join("tower:" <> runway, _payload, socket) when runway in ~w(14 32) do
    {:ok, %{runway: runway, desk: socket.assigns.desk}, assign(socket, :runway, runway)}
  end

  def join(_topic, _payload, _socket), do: {:error, %{reason: "unknown_runway"}}
  # endregion: join-3

  # region: with
  # focus: String.trim
  @impl true
  def handle_in("call_inbound", payload, socket) do
    with %{"craft" => craft} when is_binary(craft) <- payload,
         name when name != "" <- String.trim(craft) do
      call = %{craft: name, runway: socket.assigns.runway, desk: socket.assigns.desk}
      broadcast!(socket, "inbound_called", call)
      {:reply, {:ok, call}, socket}
    else
      _ -> {:reply, {:error, %{reason: "craft_required"}}, socket}
    end
  end

  # endregion: with
end
