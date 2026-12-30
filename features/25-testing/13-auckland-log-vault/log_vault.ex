# Testing · 13 · Auckland log vault
#
# Teaches:
# - Logger.warning/1 is what CaptureLog asserts
# - File writes land under the ExUnit :tmp_dir tag

defmodule PhoenixMultivitamin.AucklandLogVault do
  @moduledoc false
  require Logger

  alias PhoenixMultivitamin.AucklandMetarClient

  # region: with
  # focus: File.write
  def archive(station, directory) when is_binary(station) and is_binary(directory) do
    path = Path.join(directory, "#{station}.json")

    with {:ok, metar} <- AucklandMetarClient.fetch(station),
         :ok <- File.mkdir_p(directory),
         :ok <- File.write(path, Jason.encode!(metar)) do
      Logger.info("archived Waitematā METAR for #{station}")
      {:ok, path}
    else
      {:error, reason} ->
        Logger.warning("Waitematā vault refused #{station}: #{inspect(reason)}")
        {:error, reason}
    end
  end

  # endregion: with
end
