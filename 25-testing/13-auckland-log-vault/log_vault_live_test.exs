defmodule PhoenixMultivitaminWeb.AucklandLogVaultLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  @path "/features/25-testing/13-auckland-log-vault"

  @tag :tmp_dir
  test "archiving NZAA paints the vault path", %{conn: conn, tmp_dir: directory} do
    previous = Application.fetch_env(:phoenix_multivitamin, :auckland_vault_dir)
    Application.put_env(:phoenix_multivitamin, :auckland_vault_dir, directory)

    on_exit(fn ->
      case previous do
        {:ok, value} -> Application.put_env(:phoenix_multivitamin, :auckland_vault_dir, value)
        :error -> Application.delete_env(:phoenix_multivitamin, :auckland_vault_dir)
      end
    end)
    {:ok, view, _html} = live(conn, @path)
    assert has_element?(view, "#clerk-name", "Mere")

    view |> element("#archive-nzaa") |> render_click()
    assert has_element?(view, "#archive-path", Path.join(directory, "NZAA.json"))
    assert File.regular?(Path.join(directory, "NZAA.json"))
  end
end
