# Streams · 08 · Mohe limit tape
#
# Teaches:
# - Positive and negative limits trim opposite ends of a stream
# - A zipped comprehension builds the tape rows
# - Delete and reinsert a row to move it between ends

defmodule PhoenixMultivitaminWeb.MoheLimitTapeLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  # region: enum-zip-2
  # focus: Enum.zip
  def mount(_params, _session, socket) do
    tapes =
      for {id, body} <- Enum.zip(~w(one two three), ["Ice fog", "Rime on the vane", "QNH 1011"]) do
        %{id: id, body: body}
      end

    # endregion: enum-zip-2

    # region: stream-4
    # focus: limit: 3
    {:ok,
     socket
     |> assign_scenario("Mohe limit tape", "Bai", "Comac ARJ21")
     |> stream(:tapes, tapes, limit: 3)}
  end

  # endregion: stream-4

  @aurora %{id: "aurora", body: "Aurora over the Amur"}

  @impl true
  # region: stream-insert-4
  # focus: limit: 3
  def handle_event("prepend_aurora", _params, socket) do
    {:noreply,
     socket
     |> stream_delete(:tapes, @aurora)
     |> stream_insert(:tapes, @aurora, at: 0, limit: 3)}
  end

  # endregion: stream-insert-4

  # region: stream-insert-4-4
  # focus: limit: -3
  def handle_event("append_aurora", _params, socket) do
    {:noreply,
     socket
     |> stream_delete(:tapes, @aurora)
     |> stream_insert(:tapes, @aurora, at: -1, limit: -3)}
  end

  # endregion: stream-insert-4-4

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · Streams · 08 · Mohe limit tape
      </p>

      <h1>Mohe limit tape</h1>
      <p class="lede">
        Clerk {@clerk} keeps three {@craft} tape lines at Mohe. Send the aurora to either
        end of the tape and watch which line falls off.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />

      <button id="prepend-aurora" type="button" phx-click="prepend_aurora">
        Prepend aurora
      </button>

      <button id="append-aurora" type="button" phx-click="append_aurora">
        Append aurora; keep the last three
      </button>

      <div id="tapes" phx-update="stream">
        <p :for={{id, tape} <- @streams.tapes} id={id}>{tape.body}</p>
      </div>
    </Layouts.app>
    """
  end
end
