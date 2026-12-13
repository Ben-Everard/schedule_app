import { z } from "zod";
import { extendZodWithOpenApi } from "@asteasolutions/zod-to-openapi";

// Extend zod with the `.openapi()` method. Must run once, before any schema
// that uses `.openapi(...)` is defined. All schema modules import `z` from here
// (never from "zod" directly) so the extension is guaranteed to be applied.
extendZodWithOpenApi(z);

export { z };
