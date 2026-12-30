defmodule PhoenixMultivitaminWeb.AddisRampKiosk do
  @moduledoc false
  # region: phoenix-router
  # focus: get "/lane
  use Phoenix.Router, helpers: false

  get "/lane/:lane", PhoenixMultivitaminWeb.AddisRampLaneController, :show
  # endregion: phoenix-router
end
