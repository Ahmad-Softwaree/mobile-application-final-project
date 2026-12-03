# Would You Rather – Team Roles (5 Members)

**App idea:** Pick a category, answer 10 "Would you rather" questions, see what % of people chose each answer, and get a final result.

**Demo time:** 5 minutes → about 1 minute per person. Everyone speaks in the order below (it follows the flow of the app).

**Rule:** Each person should open their own files, run the app, and be able to answer questions about *only their part* (and know the basic idea of the rest).

---

## Member 1 – App Entry & State Management ("The Boss")
**Files:** `lib/main.dart`

**Explain:**
- `main()` and `runApp()` – how the app starts.
- `MaterialApp` and the theme (colors, button styles).
- `AppRoot` is a **StatefulWidget** that owns the game data (category, questions, picks).
- **Lifting state up:** children (screens) receive data and send events back using callbacks (`onSelectCategory`, `onFinished`, `onQuit`).
- How the `enum AppScreen` + `switch` decides which screen is shown (conditional rendering).
- `setState()` and why `UniqueKey()` is used for a fresh game.
- The spread operator and `shuffle()`: `[...questionsOf(id)]..shuffle()`.

**Demo line (1 min):** Start the app, explain how screens switch, and how data goes up and down.

---

## Member 2 – Data Models & Data
**Files:** `lib/models/category.dart`, `lib/models/question.dart`, `lib/data/categories.dart`, `lib/data/questions.dart`

**Explain:**
- The 3 classes: `Category`, `Question`, `Answer` – fields, **constructors**, `required` **named arguments**.
- Variables and data types (`int`, `String`, `List<Answer>`).
- `const` lists of categories (10 categories) and `allQuestions` (100 questions).
- The helper function `_q(...)` – **positional and named arguments**, auto-generated `id`.
- `questionsOf(categoryId)` – uses a list `where(...)` to filter questions.
- Why every question has exactly 2 answers and the percentages add up to 100.

**Demo line (1 min):** Show the data files and explain how one question is built.

---

## Member 3 – Home Screen
**Files:** `lib/screens/home_screen.dart`, `lib/widgets/category_card.dart`, `lib/theme.dart`, `assets/images/logo.png`, `pubspec.yaml` (assets part)

**Explain:**
- `HomeScreen` is a **StatelessWidget**.
- Layout widgets: `Scaffold`, `AppBar`, `ListView`, `Center`, `Column`, `Padding`, `SizedBox`, `Text`.
- `Image.asset` and how the logo is registered in `pubspec.yaml`.
- **Reusable custom widget:** `CategoryCard` (constructor with named parameters, `Container` + `Row`).
- Using **`map()` with the spread operator** to create 10 cards from the categories list.
- The `onTap` callback that sends the chosen category to the parent.
- `AppColors` class for colors.

**Demo line (1 min):** Show the welcome message and the 10 categories, tap one.

---

## Member 4 – Play Screen (the game)
**Files:** `lib/screens/play_screen.dart`, `lib/widgets/answer_card.dart`

**Explain:**
- `PlayScreen` is a **StatefulWidget** with state: `_index`, `_selected`, `_picks`.
- The title "Question 3 of 10" and the progress bar (top of the screen).
- `initState()`, `_choose()` and `_next()` – event handling with `setState()`.
- Shuffling the two answers each time (spread + `shuffle()`).
- **Reusable widget:** `AnswerCard` – gets `answer`, `color`, `revealed`, `isChosen`, `onTap`.
- **Conditional rendering:** percentages and the "Your pick" label only appear after answering; the **Next** button appears only after answering (`if (answered) ...`).
- `ElevatedButton` with `onPressed`, `Expanded`, `Row/Column` layout.

**Demo line (1 min):** Play 2–3 questions live and show the percentages appearing.

---

## Member 5 – Result Screen & Testing
**Files:** `lib/screens/result_screen.dart`, `lib/widgets/result_tile.dart`, `test/widget_test.dart`

**Explain:**
- `ResultScreen` is a **StatelessWidget** that receives `questions` and `picks` from the parent.
- Calculating the average percentage with a `for` loop (`_average`) and counting with `where(...)` (`_withCrowdCount`).
- Getters (`get _message`) and **conditional rendering** of the message based on the score.
- **Reusable widget:** `ResultTile` – shows the picked answer and "X% agree with you" / "Only X% chose this".
- `map()` with `asMap().entries` to generate a tile for each question.
- Buttons: `ElevatedButton` (Play Again), `OutlinedButton` (Choose Another Category).
- Quick mention of the automated test: plays a whole category and checks 10 categories × 10 questions.

**Demo line (1 min):** Finish the game, show the result and press "Play Again".

---

## Widgets & Concepts Checklist (who covers what)

| Requirement | Who explains it |
|---|---|
| `main()` / `runApp()` | Member 1 |
| StatelessWidget vs StatefulWidget | Member 1 (AppRoot), 3 (Home), 4 (Play), 5 (Result) |
| `setState()` | Member 1, 4 |
| Lifting state up / callbacks | Member 1 (and 3, 4, 5 show the child side) |
| Classes, constructors, named & positional args | Member 2 |
| Lists, objects, data models | Member 2 |
| `Text`, `Image.asset`, `pubspec.yaml` assets | Member 3 |
| `Scaffold`, `AppBar` | Member 3, 4 |
| `Container`, `Center`, `Padding`, `SizedBox` | Member 3, 5 |
| `Row`, `Column` | Member 3, 4 |
| `map()` to build widgets | Member 3, 5 |
| Spread operator `...` and `shuffle()` | Member 1, 3, 4 |
| Reusable custom widgets | Member 3 (CategoryCard), 4 (AnswerCard), 5 (ResultTile) |
| Conditional rendering | Member 4, 5 |
| `ElevatedButton` | Member 4, 5 |
| `OutlinedButton` | Member 5 |
| `TextButton` (Quit) | Member 4 |
| `onPressed` event handling | Member 4, 5 |

## Tips for the demo
1. Run `flutter run` on your laptop **before** the presentation and make sure it works.
2. Speak in the order: Member 1 → 2 → 3 → 4 → 5 (follows the app flow).
3. Be ready for questions like: *"What is the difference between StatelessWidget and StatefulWidget?"*, *"Why do you use `map()`?"*, *"How does the child tell the parent something happened?"*
4. The percentages are sample data we wrote ourselves (not real votes) – say it if asked.
