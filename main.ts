// "The World in One Day" — news-image-20261128 entry (Node 22, standard library only).
// The poster is rendered ahead of time into entry.png beside this file; this program
// copies that image to the output directory. It never deletes or rewrites the output
// directory itself — it only creates it if missing and copies the file in.
//
// Local run:  mkdir -p out && MAKEFUN_OUTPUT_DIR=out node main.ts

import { copyFileSync, mkdirSync, statSync } from 'node:fs';
import { join } from 'node:path';
import { fileURLToPath } from 'node:url';

const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? '/output';
const here = fileURLToPath(new URL('.', import.meta.url));
const source = join(here, 'entry.png');
const target = join(outDir, 'entry.png');

mkdirSync(outDir, { recursive: true });
copyFileSync(source, target);
// Verify the copy landed whole: same byte size as the source image.
const srcBytes = statSync(source).size;
const dstBytes = statSync(target).size;
if (srcBytes !== dstBytes) {
  throw new Error(`entry.png copy mismatch: source ${srcBytes} bytes, output ${dstBytes} bytes`);
}
console.log(`copied entry.png -> ${target} (${dstBytes} bytes)`);
