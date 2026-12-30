# Async assigns · 05 · Goma ash task
#
# Teaches:
# - start_async/3 for a task that is not an assign_async key
# - handle_async/3 writes a plain assign

defmodule PhoenixMultivitaminWeb.GomaAshTaskLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Goma ash task", "Amani", "Mil Mi-8")
     # region: start-async-3
     # focus: start_async
     |> assign(:ash_line, nil)
     |> start_async(:ash_task, fn -> "Nyiragongo ash to FL180" end)}

    # endregion: start-async-3
  end

  @impl true
  # region: handle-async-3
  # focus: {:ok, line}
  def handle_async(:ash_task, {:ok, line}, socket) do
    {:noreply, assign(socket, :ash_line, line)}
  end

  # endregion: handle-async-3

  # region: handle-async-3-3
  # focus: {:exit,
  def handle_async(:ash_task, {:exit, _reason}, socket) do
    {:noreply, assign(socket, :ash_line, "ash task exited")}
  end

  # endregion: handle-async-3-3

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · Async assigns · 05 · Goma ash task
      </p>

      <h1>Goma ash task</h1>
      <p class="lede">
        Clerk {@clerk} starts an ash task for the {@craft}. The result is a
        plain assign, not an AsyncResult key.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <%!-- region: if --%>
      <%!-- focus: @ash_line --%>
      <p :if={is_nil(@ash_line)} id="ash-pending">Ash task still climbing.</p>
      <p :if={@ash_line} id="ash-line">{@ash_line}</p>
      <%!-- endregion: if --%>
    </Layouts.app>
    """
  end
end
