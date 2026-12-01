/// <reference types="bun" />

import { describe, expect, test } from "bun:test";

import { countKinds, overrideKeys, wrappedCount } from "./facts-model.ts";

describe("countKinds", () => {
  test("counts every shape's kind across both categories", () => {
    const shapes = {
      functions: { A: { kind: "maybe" }, B: { kind: "void" }, C: { kind: "maybe" } },
      widgetMethods: { "Frame:D": { kind: "record" } },
    };
    expect(countKinds(shapes)).toEqual({ maybe: 2, void: 1, record: 1 });
  });

  test("rejects a shape without a kind", () => {
    expect(() => countKinds({ functions: { A: {} } })).toThrow("without a kind");
  });
});

describe("overrideKeys", () => {
  test("reads the quoted keys of an override table", () => {
    const source = '\t["C_AddOns.LoadAddOn"] = {\n\t\terror = "value",\n\t},\n\t["C_Timer.After"] = { x = 1 },\n';
    expect(overrideKeys(source)).toEqual(["C_AddOns.LoadAddOn", "C_Timer.After"]);
  });
});

describe("wrappedCount", () => {
  test("wrapped counts maybe and record shapes plus callback overrides", () => {
    expect(wrappedCount({ maybe: 3, record: 2, void: 9 }, 1)).toBe(6);
  });
});
