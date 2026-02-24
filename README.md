# CinePass 🎬
### Flutter Widget Demo — `AbsorbPointer`

> **AbsorbPointer** is a Flutter widget that silently blocks all pointer (touch) events on its child subtree during a specified condition — the children still render normally, they simply cannot be interacted with.

---

## 📱 Demo Preview

<!-- Replace this with your actual screenshot after running the app -->
![CinePass Screenshot](assets/image/screenshot.png)

---

## 🚀 How to Run

```bash
# 1. Clone the repo
git clone https://github.com/YOUR_USERNAME/cinepass_absorb_pointer.git
cd cinepass_absorb_pointer

# 2. Get dependencies
flutter pub get

# 3. Run the app (connect a device or start an emulator first)
flutter run
```

**Requirements:** Flutter SDK ≥ 3.0 · Dart ≥ 3.0 · No external packages needed.

---

## 🎯 Real-World Use Case

In **CinePass**, when a user taps **Book Now** on a movie card, the app fires an async operation simulating a seat reservation API call. During those 2 seconds:

- The card's `AbsorbPointer` flips to `absorbing: true`
- **All touches on that card are silently blocked** — the button, the showtime chips, everything
- The card fades to 55% opacity and shows a loading spinner as visual feedback
- Once the booking completes, `absorbing` flips back to `false` and the card is interactive again

This prevents double-bookings and race conditions without hiding or disabling any widget.

---

## 🔧 The Three AbsorbPointer Properties Demonstrated

### 1. `absorbing` (bool) — *The core switch*
| Value | Behaviour |
|-------|-----------|
| `true` | All pointer events on the child subtree are silently absorbed — no callbacks fire |
| `false` | Children behave normally (default) |

```dart
AbsorbPointer(
  absorbing: _booking.contains(movie.title), // true while API call is in-flight
  child: MovieCard(...),
)
```
**Why a developer uses it:** To lock a UI region during an async operation without unmounting or visually disabling each widget individually.

---

### 2. `child` (Widget) — *The protected subtree*
The entire widget tree passed as `child` is affected. Every descendant — buttons, gesture detectors, text fields — stops receiving events when `absorbing: true`.

```dart
AbsorbPointer(
  absorbing: isBooking,
  child: AnimatedOpacity(        // child subtree — ALL of this is blocked
    child: _MovieCard(...),      // card, button, chips — all blocked together
  ),
)
```
**Why a developer uses it:** You wrap the whole card once rather than disabling each interactive widget individually — far less code, zero risk of missing one.

---

### 3. `ignoringSemantics` (bool) — *Accessibility control*
| Value | Behaviour |
|-------|-----------|
| `false` (default) | Children remain in the semantics tree — screen readers can still describe them |
| `true` | Children are removed from the semantics tree entirely — invisible to assistive tech |

```dart
AbsorbPointer(
  absorbing: isBooking,
  ignoringSemantics: false, // screen readers still announce the card contents
  child: _MovieCard(...),
)
```
**Why a developer uses it:** Setting `ignoringSemantics: true` is useful when you want to completely hide a region from accessibility tools (e.g. a decorative overlay), not just block touch.

---

## 📂 Project Structure

```
cinepass/
├── lib/
│   └── main.dart        ← All app code (single file, self-contained)
├── pubspec.yaml
└── README.md
```

---

## 📝 Notes

- All code written from scratch for this demo.
- The `Future.delayed` call simulates a real network/API response.
- `AbsorbPointer` vs `IgnorePointer`: both block touches, but `IgnorePointer` cannot receive events itself either — `AbsorbPointer` can.