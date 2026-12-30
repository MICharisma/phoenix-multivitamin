# Mailers with Swoosh · 07 · Porto Alegre gaúcho mailer
#
# Teaches:
# - An HTML email layout as a function component with a named inner slot
# - Slot attributes carrying the station masthead into the layout

defmodule PhoenixMultivitaminWeb.PortoAlegreGauchoHTML do
  @moduledoc false
  use PhoenixMultivitaminWeb, :html

  # region: slot-2
  # focus: inner_block
  attr :station, :string, required: true
  attr :craft, :string, required: true
  slot :inner_block, required: true
  # endregion: slot-2

  # region: render-slot-1
  # focus: render_slot
  def mail_layout(assigns) do
    ~H"""
    <div id="gaucho-mail-layout" style="font-family: Georgia, serif; color: #1c1917;">
      <header id="gaucho-mail-header">
        <strong>{@station}</strong>
        <span> · {@craft}</span>
      </header>
      <main id="gaucho-mail-body">
        {render_slot(@inner_block)}
      </main>
      <footer id="gaucho-mail-footer">Salgado Filho gaúcho desk</footer>
    </div>
    """
  end

  # endregion: render-slot-1

  # region: mail-layout-1
  # focus: <.mail_layout
  def wind_notice(assigns) do
    ~H"""
    <.mail_layout station={@station} craft={@craft}>
      <p id="wind-copy">
        {@clerk}, the pampeiro is {@pampeiro} kt on the southern apron.
        Hold the {@craft} until the gusts fall through {@threshold} kt.
      </p>
    </.mail_layout>
    """
  end

  # endregion: mail-layout-1

  # region: phoenix-html-safe-to-iodata-1
  # focus: to_iodata
  def render_to_string(function_component, assigns) do
    function_component.(assigns)
    |> Phoenix.HTML.Safe.to_iodata()
    |> IO.iodata_to_binary()
  end

  # endregion: phoenix-html-safe-to-iodata-1
end
