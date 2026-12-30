defmodule PhoenixMultivitamin.TaupoBeaconTest do
  use ExUnit.Case, async: true

  alias PhoenixMultivitamin.TaupoBeacon

  # region: start-supervised-1
  # focus: start_supervised!
  test "assert_receive locks a volcanic ping without sleeping" do
    pid = start_supervised!({TaupoBeacon, "ZK-HNZ"})
    assert :ok = TaupoBeacon.subscribe(pid)
    # endregion: start-supervised-1

    # region: assert-receive
    # focus: assert_receive
    TaupoBeacon.ping(pid, "ash plume drifting east of the caldera")

    assert_receive {:taupo_beacon, "ZK-HNZ", "ash plume drifting east of the caldera"}, 100
  end

  # endregion: assert-receive

  test "a second subscriber also receives the broadcast ping" do
    pid = start_supervised!({TaupoBeacon, "ZK-HNZ"})
    assert :ok = TaupoBeacon.subscribe(pid)
    parent = self()

    _subscriber =
      spawn_link(fn ->
        :ok = TaupoBeacon.subscribe(pid)
        send(parent, :subscribed)

        receive do
          {:taupo_beacon, callsign, note} ->
            send(parent, {:child_saw, callsign, note})
        after
          200 ->
            send(parent, :child_timeout)
        end
      end)

    # region: assert-receive-5
    # focus: :child_saw
    assert_receive :subscribed, 100
    TaupoBeacon.ping(pid, "caldera quiet")

    assert_receive {:taupo_beacon, "ZK-HNZ", "caldera quiet"}, 100
    assert_receive {:child_saw, "ZK-HNZ", "caldera quiet"}, 100
    refute_receive :child_timeout
  end

  # endregion: assert-receive-5

  # region: process-monitor-1-8
  # focus: Process.monitor
  test "the final subscriber closes the beacon when its watch ends" do
    pid = start_supervised!({TaupoBeacon, "ZK-HNZ"})
    ref = Process.monitor(pid)
    subscriber = Task.async(fn -> TaupoBeacon.subscribe(pid) end)
    assert :ok = Task.await(subscriber)
    assert_receive {:DOWN, ^ref, :process, ^pid, :normal}, 1_000
  end

  # endregion: process-monitor-1-8
end
