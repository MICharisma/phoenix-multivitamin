# Forms and changesets · 03 · Maun delta weight
#
# Teaches:
# - phx-submit posting only a valid card to the board

defmodule PhoenixMultivitaminWeb.MaunDeltaWeightLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  alias PhoenixMultivitamin.MaunWeightCard

  @impl true
  def mount(_params, _session, socket) do
    changeset =
      MaunWeightCard.changeset(%MaunWeightCard{}, %{
        "clerk" => "Kagiso",
        "craft" => "GippsAero GA8 Airvan"
      })

    {:ok,
     socket
     |> assign_scenario("Maun delta weight", "Kagiso", "GippsAero GA8 Airvan")
     |> assign(:posted_card, nil)
     |> assign(:form, to_form(changeset, as: :weight_card))}
  end

  @impl true
  # region: apply-action-2
  # focus: apply_action
  def handle_event("save_weight", %{"weight_card" => params}, socket) do
    changeset = MaunWeightCard.changeset(%MaunWeightCard{}, params)

    case Ecto.Changeset.apply_action(changeset, :insert) do
      {:ok, card} ->
        {:noreply, assign(socket, posted_card: card, form: to_form(changeset, as: :weight_card))}

      # endregion: apply-action-2

      # region: to-form-2
      # focus: invalid
      {:error, invalid} ->
        {:noreply, assign(socket, :form, to_form(invalid, as: :weight_card))}
    end

    # endregion: to-form-2
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · Forms and changesets · 03 · Maun delta weight
      </p>

      <h1>Maun delta weight</h1>
      <p class="lede">
        Clerk {@clerk} stamps an {@craft} safari weight at Maun only when the
        card is valid.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />

      <%!-- region: phx-submit --%>
      <%!-- focus: phx-submit --%>
      <.form for={@form} id="weight-card-form" phx-submit="save_weight">
        <.input field={@form[:clerk]} label="Clerk" />
        <.input field={@form[:craft]} label="Craft" />
        <.input field={@form[:souls]} type="number" label="Souls on board" />
        <.button id="stamp-weight" type="submit">Stamp the weight</.button>
      </.form>
      <%!-- endregion: phx-submit --%>

      <p :if={@posted_card} id="posted-souls">{@posted_card.souls}</p>
    </Layouts.app>
    """
  end
end
