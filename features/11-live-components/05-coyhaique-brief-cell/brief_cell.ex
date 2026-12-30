# LiveComponents · 05 · Coyhaique brief cell
#
# Teaches:
# - update/2 receives the brief the parent assigned after handle_info

defmodule PhoenixMultivitaminWeb.CoyhaiqueBriefCell do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_component

  @impl true
  # region: update-2
  # focus: assign(socket
  def update(assigns, socket) do
    {:ok, assign(socket, assigns)}
  end

  # endregion: update-2

  @impl true
  def render(assigns) do
    ~H"""
    <%!-- region: render-1 --%>
    <%!-- focus: @brief --%>
    <div id={@id}>
      <p id="cell-brief">{@brief}</p>
    </div>
    <%!-- endregion: render-1 --%>
    """
  end
end
