# Async assigns · 12 · Walvis Bay timeout
#
# Teaches:
# - A receive-after timeout returns {:error, :sounding_timeout}
# - The failed reason you actually get is {:error, :sounding_timeout}

defmodule PhoenixMultivitaminWeb.WalvisBayTimeoutLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Walvis Bay timeout", "Ndapewa", "CRJ700")
     # region: receive
     # focus: after
     |> assign_async(:sounding, fn ->
       receive do
         {:fog_report, reading} -> {:ok, %{sounding: reading}}
       after
         20 -> {:error, :sounding_timeout}
       end
     end)}

    # endregion: receive
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · Async assigns · 12 · Walvis Bay timeout
      </p>

      <h1>Walvis Bay timeout</h1>
      <p class="lede">
        Clerk {@clerk} waits twenty milliseconds for a {@craft} sounding.
        The failed reason is the atom the function returned.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <%!-- region: if --%>
      <%!-- focus: @sounding.failed --%>
      <p :if={@sounding.loading} id="sounding-loading">Sounding still over the desert fog.</p>
      <p :if={@sounding.ok?} id="sounding-value">{@sounding.result}</p>
      <p :if={@sounding.failed} id="sounding-failed">{inspect(@sounding.failed)}</p>
      <%!-- endregion: if --%>
    </Layouts.app>
    """
  end
end
