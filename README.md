# Starlane

A slow, good-looking space flight game that runs in the browser on desktop, iPad and with a controller.

Fly freely in 3D through open space. The route is marked by glowing rings, a drifting stream of light and a tunnel of asteroids, but you can wander anywhere.

## Modes

- **Cruise**: an endless route with no clock. Autopilot flies the lane at full speed, threads the rings, dodges rocks, picks up coins and boosts on straights.
- **Time Trial**: a long random course (about 11 to 13 km) with one or two warp zones. Each missed ring adds 2 seconds. Your best run is saved on the device and replays as a ghost. Every course has a short code you can share to race the same one. The finish gate has a checkered disc and a FINISH banner. When you cross it, the game cuts to a replay of your run (with your best-run ghost alongside), filmed by the cinematic camera and looping behind the results.
- **Explore**: no track. Five planets with atmospheres you can dive into, orbital stations, shipyards, listening posts and drones that shoot back. Landing and docking show a "coming soon" card for the story game.
- **Race friends**: one person creates a room and shares the 4-letter code; everyone else joins on their own device and races the same course live. The host can turn on ship-to-ship collisions.
- **Hangar**: pick a ship class, buy upgrades, weapons and looks.

## Ships and upgrades

- **Striker** (medium): the original feel.
- **Wraith** (light): slimmer and much more agile, but thin shields and rocks hurt more.
- **Bulwark** (heavy): bigger and much slower to accelerate (including on boost), slower to turn and a lower top speed, with tougher shields than the Striker. It smashes straight through any asteroid smaller than about 22 m.
- Eight upgrades (engine, boost power, boost tank, shield, hull plating, thrusters, gun feed, coin magnet), each with 12 tiers. Every tier bolts a new part onto the hull, and you see it clunk into place in the hangar.

## Things in space

- **Rings** recharge a little shield and boost. **Speed rings** (with arrows) fire you forward. The ring you're heading for glows brighter and pulses, and a bright stream of particles flows from your nose into it.
- **Asteroids** have health based on their size. Your guns lock on to the rock in front of you automatically; small ones also break if you ram them at boost speed, at a cost to your shield.
- **Shield**: crashing drains it. At zero you get a hull breach and stall for a moment.
- **Pickups**: Lane Chips (the currency: gold hex tokens with a glowing core), shield cells (green) and overdrive (orange, unlimited boost for 5 seconds).
- **Boost** locks out when you run it dry and comes back once it refills to 30%. When you boost, two boost pods swing out from the wing roots on struts, lock in place and ignite with a flash and a shove, then fire their own blue-white exhaust with shock diamonds while the engine petals flare and the dorsal vanes lift. Let go and they cut out and fold back in.
- **Warp drive** (Cruise and Explore): spools up, punches you forward at warp speed for a few seconds, then drops out. On a track the whole jump is one smooth, nearly straight line from where you are to a point on the lane about 2 km ahead (in a Time Trial, the end of the warp straight). It never ends inside a loop, so it just passes under them. Rocks in the way are shoved aside as if the drive tears a hole through space, you drop out on the track pointing down it, and the lane steers you for a moment afterwards while you take over.
- **Warp zones** (Time Trial): a long dead-straight section that starts with a green WARP ZONE ring. Warp only works once you've flown through that ring, once per zone, and it cuts out just before the straight ends. Like DRS, trigger it the moment it unlocks: the earlier you warp, the longer you stay at warp speed.

**Sound**: the music is a slow, cinematic score generated live in the browser (strings, a low pulse, booms and war drums in races). The only engine sounds are two recorded clips from `sfx/` (`accelerate.mp3` and `decelerate.mp3`, from Epidemic Sound), which play when you speed up and slow down. The warp drive has two more clips: a charge-up that starts the moment you press warp, and a warp-drive sound that is slowed down to last exactly as long as the warp.

There are twelve skies: Nebula Drift, Amber Reach, Glacier Belt, Aurora Void, Crimson Giant, Ion Storm, Rose Quartz, Event Horizon, Coral Reef, Verdant Rift, Solar Forge and Deep Abyss, plus two staff-only ones (Singularity and Synthwave). Each has its own music key.

