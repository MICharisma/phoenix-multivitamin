# LiveComponents · 09 · Bumthang inner cell
#
# Teaches:
# - The inner cell is its own LiveComponent

defmodule PhoenixMultivitaminWeb.BumthangInnerCell do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_component

  @impl true
  def render(assigns) do
    ~H"""
    <%!-- region: render-1 --%>
    <%!-- focus: @valley --%>
    <div id={@id}>
      <p id="inner-valley">{@valley}</p>
    </div>
    <%!-- endregion: render-1 --%>
    """
  end
end
