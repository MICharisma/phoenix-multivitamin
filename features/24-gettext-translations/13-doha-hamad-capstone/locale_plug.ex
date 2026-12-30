defmodule PhoenixMultivitaminWeb.DohaLocalePlug do
  @moduledoc false
  import Plug.Conn

  @backend PhoenixMultivitaminWeb.DohaGettext
  @supported ~w(ar en)

  def init(opts), do: opts

  # region: cond
  # focus: cond
  def call(conn, _opts) do
    requested = conn.params["locale"]
    saved = get_session(conn, "locale")

    {locale, source} =
      cond do
        requested in @supported -> {requested, :params}
        saved in @supported -> {saved, :session}
        true -> {pick_from_header(get_req_header(conn, "accept-language")), :accept_language}
      end

    # endregion: cond

    # region: put-session-3
    # focus: put_session
    Gettext.put_locale(@backend, locale)

    conn
    |> assign(:locale, locale)
    |> assign(:locale_source, source)
    |> put_session("locale", locale)
  end

  # endregion: put-session-3

  defp pick_from_header(headers) do
    candidates =
      for header <- headers,
          entry <- String.split(header, ","),
          [tag | params] = String.split(String.trim(entry), ";", parts: 2),
          locale = tag |> String.trim() |> String.downcase() |> String.split("-") |> hd(),
          locale in @supported,
          {q, ""} <- [Float.parse(quality(params))],
          q > 0 and q <= 1 do
        {locale, q}
      end

    {locale, _} = Enum.max_by(candidates, &elem(&1, 1), fn -> {"en", 1.0} end)
    locale
  end

  defp quality([]), do: "1"
  defp quality([params]), do: Plug.Conn.Utils.params(params)["q"] || "0"
end
