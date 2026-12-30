# Async assigns · 04 · Van icing retry
#
# Teaches:
# - The failed tuple paints the reason
# - A retry event starts assign_async again

defmodule PhoenixMultivitaminWeb.VanIcingRetryLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    # region: assign-3
    # focus: :probe_dark?
    {:ok,
     socket
     |> assign_scenario("Van icing retry", "Berfin", "Antonov An-74")
     |> assign(:probe_dark?, true)
     |> fetch_icing()}

    # endregion: assign-3
  end

  @impl true
  # region: handle-event-3
  # focus: fetch_icing
  def handle_event("retry_probe", _params, socket) do
    {:noreply,
     socket
     |> assign(:probe_dark?, false)
     |> fetch_icing()}
  end

  # endregion: handle-event-3

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · Async assigns · 04 · Van icing retry
      </p>

      <h1>Van icing retry</h1>
      <p class="lede">
        Clerk {@clerk} reads icing on the {@craft}. The first probe is dark.
        Retry lights it.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <%!-- region: if --%>
      <%!-- focus: @icing.failed --%>
      <p :if={@icing.failed} id="icing-failed">{failed_reason(@icing.failed)}</p>
      <p :if={@icing.ok?} id="icing-value">{@icing.result}</p>
      <%!-- endregion: if --%>

      <button id="retry-probe" type="button" phx-click="retry_probe">Retry probe</button>
    </Layouts.app>
    """
  end

  # region: assign-async-3
  # focus: if dark?
  defp fetch_icing(socket) do
    dark? = socket.assigns.probe_dark?

    assign_async(socket, :icing, fn ->
      if dark? do
        {:error, :icing_probe_dark}
      else
        {:ok, %{icing: "trace ice at 8000"}}
      end
    end)
  end

  # endregion: assign-async-3

  defp failed_reason({:error, reason}), do: inspect(reason)
  defp failed_reason(reason), do: inspect(reason)
end
