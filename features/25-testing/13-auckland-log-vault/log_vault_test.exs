defmodule PhoenixMultivitamin.AucklandLogVaultTest do
  use ExUnit.Case, async: false

  import ExUnit.CaptureLog

  alias PhoenixMultivitamin.AucklandLogVault
  alias PhoenixMultivitamin.AucklandMetarClient

  test "the test environment supplies the offline weather report" do
    assert Application.fetch_env!(:phoenix_multivitamin, :auckland_metar_client) ==
             AucklandMetarClient.Fake
  end

  # region: tag
  # focus: :tmp_dir
  @tag :tmp_dir
  test "archives NZAA under tmp_dir through the fake client", %{tmp_dir: directory} do
    assert {:ok, path} = AucklandLogVault.archive("NZAA", directory)
    assert path == Path.join(directory, "NZAA.json")

    body = path |> File.read!() |> Jason.decode!()
    assert body["station"] == "NZAA"
    assert body["observer"] == "Mere"
    assert body["wind"] == "24012KT"
  end

  # endregion: tag

  # region: capture-log-1
  # focus: capture_log
  @tag :tmp_dir
  test "CaptureLog locks the warning when the station is unknown", %{tmp_dir: directory} do
    log =
      capture_log(fn ->
        assert {:error, {:unknown_station, "NZWN"}} =
                 AucklandLogVault.archive("NZWN", directory)
      end)

    assert log =~ "Waitematā vault refused NZWN"
    assert log =~ "unknown_station"
    refute File.exists?(Path.join(directory, "NZWN.json"))
  end

  # endregion: capture-log-1

  @tag :tmp_dir
  test "the capture excludes archive info at warning level", %{
    tmp_dir: directory
  } do
    log =
      capture_log([level: :warning], fn ->
        assert {:ok, _path} = AucklandLogVault.archive("NZAA", directory)
      end)

    refute log =~ "archived Waitematā METAR"
  end

  @tag :tmp_dir
  test "a blocked vault returns a file error without replacing the obstruction", %{tmp_dir: dir} do
    vault = Path.join(dir, "blocked")
    File.write!(vault, "ground crew")
    log = capture_log(fn -> assert {:error, _} = AucklandLogVault.archive("NZAA", vault) end)
    assert log =~ "Waitematā vault refused NZAA"
    assert File.read!(vault) == "ground crew"
  end
end
