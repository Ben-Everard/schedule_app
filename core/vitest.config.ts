import { defineConfig } from "vitest/config";
import { fileURLToPath } from "node:url";

// Point the schema package import straight at its TypeScript source so Vitest
// transforms it (instead of treating the workspace symlink as an opaque,
// untransformed node_modules dependency).
const schemaSrc = fileURLToPath(
  new URL("../schema/src/index.ts", import.meta.url),
);

export default defineConfig({
  resolve: {
    alias: {
      "@local-house/schema": schemaSrc,
    },
  },
  test: {
    include: ["test/**/*.test.ts"],
  },
});
