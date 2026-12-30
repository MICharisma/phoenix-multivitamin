# LiveComponents · 04 · Khorog parent ping
#
# Teaches:
# - send/2 from child to parent

defmodule PhoenixMultivitaminWeb.KhorogParentPingLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  alias PhoenixMultivitaminWeb.KhorogPingCell

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Khorog parent ping", "Faridun", "PZL M-28")
     |> assign(:ridge, "quiet")}
  end

  @impl true
  # region: handle-info-2
  # focus: :khorog_ping
  def handle_info({:khorog_ping, ridge}, socket) do
    {:noreply, assign(socket, :ridge, ridge)}
  end

  # endregion: handle-info-2

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · LiveComponents · 04 · Khorog parent ping
      </p>

      <h1>Khorog parent ping</h1>
      <p class="lede">
        Clerk {@clerk} pings the parent from the {@craft} cell. The ridge
        lands on the LiveView.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <%!-- region: assign-3 --%>
      <%!-- focus: @ridge --%>
      <p id="ridge-name">{@ridge}</p>
      <%!-- endregion: assign-3 --%>

      <%!-- region: live-component-1 --%>
      <%!-- focus: KhorogPingCell --%>
      <.live_component module={KhorogPingCell} id="ping-cell" />
      <%!-- endregion: live-component-1 --%>
    </Layouts.app>
    """
  end
end
