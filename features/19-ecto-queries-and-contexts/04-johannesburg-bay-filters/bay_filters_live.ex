# Ecto queries and contexts · 04 · Johannesburg bay filters
#
# Teaches:
# - dynamic/2 optional filters from event params
# - Empty filters keep dynamic(true)

defmodule PhoenixMultivitaminWeb.JohannesburgBayFiltersLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  alias PhoenixMultivitamin.JohannesburgBayDesk

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Johannesburg bay filters", "Thabo", "Airbus A320neo")
     |> assign(:filters, %{})
     |> load_cards()}
  end

  @impl true
  # region: ecto-changeset-cast-3
  # focus: :integer
  def handle_event("filter_bays", params, socket) do
    types = %{bay: :string, status: :string, min_defects: :integer}
    filters = Ecto.Changeset.cast({%{}, types}, params, Map.keys(types)).changes

    {:noreply,
     socket
     |> assign(:filters, filters)
     |> load_cards()}
  end

  # endregion: ecto-changeset-cast-3

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link>
        · Ecto queries and contexts · 04 · Johannesburg bay filters
      </p>

      <h1>Johannesburg bay filters</h1>
      <p class="lede">
        Clerk {@clerk} builds optional {@craft} bay filters with dynamic/2.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <p id="card-count">{@card_count}</p>

      <form id="bay-filter-form" phx-change="filter_bays">
        <.input id="bay-input" name="bay" label="Bay" value={@filters[:bay]} />
        <.input id="status-input" name="status" label="Status" value={@filters[:status]} />
        <.input
          id="defects-input"
          type="number"
          name="min_defects"
          label="Minimum open defects"
          value={@filters[:min_defects]}
          min="0"
        />
      </form>

      <ul id="bay-cards">
        <li :for={card <- @cards} id={"bay-card-#{card.id}"}>
          {card.bay} · {card.status} · defects {card.open_defects}
        </li>
      </ul>
    </Layouts.app>
    """
  end

  defp load_cards(socket) do
    cards = JohannesburgBayDesk.list_bay_cards(socket.assigns.filters)

    socket
    |> assign(:cards, cards)
    |> assign(:card_count, length(cards))
  end
end
