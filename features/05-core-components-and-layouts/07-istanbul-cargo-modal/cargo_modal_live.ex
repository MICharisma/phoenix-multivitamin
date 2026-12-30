# Core components and layouts · 07 · Istanbul cargo modal
#
# Teaches:
# - Modal, flash, and input from core_components on one desk

defmodule PhoenixMultivitaminWeb.IstanbulCargoModalLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Istanbul cargo modal")
     |> assign(:clerk, "Deniz")
     |> assign(:craft, "Boeing 747-400F")
     # region: to-form-1
     # focus: to_form
     |> assign(:form, to_form(%{"kg" => "12000"}))
     |> assign(:show_hold, false)}

    # endregion: to-form-1
  end

  @impl true
  # region: handle-event-3
  # focus: draft_kg
  def handle_event("draft_kg", %{"kg" => kg}, socket) do
    {:noreply, assign(socket, :form, to_form(%{"kg" => kg}))}
  end

  # endregion: handle-event-3

  def handle_event("open_hold", _params, socket) do
    {:noreply, assign(socket, :show_hold, true)}
  end

  def handle_event("close_hold", _params, socket) do
    {:noreply, assign(socket, :show_hold, false)}
  end

  # region: put-flash-3
  # focus: put_flash
  def handle_event("confirm_hold", _params, socket) do
    {:noreply,
     socket
     |> assign(:show_hold, false)
     |> put_flash(:info, "Deniz held the 747-400F at #{socket.assigns.form[:kg].value} kg")}
  end

  # endregion: put-flash-3

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link>
        · Core components and layouts · 07 · Istanbul cargo modal
      </p>

      <h1>Istanbul cargo modal</h1>
      <p class="lede">
        Clerk {@clerk} weighs a {@craft} at Istanbul Airport. The kilograms field
        is a core input. Confirm is a core modal. The hold note is a layout flash.
      </p>

      <%!-- region: input-1 --%>
      <%!-- focus: @form[:kg] --%>
      <.form for={@form} id="kg-form" phx-change="draft_kg">
        <.input id="kg-field" field={@form[:kg]} label="Kilograms" />
      </.form>
      <%!-- endregion: input-1 --%>

      <.button id="open-hold" phx-click="open_hold">Open the hold modal</.button>

      <%!-- region: modal-1 --%>
      <%!-- focus: on_cancel= --%>
      <.modal id="hold-modal" show={@show_hold} on_cancel={JS.push("close_hold")}>
        <:title>Hold the 747-400F</:title>
        <:subtitle>Confirm {@form[:kg].value} kg on the main deck.</:subtitle>
        Clerk {@clerk} will flash the hold through the layout.
        <:confirm id="confirm-hold">
          <button type="button" phx-click="confirm_hold">Hold</button>
        </:confirm>
        <:cancel id="cancel-hold">Keep loading</:cancel>
      </.modal>
      <%!-- endregion: modal-1 --%>
    </Layouts.app>
    """
  end
end
