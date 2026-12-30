defmodule PhoenixMultivitaminWeb.ReykjavikGettext do
  @moduledoc false
  # region: gettext-backend
  # focus: Gettext.Backend
  use Gettext.Backend,
    otp_app: :phoenix_multivitamin,
    priv: "priv/gettext_24/01-reykjavik-hold-short"

  # endregion: gettext-backend
end
