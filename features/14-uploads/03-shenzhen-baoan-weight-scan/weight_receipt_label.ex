# region: string-chars
# focus: to_string
defimpl String.Chars, for: PhoenixMultivitamin.ShenzhenWeightReceipt do
  def to_string(receipt), do: "#{receipt.filename} · #{receipt.kilograms} kg"
end

# endregion: string-chars
