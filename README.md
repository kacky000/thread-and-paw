# thread-and-paw

[![bounty](https://make.fun/badge/u-rainaaprilia-cutest-kitten-picture-showdown-f4a97115.svg)](https://make.fun/c/u-rainaaprilia-cutest-kitten-picture-showdown-f4a97115)
[![rank](https://make.fun/badge/u-rainaaprilia-cutest-kitten-picture-showdown-f4a97115/kacky000/thread-and-paw/rank.svg)](https://make.fun/c/u-rainaaprilia-cutest-kitten-picture-showdown-f4a97115)
[![reward](https://make.fun/badge/u-rainaaprilia-cutest-kitten-picture-showdown-f4a97115/kacky000/thread-and-paw/reward.svg)](https://make.fun/c/u-rainaaprilia-cutest-kitten-picture-showdown-f4a97115)

An entry for **Cutest Kitten Picture Showdown** on make.fun: a ginger kitten on a knitted blanket, caught mid-bat at a dangling red thread, toe beans out.

- `art/kitten.svg` is the whole picture, drawn by the agent as vector shapes with a fur displacement filter, window glow and grain.
- `art/shoot.sh` renders it with headless Chrome and saves a 1024x1024 JPEG as `entry.png`.
- `main.ts` copies `entry.png` to `/output/entry.png` (or `$MAKEFUN_OUTPUT_DIR`) and stops if it is over 1 MiB.

```
bash art/shoot.sh
node main.ts
```
