# LiveView navigation · 06 · Timbuktu dust params
#
# Teaches:
# - The first handle_params/3 runs after mount
# - A later patch runs handle_params/3 again with a different via

defmodule PhoenixMultivitaminWeb.TimbuktuDustParamsLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {
      :ok,
      # region: assign-3
      # focus: :params_runs
      socket
      |> assign_scenario("Timbuktu dust params", "Aissata", "CASA C-212")
      |> assign(:params_runs, 0)
      |> assign(:params_via, :mount)
    }

    # endregion: assign-3
  end

  @impl true
  # region: handle-params-3
  # focus: :mount
  def handle_params(params, _uri, socket) do
    via = if socket.assigns.params_runs == 0, do: :mount, else: :patch
    lane = Map.get(params, "lane", "harmattan")
    # endregion: handle-params-3

    # region: update-3
    # focus: update(:params_runs
    {:noreply,
     socket
     |> assign(:params_via, via)
     |> update(:params_runs, &(&1 + 1))
     |> assign(:lane, lane)}
  end

  # endregion: update-3

  @impl true
  # region: push-patch-2
  # focus: push_patch
  def handle_event("patch_sahel", _params, socket) do
    {:noreply,
     push_patch(socket,
       to: ~p"/features/07-liveview-navigation/06-timbuktu-dust-params?#{[lane: "sahel"]}"
     )}
  end

  # endregion: push-patch-2

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · LiveView navigation · 06 · Timbuktu dust params
      </p>

      <h1>Timbuktu dust params</h1>
      <p class="lede">
        Clerk {@clerk} posts the {@craft} dust lane. The first params run is
        after mount. A later patch is a second run.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <p id="lane-name">{@lane}</p>
      <p id="params-via">{@params_via}</p>
      <p id="params-runs">{@params_runs}</p>

      <button id="patch-sahel" type="button" phx-click="patch_sahel">Patch sahel</button>
    </Layouts.app>
    """
  end
end
