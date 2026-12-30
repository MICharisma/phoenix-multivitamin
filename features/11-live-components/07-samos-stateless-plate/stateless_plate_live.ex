# LiveComponents · 07 · Samos stateless plate
#
# Teaches:
# - A stateless component still requires an id in LiveView 1.2

defmodule PhoenixMultivitaminWeb.SamosStatelessPlateLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  alias PhoenixMultivitaminWeb.SamosStatelessPlate

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Samos stateless plate", "Eleni", "Socata TBM 900")}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · LiveComponents · 07 · Samos stateless plate
      </p>

      <h1>Samos stateless plate</h1>
      <p class="lede">
        Clerk {@clerk} stamps a {@craft} plate that only renders. LiveView
        still requires an id.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />

      <%!-- region: live-component-1 --%>
      <%!-- focus: id="samos-plate" --%>
      <.live_component
        module={SamosStatelessPlate}
        id="samos-plate"
        clerk={@clerk}
        craft={@craft}
        qnh="1016"
      />
      <%!-- endregion: live-component-1 --%>
    </Layouts.app>
    """
  end
end
