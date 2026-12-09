# Flutter & Dart — Junior Interview Questions

## 1. What is Dart?
Dart is a programming language developed by Google. It is used to build Flutter applications. It supports both object-oriented and asynchronous programming.

## 2. What is the difference between `final` and `const`?
Both keywords are used to declare variables that cannot be reassigned. `final` is assigned once at runtime, while `const` is a compile-time constant. In WeekPlate, `final` is useful for storing objects that are created when the app runs.

## 3. What is null safety?
Null safety helps prevent errors caused by accessing null values. In Dart, variables are non-nullable by default unless marked with `?`. It makes the application more predictable and safer.

## 4. What is the difference between `List` and `Map`?
A `List` stores an ordered collection of values, while a `Map` stores key-value pairs. Lists are accessed by indexes, and Maps are accessed by keys. In WeekPlate, JSON data is handled using Maps before being converted into model objects.

## 5. What is a class and an object?
A class is a blueprint that describes properties and methods. An object is an instance of that class. In WeekPlate, `Meal` is a class used to create objects representing individual meals.

## 6. What is the difference between `StatelessWidget` and `StatefulWidget`?
A `StatelessWidget` does not manage changing internal state, while a `StatefulWidget` can update its UI when its state changes. They are both basic building blocks of Flutter interfaces. In WeekPlate, screens that display changing data need state management.

## 7. What is a Widget in Flutter?
A Widget is a building block of a Flutter user interface. Widgets describe how different parts of the screen should look. In WeekPlate, widgets are used to build meal lists, buttons, and navigation elements.

## 8. What is the purpose of `setState()`?
`setState()` tells Flutter that a widget's state has changed and its UI should be rebuilt. It is mainly used inside a `StatefulWidget`. It should only be called when the widget's local state actually changes.

## 9. What is the widget lifecycle?
The widget lifecycle describes the stages a widget goes through from creation to removal. Important methods include `initState()`, `build()`, and `dispose()`. For example, `initState()` is used to initialize data before the first build.

## 10. What is the difference between `watch`, `read`, and `select` in Provider?
These methods allow widgets to access data from a Provider. `watch` listens for changes, `read` accesses a value without listening, and `select` listens only to a selected part of the state. In WeekPlate, Provider is used to manage application state without passing data through every widget.

## 11. What is asynchronous programming in Dart?
Asynchronous programming allows tasks to run without blocking the main execution flow. Dart uses `Future` and `async`/`await` to handle asynchronous operations. In WeekPlate, API requests use asynchronous methods because network responses take time.

## 12. What is a REST API?
A REST API allows an application to communicate with a server using HTTP requests. Common methods include GET, POST, PUT, and DELETE. In WeekPlate, the meal repository communicates with TheMealDB API to retrieve meal data.

## 13. What is JSON and how do you parse it?
JSON is a format used to exchange structured data between applications and servers. In Dart, `jsonDecode()` converts JSON text into Maps and Lists. In WeekPlate, `Meal.fromJson()` converts API response data into a Meal object.

## 14. What is the difference between `int` and `double` in JSON?
An `int` represents a whole number, while a `double` represents a decimal number. JSON numbers can be decoded into either type depending on their value. When parsing API data, the model must handle the actual numeric type returned by the server.

## 15. What is the Repository Pattern?
The Repository Pattern separates data access logic from the rest of the application. It provides a common interface for retrieving and storing data. In WeekPlate, meal repositories separate API operations from the UI and allow fake repositories to be used in tests.

## 16. What is the purpose of exception handling?
Exception handling allows an application to respond to errors instead of crashing unexpectedly. Dart uses `try`, `catch`, and `finally` to handle exceptions. In WeekPlate, API errors are handled through `ApiException` so the application can display appropriate error states.

## 17. What is authentication and what is a token?
Authentication is the process of verifying a user's identity. A token is a value that can represent an authenticated session and may be sent with API requests. In WeekPlate, token storage is used to demonstrate saving and restoring authentication state.

## 18. What is offline caching?
Offline caching stores previously retrieved data locally so it can be accessed later. It helps an application remain useful when the internet connection is unavailable. In WeekPlate, cached meal data can be used when fresh API data cannot be retrieved.

## 19. What is the difference between unit testing and widget testing?
Unit tests check individual functions or classes, while widget tests check UI components. Both help detect problems before an application is released. In WeekPlate, unit tests verify repository and model behavior.

## 20. What is the purpose of `pubspec.yaml`?
`pubspec.yaml` is the main configuration file of a Flutter project. It defines dependencies, assets, fonts, and application metadata. In WeekPlate, packages such as Provider and HTTP are declared in this file.

---

## Practice Notes

### Questions to Rehearse
- Add `*` next to questions that took more than 40 seconds to answer.
- Practise questions 10 and 14 without preparation.

### Recording Reflection
After recording five answers, write two things to improve:
1.
2.

### Slide Review
After checking the lecture slides, mark answers that were incorrect or vague.