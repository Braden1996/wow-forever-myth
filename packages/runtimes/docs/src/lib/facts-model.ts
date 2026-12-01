const OVERRIDE_KEY = /^\t\["([^"]+)"\] = /gmu;

export function countKinds(shapes: unknown): Record<string, number> {
  const counts: Record<string, number> = {};
  if (typeof shapes !== "object" || shapes === null) {
    throw new TypeError("api-shapes.json is not an object");
  }
  const categories: unknown[] = Object.values(shapes);
  for (const category of categories) {
    if (typeof category !== "object" || category === null) {
      throw new TypeError("api-shapes.json has a category that is not an object");
    }
    const entries: unknown[] = Object.values(category);
    for (const shape of entries) {
      const kind = typeof shape === "object" && shape !== null && "kind" in shape ? shape.kind : undefined;
      if (typeof kind !== "string") {
        throw new TypeError("api-shapes.json has a shape without a kind");
      }
      counts[kind] = (counts[kind] ?? 0) + 1;
    }
  }
  return counts;
}

export function overrideKeys(source: string): string[] {
  return [...source.matchAll(OVERRIDE_KEY)].map((match) => match[1] ?? "");
}

export function wrappedCount(kinds: Readonly<Record<string, number>>, callbacks: number): number {
  return (kinds["maybe"] ?? 0) + (kinds["record"] ?? 0) + callbacks;
}
