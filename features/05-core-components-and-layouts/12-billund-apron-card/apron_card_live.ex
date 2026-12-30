# Core components and layouts · 12 · Billund apron card
#
# Teaches:
# - The shared layout mentions no scenario name
# - Station names live only on this page

defmodule PhoenixMultivitaminWeb.BillundApronCardLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {
      :ok,
      # region: assign-3
      # focus: :marshal
      socket
      |> assign(:page_title, "Billund apron card")
      |> assign(:marshal, "Mads")
      |> assign(:craft, "CRJ900")
    }

    # endregion: assign-3
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.catalog flash={@flash}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link>
        · Core components and layouts · 12 · Billund apron card
      </p>

      <h1>Billund apron card</h1>
      <p class="lede">
        Marshal {@marshal} parks a {@craft} on the LEGO apron. The catalog brand
        still says only Phoenix Multivitamin. Billund lives on this card.
      </p>

      <%!-- region: render-1 --%>
      <%!-- focus: @marshal --%>
      <p id="marshal-name">{@marshal}</p>
      <p id="craft-name">{@craft}</p>
      <%!-- endregion: render-1 --%>
    </Layouts.catalog>
    """
  end
end
