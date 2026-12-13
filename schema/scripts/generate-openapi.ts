import { writeFileSync, mkdirSync } from "node:fs";
import { dirname, resolve } from "node:path";
import { fileURLToPath } from "node:url";
import { stringify } from "yaml";
import { buildOpenApiDocument } from "../src/openapi.js";

const here = dirname(fileURLToPath(import.meta.url));
const outDir = resolve(here, "..");

const doc = buildOpenApiDocument();

mkdirSync(outDir, { recursive: true });
writeFileSync(resolve(outDir, "openapi.json"), JSON.stringify(doc, null, 2) + "\n");
writeFileSync(resolve(outDir, "openapi.yaml"), stringify(doc));

const pathCount = Object.keys(doc.paths ?? {}).length;
const schemaCount = Object.keys(doc.components?.schemas ?? {}).length;
console.log(
  `Wrote openapi.json and openapi.yaml — ${pathCount} paths, ${schemaCount} schemas.`,
);
