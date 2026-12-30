# Streams · 10 · Tiksi component stream
#
# Teaches:
# - A stream of nested LiveComponents

defmodule PhoenixMultivitaminWeb.TiksiComponentStreamLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  alias PhoenixMultivitaminWeb.TiksiHoistCell

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Tiksi component stream", "Aytal", "Kamov Ka-32")
     # region: stream-3
     # focus: :hoists
     |> stream(:hoists, [%{id: "lena", site: "Lena mouth"}])}

    # endregion: stream-3
  end

  @impl true
  # region: stream-insert-3
  # focus: stream_insert
  def handle_event("add_laptev", _params, socket) do
    {:noreply, stream_insert(socket, :hoists, %{id: "laptev", site: "Laptev pack"})}
  end

  # endregion: stream-insert-3

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · Streams · 10 · Tiksi component stream
      </p>

      <h1>Tiksi component stream</h1>
      <p class="lede">
        Clerk {@clerk} streams {@craft} hoist cells at Tiksi.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />

      <button id="add-laptev" type="button" phx-click="add_laptev">
        Add Laptev
      </button>

      <%!-- region: live-component-1 --%>
      <%!-- focus: module= --%>
      <div id="hoists" phx-update="stream">
        <.live_component
          :for={{id, hoist} <- @streams.hoists}
          module={TiksiHoistCell}
          id={id}
          hoist={hoist}
        />
      </div>
      <%!-- endregion: live-component-1 --%>
    </Layouts.app>
    """
  end
end
