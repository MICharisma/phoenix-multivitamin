# LiveView navigation · 10 · Narsarsuaq parent patch
#
# Teaches:
# - A child pad path patches back to the parent board
# - The same LiveView handles both live_actions
# - Socket patterns distinguish actions; a guard validates the child pad

defmodule PhoenixMultivitaminWeb.NarsarsuaqParentPatchLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Narsarsuaq parent patch", "Naja", "Dash 7")
     |> assign(:mounts, 1)}
  end

  @impl true
  # region: handle-params-3
  # focus: when pad
  def handle_params(%{"pad" => pad}, _uri, %{assigns: %{live_action: :pad}} = socket)
      when pad in ~w(east) do
    {:noreply, assign(socket, pad: pad, surface: :pad)}
  end

  # endregion: handle-params-3

  # region: assign-2
  # focus: pad: nil
  def handle_params(_params, _uri, %{assigns: %{live_action: action}} = socket)
      when action != :pad do
    {:noreply, assign(socket, pad: nil, surface: :board)}
  end

  # endregion: assign-2

  # region: push-patch-2
  # focus: push_patch
  def handle_params(_params, _uri, socket) do
    {:noreply,
     socket
     |> assign(pad: nil, surface: :board)
     |> push_patch(to: ~p"/features/07-liveview-navigation/10-narsarsuaq-parent-patch")}
  end

  # endregion: push-patch-2

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · LiveView navigation · 10 · Narsarsuaq parent patch
      </p>

      <h1>Narsarsuaq parent patch</h1>
      <p class="lede">
        Clerk {@clerk} walks the {@craft} onto the east pad, then patches back
        to the parent board.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <p id="surface-name">{@surface}</p>
      <p id="pad-name">{@pad || "none"}</p>
      <p id="mount-count">{@mounts}</p>

      <%!-- region: link-1 --%>
      <%!-- focus: patch= --%>
      <.link
        id="open-east-pad"
        patch={~p"/features/07-liveview-navigation/10-narsarsuaq-parent-patch/pads/east"}
      >
        East pad
      </.link>
      <%!-- endregion: link-1 --%>
      <%!-- region: link-1-3 --%>
      <%!-- focus: patch= --%>
      <.link
        id="back-to-board"
        patch={~p"/features/07-liveview-navigation/10-narsarsuaq-parent-patch"}
      >
        Back to board
      </.link>
      <%!-- endregion: link-1-3 --%>
    </Layouts.app>
    """
  end
end
