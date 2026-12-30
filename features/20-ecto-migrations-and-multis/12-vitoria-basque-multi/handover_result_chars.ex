# Ecto migrations and multis · 12 · Vitoria Basque multi
#
# Teaches:
# - String.Chars lives in its own file from the struct

# region: string-chars
# focus: defimpl
defimpl String.Chars, for: PhoenixMultivitamin.VitoriaHandoverResult do
  use Gettext, backend: PhoenixMultivitaminWeb.Gettext

  def to_string(%PhoenixMultivitamin.VitoriaHandoverResult{
        bay: bay,
        receipt_code: code,
        souls: souls
      }) do
    count = ngettext("%{count} soul", "%{count} souls", souls)
    "#{bay} · #{code} · #{count}"
  end

  # endregion: string-chars
end
