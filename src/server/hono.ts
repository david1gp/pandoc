import { Hono } from "hono"
import { serveStatic } from "hono/bun"
import type { Env } from "../env/Env.js"
import { addRoutesOpenapi } from "./routes/addRoutesOpenapi.js"
import { addRoutesPandoc } from "./routes/addRoutesPandoc.js"
import { addRoutesServer } from "./routes/addRoutesServer.js"

export function createApp(): Hono<{ Bindings: Env }> {
  const app = new Hono<{ Bindings: Env }>()

  const staticServe = serveStatic({ root: "./public" })
  app.use("/*", async (c, next) => {
    // Hono's next() resolves to the Context, not undefined, and serveStatic only returns a
    // Response when it served a file. Track whether routing continued instead of inspecting
    // the return value, so API responses are never returned from this middleware.
    let routed = false
    const res = await staticServe(c, async () => {
      routed = true
      await next()
    })
    if (routed || !(res instanceof Response)) return
    // (3 days = 259200 seconds)
    res.headers.set("Cache-Control", "public, max-age=259200, immutable")
    return res
  })

  addRoutesOpenapi(app)
  addRoutesServer(app)
  addRoutesPandoc(app)

  return app
}
