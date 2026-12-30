# Forms and changesets · 09 · Kashgar empty nil
#
# Teaches:
# - Casting empty strings to nil

defmodule PhoenixMultivitaminWeb.KashgarEmptyNilLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  alias PhoenixMultivitamin.KashgarEnduranceCard

  @impl true
  def mount(_params, _session, socket) do
    changeset =
      KashgarEnduranceCard.changeset(%KashgarEnduranceCard{}, %{
        "clerk" => "Dilbar",
        "craft" => "Harbin Y-12"
      })

    {:ok,
     socket
     |> assign_scenario("Kashgar empty nil", "Dilbar", "Harbin Y-12")
     |> assign(:filed_endurance, :blank)
     |> assign(:form, to_form(changeset, as: :endurance_card))}
  end

  @impl true
  def handle_event("file_endurance", %{"endurance_card" => params}, socket) do
    changeset = KashgarEnduranceCard.changeset(%KashgarEnduranceCard{}, params)
    form = to_form(changeset, as: :endurance_card, action: :insert)
    socket = assign(socket, :form, form)

    if changeset.valid? do
      minutes = Ecto.Changeset.get_field(changeset, :endurance_min)
      {:noreply, assign(socket, :filed_endurance, minutes)}
    else
      {:noreply, socket}
    end
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · Forms and changesets · 09 · Kashgar empty nil
      </p>

      <h1>Kashgar empty nil</h1>
      <p class="lede">
        Clerk {@clerk} files endurance minutes for the {@craft} at Kashgar.
        An empty box casts to nil, not an empty string.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <p id="filed-endurance">{display_minutes(@filed_endurance)}</p>

      <.form for={@form} id="endurance-card-form" phx-submit="file_endurance">
        <.input field={@form[:clerk]} label="Clerk" />
        <.input field={@form[:craft]} label="Craft" />
        <.input field={@form[:endurance_min]} type="number" label="Endurance minutes" />
        <.button id="file-endurance" type="submit">File endurance</.button>
      </.form>
    </Layouts.app>
    """
  end


  defp display_minutes(:blank), do: "not filed"
  defp display_minutes(nil), do: "nil"
  defp display_minutes(minutes), do: minutes
end
