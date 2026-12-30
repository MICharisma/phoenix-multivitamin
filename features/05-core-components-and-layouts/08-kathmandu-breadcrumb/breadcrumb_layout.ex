# Core components and layouts · 08 · Kathmandu breadcrumb
#
# Teaches:
# - A local layout can expose a breadcrumb slot the page fills
# - The shared Layouts.catalog stays free of station names

defmodule PhoenixMultivitaminWeb.KathmanduBreadcrumbLayout do
  @moduledoc false
  use PhoenixMultivitaminWeb, :html

  # region: slot-3
  # focus: slot :crumb
  attr :flash, :map, required: true
  slot :inner_block, required: true
  slot :crumb, required: true
  # endregion: slot-3

  def desk(assigns) do
    ~H"""
    <%!-- region: render-slot-1 --%>
    <%!-- focus: render_slot(@crumb) --%>
    <Layouts.catalog flash={@flash}>
      <nav id="station-crumb" class="breadcrumbs">
        {render_slot(@crumb)}
      </nav>
      {render_slot(@inner_block)}
    </Layouts.catalog>
    <%!-- endregion: render-slot-1 --%>
    """
  end
end
