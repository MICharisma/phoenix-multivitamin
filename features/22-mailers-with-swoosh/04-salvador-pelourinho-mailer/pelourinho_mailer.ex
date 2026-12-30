# Mailers with Swoosh · 04 · Salvador Pelourinho mailer
#
# Teaches:
# - Overriding the adapter per deliver/2 call with Swoosh.Adapters.Local
# - Reading Swoosh.Adapters.Local.Storage.Memory after a Local push
# - The /dev/mailbox preview path the Local adapter feeds

defmodule PhoenixMultivitaminWeb.SalvadorPelourinhoMailer do
  @moduledoc false
  import Swoosh.Email

  alias PhoenixMultivitamin.Mailer
  alias Swoosh.Adapters.Local.Storage.Memory

  @mailbox_preview_path "/dev/mailbox"

  # region: application-fetch-env-2
  # focus: Application.fetch_env!
  def mailbox_preview_path, do: @mailbox_preview_path

  def configured_adapter do
    :phoenix_multivitamin
    |> Application.fetch_env!(PhoenixMultivitamin.Mailer)
    |> Keyword.fetch!(:adapter)
  end

  # endregion: application-fetch-env-2

  # region: header-3
  # focus: "X-Pelourinho-Plaza"
  def deliver_to_local_mailbox(guide, plaza) do
    email =
      new()
      |> to({guide, "#{slug(guide)}@sbsv.gov.br"})
      |> from({"Salvador Pelourinho tower", "tower@sbsv.gov.br"})
      |> subject("Pelourinho plaza brief · #{plaza}")
      |> text_body("#{guide} walks the #{plaza} plaza before the Embraer 190 turns in.")
      |> header("X-Pelourinho-Plaza", plaza)

    # endregion: header-3

    # region: memory-get-1
    # focus: Memory.get
    {:ok, %{id: message_id}} = Mailer.deliver(email, adapter: Swoosh.Adapters.Local)

    {:ok, email, Memory.get(message_id), message_id}
  end

  # endregion: memory-get-1

  defp slug(name), do: name |> String.downcase() |> String.replace(" ", "-")
end
