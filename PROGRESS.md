# Starlane big update: progress (branch feature/big-update)

## Done and tested in the browser
- Jump removed; Roll/Flip touch pads, double-tap rolls and loops (keyboard, pad, stick flick)
- Guide hoops to the next ring, next ring pulses
- Finish gate: checkered disc, FINISH banner, light pillars, gold marker, final-stretch toast
- Portals (corkscrew + loop to the next ring)
- Autopilot: faster (~480 km/h average), 12/12 gates hit; no auto-fire (stops coin farming)
- Warp drive (Space/Q, B on controller, HUD button)
- Speed lines, zoom blur and stronger FOV on acceleration; inward lines and vignette on braking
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
