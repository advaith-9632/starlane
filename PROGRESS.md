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

## Dec 2026: touch warp, graphics, mouse, countdown
- Touch: separate Warp drive pad above the pedals (movable like the others); hidden in Time Trial outside a warp zone.
- Graphics setting: Auto / High / Balanced / Low / Lowest (render scale, bloom, FXAA) + FPS counter. Auto steps down under
  50 fps and steps back up and stops if a step didn't help (frame-rate capped browsers).
- Mouse steering via pointer lock, with a free-cursor fallback when pointer lock is refused.
- 3-2-1 countdown was invisible when the OS has animations turned off (prefers-reduced-motion): the .01 s pop animation
  ended on its opacity:0 keyframe. Now no animation in that case.

## Dec 2026: Google sign-in and cloud saves
- New Supabase project "Starlane" (xkifjusmjehfmwizlvvm) and Google Cloud project "Starlane" (starlane-516412), separate from the old dashboard's.
- `saves` table (one jsonb row per player, RLS own-row only, server-set updated_at), `delete_my_account()` RPC.
- Redirect sign-in (Google's FedCM button failed silently in the preview pane). Upload 6 s after changes; pull on boot and when the tab
  regains focus in the menu; newer change wins if both sides changed; pick dialog when guest progress meets an existing save.
- Tested on localhost: sign-in, upload, fresh-device restore, pick dialog, change from another device, anon can't read/write/delete.
  Not tested: sign-out and delete account (would sign the user out), real second device, the live site.
- Payments/cosmetics shop on hold by the user's request.

## Dec 2026: friends + cockpit streaks
- Cockpit: the cockpit (layer 5) is drawn white into a 1/3-res mask each frame while streaks or blur are on; the finishing
  pass skips streaks, warp blur and warp tint where the mask is set. Added a floor and under-dash panel (wide FOV showed space below the dash).
- Friends: supabase/friends.sql. Usernames (case-insensitive unique), request_friend() RPC (mutual requests auto-accept), only the
  status column of friendships is updatable, presence heartbeat ~1/min (activity, room, course), best_times via submit_time() keeping
  the faster time. Tested locally with a temporary test_pilot player (deleted afterwards): requests, accept, online status, Try it,
  friends' times, and that rewriting friendships, inserting them directly, spoofing presence and seeing non-friends' data all fail.
  Not tested: Join into a real room (MQTT doesn't run in the preview), two real people.

## Dec 2026: ship designs, boost rigs, warp rig
- buildHull split into class bodies (bodyStriker/Wraith/Bulwark), wing builders per shape kind (plan/cross/halo/twin/raptor/scythe),
  boost rigs (rigPods/rigHalo/rigRack, common nozzle interface) and buildWarpRig (spring-driven arms, coils, tip flashes, arcs).
- warpRing removed. Warp FOV: smoothstep +60 (cockpit +46) over the charge, cubic snap back in 0.4 s with a small zoom-in dip.
- Bug found while testing: Color.lerp with a Vector3 gave NaN colours, and bloom spread the NaN to a black screen. Use Color temps.
- Test flights earned coins on the signed-in account; reset to 0 afterwards.

## Dec 2026: phone HUD + resizable touch buttons
- Touch control sizes use calc(base * --pk * --s): --pk is .78 on phones (max-width 600 or max-height 500), --s is the
  per-button size saved in settings.touchSize[layout][id] (60-170%). Edit mode: tap a control to select it, slider resizes it.
- Phone media query shrinks the HUD (icons 34px, timer 23px, speed 30px, map 92px, bars 132px). Portrait: timer below the
  top buttons, speed readout raised above the touch buttons.

## Dec 2026: free flight, loops, class power-ups, staff accounts
- ship.q quaternion attitude (syncShipAxes / setShipDir), yaw/pitch about local axes, auto-level to course frame up
  (explore: world up) when not climbing. MP/ghost send Euler YXZ of the render quaternion (ship.eul).
- Course.pushLoop: vertical loop R=150 drifting 72 m sideways; loop segs use parallel-transported up, blended back to
  sky-up on the exit. Trial: 1-2 loops from a separate seeded stream, clear of warp zones. Local bests key -> best5.
- Power-ups: powerEffect(type) per class; new crystal+gimbal look tinted by effect. Bulwark surge: vmax x1.18.
- Power upgrade 0.018 -> 0.058 per level; SPEED_CAP 1500 km/h outside warp.
- Touch opacity (settings.touchAlpha -> --ta on #touch). MP name = username when signed in (read-only field).
- Staff: supabase/staff.sql (staff table, my_role() RPC, admin-only add/remove developers). Staff-only cosmetics
  hidden/stripped for everyone else (White glow refunded 100 coins). Not tested: signing in as the admin Gmail
  (the preview browser is signed in with the school account).

## Dec 2026: loop safety + staff ships
- Course.loopPaths (sampled loop circle + straights) and blockedByLoop() keep tunnel rocks and obstacles off loops
  (checked 6 courses / 10 loops: 0 rocks in path). loopMarks drive a LOOP banner, a HUD countdown and loop assist
  (autopilot climb x0.7, turn x0.45 blended into your input inside a loop).
- Staff ships: phantom (developer) and sovereign (admin) with their own bodies and boost rigs (rigPhase, rigOrbit);
  staff shapes trident and starburst; allowed() handles staff:true vs staff:'admin'. Staff fx: Afterimages (5 cloned
  ghost hulls) and Victory rolls (doTrick). Dev switches in the account panel, reachable from the pause menu.
- Touch minimap moved below the coin counter.

## Dec 2026: warp under loops, pricier upgrades, new address
- Lane warp aims past a loop at its exit straight; finishProjection maps progress past the loop's foot onto the exit
  (game.loopSkip). During a warp and 1.2 s after (ship.warpShield) rocks are smashed (smashRock) and no damage is taken.
- tierCosts(total): ratio 1.28, Boost tank maxes at 10,000 (others 6,000-11,000). Sun core/halo dimmed ~35%.
- Moved to starlanegame.pages.dev (starlane.pages.dev was taken). Cloudflare Pages project starlanegame, auto-deploys
  main. github.io forwards there with #move= carrying guest profile/settings/binds. Supabase + Google branding updated.

## Left to do
1. Test on a real iPad, and test the multiplayer collision toggle with two devices.
2. Push the branch and merge to main (only when asked).
Not started (on hold): login/accounts, monetisation, leaderboards.

## Dec 2026: Sovereign redesign, tiered shapes, staff cosmetics
- Sovereign rebuilt as a slim lathe needle (gold chines, collar, swept dorsal blade, twin tucked engines). Stats are the best of
  any class: agility 1.5, speed 1.14, acc 1.3, boostAcc 1.3, shield 1.45, armor 0.6, R 1.8, mass 1.9, crush. No bolt-on upgrade
  parts; warp arms hidden until the drive charges (B.tuck). Boost rig is rigLances (four gold lances that telescope out and fan into an X).
- Sonic boom removed (vapour cone, shock rings, updateSonic, the ignition boom).
- Victory rolls: TRICKS table (aileron, barrel, fourPoint, hop, corkscrew, pirouette, wave), random each time, never the same
  twice in a row, random direction, doubled at the finish (wave excluded there). Offsets move SHIP.hullG; yaw/pitch/roll go on shipRoot.
- Staff paints with finishes via paintMat(): obsidian, midnight (clearcoat), royal, rosegold, titanium (metal), opal (iridescent), magma (emissive).
  Staff glows: solar, plasma, inferno, ice, emerald, and animated aurora / heartbeat (applyTrim re-runs for any string trim).
- Shape tiers (SHAPE_TIERS): common Dart 0 / Manta 400 / Needle 400 / Arrow 700; rare Halo 1500 / Raptor 1500 / Trident 2000 / Swallow 2200;
  epic Twin 5000 / Starburst 6000 / Gull 7500; legendary Phoenix 15000 / Seraph 22000 (+ staff Cross, Scythe). Hangar groups them with tier colours.
- settings.autoFireDesk (default off): auto-fire for keyboard, mouse and controller. Autopilot never auto-fires.
- Tested in the preview with a faked admin role: every class x shape and every new paint builds without errors, tricks vary,
  boost lances deploy, PC auto-fire shoots locked rocks. Not tested: signed in as the real admin, iPad.

## Dec 2026: warp on rails
- On a track the warp no longer steers (it overshot bends and loops at 2500 km/h). warpRail() moves the ship along the lane by
  distance; from 220 m before a loop to 220 m after it, it flies a straight chord under the loop. Any offset from the lane eases away,
  the exit waits until a chord is finished, and you leave lined up with the lane. game.loopSkip steering is gone.
- Tested in Cruise: warped from 700 m before a loop, crossed it on the chord, dropped out 2.2 m from the lane centre, aligned, still on track 2 s later.

## Dec 2026: Sovereign v3, no victory rolls, loop speed
- Victory rolls removed (TRICKS, doTrick, staff effects section); no staff effects remain.
- Sovereign rebuilt after the user's reference picture: twin pontoons (pontoonGeo) with a cockpit pod between them on two pairs of arms,
  three engines, no gold anywhere (goldMat removed). Upgrade parts and warp rig are back like every other ship. Lances are metal, at the pontoon tails.
- Loops: inside a loop (from 90 m before) boost gives no push and speed eases to LOOP_SPEED (630 km/h). Tested in Cruise: entered at 1300 km/h,
  settled to ~630, stayed on the lane.
- Time Trial: at most one loop per course (the seeded stream still draws the old roll, so loop positions don't shift).

## Dec 2026: warp as one curve, no boost flash, more skies, Sovereign v4
- Track warp: planWarp() builds one cubic curve from the ship to the lane ~2 km on (Trial: warp straight end - 40 m; never inside a loop,
  so it passes under). warpRail() follows it by distance with orientation from the curve tangent (no per-frame track frames, so no spinning).
  Jump ends WARP_EXIT (260 m) before the end, the exit ends exactly on the lane, then game.postWarp gives 1.6 s of fading lane steering.
  partRocks() shoves rocks out of the path (instance matrices moved) instead of smashing them; background rocks in the way fade out.
  Explore warp unchanged. Tested: started 40 m off the lane 900 m before a loop, ended 1.9 m from the lane, 3.7 m off 2.5 s later.
- Boost ignition: no white flash sprite, softer trim-coloured sparks.
- Skies: Verdant Rift, Solar Forge, Deep Abyss; staff-only Singularity and Synthwave (staff:true, hidden from the picker and E-cycle for others,
  reset to sky 0 by enforceExclusive).
- Sovereign v4 after the user's second reference: arrowhead racer (faceted lathe spine, forward-swept prong blades, intakes, dark insets, canted fins).

## Dec 2026: Albatross
- Admin-only legendary shape (kind gull2, staff:'admin'): longer gull, upswept outer wing with glowing edges, pod and canards at the bend,
  drooping tip winglet; outer wing lifts and winglet tucks on boost. Hangar shows ADMIN instead of DEV on admin-only items.
- Albatross boost: every wing joint swings back to level so the wing lies flat at the same length (fins can carry userData.st for a scale.x stretch, unused).

## Dec 2026: finish replay
- After the finish the ship used to fly on past the end of the track with the HUD still up. Now, 0.9 s after crossing the line, the run's
  recording (game.rec) plays back on a loop under the results (replayStep instead of physics, cinematic camera, HUD hidden, REPLAY tag,
  best ghost synced to the replay clock). Leaving the finished state stops it. Tested: finish, replay loop, Retry restores the HUD.
- Cinematic camera (menu, camera mode 3, finish replay) is now one unbroken follow shot: ~38 m back and ~10 m up, drifting slowly from
  one side through behind to the other (~90 s cycle), offset / heading / look target all smoothed, lifts clear of rocks. No more cuts.
  Measured over 12 s: largest per-50 ms change 0.14 m in offset and 1.2 degrees in angle.
- Loop speed: LOOP_SPEED raised to 750 km/h, and boost now pushes inside a loop up to that cap (before, no boost inside meant speed sagged
  to ~550). Tested: entered at 1370 km/h, held 745-756 km/h round the loop on boost, stayed on the lane.
- Cinematic camera v2: the look target used to lag ~60 m behind a boosting ship, so it slid out of frame. Now the camera looks straight at
  the ship, sits ~55 m away ahead of it, swinging slowly from front-left round the front to front-right, with its offset relative to the ship
  (so speed can't leave it behind). Tested at 1368 km/h: ship within 7 degrees of centre, 40-62 m away.
- Keys: each action now has up to three keys (BIND_SLOTS). IJKL added as defaults (I climb, K dive, J left, L right) next to the arrows and
  WASD; saves older than bindsV 3 get them in a free slot unless the key is already used. Key buttons narrowed to 64px to fit three.

## Dec 2026: preset tracks, leaderboards, invites, clearer loops
- TRACKS SL01-SL12 with fixed skies (cycleEnv blocked during a preset run). Tracks panel (track_leaders for record holders),
  trial panel and results show track_top + track_rank. submit_track_time only accepts SL01-SL12, keeps the faster time.
  Tested with a temporary 9:59.00 on SL12 (deleted afterwards): post, rank, leaders, slower time ignored, bad track refused.
- Invites: mpFriends list in the multiplayer screen (Join / Invite / Make room + invite), pollInvites every 8 s, #inviteBox
  card. Non-friend invites refused by RLS. Not tested end to end (needs two accounts).
- Loops: nearLoopFoot() keeps rings 170 m clear of both feet; one orange 'loop' gate 25 m before the circle; marker
  'LOOP ↑', orange guide trail.
- Power-ups: cyan (shields) / violet (speed), core 3.0 and rings 5.0/4.1, grab radius 15 m, drift in from 42 m.
- Autopilot (cruise): coins hidden, not collected, addCoins blocked (rings pay nothing).

## Dec 2026: live timing + record ghost
- #timing panel: ghostClock() projects every frame of a recorded run onto the course once, clockTimeAt() gives the time
  that run reached ship.s; gap = raceT - that. Sectors from split gates + finish: purple < record sector, green <= PB
  sector (stored per course in sect5:<code>), else yellow. Works on every Time Trial; "vs record" only on set tracks.
- Record ghost: submit_track_run stores splits + ghost (10 Hz ints, positions 0.1 m, angles 0.01 rad, with cls/hull/paint;
  ~22 KB for 88 s). track_record_run returns the fastest run that has a ghost. Built with the holder's own ship, violet
  see-through, name tag. Toggle on the track screen (settings.recGhost). Hidden when the record is your own.
- Only improvements are uploaded. Times posted before this update have no ghost, so until someone sets a new best the
  ghost (and purple sectors) may come from a slower run than the #1 time.
- Tested with a synthetic 88 s record on SL01 (deleted afterwards): gaps within 0.01 s, sectors purple/green as expected.
  Not watched in a live run (the preview pane was hidden).

## Dec 2026: penalties in sectors, solid asteroids
- Crossing a ring now first resolves every earlier unresolved ring as missed, so a skipped ring's 2 s lands in its own
  sector (before, the penalty only came 140 m later and could fall in the next sector, giving fake purple/green).
  Missed rings' positions (game.missS) are saved with your best (best.miss) and in uploaded ghosts (meta.miss); the live
  gap is now raceTime() - (ghost time + 2 s per ring that run had missed by this point). Older records have no list.
- Asteroids: collision used min(scale)*0.95, but the mesh is an icosphere displaced up to +/-40% and stretched per axis,
  so 76% of big rocks' surface was outside it. rockReach() inverts the rotation/scale and evaluates the same displacement
  as rockGeo, matching the mesh to 0.0% at its vertices; collide() pushes to that surface. Rocks with reach > 14 m are
  also checked from every built segment (seg.big), since they can sit near track that bends back. partRocks uses reach.
  Tested: 5 skipped rings counted before the split (+10 s in sector 1); ship placed 59.6 m into a bump (old ball 45.1 m)
  was pushed to 61.6 m.
