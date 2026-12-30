defmodule PhoenixMultivitaminWeb.FigariBonifacioChannel do
  use Phoenix.Channel

  @impl true
  def join("figari:apron", _payload, socket), do: {:ok, socket}

  @impl true
  # region: handle-in-3
  # focus: checklist
  def handle_in("isolate_stand", %{"stand" => stand, "hazard" => hazard}, socket) do
    case checklist(hazard) do
      [] ->
        {:reply, {:error, %{reason: "no isolation procedure for #{hazard}"}}, socket}

      # endregion: handle-in-3

      # region: push-3
      # focus: "isolation_checklist"
      steps ->
        isolation_ref = "FSC-ISO-#{stand}-#{socket.assigns.unit}"
        push(socket, "isolation_checklist", %{stand: stand, steps: steps})
        # endregion: push-3

        # region: broadcast-from-3
        # focus: broadcast_from!
        broadcast_from!(socket, "stand_isolated", %{
          stand: stand,
          hazard: hazard,
          by: socket.assigns.unit
        })

        {:reply, {:ok, %{isolation_ref: isolation_ref}}, socket}
    end
  end

  # endregion: broadcast-from-3

  # region: broadcast-3
  # focus: broadcast!
  def handle_in("lift_isolation", %{"stand" => stand}, socket) do
    broadcast!(socket, "isolation_lifted", %{stand: stand, by: socket.assigns.unit})
    {:noreply, socket}
  end

  # endregion: broadcast-3

  defp checklist("fuel_spill") do
    [
      "Stop the bowser and the APU",
      "Call the fire tender to the stand",
      "Spread absorbent from the bin at stand 3"
    ]
  end

  defp checklist("hydraulic_leak"), do: ["Chock and pin the gear", "Drip tray under the leak"]
  defp checklist(_unknown_hazard), do: []
end
