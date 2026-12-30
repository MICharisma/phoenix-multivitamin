defmodule PhoenixMultivitaminWeb.LauncestonTowerChannelTest do
  use PhoenixMultivitaminWeb.ChannelCase

  alias PhoenixMultivitaminWeb.LauncestonTowerSocket

  # region: subscribe-and-join-3
  # focus: subscribe_and_join
  test "subscribe_and_join, push, assert_reply, and assert_broadcast" do
    {:ok, socket} = connect(LauncestonTowerSocket, %{"desk" => "north"})

    {:ok, reply, socket} = subscribe_and_join(socket, "tower:14", %{})
    assert reply == %{runway: "14", desk: "north"}
    # endregion: subscribe-and-join-3

    # region: assert-reply
    # focus: assert_reply
    ref = push(socket, "call_inbound", %{"craft" => "Saab 340"})
    assert_reply ref, :ok, %{craft: "Saab 340", runway: "14", desk: "north"}
    assert_broadcast "inbound_called", %{craft: "Saab 340", runway: "14"}
  end

  # endregion: assert-reply

  test "connect/2 returns :error for a desk outside north or south" do
    assert :error = connect(LauncestonTowerSocket, %{"desk" => "east"})
  end

  test "an unknown runway is refused on join" do
    {:ok, socket} = connect(LauncestonTowerSocket, %{"desk" => "south"})
    assert {:error, %{reason: "unknown_runway"}} = subscribe_and_join(socket, "tower:09", %{})
  end

  test "a missing craft returns an error reply" do
    {:ok, socket} = connect(LauncestonTowerSocket, %{"desk" => "north"})
    {:ok, _reply, socket} = subscribe_and_join(socket, "tower:32", %{})

    ref = push(socket, "call_inbound", %{})
    assert_reply ref, :error, %{reason: "craft_required"}
  end

  # region: refute-broadcast
  # focus: refute_broadcast
  test "a blank call has no inbound broadcast" do
    {:ok, socket} = connect(LauncestonTowerSocket, %{"desk" => "north"})
    {:ok, _, socket} = subscribe_and_join(socket, "tower:32", %{})
    ref = push(socket, "call_inbound", %{"craft" => "  "})
    assert_reply ref, :error, %{reason: "craft_required"}
    refute_broadcast "inbound_called", _
  end

  # endregion: refute-broadcast
end
