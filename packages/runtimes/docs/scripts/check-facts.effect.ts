import { strictEqual } from "node:assert";
import { readdirSync, readFileSync } from "node:fs";
import { join } from "node:path";

import { facts } from "../src/lib/facts.ts";
import { LIBRARY_SOURCE } from "../src/lib/paths.ts";

const plain = ["Api", "Widgets"]
  .flatMap((folder) =>
    readdirSync(join(LIBRARY_SOURCE, folder)).map((file) => readFileSync(join(LIBRARY_SOURCE, folder, file), "utf8")),
  )
  .flatMap((source) => Array.from(source.matchAll(/^function Wrappers\.(\w+)\(/gmu), (match) => match[1] ?? ""))
  .filter((name) => !/(?:Into|Async)$/u.test(name));

strictEqual(facts.wrapped, plain.length + facts.overrides.callbacks, "wrapper counts match the generated library");
strictEqual(facts.reviewed, facts.overrides.results + facts.overrides.loads + facts.overrides.callbacks);
