defmodule PhoenixMultivitaminWeb.LyonAcceptLanguagePlug do
  @moduledoc false
  import Plug.Conn

  @supported ~w(fr en de)
  @backend PhoenixMultivitaminWeb.LyonGettext

  def init(opts), do: opts

  # region: get-req-header-2
  # focus: get_req_header
  def call(conn, _opts) do
    locale =
      conn
      |> get_req_header("accept-language")
      |> Enum.flat_map(&String.split(&1, ",", trim: true))
      |> Enum.map(&parse_tag/1)
      # endregion: get-req-header-2
      # region: enum-max-by-3
      # focus: Enum.max_by
      |> Enum.filter(fn {tag, q} -> tag in @supported and q > 0 end)
      |> Enum.max_by(&elem(&1, 1), fn -> {"en", 1} end)
      |> elem(0)

    # endregion: enum-max-by-3

    # region: gettext-put-locale-2
    # focus: Gettext.put_locale
    Gettext.put_locale(@backend, locale)

    conn
    |> assign(:locale, locale)
    |> assign(:locale_source, :accept_language)
  end

  # endregion: gettext-put-locale-2

  # region: plug-conn-utils-params-1
  # focus: Plug.Conn.Utils.params
  defp parse_tag(tag) do
    case String.split(tag, ";", parts: 2) do
      [language] -> {normalize(language), 1.0}
      [language, params] -> {normalize(language), quality(Plug.Conn.Utils.params(params)["q"])}
    end
  end

  # endregion: plug-conn-utils-params-1

  # region: float-parse-1
  # focus: Float.parse
  defp quality(nil), do: 0.0

  defp quality(raw) do
    case Float.parse(raw) do
      {weight, ""} when weight >= 0 and weight <= 1 -> weight
      _ -> 0.0
    end
  end

  # endregion: float-parse-1

  # region: string-split-3
  # focus: String.split
  defp normalize(language) do
    language
    |> String.trim()
    |> String.downcase()
    |> String.replace("_", "-")
    |> String.split("-", parts: 2)
    |> hd()
  end

  # endregion: string-split-3
end
