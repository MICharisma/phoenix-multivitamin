# Streams · 12 · Funafuti once stream
#
# Teaches:
# - Don't consume the stream twice in one render

defmodule PhoenixMultivitaminWeb.FunafutiOnceStreamLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    # region: length-1
    # focus: length(hops)
    hops = [%{id: "nanumea", name: "Nanumea"}]

    {:ok,
     socket
     |> assign_scenario("Funafuti once stream", "Talia", "DHC-2 Beaver")
     |> assign(:hop_count, length(hops))
     |> stream(:hops, hops)}

    # endregion: length-1
  end

  @impl true
  # region: update-3
  # focus: hop_count: 1
  def handle_event("add_nukufetau", _params, %{assigns: %{hop_count: 1}} = socket) do
    {:noreply,
     socket
     |> update(:hop_count, &(&1 + 1))
     |> stream_insert(:hops, %{id: "nukufetau", name: "Nukufetau"})}
  end

  def handle_event("add_nukufetau", _params, socket), do: {:noreply, socket}
  # endregion: update-3

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · Streams · 12 · Funafuti once stream
      </p>

      <h1>Funafuti once stream</h1>
      <p class="lede">
        Clerk {@clerk} lists {@craft} hops at Funafuti once. The count is an
        assign, not a second walk of the stream.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <%!-- region: disabled --%>
      <%!-- focus: disabled --%>
      <p id="hop-count">{@hop_count}</p>

      <button id="add-nukufetau" type="button" phx-click="add_nukufetau" disabled={@hop_count == 2}>
        Add Nukufetau
      </button>
      <%!-- endregion: disabled --%>

      <%!-- region: for --%>
      <%!-- focus: @streams.hops --%>
      <div id="hops" phx-update="stream">
        <p :for={{id, hop} <- @streams.hops} id={id}>{hop.name}</p>
      </div>
      <%!-- endregion: for --%>
    </Layouts.app>
    """
  end
end
