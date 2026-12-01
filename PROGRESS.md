# Starlane big update: progress (branch feature/big-update)

## Done and tested in the browser
- Jump removed. Barrel rolls, loops and portals were added, then removed again at your request
- A stream of particles flows from the ship into the next ring (the guide hoops were removed); next ring pulses
- Finish gate: checkered disc, FINISH banner, gold marker, final-stretch toast (light pillars removed)
- Autopilot: faster (~480 km/h average), 12/12 gates hit; no auto-fire (stops coin farming)
- Warp drive (Space/Q, B on controller, HUD button)
- Time Trial: longer tracks (11-13 km) with one or two 2 km warp zones; warp only unlocks after the green ring and runs until just before the straight ends
- Faint sky-tinted speed lines, zoom blur and stronger FOV on acceleration; inward lines and vignette on braking
- Engine sounds: recorded accelerate / decelerate clips in sfx/ (Epidemic Sound), driven by acceleration and braking;
  the built-in engine hum, wind and synthesised ignition are removed
- Warp sounds: charge-up clip on pressing warp, warp-drive clip stretched to the warp's length (synthesised warp sounds removed)
- Music: slower, darker cinematic score (76 bpm, i–bVI–iv–V, string pads, cello pulse, booms and toms)
- Boost: fold-out boost pods that deploy, ignite and fire their own exhaust; main flames no longer stretch
- Ship classes (Striker / Wraith / Bulwark), 8 upgrades x 12 tiers, parts bolt on in the hangar
- Explore mode: 5 planets, atmospheres (sky hazes to the planet's colour), stations, drones that fight back,
  "coming soon" cards for landing, docking and shooting stations, labels hidden behind planets
- Touch auto-fire at locked targets (tested with emulated touch)
- Currency is now the Lane Chip (gold hex token with a glowing core); the other designs and the picker are removed

## Fixed after the WIP checkpoint
- "Can't shoot in Explore" was the ship stuck inside a station's collision zone, which also absorbs shots.
  Stations now deflect you along the hull instead of trapping you.
- Drone aim tightened (2-7 m error); they now land hits.
- Planet atmosphere colour was being overwritten by the atmosphere mesh, so the haze never tinted.
- Haze toned down so low flight doesn't white out; city lights are finer and dimmer.
- "Coming soon" card is centred.

## Left to do
1. Test on a real iPad, and test the multiplayer collision toggle with two devices.
2. Push the branch and merge to main (only when asked).
Not started (on hold): login/accounts, monetisation, leaderboards.