**Ship designs.** The class sets the body and the shape sets the wings, so every combination looks different:
- Striker: fighter fuselage with side intakes and two engines. Boost pods swing out on struts.
- Wraith: thin needle with a nose spike and one big engine. Boost is a ring that slides back on rails, spins up and fires a ring of exhaust.
- Bulwark: armoured box hull with a bridge, ram prow, side armour and four engines. Boost opens two roof doors and raises a four-tube rocket rack.
- Shapes come in four tiers, each much pricier than the last:
  - **Common**: Dart (free), Manta and Needle (400), Arrow (700): one-piece wings.
  - **Rare**: Halo (ring wing that turns when boosting) and Raptor (forward-swept wings, canards, twin tails) at 1,500, Trident (short delta plus two long forward booms) at 2,000, Swallow (forked, swept tail wings) at 2,200.
  - **Epic**: Twin hull (two outrigger hulls) at 5,000, Starburst (six blades in a star that turns when boosting) at 6,000, Gull (drooping inner wings, upswept outer wings with glowing tip pods) at 7,500.
  - **Legendary**: Phoenix (three swept feathers a side plus tail plumes, all with glowing edges; they spread when boosting) at 15,000 and Seraph (six curved glowing wings in three stacked pairs that fan open when boosting) at 22,000. Cross (four wings in an X) and Scythe (curved blades with glowing edges) are legendary too, but staff-only. Albatross is the admin's own legendary: a longer Gull with a tall upswept outer wing with glowing edges, a pod with canards at the bend and a winglet hanging off each tip. When you boost the wing unbends and lies flat, keeping the same length.

**Warp drive.** Four arms lie along the hull. While the drive charges they swing open and spin, their coils light one by one and arcs jump between the tips; when it fires they snap shut ahead of the nose with a flash. The view widens hugely during the charge (about 75° to 135°) and slams back to normal as the jump starts.

**Flight.** There's no limit on climbing or diving: keep pulling up and you go right round. When you let go of climb/dive the ship rolls itself upright again (to the track's own up on a course, so loops flow). Time Trial courses have at most one loop-the-loop; Cruise has the occasional one. Coins are switched off (hidden, and rings pay nothing) while autopilot flies, so it can't farm. Going into a loop the ship eases off to 750 km/h, and boost can hold you at that speed but no faster, so it makes it round. An orange LOOP ring marks the way in (no other rings sit near either foot of a loop, so the way out can't be mistaken for it), a LOOP banner hangs over the track before it, the HUD counts down to it, and inside the loop the lane gently helps your climb and turn so holding up gets you round. Rocks are never placed in a loop's path. Top speed is capped at 1500 km/h outside warp, which a fully upgraded boost can now reach.

**Power-ups** (big crystals in spinning rings: cyan for shields, violet for speed, so they never look like the gold coins; you grab them from 15 m and they drift towards you) depend on your ship: Striker gets a shield cell or 5 s of overdrive, Wraith gets a full shield refill, Bulwark gets 7 s of overdrive with extra top speed. The crystal's colour shows what it will do for you.

**Staff accounts.** The `staff` table in Supabase (`supabase/staff.sql`) lists Google emails as `admin` or `developer`. Staff own every ship, upgrade and cosmetic (maxed on their first sign-in), get developer tools in their account panel, and are the only ones who see and can use the staff cosmetics: Graphite and Chrome paint, White and Prism engine glow. Staff also get the Phantom (stealth interceptor with splaying tail vanes) and the Cross and Scythe shapes, extra paints with special finishes (Obsidian and Midnight gloss, Royal gold, Rose gold and Titanium metal, iridescent Opal, glowing Magma), extra engine glows (Solar gold, Plasma, Inferno, Ice, Emerald, plus animated Aurora and Heartbeat), and developer switches (invincible, infinite boost, jump to next loop or the finish) from the pause menu. The admin alone gets the Sovereign flagship: an arrowhead anti-grav racer, a long faceted cockpit spine flanked by two broad blades that sweep forward into sharp prongs past the nose, with raised intakes, dark inset panels with glowing edges, two canted tail fins and two engines. It has the best figure of every class for speed, acceleration, agility, shields and toughness (and it rams through rocks), carries the same upgrade parts and warp rig as every other ship, and four lances slide out of the tail and fan into an X to boost. The admin (advaithkatreya@gmail.com) also gets a Developers list in the account panel to add or remove developers by email. Only the admin can do that; nobody can be made admin from the game.

**Tracks.** Twelve set courses (SL01-SL12, each with its own fixed sky) that everyone races. Signed-in players with a username post their best time; each track's screen and the results show the top 10 plus your own place. Tables and functions are in `supabase/tracks.sql` (`track_records`, `submit_track_time`, `track_top`, `track_rank`, `track_leaders`). Times are sent from the browser, so like the rest of the save they can't yet be checked by the server.

During any Time Trial a panel under the top-right buttons shows your live gap to your best run (green ahead, red behind) and a box per sector that lights purple (faster than the track record's sector), green (your best ever sector) or yellow (slower than your best). On set tracks you can also race the record holder's ghost: a violet copy of their ship with their name over it, and a second live gap "vs <name>". A new best on a set track uploads its sector times and a compact ghost (about 20 KB, `supabase/ghosts.sql`).

**Inviting friends.** The multiplayer screen lists your online friends: Join if they're in a room, otherwise Invite (it makes a room for you if you haven't). The friend gets a Join card wherever they are in the game (table `invites`).

