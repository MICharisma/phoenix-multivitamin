# Forms and changesets · 08 · Dili controller slip
#
# Teaches:
# - A form that posts through a controller, not a LiveView

defmodule PhoenixMultivitaminWeb.DiliControllerSlipController do
  @moduledoc false
  use PhoenixMultivitaminWeb, :controller

  alias PhoenixMultivitamin.DiliCnSlip

  plug :assign_desk

  # region: new-2
  # focus: render_form
  def new(conn, _params) do
    changeset =
      DiliCnSlip.changeset(%DiliCnSlip{}, %{"clerk" => "Rosa", "craft" => "IPTN CN-235"})

    render_form(conn, changeset)
  end

  # endregion: new-2

  # region: apply-action-2
  # focus: redirect
  def create(conn, %{"cn_slip" => params}) do
    changeset = DiliCnSlip.changeset(%DiliCnSlip{}, params)

    case Ecto.Changeset.apply_action(changeset, :insert) do
      {:ok, slip} ->
        redirect(conn,
          to:
            ~p"/features/09-forms-and-changesets/08-dili-controller-slip/slips/#{slip.destination}"
        )

      # endregion: apply-action-2
      # region: render-3
      # focus: render_form
      {:error, invalid} ->
        render_form(conn, invalid)
    end
  end

  # endregion: render-3

  def show(conn, %{"destination" => destination}) do
    render(conn, :show, destination: destination)
  end

  # region: to-form-2
  # focus: to_form
  defp render_form(conn, changeset) do
    render(conn, :new, form: Phoenix.Component.to_form(changeset, as: :cn_slip))
  end

  # endregion: to-form-2

  defp assign_desk(conn, _opts) do
    conn
    |> assign(:page_title, "Dili controller slip")
    |> assign(:clerk, "Rosa")
    |> assign(:craft, "IPTN CN-235")
  end
end
