# Streams · 05 · Nadi stream container
#
# Teaches:
# - phx-update="stream" on the container

defmodule PhoenixMultivitaminWeb.NadiStreamContainerLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Nadi stream container", "Litia", "Boeing 737-800")
     # region: stream-3
     # focus: :slots
     |> stream(:slots, [%{id: "nadi-west", label: "Nadi west"}])}

    # endregion: stream-3
  end

  @impl true
  # region: stream-insert-3
  # focus: stream_insert
  def handle_event("add_momi", _params, socket) do
    {:noreply, stream_insert(socket, :slots, %{id: "momi", label: "Momi"})}
  end

  # endregion: stream-insert-3

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · Streams · 05 · Nadi stream container
      </p>

      <h1>Nadi stream container</h1>
      <p class="lede">
        Clerk {@clerk} streams {@craft} slots at Nadi. The parent owns
        phx-update="stream".
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />

      <button id="add-momi" type="button" phx-click="add_momi">Add Momi</button>

      <%!-- region: phx-update --%>
      <%!-- focus: phx-update --%>
      <div id="slots" phx-update="stream">
        <p :for={{id, slot} <- @streams.slots} id={id}>{slot.label}</p>
      </div>
      <%!-- endregion: phx-update --%>
    </Layouts.app>
    """
  end
end
