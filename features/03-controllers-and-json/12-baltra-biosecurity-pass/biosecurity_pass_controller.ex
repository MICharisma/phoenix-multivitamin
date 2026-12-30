# Controllers and JSON · 12 · Baltra biosecurity pass
#
# Teaches:
# - Multiple clauses of show/2 match on the pass kind
# - The last clause is the unknown-kind fallback
# - Clause order matters; galapagos is not transit

defmodule PhoenixMultivitaminWeb.BaltraBiosecurityPassController do
  @moduledoc false
  use PhoenixMultivitaminWeb, :controller

  # region: show-2
  # focus: "galapagos"
  def show(conn, %{"kind" => "galapagos"}) do
    render_pass(conn, %{
      kind: "galapagos",
      inspector: "Paz",
      craft: "Avro RJ100",
      boots: "scrubbed",
      fruit: "refused"
    })
  end

  # endregion: show-2

  # region: show-2-2
  # focus: "transit"
  def show(conn, %{"kind" => "transit"}) do
    render_pass(conn, %{
      kind: "transit",
      inspector: "Paz",
      craft: "Avro RJ100",
      boots: "stay-on",
      fruit: "sealed"
    })
  end

  # endregion: show-2-2

  # region: put-status-2
  # focus: :not_found
  def show(conn, %{"kind" => kind}) do
    conn
    |> put_status(:not_found)
    |> json(%{error: "unknown_pass", kind: kind, inspector: "Paz"})
  end

  # endregion: put-status-2

  # region: render-2
  # focus: render(:show)
  defp render_pass(conn, pass) do
    conn
    |> assign(:page_title, "Baltra biosecurity pass")
    |> assign(:flash, conn.assigns[:flash] || %{})
    |> assign(:pass, pass)
    |> render(:show)
  end

  # endregion: render-2
end
