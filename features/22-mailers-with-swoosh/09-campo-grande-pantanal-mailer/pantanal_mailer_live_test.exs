defmodule PhoenixMultivitaminWeb.CampoGrandePantanalMailerLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest
  import Swoosh.TestAssertions

  alias PhoenixMultivitaminWeb.CampoGrandePantanalMailer

  @path "/features/22-mailers-with-swoosh/09-campo-grande-pantanal-mailer"

  test "deliver_now sends the brief in the caller" do
    assert {:ok, email, _meta} =
             CampoGrandePantanalMailer.deliver_now("Davi", "Cessna Caravan", "Baía Grande")

    assert email.subject == "Pantanal brief · Baía Grande"
    assert_email_sent(subject: "Pantanal brief · Baía Grande")
  end

  # region: task-async-1
  # focus: Task.async
  test "the Test adapter also reports delivery from a task" do
    task =
      Task.async(fn ->
        CampoGrandePantanalMailer.deliver_now("Davi", "Cessna Caravan", "Baía Grande")
      end)

    assert {:ok, email, _meta} = Task.await(task)

    assert email.text_body =~ "Baía Grande"
    assert_email_sent(to: {"Davi", "davi@sbcg.gov.br"})
  end

  # endregion: task-async-1

  test "the board can take either path", %{conn: conn} do
    {:ok, view, _html} = live(conn, @path)

    # region: render-async-1
    # focus: render_async
    view |> element("#deliver-sync") |> render_click()
    assert has_element?(view, "#delivery-mode", "sync")

    view |> element("#deliver-async") |> render_click()
    render_async(view)
    assert has_element?(view, "#delivery-mode", "async")
    assert has_element?(view, "#last-subject", "Pantanal brief · Baía Grande")
  end

  # endregion: render-async-1
end
