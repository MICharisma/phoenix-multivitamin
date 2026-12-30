# Async assigns · 07 · Upernavik triple fetch
#
# Teaches:
# - Several async assigns in flight together
# - One function returns every key

defmodule PhoenixMultivitaminWeb.UpernavikTripleFetchLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Upernavik triple fetch", "Ivalu", "Dash 8-200")
     # region: assign-async-3
     # focus: [:wind,
     |> assign_async([:wind, :temp, :qnh], fn ->
       {:ok, %{wind: "04018KT", temp: -22, qnh: 998}}
     end)}

    # endregion: assign-async-3
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · Async assigns · 07 · Upernavik triple fetch
      </p>

      <h1>Upernavik triple fetch</h1>
      <p class="lede">
        Clerk {@clerk} pulls wind, temperature, and QNH for the {@craft} in one async function.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <%!-- region: if --%>
      <%!-- focus: @wind.ok? --%>
      <p :if={not @wind.ok?} id="triple-loading">
        Triple fetch still out over Baffin Bay.
      </p>
      <%!-- endregion: if --%>
      <%!-- region: asyncresult --%>
      <%!-- focus: @temp.result --%>
      <p :if={@wind.ok?} id="wind-value">{@wind.result}</p>
      <p :if={@temp.ok?} id="temp-value">{@temp.result}</p>
      <p :if={@qnh.ok?} id="qnh-value">{@qnh.result}</p>
      <%!-- endregion: asyncresult --%>
    </Layouts.app>
    """
  end
end
