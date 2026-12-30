# LiveView navigation · 09 · Gelephu QNH query
#
# Teaches:
# - Carry QNH explicitly when building the evening query
# - handle_params/3 still sees the kept QNH

defmodule PhoenixMultivitaminWeb.GelephuQnhQueryLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok, assign_scenario(socket, "Gelephu QNH query", "Pema", "Dornier 228")}
  end

  @impl true
  # region: map-get
  # focus: Map.get
  def handle_params(params, _uri, socket) do
    qnh = Map.get(params, "qnh", "1013")
    watch = Map.get(params, "watch", "morning")

    {:noreply, assign(socket, qnh: qnh, watch: watch)}
  end

  # endregion: map-get

  # region: push-patch-2
  # focus: qnh: qnh
  @impl true
  def handle_event("patch_evening", _params, %{assigns: %{qnh: qnh}} = socket) do
    query = [qnh: qnh, watch: "evening"]
    {:noreply, push_patch(socket, to: board_path(query))}
  end

  # endregion: push-patch-2

  # region: board-path-1
  # focus: ?#{query}
  defp board_path(query), do: ~p"/features/07-liveview-navigation/09-gelephu-qnh-query?#{query}"
  # endregion: board-path-1

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · LiveView navigation · 09 · Gelephu QNH query
      </p>

      <h1>Gelephu QNH query</h1>
      <p class="lede">
        Clerk {@clerk} keeps QNH on the {@craft} while patching the watch.
        The query string still carries the pressure.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <%!-- region: assign-3 --%>
      <%!-- focus: @qnh --%>
      <p id="qnh-value">{@qnh}</p>
      <p id="watch-name">{@watch}</p>
      <%!-- endregion: assign-3 --%>

      <%!-- region: link-1 --%>
      <%!-- focus: qnh: "1021" --%>
      <.link id="morning-reading" patch={board_path(qnh: "1021", watch: "morning")}>
        Post morning QNH 1021
      </.link>
      <button id="patch-evening" type="button" phx-click="patch_evening">Patch evening</button>
      <%!-- endregion: link-1 --%>
    </Layouts.app>
    """
  end
end
