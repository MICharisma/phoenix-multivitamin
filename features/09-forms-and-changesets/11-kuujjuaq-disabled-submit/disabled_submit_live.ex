# Forms and changesets · 11 · Kuujjuaq disabled submit
#
# Teaches:
# - Disabled submit until the changeset is valid

defmodule PhoenixMultivitaminWeb.KuujjuaqDisabledSubmitLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  alias PhoenixMultivitamin.KuujjuaqIceCard

  @impl true
  def mount(_params, _session, socket) do
    changeset =
      KuujjuaqIceCard.changeset(%KuujjuaqIceCard{}, %{
        "clerk" => "Elisapie",
        "craft" => "Hawker Siddeley HS 748"
      })

    {:ok,
     socket
     |> assign_scenario("Kuujjuaq disabled submit", "Elisapie", "Hawker Siddeley HS 748")
     |> assign(:stamped_mm, nil)
     |> assign(:card_valid?, changeset.valid?)
     |> assign(:form, to_form(changeset, as: :ice_card))}
  end

  @impl true
  def handle_event("validate_ice", %{"ice_card" => params}, socket) do
    changeset = KuujjuaqIceCard.changeset(%KuujjuaqIceCard{}, params)
    {:noreply, put_card(socket, changeset, :validate)}
  end

  # region: apply-action-2
  # focus: apply_action

  def handle_event("stamp_ice", %{"ice_card" => params}, socket) do
    changeset = KuujjuaqIceCard.changeset(%KuujjuaqIceCard{}, params)
    socket = put_card(socket, changeset, :insert)

    case Ecto.Changeset.apply_action(changeset, :insert) do
      {:ok, card} -> {:noreply, assign(socket, :stamped_mm, card.ice_mm)}
      {:error, _} -> {:noreply, socket}
    end
  end

  # endregion: apply-action-2

  # region: to-form-2
  # focus: changeset.valid?
  defp put_card(socket, changeset, action) do
    assign(socket,
      card_valid?: changeset.valid?,
      form: to_form(changeset, as: :ice_card, action: action)
    )
  end

  # endregion: to-form-2

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · Forms and changesets · 11 · Kuujjuaq disabled submit
      </p>

      <h1>Kuujjuaq disabled submit</h1>
      <p class="lede">
        Clerk {@clerk} cannot stamp the {@craft} ice card until the millimetres
        are valid.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <p id="card-valid">{if @card_valid?, do: "valid", else: "invalid"}</p>

      <p :if={@stamped_mm} id="stamped-mm">Last stamp: {@stamped_mm} mm</p>

      <.form for={@form} id="ice-card-form" phx-change="validate_ice" phx-submit="stamp_ice">
        <.input field={@form[:clerk]} label="Clerk" />
        <.input field={@form[:craft]} label="Craft" />
        <.input field={@form[:ice_mm]} type="number" label="Ice millimetres" />
        <%!-- region: disabled --%>
        <%!-- focus: disabled --%>
        <.button id="stamp-ice" type="submit" disabled={not @card_valid?}>
          Stamp the ice
        </.button>
        <%!-- endregion: disabled --%>
      </.form>
    </Layouts.app>
    """
  end
end
