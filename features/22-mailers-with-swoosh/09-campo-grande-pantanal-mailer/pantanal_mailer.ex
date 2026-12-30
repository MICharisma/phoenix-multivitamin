# Mailers with Swoosh · 09 · Campo Grande Pantanal mailer
#
# Teaches:
# - A single delivery function for both the caller and a background task

defmodule PhoenixMultivitaminWeb.CampoGrandePantanalMailer do
  @moduledoc false
  import Swoosh.Email

  alias PhoenixMultivitamin.Mailer

  def build_wetland_brief(ranger, craft, lagoon) do
    new()
    |> to({ranger, "#{slug(ranger)}@sbcg.gov.br"})
    |> from({"Campo Grande Pantanal desk", "pantanal@sbcg.gov.br"})
    |> subject("Pantanal brief · #{lagoon}")
    |> text_body("#{ranger} lifts the #{craft} over #{lagoon} at first light.")
  end

  # region: mailer-deliver-1
  # focus: Mailer.deliver
  def deliver_now(ranger, craft, lagoon) do
    email = build_wetland_brief(ranger, craft, lagoon)

    case Mailer.deliver(email) do
      {:ok, meta} -> {:ok, email, meta}
      {:error, reason} -> {:error, reason}
    end
  end

  # endregion: mailer-deliver-1

  defp slug(name), do: name |> String.downcase() |> String.replace(" ", "-")
end
