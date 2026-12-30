# Mailers with Swoosh · 09 · Campo Grande Pantanal mailer

Davi sends the Baía Grande wetland brief either through a synchronous
`Mailer.deliver/1` or a background task at Campo Grande.

**What it teaches**

- `start_async/3` lets the board show progress while the mailer runs. `handle_async/3` handles the result or exit.
- The standalone test uses `Task.async/1` and `Task.await/1`. The LiveView test uses `render_async/1` before checking the delivery mode.

**Files**

| File | Role |
| --- | --- |
| [`pantanal_mailer_live.ex`](pantanal_mailer_live.ex) | Sync/async board |
| [`pantanal_mailer.ex`](pantanal_mailer.ex) | Shared message and delivery function |
| [`pantanal_mailer_live_test.exs`](pantanal_mailer_live_test.exs) | Mode tags and asserts |

**Try it**

```sh
mix test features/22-mailers-with-swoosh/09-campo-grande-pantanal-mailer/pantanal_mailer_live_test.exs
```
