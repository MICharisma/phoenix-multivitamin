# JS commands · 13 · Barentsburg capstone board
#
# Teaches:
# - Toggle, push, and a transition on one board

defmodule PhoenixMultivitaminWeb.BarentsburgCapstoneBoardLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Barentsburg capstone board", "Lars", "Eurocopter AS332 Super Puma")
     |> assign(:open?, false)}
  end

  @impl true
  # region: update-3
  # focus: :open?
  def handle_event("log_grumant", _params, socket) do
    {:noreply, update(socket, :open?, &(!&1))}
  end

  # endregion: update-3

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · JS commands · 13 · Barentsburg capstone board
      </p>

      <h1>Barentsburg capstone board</h1>
      <p class="lede">
        Clerk {@clerk} toggles the Grumant drawer, fades the lamp, and pushes
        a log on the {@craft} board.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <p id="logged-grumant" role="status">{if @open?, do: "Grumant open", else: "Grumant closed"}</p>

      <%!-- region: phx-click --%>
      <%!-- focus: aria-expanded --%>
      <button
        id="open-grumant"
        type="button"
        aria-controls="grumant-drawer"
        aria-expanded={to_string(@open?)}
        phx-click={toggle_grumant()}
      >
        {if @open?, do: "Close Grumant", else: "Open Grumant"}
      </button>
      <%!-- endregion: phx-click --%>

      <div id="grumant-drawer" class="hidden">Grumant drawer.</div>
      <p id="coal-lamp">Coal lamp.</p>
    </Layouts.app>
    """
  end

  # region: js-toggle-1
  # focus: JS.toggle
  defp toggle_grumant do
    JS.toggle(to: "#grumant-drawer")
    # endregion: js-toggle-1
    # region: js-transition-3
    # focus: JS.transition
    |> JS.transition({"transition-opacity duration-500", "opacity-100", "opacity-30"},
      to: "#coal-lamp",
      time: 500,
      blocking: false
    )
    # endregion: js-transition-3
    # region: js-push-2
    # focus: JS.push
    |> JS.push("log_grumant")
  end

  # endregion: js-push-2
end
