# JS commands · 07 · Sinop focus pad
#
# Teaches:
# - JS.focus/1 and JS.focus_first/1

defmodule PhoenixMultivitaminWeb.SinopFocusPadLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Sinop focus pad", "Elif", "Cessna Citation CJ3")}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · JS commands · 07 · Sinop focus pad
      </p>

      <h1>Sinop focus pad</h1>
      <p class="lede">
        Clerk {@clerk} focuses the {@craft} slot box, then the first pad field.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />

      <%!-- region: js-focus-1 --%>
      <%!-- focus: JS.focus( --%>
      <button id="focus-slot" type="button" phx-click={JS.focus(to: "#slot-input")}>
        Focus slot
      </button>
      <%!-- endregion: js-focus-1 --%>
      <%!-- region: js-focus-first-1 --%>
      <%!-- focus: JS.focus_first --%>
      <button id="focus-first-pad" type="button" phx-click={JS.focus_first(to: "#pad-fields")}>
        Focus first pad
      </button>
      <%!-- endregion: js-focus-first-1 --%>

      <%!-- region: id --%>
      <%!-- focus: pad-fields --%>
      <div id="pad-fields">
        <label for="qnh-input">QNH</label>
        <input id="qnh-input" type="text" name="qnh" value="1013" />
        <label for="slot-input">Slot</label>
        <input id="slot-input" type="text" name="slot" value="east" />
      </div>
      <%!-- endregion: id --%>
    </Layouts.app>
    """
  end
end
