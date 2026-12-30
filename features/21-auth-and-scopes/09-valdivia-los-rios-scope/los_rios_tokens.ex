# Auth and scopes · 09 · Valdivia Los Ríos scope
#
# Teaches:
# - A signed, time-limited link for the estuary desk
# - Verify the link before building a scope and discard the token

defmodule PhoenixMultivitaminWeb.LosRiosTokens do
  @moduledoc false

  alias PhoenixMultivitaminWeb.{Endpoint, LosRiosScope}

  @salt "los-rios-fog-link"
  # region: phoenix-token-sign-4
  # focus: Phoenix.Token.sign
  @lifetime 15 * 60

  def mint_login_token(clerk, opts \\ []) when is_binary(clerk) do
    Phoenix.Token.sign(Endpoint, @salt, clerk, opts)
  end

  # endregion: phoenix-token-sign-4

  # region: phoenix-token-verify-4
  # focus: max_age
  def redeem_login_token(token) when is_binary(token) do
    with {:ok, clerk} when is_binary(clerk) and clerk != "" <-
           Phoenix.Token.verify(Endpoint, @salt, token, max_age: @lifetime) do
      {:ok, LosRiosScope.for_clerk(clerk)}
    else
      _ -> {:error, :invalid_token}
    end
  end

  def redeem_login_token(_), do: {:error, :invalid_token}
  # endregion: phoenix-token-verify-4
end
