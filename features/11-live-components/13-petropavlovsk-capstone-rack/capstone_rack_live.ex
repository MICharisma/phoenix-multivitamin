# LiveComponents · 13 · Petropavlovsk capstone rack
#
# Teaches:
# - Several components, update_many, and a parent that coordinates

defmodule PhoenixMultivitaminWeb.PetropavlovskCapstoneRackLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  alias PhoenixMultivitaminWeb.PetropavlovskRackCell

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Petropavlovsk capstone rack", "Yegor", "Kamov Ka-27")
     |> assign(:last_hail, "quiet")
     |> assign(:pads, ["avacha", "bezymianny"])}
  end

  @impl true
  # region: handle-info-2
  # focus: :last_hail
  def handle_info({:hail, site}, socket) do
    {:noreply, assign(socket, :last_hail, site)}
  end

  # endregion: handle-info-2

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · LiveComponents · 13 · Petropavlovsk capstone rack
      </p>

      <h1>Petropavlovsk capstone rack</h1>
      <p class="lede">
        Clerk {@clerk} coordinates two {@craft} hoist cells. One batch fills
        the sites. A hail lands on the parent.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <p id="last-hail">{@last_hail}</p>

      <%!-- region: live-component-1 --%>
      <%!-- focus: :for --%>
      <.live_component :for={pad <- @pads} module={PetropavlovskRackCell} id={pad} />
      <%!-- endregion: live-component-1 --%>
    </Layouts.app>
    """
  end
end
