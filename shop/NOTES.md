## Level 1 - Lifted State

### Passing total
- Modified 2 constructors:
  - BookScreen - books_screen.dart
  - CartBadge - cart_badge.dart
- Passed total from Shell through BooksScreen to CartBadge
- Shell owns the cart and calculates the total

### Rebuild test
-After tapping Add once: 6 lines

## Level 3 - Provider

### Experiment A: watch inside onPressed
Error: "Tried to listen to a value exposed with provider,
from outside of the widget tree."

Cause:
watch was used inside an event handler.

## Experiment B: read inside Badge
Result:
No error. The app runs, but Badge stays at 0.

Cause:
read does not subscribe to changes and does not
trigger widget rebuilds.

## Level 4 - Scope

### Badge rebuild comparison
- With context.watch: 3 badge builds after three + presses.
- With context.select: 0 badge builds after three + presses.
- After removing a book with select: 1 badge build.

### Moving watch up
- Result: BooksScreen and its visible rows rebuilt after each quantity increment.

## Level 5 - Logic on the right side
### Where does it live?
- Cart: provided
- Search text: ephemeral
- Cart screen total expanded/collapsed: ephemeral
- Theme mode: provided

### UI logic and model logic
- Cart.add() returns bool.
- BooksScreen decides whether to show the SnackBar.
- CartScreen asks for confirmation before clearing the cart.
- Cart model contains no BuildContext, SnackBar or Navigator.