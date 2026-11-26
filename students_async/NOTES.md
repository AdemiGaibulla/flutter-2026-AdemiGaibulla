# Practice 10

## Level 1 

- Predicted order: A -> C -> B -> 6 students.
- Actual order: A -> C -> Request #1 -> Request #2 -> Request #3 -> B -> 6 students.
- The third request throws NoConnectionException.
- Future.delayed() is asynchronous, sleep() blocks the main thread.

## Level 2 

- Implemented Loading, Error, Empty and Data states.
- Added Retry button.
- Without mounted, got: setState() called after dispose().
- Restored mounted checks.

## Level 3 

- Implemented FutureBuilder with loading, error, empty and data states.
- Stored Future in _future to avoid repeated requests.
- Retry creates a new Future.

## Level 4

- Implemented countdown from 10 to 0 using Stream.
- StreamBuilder automatically cancels its subscription when disposed.
- With cancel(), the subscription stops when leaving the screen.
- Without cancel(), got setState() called after dispose() and ticks continued.

## Level 5

- Without await, got: Unhandled Exception: Bad state: server rejected 6.
- Added try/catch/finally to handle errors.
- SnackBar displays errors; Save button is disabled while saving.

