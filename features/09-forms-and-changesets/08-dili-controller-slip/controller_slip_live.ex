# Forms and changesets · 08 · Dili controller slip
#
# Teaches:
# - The catalog page is a LiveView; the form posts through a controller

defmodule PhoenixMultivitaminWeb.DiliControllerSlipLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Dili controller slip", "Rosa", "IPTN CN-235")}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · Forms and changesets · 08 · Dili controller slip
      </p>

      <h1>Dili controller slip</h1>
      <p class="lede">
        Clerk {@clerk} files the {@craft} through a controller, not a LiveView.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />

      <p>
        <.link
          id="open-slip-form"
          href={~p"/features/09-forms-and-changesets/08-dili-controller-slip/slips/new"}
        >
          Open the controller form
        </.link>
      </p>
    </Layouts.app>
    """
  end
end
