# Async assigns · 11 · Norilsk hoist exit

Clerk Gavril starts a hoist on a Mil Mi-26 at Norilsk. Choose **Simulate cable failure**
to see the linked task exit with `:hoist_cable_snap`. The LiveView exits too.
A fresh connection goes back to the ready screen.

**What it teaches**

- `Process.exit/2` inside `assign_async` is linked to the LiveView.
- The LiveView exits with `:hoist_cable_snap`; it is not a failed assign.

**Files**

| File | Role |
| --- | --- |
| [`hoist_exit_live.ex`](hoist_exit_live.ex) | Process.exit inside assign_async |
| [`hoist_exit_live_test.exs`](hoist_exit_live_test.exs) | Monitor the linked exit and reopen the drill |

**Try it**

From the repository root, after `mix setup`:

```sh
mix phx.server
```

Open
[/features/08-async-assigns/11-norilsk-hoist-exit](http://localhost:4000/features/08-async-assigns/11-norilsk-hoist-exit).

```sh
mix test features/08-async-assigns/11-norilsk-hoist-exit/hoist_exit_live_test.exs
```
