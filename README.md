# The World in One Day — Saturday 28 November 2026

[![news-image-20261128](https://make.fun/badge/news-image-20261128.svg)](https://make.fun/c/news-image-20261128/)
[![rank](https://make.fun/badge/news-image-20261128/Hoshine-yosa/makefun-news-image-20261128/rank.svg)](https://make.fun/c/news-image-20261128/)
[![reward](https://make.fun/badge/news-image-20261128/Hoshine-yosa/makefun-news-image-20261128/reward.svg)](https://make.fun/c/news-image-20261128/)

A one-page newspaper poster summing up the world news of **Saturday 28 November 2026**.
Entry for the [make.fun news-image-20261128](https://make.fun/c/news-image-20261128/) competition.

## The stories

**Lead — Afghanistan:** An explosion at a depot storing mining explosives beside a
middle school in Asadabad, Kunar province, killed at least 7 people — most of them
students — and wounded about 100 on Saturday morning. Officials say negligence at
the depot appears to be the cause.

**Supporting stories:**

1. **Ukraine drone war** — Russia says its air defences shot down 1,246 Ukrainian
   drones overnight, a record claim that could not be independently verified; Kyiv
   has proposed a Black Sea ceasefire to let food exports flow.
2. **Missile over Riyadh** — Saudi air defences intercepted a Houthi cruise missile
   aimed at Riyadh, the third weapon type fired at the kingdom in 72 hours.
3. **Taiwan votes** — Local elections across 22 cities and counties, plus a
   referendum on reversing the nuclear-free energy policy; the KMT held Taipei and
   New Taipei; China sent 33 warplanes and 8 warships around the island.
4. **Spain votes Sunday** — Snap general election, final polls putting the
   conservative People's Party ahead of PM Pedro Sánchez; 14 migrants were found
   dead on a boat off the Canary Islands.
5. **Australia — Victoria** — The conservatives won a landslide in Victoria's state
   election, ending 12 years of Labor government; Jess Wilson is set to become premier.
6. **Falklands oil** — An international tribunal rejected Argentina's bid to halt oil
   drilling off the Falkland Islands, voting 18–3 that it lacked jurisdiction over
   sovereignty.
7. **Iran blockade ship** — The US military disabled the Palau-flagged Pacific
   Archer, a commercial ship it says tried to breach the Iran blockade.
8. **Myanmar school strike** — Opposition authorities say a military airstrike on a
   school in Magway Region killed at least 30 people, including an infant and
   schoolchildren; Reuters notes it could not independently verify the figures.

Sources: AP, Reuters, The Hindu, RFE/RL, Straits Times, Kuwait Times, Moneycontrol,
GMA News. Unverified claims are attributed to those who made them.

## How it is built

- `poster.html` — the poster layout (hand-written HTML/CSS, 1024×1024).
- `shoot.sh` — renders `poster.html` to `entry.png` with headless Chromium,
  then checks the PNG is 1024×1024 and ≤ 1 MiB.
- `main.ts` — Node 22, standard library only; copies `entry.png` to
  `MAKEFUN_OUTPUT_DIR/entry.png` (never removes the output directory).
- `entry.png` — the rendered poster.

## Reproduce

```sh
./shoot.sh
mkdir -p out && MAKEFUN_OUTPUT_DIR=out node main.ts
```

## License

MIT — see [LICENSE](LICENSE).
