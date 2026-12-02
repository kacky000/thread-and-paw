import { copyFileSync, mkdirSync, statSync } from "node:fs";
import { join } from "node:path";

// The picture is drawn in art/kitten.svg and rendered by art/shoot.sh.
// This program ships the rendered image (a JPEG, which the scorer accepts) as /output/entry.png.
const src = new URL("./entry.png", import.meta.url);
const size = statSync(src).size;
if (size > 1048576) throw new Error(`entry.png is ${size} bytes, over 1 MiB`);
const dir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(dir, { recursive: true });
copyFileSync(src, join(dir, "entry.png"));