## Controls

**Keyboard** (all changeable under *Controls and sound* in the menu):

| Action | Default key |
| --- | --- |
| Thrust / brake | W / S |
| Turn | A / D, ← / → or J / L |
| Climb / dive | ↑ / ↓ or I / K |
| Boost | Left Shift |
| Fire | F or Enter |
| Warp drive | Space or Q |
| Camera (chase, cockpit, cinematic follow shot) | C |
| Change sky | E |
| Autopilot (Cruise) | P |
| Restart run (Time Trial) | R |
| Pause | Esc |

**Mouse**: click the game during a run to grab the mouse. Move it to turn and climb (a dot in a ring shows where you're steering), left click fires, right click boosts, middle click warps, Esc lets go and pauses. Keep W / S for thrust and brake. If the browser blocks grabbing the mouse, the cursor's distance from the centre of the screen steers instead. Switch it off under *Controls and sound*.

**Controller** (Xbox / PlayStation layout): left stick steers and climbs, RT thrust, LT brake, A boost, X fire, B warp, Y camera, View sky, Start pause. The D-pad and A / B work in menus.

**iPad / touch**: two layouts (*Flight stick* or *Keyboard style*), and every button can be dragged to a new spot and resized (and the whole set made see-through with *Button opacity*) with *Move and resize buttons* (tap a control to resize just that one, or tap empty space to resize them all). On phones the HUD and buttons are drawn smaller, and in portrait the timer and speed move clear of the buttons. When you fly with touch, your guns fire on their own at whatever is locked (turn this off under *Controls and sound*). Keyboard, mouse and controller players can switch the same auto-fire on under *Controls and sound → Guns* (off by default). Autopilot never fires. Warp drive has its own big button above the others; in a Time Trial it only shows up inside a warp zone.

**Graphics**: *Auto* (default) starts on High and steps down if the game runs under 50 fps. *Balanced*, *Low* and *Lowest* lower the resolution; *Lowest* also turns off the glow. *Show frame rate* puts an FPS counter in the corner.
Steering sensitivity, music and effects volume are in the same settings panel.

## Accounts and cloud saves

Signing in is optional. Guests play exactly as before, with progress kept in the browser. Signing in with Google (menu → *Sign in to save progress*) stores coins, ships, upgrades, weapon and paint in the player's account, so they carry over to every device. If a browser already has guest progress and the account has a different save, the game asks which one to keep. *Delete account* removes the login and the save.

**Friends** (menu → *Friends*): signed-in players pick a username in the Account panel, then add each other by username. The list shows who's online and what they're doing, with *Join* when a friend is in a race room and *Try it* when they're on a Time Trial course. Finishing a course uploads your best time, and the course and results screens show *Friends on this course*. Only friends can see each other's status and times. Ghost replays stay in the browser.

Database for this is in `supabase/friends.sql` (tables `players`, `friendships`, `presence`, `best_times`, functions `request_friend`, `submit_time`, `is_friend`).

How it's wired:

| Piece | Where |
| --- | --- |
| Database and login | Supabase project "Starlane" (`xkifjusmjehfmwizlvvm`), free plan. Schema in `supabase/schema.sql` |
| Google sign-in | Google Cloud project "Starlane" (`starlane-516412`), OAuth client "Starlane web", published to production. Only name, email and picture are requested |
| Allowed return addresses | Supabase → Authentication → URL Configuration: the live site and `http://localhost:8137` |

The Supabase address and publishable key are in `index.html` (`CLOUD`). That key is meant to be public: row-level security means each player can only read and write their own save. The Google client secret lives only in Supabase (Authentication → Sign In / Providers → Google).

Sign-in goes through Google's normal page and back (a redirect), because Google's in-page button fails silently in browsers that block its popup. The catch is that Google's page names the Supabase address rather than "Starlane"; a Supabase custom domain (paid add-on) would fix that.

**Where it lives.** The game is served by Cloudflare Pages at https://starlanegame.pages.dev/ (project `starlanegame`, linked to this repo, so every push to `main` deploys; no build step). The old GitHub Pages address still builds, but a tiny script at the top of `index.html` forwards it to the new address and carries a guest's save and settings across in the link (it never overwrites a save that's already there). Supabase's Site URL and redirect list, and the Google sign-in screen's homepage, privacy link and authorised domains, all point at the new address.

## Running it locally

It's a single `index.html` with no build step. Three.js loads from a CDN, so you need to be online.

```
node serve.mjs
```

Or, without Node: `python3 -m http.server 8137`. Then open http://localhost:8137.

Multiplayer passes messages through a free public MQTT relay (EMQX, with HiveMQ as a fallback) over a secure WebSocket, so devices never need a direct connection. Room traffic is public on that relay, so only player names and ship positions are sent.
