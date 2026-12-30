# LiveComponents · 02 · Tobruk update desk
#
# Teaches:
# - update/2 instead of mount for later assigns

defmodule PhoenixMultivitaminWeb.TobrukUpdateDeskLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  alias PhoenixMultivitaminWeb.TobrukUpdateCell

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Tobruk update desk", "Iman", "Antonov An-8")
     |> assign(:stand, "east")}
  end

  @impl true
  # region: handle-event-3
  # focus: "west"
  def handle_event("swing_west", _params, socket) do
    {:noreply, assign(socket, :stand, "west")}
  end

  # endregion: handle-event-3

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · LiveComponents · 02 · Tobruk update desk
      </p>

      <h1>Tobruk update desk</h1>
      <p class="lede">
        Clerk {@clerk} swings the {@craft} stand. The cell sees the new stand
        through update/2.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />

      <button id="swing-west" type="button" phx-click="swing_west">
        Swing west
      </button>

      <%!-- region: live-component-1 --%>
      <%!-- focus: stand= --%>
      <.live_component module={TobrukUpdateCell} id="update-cell" stand={@stand} />
      <%!-- endregion: live-component-1 --%>
    </Layouts.app>
    """
  end
end
