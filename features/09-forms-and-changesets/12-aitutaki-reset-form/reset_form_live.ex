# Forms and changesets · 12 · Aitutaki reset form
#
# Teaches:
# - A form that resets after a successful save

defmodule PhoenixMultivitaminWeb.AitutakiResetFormLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  alias PhoenixMultivitamin.AitutakiLagoonCard

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Aitutaki reset form", "Moana", "Embraer EMB-110 Bandeirante")
     |> assign(:last_passengers, nil)
     |> assign(:form, blank_form())}
  end

  @impl true
  # region: apply-changes-1
  # focus: apply_changes
  def handle_event("save_lagoon", %{"lagoon_card" => params}, socket) do
    changeset =
      %AitutakiLagoonCard{}
      |> AitutakiLagoonCard.changeset(params)
      |> Map.put(:action, :insert)

    socket =
      if changeset.valid? do
        card = Ecto.Changeset.apply_changes(changeset)
        # endregion: apply-changes-1

        # region: assign-3
        # focus: blank_form
        socket
        |> assign(:last_passengers, card.passengers)
        |> assign(:form, blank_form())
      else
        assign(socket, :form, to_form(changeset, as: :lagoon_card))
      end

    # endregion: assign-3

    {:noreply, socket}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · Forms and changesets · 12 · Aitutaki reset form
      </p>

      <h1>Aitutaki reset form</h1>
      <p class="lede">
        Clerk {@clerk} files a {@craft} lagoon hop. A successful stamp
        clears the form.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <p :if={@last_passengers} id="last-passengers">{@last_passengers}</p>

      <.form for={@form} id="lagoon-card-form" phx-submit="save_lagoon">
        <.input field={@form[:clerk]} label="Clerk" />
        <.input field={@form[:craft]} label="Craft" />
        <.input field={@form[:passengers]} type="number" label="Passengers" />
        <.button id="stamp-lagoon" type="submit">Stamp the hop</.button>
      </.form>
    </Layouts.app>
    """
  end

  # region: to-form-2
  # focus: to_form
  defp blank_form do
    %AitutakiLagoonCard{}
    |> AitutakiLagoonCard.changeset(%{
      "clerk" => "Moana",
      "craft" => "Embraer EMB-110 Bandeirante"
    })
    |> to_form(as: :lagoon_card)
  end

  # endregion: to-form-2
end
