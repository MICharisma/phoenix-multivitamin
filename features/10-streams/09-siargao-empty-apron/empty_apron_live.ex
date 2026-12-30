# Streams · 09 · Siargao empty apron
#
# Teaches:
# - Empty state when the stream has no rows

defmodule PhoenixMultivitaminWeb.SiargaoEmptyApronLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Siargao empty apron", "Ligaya", "Quest Kodiak 100")
     # region: stream-3
     # focus: :stands
     |> stream(:stands, [])}

    # endregion: stream-3
  end

  @impl true
  # region: stream-insert-3
  # focus: stream_insert
  def handle_event("park_cloud", _params, socket) do
    {:noreply, stream_insert(socket, :stands, %{id: "cloud9", name: "Cloud 9"})}
  end

  # endregion: stream-insert-3

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · Streams · 09 · Siargao empty apron
      </p>

      <h1>Siargao empty apron</h1>
      <p class="lede">
        Clerk {@clerk} opens an empty {@craft} apron at Siargao until Cloud 9 parks.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />

      <button id="park-cloud" type="button" phx-click="park_cloud">
        Park Cloud 9
      </button>

      <%!-- region: only-block --%>
      <%!-- focus: only:block --%>
      <div id="stands" phx-update="stream">
        <p class="hidden only:block" id="empty-apron">Apron is empty.</p>
        <%!-- endregion: only-block --%>
        <%!-- region: for --%>
        <%!-- focus: @streams.stands --%>
        <p :for={{id, stand} <- @streams.stands} id={id}>{stand.name}</p>
      </div>
      <%!-- endregion: for --%>
    </Layouts.app>
    """
  end
end
