import { describe, expect, test } from "bun:test"
import * as v from "valibot"
import { isPandocInputFormat } from "../client/pandocFormatsInput.js"
import { pandocFromFileTextBodySchema } from "../client/pandocFromFileTextBodySchema.js"

describe("Pandoc input formats", () => {
  test("accepts PPTX as a real Pandoc text input reader", () => {
    expect(isPandocInputFormat("pptx")).toBe(true)
    expect(
      v.safeParse(pandocFromFileTextBodySchema, {
        fileBase64: "UEs=",
        inputFormat: "pptx",
        outputFormat: "markdown",
      }).success,
    ).toBe(true)
  })
})
