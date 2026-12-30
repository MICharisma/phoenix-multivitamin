# LiveView navigation · 03 · Yakutsk frost patches
#
# Teaches:
# - <.link patch={~p}> changes stands without a fresh mount
# - The process stays; handle_params/3 reads the frost stand

defmodule PhoenixMultivitaminWeb.YakutskFrostPatchesLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Yakutsk frost patches", "Sardaana", "Sukhoi Superjet 100")
     |> assign(:mounts, 1)}
  end

  @impl true
  # region: handle-params-3
  # focus: Map.get
  def handle_params(params, _uri, socket) do
    stand = Map.get(params, "stand", "north")
    {:noreply, assign(socket, :stand, stand)}
  end

  # endregion: handle-params-3

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · LiveView navigation · 03 · Yakutsk frost patches
      </p>

      <h1>Yakutsk frost patches</h1>
      <p class="lede">
        Clerk {@clerk} patches the {@craft} between frost stands with a <code>patch</code>
        link. The process stays.
      </p>

      <%!-- region: assign-3 --%>
      <%!-- focus: @mounts --%>
      <.scenario_identity clerk={@clerk} craft={@craft} />
      <p id="stand-name">{@stand}</p>
      <p id="mount-count">{@mounts}</p>
      <%!-- endregion: assign-3 --%>

      <%!-- region: link-1 --%>
      <%!-- focus: patch= --%>
      <.link
        id="patch-south"
        patch={~p"/features/07-liveview-navigation/03-yakutsk-frost-patches?#{[stand: "south"]}"}
      >
        South stand
      </.link>
      <%!-- endregion: link-1 --%>
    </Layouts.app>
    """
  end
end
