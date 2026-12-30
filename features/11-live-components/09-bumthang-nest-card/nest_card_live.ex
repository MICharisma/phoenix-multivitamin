# LiveComponents · 09 · Bumthang nest card
#
# Teaches:
# - A component nested inside another component

defmodule PhoenixMultivitaminWeb.BumthangNestCardLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  alias PhoenixMultivitaminWeb.BumthangOuterCell

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Bumthang nest card", "Dechen", "Xian MA60")}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · LiveComponents · 09 · Bumthang nest card
      </p>

      <h1>Bumthang nest card</h1>
      <p class="lede">
        Clerk {@clerk} nests a valley cell inside the {@craft} outer card.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />

      <%!-- region: live-component-1 --%>
      <%!-- focus: "Chhume" --%>
      <.live_component
        module={BumthangOuterCell}
        id="outer-cell"
        clerk={@clerk}
        valley="Chhume"
      />
      <%!-- endregion: live-component-1 --%>
    </Layouts.app>
    """
  end
end
