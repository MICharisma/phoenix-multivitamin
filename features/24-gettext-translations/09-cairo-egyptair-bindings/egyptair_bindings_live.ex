# Gettext translations · 09 · Cairo EgyptAir bindings
#
# Teaches:
# - gettext/2 interpolates %{flight} and %{stand} bindings, never concatenates
# - A capture builds the binding map from the call sheet
# - Missing binding keys leave %{flight} in the msgstr and log an error; they do not raise

defmodule PhoenixMultivitaminWeb.CairoEgyptairBindingsLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view
  use Gettext, backend: PhoenixMultivitaminWeb.CairoGettext

  # region: calls
  # focus: @calls
  @calls [
    %{flight: "MS780", stand: "C4"},
    %{flight: "MS802", stand: "B9"}
  ]

  # endregion: calls

  @impl true
  def mount(_params, _session, socket) do
    # region: enum-map-2
    # focus: Enum.map
    Gettext.put_locale(PhoenixMultivitaminWeb.CairoGettext, "ar")

    lines =
      @calls
      |> Enum.map(&paint_call/1)

    # endregion: enum-map-2

    {:ok,
     socket
     |> assign_scenario("Cairo EgyptAir bindings", "Nour", "A330-300")
     |> assign(:page_title, "Cairo EgyptAir bindings")
     |> assign(:station, "Cairo International")
     |> assign(:airline, "EgyptAir")
     |> assign(:calls, @calls)
     |> assign(:call_lines, lines)
     |> assign(:active_line, nil)
     |> assign(:binding_error, nil)}
  end

  @impl true
  # region: enum-find-2
  # focus: Enum.find
  def handle_event("activate", %{"flight" => flight}, socket) do
    case Enum.find(@calls, &(&1.flight == flight)) do
      nil -> {:noreply, put_flash(socket, :error, "Choose a flight on the call sheet.")}
      call -> {:noreply, assign(socket, active_line: paint_call(call), binding_error: nil)}
    end
  end

  # endregion: enum-find-2

  # region: gettext-2
  # focus: %{}
  def handle_event("broken_bindings", _params, socket) do
    # Gettext logs missing bindings and returns the msgstr with %{flight}
    # still in place. It does not raise KeyError.
    {:noreply, assign(socket, :binding_error, gettext("Flight %{flight} to stand %{stand}", %{}))}
  end

  # endregion: gettext-2

  # region: map-new-2
  # focus: Map.new
  defp paint_call(call) do
    bindings = Map.new([:flight, :stand], &{&1, Map.fetch!(call, &1)})
    gettext("Flight %{flight} to stand %{stand}", bindings)
  end

  # endregion: map-new-2

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · Gettext translations · 09 · Cairo EgyptAir bindings
      </p>

      <h1>Cairo EgyptAir bindings</h1>
      <p class="lede">
        Clerk {@clerk} posts EgyptAir stand assignments at {@station}. The
        Arabic line interpolates named flight and stand bindings — never
        string concatenation.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />

      <ul id="call-board" lang="ar" dir="rtl">
        <li :for={line <- @call_lines}>
          {line}
        </li>
      </ul>

      <button
        :for={call <- @calls}
        id={"activate-#{call.flight}"}
        type="button"
        phx-click="activate"
        phx-value-flight={call.flight}
      >
        {call.flight}
      </button>

      <button id="broken-bindings" type="button" phx-click="broken_bindings">
        Omit bindings
      </button>

      <p :if={@active_line} id="active-line" lang="ar" dir="rtl">{@active_line}</p>
      <p :if={@binding_error} id="binding-error" lang="ar" dir="rtl">{@binding_error}</p>
    </Layouts.app>
    """
  end
end
