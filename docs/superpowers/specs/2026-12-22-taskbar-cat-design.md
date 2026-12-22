# Taskbar cat: design (approved 2026-12-22)

**Intent.** A small, fun desk companion, and a first real try of the Blood language.

**Goal.** A black pixel-art cat lives in a cozy mini room on the right of the Windows 11 taskbar.
Everything is written in Blood (no C files, no `ui` package).

**Behaviour**
- Room about 180x44 px: lamp, bed, rug, shelf, yarn, and a window showing day or night from the clock.
- The cat walks, sits, sleeps in its bed and plays with the yarn, choosing at random. It blinks and flicks its tail.
- Left click pets it: it wakes up and shows a heart. Right click quits.
- Sits just left of the clock area on the main screen.
- **Linked to the taskbar**: follows it when it moves, slides away with auto-hide, hides while a
  fullscreen app or game covers that screen, and re-attaches when Explorer restarts.

**Second cat (added 2026-12-22).** A male gray Nebelung: long blue-gray fur, green eyes, plumed tail. He has his
own bed under the shelf. The cats share the yarn, one at a time, and never settle on top of each other.
A click pets the nearer one.

**Left out.** Start with Windows, sounds, settings, second-screen cat.

**Approaches**
- Direct Win32 calls from Blood, drawing pixels ourselves: *picked*. Smallest, and no C.
- Blood's `ui` package: standard app windows plus GPU and C code; a poor fit for a taskbar strip.
- Injecting a child into the taskbar itself: more fragile across Windows updates.

**Build plan**
1. `win.blood`: Win32 declarations, the layered window owned by the taskbar, placement and visibility.
2. `cat.blood`: behaviour as a pure state machine. Tests: stays in the room, sleeps only in bed, petting wakes it.
3. `room.blood`: draws room and cat into a 90x22 pixel buffer, scaled up by a whole number.
4. `main.blood`: the loop. Check on the real taskbar: click, auto-hide, fullscreen, quit.
