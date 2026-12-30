# Testing · 12 · Taupō volcanic beacon
#
# Teaches:
# - A GenServer pings subscribers with volcanic beacon ticks
# - Tests use assert_receive, never Process.sleep

defmodule PhoenixMultivitamin.TaupoBeacon do
  @moduledoc false
  use GenServer, restart: :temporary

  defstruct [:callsign, :subscribers]

  def start_link(callsign) when is_binary(callsign) do
    GenServer.start_link(__MODULE__, callsign)
  end

  def subscribe(server) when is_pid(server) do
    GenServer.call(server, {:subscribe, self()})
  end

  def ping(server, note) when is_pid(server) and is_binary(note) do
    GenServer.call(server, {:ping, note})
  end

  @impl true
  def init(callsign) do
    {:ok, %__MODULE__{callsign: callsign, subscribers: MapSet.new()}}
  end

  # region: process-monitor-1
  # focus: Process.monitor
  @impl true
  def handle_call({:subscribe, pid}, _from, state) do
    unless MapSet.member?(state.subscribers, pid), do: Process.monitor(pid)
    {:reply, :ok, %{state | subscribers: MapSet.put(state.subscribers, pid)}}
  end

  # endregion: process-monitor-1

  # region: send-2
  # focus: send(
  def handle_call({:ping, note}, _from, state) do
    message = {:taupo_beacon, state.callsign, note}

    for pid <- state.subscribers do
      send(pid, message)
    end

    {:reply, :ok, state}
  end

  # endregion: send-2

  # region: mapset-delete-2
  # focus: MapSet.delete
  @impl true
  def handle_info({:DOWN, _ref, :process, pid, _reason}, state) do
    remaining = MapSet.delete(state.subscribers, pid)

    if MapSet.size(remaining) == 0 do
      {:stop, :normal, state}
    else
      {:noreply, %{state | subscribers: remaining}}
    end
  end

  # endregion: mapset-delete-2
end
