# LiveView navigation · 11 · Labuan Bajo Komodo cell
#
# Teaches:
# - A LiveComponent sends the stand to the parent
# - The parent push_patches

defmodule PhoenixMultivitaminWeb.LabuanBajoKomodoCellLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Labuan Bajo Komodo cell", "Wayan", "Cessna 208")
     |> assign(:mounts, 1)}
  end

  @impl true
  # region: handle-params-3
  # focus: :stand
  def handle_params(params, _uri, socket) do
    stand = Map.get(params, "stand", "komodo")
    {:noreply, assign(socket, :stand, stand)}
  end

  # endregion: handle-params-3

  @impl true
  # region: handle-info-2
  # focus: push_patch
  def handle_info({:open_stand, stand}, socket) do
    {:noreply,
     push_patch(socket,
       to: ~p"/features/07-liveview-navigation/11-labuan-bajo-komodo-cell?#{[stand: stand]}"
     )}
  end

  # endregion: handle-info-2

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · LiveView navigation · 11 · Labuan Bajo Komodo cell
      </p>

      <h1>Labuan Bajo Komodo cell</h1>
      <p class="lede">
        Clerk {@clerk} parks the {@craft} from a LiveComponent. The cell
        sends the stand. This parent patches.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <p id="stand-name">{@stand}</p>
      <p id="mount-count">{@mounts}</p>

      <.live_component
        module={PhoenixMultivitaminWeb.LabuanBajoKomodoCell}
        id="komodo-cell"
        clerk={@clerk}
        craft={@craft}
      />
    </Layouts.app>
    """
  end
end
