# pepega-bot

To install dependencies and generate the Prisma client:

```bash
pnpm install
pnpm generate
```

To run (secrets come from Doppler):

```bash
pnpm dev
```

`pnpm typecheck` runs the TypeScript check. Render builds with
`pnpm install && pnpm prisma generate` and starts with `bun start`.

To run it on a VPS instead, see `deploy/` here and the runbook in
the frontend repo's `deploy/README.md`. Only one copy of the bot may run at a
time.

This project was created using `bun init` in bun v1.1.24. [Bun](https://bun.sh) is a fast all-in-one JavaScript runtime.

## Queue backend

`QUEUE_BACKEND` (`redis` or `do`) and `REALTIME_BACKEND` (`pusher` or `do`)
must match the frontend. With `do`, also set `QUEUE_WORKER_URL` and
`QUEUE_WORKER_SECRET`. See the frontend repo's `queue-worker/README.md`.
