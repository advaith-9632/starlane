# Starlane

A slow, good-looking space flight game that runs in the browser on desktop, iPad and with a controller.

Fly freely in 3D through open space. The route is marked by glowing rings, a drifting stream of light and a tunnel of asteroids, but you can wander anywhere.

## Modes

- **Cruise**: an endless route with no clock. Autopilot flies the lane at full speed, threads the rings, dodges rocks, picks up coins and boosts on straights.
- **Time Trial**: a random course of 18 rings. Each missed ring adds 2 seconds. Your best run is saved on the device and replays as a ghost. Every course has a short code you can share to race the same one. The finish gate has a checkered disc, a FINISH banner and two tall light pillars.
- **Explore**: no track. Five planets with atmospheres you can dive into, orbital stations, shipyards, listening posts and drones that shoot back. Landing and docking show a "coming soon" card for the story game.
- **Race friends**: one person creates a room and shares the 4-letter code; everyone else joins on their own device and races the same course live. The host can turn on ship-to-ship collisions.
- **Hangar**: pick a ship class, buy upgrades, weapons and looks.

## Ships and upgrades

- **Striker** (medium): the original feel.
- **Wraith** (light): slimmer and much more agile, but thin shields and rocks hurt more.
- **Bulwark** (heavy): bigger, slower to turn and a little slower, but it smashes straight through any asteroid smaller than about 22 m.
- Eight upgrades (engine, boost power, boost tank, shield, hull plating, thrusters, gun feed, coin magnet), each with 12 tiers. Every tier bolts a new part onto the hull, and you see it clunk into place in the hangar.

## Things in space

- **Rings** recharge a little shield and boost. **Speed rings** (with arrows) fire you forward. The ring you're heading for glows brighter and pulses, and a train of small hoops flows from your nose to it.
- **Portals** (purple, swirling) throw the ship into a loop-and-corkscrew and drop you just in front of the next ring.
- **Asteroids** have health based on their size. Your guns lock on to the rock in front of you automatically; small ones also break if you ram them at boost speed, at a cost to your shield.
- **Shield**: crashing drains it. At zero you get a hull breach and stall for a moment.
- **Pickups**: coins, shield cells (green) and overdrive (orange, unlimited boost for 5 seconds).
- **Boost** locks out when you run it dry and comes back once it refills to 30%. While boosting, the engine petals flare open and the dorsal vanes lift.
- **Barrel rolls and loops**: double-tap a turn key to roll sideways out of the way, double-tap climb or dive to loop up or down. Drone shots miss you mid-roll.
- **Warp drive** (Cruise and Explore): spools up, punches you forward at warp speed for a few seconds, then drops out. On a track it follows the lane for you.

There are nine skies: Nebula Drift, Amber Reach, Glacier Belt, Aurora Void, Crimson Giant, Ion Storm, Rose Quartz, Event Horizon and Coral Reef. Each has its own music key.

## Controls

**Keyboard** (all changeable under *Controls and sound* in the menu):

| Action | Default key |
| --- | --- |
| Thrust / brake | W / S |
| Turn (double-tap to barrel roll) | A / D or ← / → |
| Climb / dive (double-tap to loop) | ↑ / ↓ |
| Boost | Left Shift |
| Fire | F or Enter |
| Warp drive | Space or Q |
| Camera (chase, cockpit, cinematic) | C |
| Change sky | E |
| Autopilot (Cruise) | P |
| Restart run (Time Trial) | R |
| Pause | Esc |

**Controller** (Xbox / PlayStation layout): left stick steers and climbs (flick it twice to roll or loop), RT thrust, LT brake, A boost, X fire, LB / RB barrel roll, B warp, Y camera, View sky, Start pause. The D-pad and A / B work in menus.

**iPad / touch**: two layouts (*Flight stick* or *Keyboard style*), and every button can be dragged to a new spot with *Move buttons*. When you fly with touch, your guns fire on their own at whatever is locked (turn this off under *Controls and sound*). Roll and Flip buttons replace the old jump buttons, and flicking the stick twice does the same.

**Previewing coin designs**: open the game with `?coins` on the end of the address to see the four currency options side by side, or `?coin=shard` (or `chip`, `ion`, `nova`) to try one in game.

Steering sensitivity, music and effects volume are in the same settings panel.

## Running it locally

It's a single `index.html` with no build step. Three.js loads from a CDN, so you need to be online.

```
node serve.mjs
```

Or, without Node: `python3 -m http.server 8137`. Then open http://localhost:8137.

Multiplayer passes messages through a free public MQTT relay (EMQX, with HiveMQ as a fallback) over a secure WebSocket, so devices never need a direct connection. Room traffic is public on that relay, so only player names and ship positions are sent.
