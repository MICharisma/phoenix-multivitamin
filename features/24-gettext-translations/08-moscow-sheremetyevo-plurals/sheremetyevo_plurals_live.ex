# Gettext translations · 08 · Moscow Sheremetyevo plurals
#
# Teaches:
# - Russian ngettext uses three plural forms (1, 2–4, 5+ / teens)
# - Enum.reduce builds a slot ledger of translated lines
# - Tuple results keep the count beside the msgstr

defmodule PhoenixMultivitaminWeb.MoscowSheremetyevoPluralsLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view
  use Gettext, backend: PhoenixMultivitaminWeb.MoscowGettext

  @impl true
  # region: gettext-put-locale-2
  # focus: Gettext.put_locale
  def mount(_params, _session, socket) do
    Gettext.put_locale(PhoenixMultivitaminWeb.MoscowGettext, "ru")
    # endregion: gettext-put-locale-2

    # region: enum-reduce-3
    # focus: Enum.reduce
    ledger =
      [1, 2, 5, 11, 21, 22]
      |> Enum.reduce([], fn count, acc ->
        line =
          ngettext("1 free stand", "%{count} free stands", count)

        [{count, line} | acc]
      end)
      |> Enum.reverse()

    # endregion: enum-reduce-3

    {:ok,
     socket
     |> assign_scenario("Moscow Sheremetyevo plurals", "Irina", "SSJ100")
     |> assign(:page_title, "Moscow Sheremetyevo plurals")
     |> assign(:station, "Sheremetyevo")
     |> assign(:airline, "Aeroflot")
     |> assign(:ledger, ledger)
     |> assign(:spotlight, nil)}
  end

  @impl true
  # region: enum-find-2
  # focus: Enum.find
  def handle_event("spotlight", %{"count" => count_str}, socket) do
    case Enum.find(socket.assigns.ledger, fn {count, _} -> to_string(count) == count_str end) do
      {_, line} -> {:noreply, assign(socket, :spotlight, line)}
      nil -> {:noreply, put_flash(socket, :error, "Choose a count from the stand ledger.")}
    end
  end

  # endregion: enum-find-2

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link>
        · Gettext translations · 08 · Moscow Sheremetyevo plurals
      </p>

      <h1>Moscow Sheremetyevo plurals</h1>
      <p class="lede">
        Clerk {@clerk} counts Aeroflot free stands at {@station}. Russian <code>ngettext/3</code>
        needs three forms. Compare 11 with 21 to see why the final digit alone is not enough.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />

      <ul id="stand-ledger" lang="ru">
        <li :for={{count, line} <- @ledger} id={"stand-#{count}"}>
          <button
            id={"spotlight-#{count}"}
            type="button"
            phx-click="spotlight"
            phx-value-count={count}
          >
            {line}
          </button>
        </li>
      </ul>

      <p :if={@spotlight} id="spotlight-line" lang="ru">{@spotlight}</p>
    </Layouts.app>
    """
  end
end
