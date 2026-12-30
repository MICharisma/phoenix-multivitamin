# Forms and changesets · 07 · Ivalo recover desk
#
# Teaches:
# - phx-auto-recover after a dropped socket

defmodule PhoenixMultivitaminWeb.IvaloRecoverDeskLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  alias PhoenixMultivitamin.IvaloDeiceCard

  @impl true
  def mount(_params, _session, socket) do
    changeset =
      IvaloDeiceCard.changeset(%IvaloDeiceCard{}, %{
        "clerk" => "Sisko",
        "craft" => "Fokker 50"
      })

    {:ok,
     socket
     |> assign_scenario("Ivalo recover desk", "Sisko", "Fokker 50")
     |> assign(:recovered?, false)
     |> assign(:form, to_form(changeset, as: :deice_card))}
  end

  @impl true
  # region: phx-change
  # focus: "validate_deice"
  def handle_event("validate_deice", %{"deice_card" => params}, socket) do
    {:noreply, assign(socket, :form, form_from(params, :validate))}
  end

  # endregion: phx-change

  # region: handle-event-3
  # focus: :recovered?
  def handle_event("recover_deice", %{"deice_card" => params}, socket) do
    {:noreply,
     socket
     |> assign(:recovered?, true)
     |> assign(:form, form_from(params, :validate))}
  end

  # endregion: handle-event-3

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · Forms and changesets · 07 · Ivalo recover desk
      </p>

      <h1>Ivalo recover desk</h1>
      <p class="lede">
        Clerk {@clerk} keeps a {@craft} deice card at Ivalo. A dropped socket
        recovers the fluid through phx-auto-recover.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <p id="recover-state">{if @recovered?, do: "recovered", else: "fresh"}</p>

      <%!-- region: phx-auto-recover --%>
      <%!-- focus: phx-auto-recover --%>
      <.form
        for={@form}
        id="deice-card-form"
        phx-change="validate_deice"
        phx-auto-recover="recover_deice"
      >
        <%!-- endregion: phx-auto-recover --%>
        <.input field={@form[:clerk]} label="Clerk" />
        <.input field={@form[:craft]} label="Craft" />
        <.input field={@form[:fluid]} label="Fluid" />
        <.input field={@form[:tank_c]} type="number" label="Tank Celsius" />
      </.form>
    </Layouts.app>
    """
  end

  # region: to-form-2
  # focus: to_form
  defp form_from(params, action) do
    %IvaloDeiceCard{}
    |> IvaloDeiceCard.changeset(params)
    |> Map.put(:action, action)
    |> to_form(as: :deice_card)
  end

  # endregion: to-form-2
end
