# Forms and changesets · 02 · Gwadar cargo changeset
#
# Teaches:
# - phx-change validating on every keystroke

defmodule PhoenixMultivitaminWeb.GwadarCargoChangesetLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  alias PhoenixMultivitamin.GwadarCargoCard

  @impl true
  def mount(_params, _session, socket) do
    changeset =
      GwadarCargoCard.changeset(%GwadarCargoCard{}, %{
        "clerk" => "Parveen",
        "craft" => "Antonov An-12"
      })

    {:ok,
     socket
     |> assign_scenario("Gwadar cargo changeset", "Parveen", "Antonov An-12")
     |> assign(:form, to_form(changeset, as: :cargo_card))}
  end

  @impl true
  # region: handle-event-3
  # focus: "cargo_card"
  def handle_event("validate_pallet", %{"cargo_card" => params}, socket) do
    form =
      %GwadarCargoCard{}
      |> GwadarCargoCard.changeset(params)
      # endregion: handle-event-3
      # region: to-form-2
      # focus: :validate
      |> to_form(as: :cargo_card, action: :validate)

    {:noreply, assign(socket, :form, form)}
  end

  # endregion: to-form-2

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · Forms and changesets · 02 · Gwadar cargo changeset
      </p>

      <h1>Gwadar cargo changeset</h1>
      <p class="lede">
        Clerk {@clerk} validates an {@craft} pallet on every keystroke at Gwadar.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />

      <%!-- region: phx-change --%>
      <%!-- focus: phx-change --%>
      <.form for={@form} id="cargo-card-form" phx-change="validate_pallet">
        <.input field={@form[:clerk]} label="Clerk" />
        <.input field={@form[:craft]} label="Craft" />
        <.input field={@form[:pallet_kg]} type="number" label="Pallet kilograms" />
      </.form>
      <%!-- endregion: phx-change --%>
    </Layouts.app>
    """
  end
end
