# CinePass - Movie Ticket Booking UI

## One-Line Widget Description
**AbsorbPointer** prevents user interaction with its child widgets while maintaining their visual appearance.

## How to Run
1. Ensure Flutter is installed
2. Clone repo: `git clone https://github.com/allia-wase/AbsorbPointer_Widget.git`
3. Run: `flutter run`

## Three AbsorbPointer Attributes Demonstrated
- **absorbing** → The on-off switch; when `true` the shield goes up blocking all taps, when `false` the card is fully interactive
- **ignoringSemantics** → Set to `false` to be nice to screen readers, allowing blind users to still hear what's on the screen
- **child** → Simply whatever widget you're protecting - the movie card with its button and chips that shouldn't be tappable during booking

## Screenshot
![CinePass Screenshot](assets/image/image.png)
