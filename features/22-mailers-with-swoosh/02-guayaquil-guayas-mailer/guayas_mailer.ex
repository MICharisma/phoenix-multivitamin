# Mailers with Swoosh · 02 · Guayaquil Guayas mailer
#
# Teaches:
# - html_body/2 beside text_body/2 on one email
# - cc/2, bcc/2, and reply_to/2 with mixed recipient shapes
# - with/else validating the duty officer before the pipeline runs

defmodule PhoenixMultivitaminWeb.GuayaquilGuayasMailer do
  @moduledoc false
  import Phoenix.Component, only: [sigil_H: 2]
  import Swoosh.Email

  @officers %{
    "Marisol" => "marisol@segu.gov.ec",
    "Esteban" => "esteban@segu.gov.ec"
  }

  # region: with
  # focus: fetch_officer
  def compose_tide_notice(officer_name, opts \\ []) when is_list(opts) do
    with {:ok, officer_email} <- fetch_officer(officer_name) do
      tide = Keyword.get(opts, :tide, "flood")
      craft = Keyword.get(opts, :craft, "DHC-6 Twin Otter")
      # endregion: with

      # region: bcc-2
      # focus: bcc(
      email =
        new()
        |> to({officer_name, officer_email})
        |> cc({"Guayas river desk", "river@segu.gov.ec"})
        |> bcc([
          {"Ops archive", "archive@segu.gov.ec"},
          "shift-copy@segu.gov.ec"
        ])
        # endregion: bcc-2
        # region: reply-to-2
        # focus: reply_to
        |> from({"José Joaquín de Olmedo tides", "tides@segu.gov.ec"})
        |> reply_to({"Duty hydrologist", "hydro@segu.gov.ec"})
        |> subject("Guayas #{tide} notice for #{officer_name}")
        |> text_body(text_notice(officer_name, craft, tide))
        |> html_body(html_notice(officer_name, craft, tide))

      # endregion: reply-to-2

      {:ok, email}
    end
  end

  defp fetch_officer(name) do
    case Map.fetch(@officers, name) do
      {:ok, email} -> {:ok, email}
      :error -> {:error, :unknown_officer}
    end
  end

  defp text_notice(officer, craft, tide) do
    "#{officer}: the Guayas #{tide} window clears #{craft} for the mangrove hop."
  end

  # region: sigil-h-2
  # focus: ~H
  defp html_notice(officer, craft, tide) do
    assigns = %{officer: officer, craft: craft, tide: tide}

    ~H"""
    <p id="tide-mail">
      {@officer}, the Guayas <strong>{@tide}</strong> window clears
      the {@craft} for the mangrove hop.
    </p>
    """
    |> Phoenix.HTML.Safe.to_iodata()
    |> IO.iodata_to_binary()
  end

  # endregion: sigil-h-2
end
