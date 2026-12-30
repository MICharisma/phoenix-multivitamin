defmodule PhoenixMultivitaminWeb.NairobiBagTagsLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  @path "/features/18-ecto-schemas-and-changesets/02-nairobi-bag-tags"

  test "embeds_many stamps bag tags onto the load card", %{conn: conn} do
    {:ok, view, _html} = live(conn, @path)
    assert has_element?(view, "#clerk-name", "Wanjiku")
    assert has_element?(view, "[name='load_card[bag_tags][0][tag_code]']")

    view
    |> form("#load-card-form", %{
      load_card: %{bag_tags: %{"0" => %{tag_code: "NBO4821", weight_kg: "40"}}}
    })
    |> render_change()

    assert has_element?(view, "#load-card-form", "must be less than or equal to 32")

    view
    |> form("#load-card-form", %{
      load_card: %{bag_tags: %{"0" => %{tag_code: "NBO4821", weight_kg: "18"}}}
    })
    |> render_submit()

    assert has_element?(view, "#tag-count", "1")
  end

  test "an extra tag joins the load and the last tag cannot be dropped", %{conn: conn} do
    {:ok, view, _} = live(conn, @path)

    load = %{
      "clerk" => "Wanjiku",
      "craft" => "Boeing 737-800",
      "bag_tags" => %{"0" => %{"tag_code" => "NBO4821", "weight_kg" => "18"}}
    }

    # region: render-change-3
    # focus: tags_drop
    render_change(view, "validate_load", %{
      "load_card" => Map.put(load, "tags_sort", ["0", "new"])
    })

    assert has_element?(view, "[name='load_card[bag_tags][1][tag_code]']")

    view
    |> form("#load-card-form",
      load_card: %{bag_tags: %{"1" => %{tag_code: "NBO4822", weight_kg: "23"}}}
    )
    |> render_submit()

    assert has_element?(view, "#tag-count", "2")
    render_change(view, "validate_load", %{"load_card" => Map.put(load, "tags_drop", ["0"])})
    assert has_element?(view, "#load-card-form", "need at least one tag")
    refute has_element?(view, "[name='load_card[bag_tags][0][tag_code]']")
    # endregion: render-change-3
  end
end
