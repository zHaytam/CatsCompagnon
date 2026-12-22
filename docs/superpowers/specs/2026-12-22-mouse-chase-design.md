# Mouse chase: design (approved 2026-12-22)

**Intent.** Now and then the cats run after the mouse and jump as if to catch it. For fun.

**Behaviour**
- Every few minutes, while the mouse is moving, an awake cat starts a chase of about 10 seconds.
  Usually one cat; sometimes both, side by side. Sleeping cats stay asleep.
- It runs, three times walking speed, to the spot in the room that matches the mouse:
  - Mouse over or just above the room: directly under the pointer.
  - Mouse elsewhere: the screen's width is mapped onto the room's, so crossing the screen makes the cat cross the room.
- On reaching the spot it crouches, wiggles, then leaps across at the pointer, seen from the side, and repeats until the chase ends.
- If a leap lands while the pointer is on the cat, it has caught it: a heart, and it sits down.
- If the mouse stays still for about 3 seconds, the cat loses interest and sits down.
- A click still pets the nearer cat, which ends its chase.

**Limits.** The cats never leave the room and never move or block the pointer. No sounds or settings.

**Approaches**
- Inside the room: *picked*. Small, and never in the way.
- All over the screen: a second click-through window, faster drawing and more art. Closer to a real chase, but much bigger.

**How**
- `win.blood`, `package.blood`: read the pointer with `GetCursorPos`; turn it into a room position.
- `cat.blood`: a new `Chase` activity. The pointer is passed into `Room.step`, so the logic stays pure.
- `room.blood`: three side-view leap drawings per cat (spring, stretch, land). Running reuses the walk drawings, played faster; the crouch exists.
- `main.blood`: pass the pointer in on each tick. The loop stays at ten steps a second.

**Tests.** A chasing cat stays in the room, reaches the pointer and leaps; a still mouse ends the chase;
a sleeping cat never joins; a catch shows a heart; every chase frame draws. Then a check on the real taskbar.
