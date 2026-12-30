# Telemetry and LiveDashboard · 12 · Réunion Piton tickets
#
# Teaches:
# - A custom LiveDashboard page implements Phoenix.LiveDashboard.PageBuilder
# - menu_link/2 can enable, disable, or skip the page from session + capabilities

defmodule PhoenixMultivitaminWeb.ReunionPitonTicketsPage do
  @moduledoc false
  use Phoenix.LiveDashboard.PageBuilder
  use Gettext, backend: PhoenixMultivitaminWeb.Gettext

  @menu_text "Piton tickets"

  # region: init-1
  # focus: def init
  @impl true
  def init(opts) when is_list(opts) do
    tickets = Keyword.get(opts, :tickets, default_tickets())

    {:ok, %{tickets: tickets, volcano: "Piton de la Fournaise"}}
  end

  # endregion: init-1

  # region: menu-link-2
  # focus: :disabled
  @impl true
  def menu_link(%{tickets: []}, _capabilities) do
    {:disabled, @menu_text}
  end

  def menu_link(%{tickets: tickets}, _capabilities) when is_list(tickets) do
    {:ok, @menu_text}
  end

  # endregion: menu-link-2

  # region: enum-count-2
  # focus: Enum.count
  @impl true
  def mount(_params, session, socket) do
    tickets = Map.fetch!(session, :tickets)
    volcano = Map.fetch!(session, :volcano)

    {:ok,
     assign(socket,
       tickets: tickets,
       volcano: volcano,
       open_count: Enum.count(tickets, &(&1.status == :open))
     )}
  end

  # endregion: enum-count-2

  @impl true
  # region: ngettext-3
  # focus: ngettext
  def render(assigns) do
    ~H"""
    <.row>
      <:col>
        <.card title="Réunion volcanic holds">
          <p id="piton-volcano">{@volcano}</p>
          <p id="piton-open-count">
            {ngettext("%{count} open ticket", "%{count} open tickets", @open_count)}
          </p>
        </.card>
        <.card :for={ticket <- @tickets} title={ticket.flight}>
          <p id={"ticket-#{ticket.flight}"}>
            {ticket.reason} · {ticket.status}
          </p>
        </.card>
      </:col>
    </.row>
    """
  end

  # endregion: ngettext-3

  def default_tickets do
    [
      %{flight: "UU974", reason: "Ash drift over Roland Garros", status: :open},
      %{flight: "AF646", reason: "Piton plume clears midmorning", status: :held},
      %{flight: "SS710", reason: "St-Pierre diversion released", status: :cleared}
    ]
  end

  def menu_label(session, capabilities) do
    menu_link(session, capabilities)
  end
end
