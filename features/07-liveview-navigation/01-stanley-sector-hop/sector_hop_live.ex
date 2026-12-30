# LiveView navigation · 01 · Stanley sector hop
#
# Teaches:
# - push_patch/2 reuses the LiveView process
# - handle_params/3 runs again after the patch

defmodule PhoenixMultivitaminWeb.StanleySectorHopLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @sectors %{
    "east" => %{name: "East sector", clerk: "Kezia", wind: "28018KT"},
    "west" => %{name: "West sector", clerk: "Kezia", wind: "25022KT"}
  }

  @impl true
  # region: mount-3
  # focus: :hops
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Stanley sector hop")
     |> assign(:craft, "DHC-6 Twin Otter")
     |> assign(:mounts, 1)
     |> assign(:hops, 0)}
  end

  # endregion: mount-3

  @impl true
  # region: handle-params-3
  # focus: @sectors
  def handle_params(params, _uri, socket) do
    sector = Map.get(@sectors, params["sector"], @sectors["east"])
    {:noreply, assign(socket, :sector, sector)}
  end

  # endregion: handle-params-3

  @impl true
  # region: push-patch-2
  # focus: push_patch
  def handle_event("hop_west", _params, socket) do
    {:noreply,
     socket
     |> update(:hops, &(&1 + 1))
     |> push_patch(
       to: ~p"/features/07-liveview-navigation/01-stanley-sector-hop?#{[sector: "west"]}"
     )}
  end

  # endregion: push-patch-2

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · LiveView navigation · 01 · Stanley sector hop
      </p>

      <h1>Stanley sector hop</h1>
      <p class="lede">
        Clerk {@sector.clerk} hops the {@craft} between Stanley sectors. A patch
        reuses this process and runs handle_params/3 again.
      </p>

      <dl class="station-meta">
        <dt>Clerk</dt>
        <dd id="clerk-name">{@sector.clerk}</dd>
        <dt>Craft</dt>
        <dd id="craft-name">{@craft}</dd>
        <%!-- region: assign-3 --%>
        <%!-- focus: @sector.wind --%>
        <dt>Sector</dt>
        <dd id="sector-name">{@sector.name}</dd>
        <dt>Wind</dt>
        <dd id="sector-wind">{@sector.wind}</dd>
        <dt>Mounts</dt>
        <dd id="mount-count">{@mounts}</dd>
        <dt>Hops</dt>
        <dd id="hop-count">{@hops}</dd>
        <%!-- endregion: assign-3 --%>
      </dl>

      <button id="hop-west" type="button" phx-click="hop_west">Hop west</button>
    </Layouts.app>
    """
  end
end
