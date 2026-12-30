defmodule PhoenixMultivitaminWeb.ConnCase do
  @moduledoc """
  This module defines the test case to be used by
  tests that require setting up a connection.

  Such tests rely on `Phoenix.ConnTest` and also
  import other functionality to make it easier
  to build common data structures and query the data layer.

  Finally, if the test case interacts with the database,
  we enable the SQL sandbox, so changes done to the database
  are reverted at the end of every test. If you are using
  PostgreSQL, you can even run database tests asynchronously
  by setting `use PhoenixMultivitaminWeb.ConnCase, async: true`, although
  this option is not recommended for other databases.
  """

  use ExUnit.CaseTemplate

  using do
    quote do
      # The default endpoint for testing
      @endpoint PhoenixMultivitaminWeb.Endpoint

      use PhoenixMultivitaminWeb, :verified_routes

      # Import conveniences for testing with connections
      import Plug.Conn
      import Phoenix.ConnTest
      import PhoenixMultivitaminWeb.ConnCase
    end
  end

  @doc "Load the same local schedule as mix setup into this test's sandbox."
  def insert_schedule!(folder) do
    {rows, _} = Code.eval_file("schedule.exs", folder)
    Enum.each(rows, &PhoenixMultivitamin.Repo.insert!/1)
  end

  setup tags do
    PhoenixMultivitamin.DataCase.setup_sandbox(tags)
    {:ok, conn: Phoenix.ConnTest.build_conn()}
  end
end
