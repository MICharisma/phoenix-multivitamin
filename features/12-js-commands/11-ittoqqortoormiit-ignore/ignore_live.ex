# JS commands · 11 · Ittoqqortoormiit ignore
#
# Teaches:
# - JS.ignore_attributes/2 during a patch

defmodule PhoenixMultivitaminWeb.IttoqqortoormiitIgnoreLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Ittoqqortoormiit ignore", "Aputsiaq", "Bell 412")
     |> assign(:ticks, 0)}
  end

  @impl true
  # region: update-3
  # focus: update(
  def handle_event("tick_scoresbysund", _params, socket) do
    {:noreply, update(socket, :ticks, &(&1 + 1))}
  end

  # endregion: update-3

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · JS commands · 11 · Ittoqqortoormiit ignore
      </p>

      <h1>Ittoqqortoormiit ignore</h1>
      <p class="lede">
        Close {@clerk}’s icing dialog for the {@craft}, then tick Scoresbysund.
        LiveView patches the report without reopening the dialog.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <p id="sund-ticks">{@ticks}</p>

      <%!-- region: phx-click --%>
      <%!-- focus: phx-click --%>
      <button id="tick-sund" type="button" phx-click="tick_scoresbysund">
        Tick Scoresbysund
      </button>
      <%!-- endregion: phx-click --%>

      <%!-- region: js-ignore-attributes-2 --%>
      <%!-- focus: JS.ignore_attributes --%>
      <dialog
        id="icing-dialog"
        class="relative p-4"
        open
        data-tick={@ticks}
        phx-mounted={JS.ignore_attributes(["open"], to: "#icing-dialog")}
      >
        <%!-- endregion: js-ignore-attributes-2 --%>
        <%!-- region: form --%>
        <%!-- focus: method="dialog" --%>
        <p>Ice reported on tick {@ticks}.</p>
        <form method="dialog">
          <button type="submit" id="close-icing">Close icing report</button>
        </form>
      </dialog>
      <%!-- endregion: form --%>
    </Layouts.app>
    """
  end
end
