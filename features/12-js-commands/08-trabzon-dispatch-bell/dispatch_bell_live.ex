# JS commands · 08 · Trabzon dispatch bell
#
# Teaches:
# - JS.dispatch/2 and a colocated listener for the event detail

defmodule PhoenixMultivitaminWeb.TrabzonDispatchBellLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Trabzon dispatch bell", "Aylin", "Airbus A310")}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · JS commands · 08 · Trabzon dispatch bell
      </p>

      <h1>Trabzon dispatch bell</h1>
      <p class="lede">
        Clerk {@clerk} dispatches a chime event toward the {@craft} bell.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />

      <%!-- region: js-dispatch-2 --%>
      <%!-- focus: detail: --%>
      <button
        id="strike-chime"
        type="button"
        phx-click={JS.dispatch("fuel-chime", to: "#chime-bell", detail: %{stand: "east"})}
      >
        Strike chime
      </button>
      <%!-- endregion: js-dispatch-2 --%>

      <%!-- region: phx-hook --%>
      <%!-- focus: .FuelBell --%>
      <p id="chime-bell" role="status" phx-hook=".FuelBell" phx-update="ignore">
        Pontic chime ready.
      </p>
      <%!-- endregion: phx-hook --%>
      <%!-- region: colocatedhook --%>
      <%!-- focus: detail.stand --%>
      <script :type={Phoenix.LiveView.ColocatedHook} name=".FuelBell">
        export default {
          mounted() {
            let count = 0
            this.el.addEventListener("fuel-chime", ({detail}) => {
              this.el.textContent = `Chime ${++count} for the ${detail.stand} stand.`
            })
          }
        }
      </script>
      <%!-- endregion: colocatedhook --%>
    </Layouts.app>
    """
  end
end
