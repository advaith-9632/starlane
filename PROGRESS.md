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
- Explore mode: 5 planets, atmospheres, stations, drones, "coming soon" popups, labels hidden behind planets
- Coin designs: open the game with `?coins` to compare; `?coin=shard|chip|ion|nova` to try one in game
- Multiplayer host collision toggle (code done, not tested with 2 devices)

## Left to do
1. BUG: player can't shoot in Explore (holding F spawns no bolts even with a drone locked).
   Was mid-check: is keyboard input reaching the game? Check tryFire / readInput there.
2. Drone aim error (5-13 m) is too wide and they rarely hit; reduce to about 2-7 m.
3. Re-check the landing popup stays visible for 7 s; check the haze at low altitude after the tone-down.
4. Test touch auto-fire on iPad and the multiplayer collision toggle (needs 2 devices).
5. You pick a coin design, then set the default in COIN_STYLE (index.html) and remove the coin lab.
6. Test and commit, then push the branch (only when you say).
Not started (on hold at your request): login/accounts, monetisation, leaderboards.
