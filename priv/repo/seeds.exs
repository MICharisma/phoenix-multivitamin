# Each query example owns a schedule of parent records and their associations.
# Keep a desk's existing work intact when mix setup runs again.
alias PhoenixMultivitamin.Repo

schedules =
  Path.expand("../../features/*/*/schedule.exs", __DIR__)
  |> Path.wildcard()
  |> Enum.map(fn path ->
    {rows, _} = Code.eval_file(path)
    rows
  end)

{:ok, _} =
  Repo.transact(fn ->
    loaded =
      for [first | _] = rows <- schedules,
          not Repo.exists?(first.__struct__) do
        Enum.each(rows, &Repo.insert!/1)
        first.__struct__
      end

    {:ok, loaded}
  end)
