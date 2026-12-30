# Forms and changesets · 01 · Oymyakon frost form
#
# Teaches:
# - to_form/1 wrapping a changeset

defmodule PhoenixMultivitaminWeb.OymyakonFrostFormLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  alias PhoenixMultivitamin.OymyakonFrostSlot

  @impl true
  # region: changeset-2
  # focus: .changeset
  def mount(_params, _session, socket) do
    changeset = OymyakonFrostSlot.changeset(%OymyakonFrostSlot{}, %{})
    # endregion: changeset-2

    # region: to-form-2
    # focus: to_form
    {:ok,
     socket
     |> assign_scenario("Oymyakon frost form", "Tuyara", "Antonov An-2")
     |> assign(:form, to_form(changeset, as: :frost_slot))}

    # endregion: to-form-2
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · Forms and changesets · 01 · Oymyakon frost form
      </p>

      <h1>Oymyakon frost form</h1>
      <p class="lede">
        Clerk {@clerk} files a frost-delay slot for the {@craft} at Oymyakon.
        The form is a changeset wrapped by to_form.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />

      <%!-- region: form-1 --%>
      <%!-- focus: @form[:delay_min] --%>
      <.form for={@form} id="frost-slot-form">
        <.input field={@form[:clerk]} label="Clerk" />
        <.input field={@form[:craft]} label="Craft" />
        <.input field={@form[:delay_min]} type="number" label="Delay minutes" />
      </.form>
      <%!-- endregion: form-1 --%>
    </Layouts.app>
    """
  end
end
