# Forms and changesets · 10 · Tanna ash validate
#
# Teaches:
# - Action :validate versus :save on the changeset

defmodule PhoenixMultivitaminWeb.TannaAshValidateLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  alias PhoenixMultivitamin.TannaAshCard

  @impl true
  def mount(_params, _session, socket) do
    changeset =
      TannaAshCard.changeset(%TannaAshCard{}, %{
        "clerk" => "Leipakoa",
        "craft" => "Britten-Norman BN-2 Islander"
      })

    {:ok,
     socket
     |> assign_scenario("Tanna ash validate", "Leipakoa", "Britten-Norman BN-2 Islander")
     |> assign(:posted_ash, nil)
     |> assign(:form, to_form(changeset, as: :ash_card))}
  end

  @impl true
  def handle_event("validate_ash", %{"ash_card" => params}, socket) do
    changeset = built(params, :validate)
    {:noreply, assign(socket, :form, to_form(changeset, as: :ash_card))}
  end

  def handle_event("save_ash", %{"ash_card" => params}, socket) do
    changeset = built(params, :insert)
    feet = if changeset.valid?, do: Ecto.Changeset.get_field(changeset, :ash_ft)
    {:noreply, assign(socket, posted_ash: feet, form: to_form(changeset, as: :ash_card))}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · Forms and changesets · 10 · Tanna ash validate
      </p>

      <h1>Tanna ash validate</h1>
      <p class="lede">
        Clerk {@clerk} files Yasur ash for the {@craft}. Change is :validate.
        Submit is :insert.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <p id="form-action">{@form.action || "none"}</p>
      <p :if={@posted_ash} id="posted-ash">{@posted_ash}</p>

      <.form
        for={@form}
        id="ash-card-form"
        phx-change="validate_ash"
        phx-submit="save_ash"
      >
        <.input field={@form[:clerk]} label="Clerk" />
        <.input field={@form[:craft]} label="Craft" />
        <.input field={@form[:ash_ft]} type="number" label="Ash feet" />
        <.button id="file-ash" type="submit">File the ash</.button>
      </.form>
    </Layouts.app>
    """
  end

  defp built(params, action) do
    %TannaAshCard{}
    |> TannaAshCard.changeset(params)
    |> Map.put(:action, action)
  end
end
