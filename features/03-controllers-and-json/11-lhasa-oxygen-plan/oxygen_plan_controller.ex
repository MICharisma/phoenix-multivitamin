# Controllers and JSON · 11 · Lhasa oxygen plan
#
# Teaches:
# - send_resp/3 writes the body itself
# - put_resp_content_type/2 makes it text/plain
# - No HTML view and no json/2 run for this action

defmodule PhoenixMultivitaminWeb.LhasaOxygenPlanController do
  @moduledoc false
  use PhoenixMultivitaminWeb, :controller

  # region: heredoc
  # focus: ticket
  def show(conn, _params) do
    ticket = """
    LHAS OXYGEN PLAN
    planner=Dawa
    craft=Comac C919
    cabin=8,000 ft
    masks=ready
    """

    # endregion: heredoc

    # region: put-resp-content-type-2
    # focus: put_resp_content_type
    conn
    |> put_resp_content_type("text/plain")
    # endregion: put-resp-content-type-2
    # region: send-resp-3
    # focus: send_resp
    |> send_resp(200, ticket)

    # endregion: send-resp-3
  end
end
