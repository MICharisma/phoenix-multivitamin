# Mailers with Swoosh · 09 · Campo Grande Pantanal mailer
#
# Teaches:
# - start_async runs delivery in a task without blocking the LiveView
# - Recording which path ran without changing the email content

defmodule PhoenixMultivitaminWeb.CampoGrandePantanalMailerLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  alias PhoenixMultivitaminWeb.CampoGrandePantanalMailer

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Campo Grande Pantanal mailer", "Davi", "Cessna Caravan")
     |> assign(:station, "Campo Grande · Pantanal desk")
     |> assign(:delivery_mode, :idle)
     |> assign(:last_subject, nil)}
  end

  @impl true
  def handle_event(event, _params, %{assigns: %{delivery_mode: :sending}} = socket)
      when event in ["deliver_sync", "deliver_async"], do: {:noreply, socket}

  # region: handle-event-3
  # focus: :sync
  def handle_event("deliver_sync", _params, socket) do
    %{clerk: ranger, craft: craft} = socket.assigns
    result = CampoGrandePantanalMailer.deliver_now(ranger, craft, "Baía Grande")
    finish_delivery(socket, :sync, result)
  end

  # endregion: handle-event-3

  # region: start-async-3
  # focus: start_async
  def handle_event("deliver_async", _params, socket) do
    %{clerk: ranger, craft: craft} = socket.assigns

    {:noreply,
     socket
     |> assign(:delivery_mode, :sending)
     |> start_async(:brief, fn ->
       CampoGrandePantanalMailer.deliver_now(ranger, craft, "Baía Grande")
     end)}
  end

  # endregion: start-async-3

  @impl true
  # region: handle-async-3
  # focus: handle_async
  def handle_async(:brief, {:ok, result}, socket), do: finish_delivery(socket, :async, result)

  def handle_async(:brief, {:exit, reason}, socket),
    do: finish_delivery(socket, :async, {:error, reason})

  defp finish_delivery(socket, mode, {:ok, email, _meta}) do
    {:noreply,
     socket |> clear_flash(:error) |> assign(delivery_mode: mode, last_subject: email.subject)}
  end

  defp finish_delivery(socket, _mode, {:error, _reason}) do
    {:noreply,
     socket
     |> assign(delivery_mode: :failed, last_subject: nil)
     |> put_flash(:error, "The wetland brief could not be delivered")}
  end

  # endregion: handle-async-3

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link>
        · Mailers with Swoosh · 09 · Campo Grande Pantanal mailer
      </p>

      <header class="masthead">
        <h1>Campo Grande Pantanal mailer</h1>
        <p class="lede">
          Davi sends the Baía Grande wetland brief now or hands it to a background task.
        </p>
      </header>

      <.scenario_identity clerk={@clerk} craft={@craft} />

      <dl class="station-meta">
        <dt>Station</dt>
        <dd id="station-name">{@station}</dd>
        <dt>Mode</dt>
        <dd id="delivery-mode" aria-live="polite">{@delivery_mode}</dd>
        <dt>Subject</dt>
        <dd id="last-subject">{@last_subject || "none"}</dd>
      </dl>

      <div class="watch-actions">
        <.button
          id="deliver-sync"
          type="button"
          phx-click="deliver_sync"
          disabled={@delivery_mode == :sending}
        >Deliver now</.button>
        <.button
          id="deliver-async"
          type="button"
          phx-click="deliver_async"
          disabled={@delivery_mode == :sending}
        >Deliver via Task</.button>
      </div>
    </Layouts.app>
    """
  end
end
