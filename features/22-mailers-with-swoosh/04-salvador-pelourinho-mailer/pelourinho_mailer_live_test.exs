defmodule PhoenixMultivitaminWeb.SalvadorPelourinhoMailerLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest
  import Swoosh.TestAssertions

  alias PhoenixMultivitaminWeb.SalvadorPelourinhoMailer
  alias Swoosh.Adapters.Local.Storage.Memory

  @path "/features/22-mailers-with-swoosh/04-salvador-pelourinho-mailer"

  test "configured adapter in test is the Test adapter" do
    assert SalvadorPelourinhoMailer.configured_adapter() == Swoosh.Adapters.Test
    assert SalvadorPelourinhoMailer.mailbox_preview_path() == "/dev/mailbox"
  end

  test "deliver_to_local_mailbox stores in Memory and skips the Test mailbox" do
    # region: refute-email-sent-0
    # focus: refute_email_sent
    assert {:ok, email, stored, message_id} =
             SalvadorPelourinhoMailer.deliver_to_local_mailbox("Caetano", "Terreiro de Jesus")

    assert is_binary(message_id)
    assert stored.subject == email.subject
    assert stored.headers["X-Pelourinho-Plaza"] == "Terreiro de Jesus"
    assert Memory.get(message_id) == stored
    assert stored.headers["Message-ID"] == message_id

    # Local override never posts {:email, _} to the Test adapter process mailbox.
    refute_email_sent()
  end

  # endregion: refute-email-sent-0

  # region: assert
  # focus: Memory.get(id)
  test "posting from the board preserves a previous brief with the same subject", %{conn: conn} do
    {:ok, _, earlier, id} =
      SalvadorPelourinhoMailer.deliver_to_local_mailbox("Caetano", "Terreiro de Jesus")

    {:ok, view, html} = live(conn, @path)

    assert html =~ "Swoosh.Adapters.Test"
    assert has_element?(view, "#preview-path", "/dev/mailbox")

    view |> element("#post-plaza-brief") |> render_click()

    assert has_element?(view, "#local-subject", "Pelourinho plaza brief · Terreiro de Jesus")
    assert has_element?(view, "#stored-header", "Terreiro de Jesus")
    refute has_element?(view, "#message-id", "none")
    assert Memory.get(id) == earlier
    refute has_element?(view, "#message-id", id)
  end

  # endregion: assert
end
