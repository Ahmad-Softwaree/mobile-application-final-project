# Would You Rather – Team Roles & Speeches

**App idea:** Pick a category, answer 10 "Would you rather" questions, see what % of people chose each answer, and get a final result.

**Demo time:** 5 minutes → about 1 minute per person. We speak in the order below (it follows the flow of the app).

| # | Member | Student ID | Part |
|---|---|---|---|
| 1 | **Ahmad Salah Star** | B02052254 | App entry & state management |
| 2 | **Amir Asaad Ibrahimm** | B02052519 | Data models & data |
| 3 | **Arya Halkawt Wali** | B02052475 | Home screen |
| 4 | **Blnd Abbas Ahmed** | B02052525 | Play screen (the game) |
| 5 | **Ameer Salar Muhamadgharib** | B02052413 | Result screen & testing |

**Rules for everyone**
- Open your own files, run the app, and be able to answer questions about *your part* (and know the basic idea of the rest).
- Do **not** read the speech word by word. Read it 3–4 times, then say it in your own words. The **bold words** are the Flutter / Dart terms the teacher wants to hear.
- Do the action in **[brackets]** on the laptop while you speak.

---

## Member 1 – Ahmad Salah Star – App Entry & State Management
**Files:** `lib/main.dart`

**Explain:**
- `main()` and `runApp()` – how the app starts.
- `MaterialApp` and the theme (colors, button styles).
- `AppRoot` is a **StatefulWidget** that owns the game data (category, questions, picks).
- **Lifting state up:** children (screens) receive data and send events back using callbacks (`onSelectCategory`, `onFinished`, `onQuit`).
- How the `enum AppScreen` + `switch` decides which screen is shown (conditional rendering).
- `setState()` and why `UniqueKey()` is used for a fresh game.
- The spread operator and `shuffle()`: `[...questionsOf(id)]..shuffle()`.

### 🎤 Speech (about 1 minute)
> "Good morning Mr. Omer. We are group [Group Name], and our project is **Would You Rather**. It is a simple game: the user chooses a category, answers 10 questions, and sees what percentage of people chose each answer.
>
> My name is Ahmad Salah, and I will explain how the app starts and how it is controlled. [Open `main.dart`]
> Every Flutter app starts with the **`main()` function**, and inside it we call **`runApp()`** to run our app. Our app uses **MaterialApp** and a theme, so all buttons and the app bar have the same colors.
>
> The most important widget here is **`AppRoot`**. It is a **StatefulWidget**, because it keeps the game data: the selected category, the questions, and the user's answers. It also decides which screen to show using an **enum** with three values: home, play, and result.
>
> The screens do not keep this data themselves. We use **lifting state up**: the parent gives data to the screens, and when something happens, the screen tells the parent through **callbacks**, and the parent calls **`setState()`**. Now Amir will explain our data."

---

## Member 2 – Amir Asaad Ibrahimm – Data Models & Data
**Files:** `lib/models/category.dart`, `lib/models/question.dart`, `lib/data/categories.dart`, `lib/data/questions.dart`

**Explain:**
- The 3 classes: `Category`, `Question`, `Answer` – fields, **constructors**, `required` **named arguments**.
- Variables and data types (`int`, `String`, `List<Answer>`).
- `const` lists of categories (10 categories) and `allQuestions` (100 questions).
- The helper function `_q(...)` – **positional and named arguments**, auto-generated `id`.
- `questionsOf(categoryId)` – uses a list `where(...)` to filter questions.
- Why every question has exactly 2 answers and the percentages add up to 100.

### 🎤 Speech (about 1 minute)
> "Thank you Ahmad. My name is Amir Asaad, and I will explain the data of the app. [Open `models/question.dart`]
> We created **three classes**. The first is **`Category`**, with an id and a name. The second is **`Answer`**, with an id, a name, and a percentage. The third is **`Question`**, with an id, a category id, a text, and a **list of answers**. Each class has a **constructor** with **named arguments**, and the fields are **`final`** so they cannot change.
>
> [Open `data/categories.dart`] Here we have a **list of 10 categories**, like Food, Travel, and Superpowers. [Open `data/questions.dart`] Here are the questions: **10 questions in every category, so 100 in total**. To avoid repeating code, I wrote a small **function `_q`** that builds a question. It takes **positional arguments** for the category, the number, the two answers, and the percentage of the first answer. The second percentage is calculated as 100 minus the first, so they always add up to 100.
>
> The function **`questionsOf`** uses **`where`** to give back only the questions of one category. The percentages are sample data that we wrote ourselves, they are not real votes. Now Arya will show the home screen."

---

## Member 3 – Arya Halkawt Wali – Home Screen
**Files:** `lib/screens/home_screen.dart`, `lib/widgets/category_card.dart`, `lib/theme.dart`, `assets/images/logo.png`, `pubspec.yaml` (assets part)

**Explain:**
- `HomeScreen` is a **StatelessWidget**.
- Layout widgets: `Scaffold`, `AppBar`, `ListView`, `Center`, `Column`, `Padding`, `SizedBox`, `Text`.
- `Image.asset` and how the logo is registered in `pubspec.yaml`.
- **Reusable custom widget:** `CategoryCard` (constructor with named parameters, `Container` + `Row`) – with the **hover effect** (`MouseRegion`).
- Using **`map()` with the spread operator** to create 10 cards from the categories list.
- The `onTap` callback that sends the chosen category to the parent.
- `AppColors` class for colors.

### 🎤 Speech (about 1 minute)
> "Thank you Amir. My name is Arya Halkawt, and I built the home screen. [Show the app home screen]
> This is the first screen the user sees. It shows a welcome message, the logo, and the list of categories. The logo is shown with **`Image.asset`**, and we registered it in the **`pubspec.yaml`** file under **assets**, otherwise Flutter cannot find it.
>
> `HomeScreen` is a **StatelessWidget**, because it does not change by itself. It uses **Scaffold**, **AppBar**, and a **Column** inside a **ListView**, with **Padding**, **SizedBox** for spaces, and **Center** for the logo and the welcome text.
>
> Each category is a **reusable custom widget** called **`CategoryCard`**. It is built with a **Container** and a **Row**: the emoji, the name, and the number of questions. [Move the mouse over a card] When the mouse is over a card it lifts up and changes color, this is the hover effect.
>
> We did not write 10 cards by hand. We used **`map()`** with the **spread operator** on the categories list, so Flutter creates one card for each category. When the user taps a card, the **`onTap` callback** sends the category to the parent, and the game starts. Now Blnd will show the game."

---

## Member 4 – Blnd Abbas Ahmed – Play Screen (the game)
**Files:** `lib/screens/play_screen.dart`, `lib/widgets/answer_card.dart`

**Explain:**
- `PlayScreen` is a **StatefulWidget** with state: `_index`, `_selected`, `_picks`.
- The title "Question 3 of 10" and the progress bar (top of the screen).
- `initState()`, `_choose()` and `_next()` – event handling with `setState()`.
- Shuffling the two answers each time (spread + `shuffle()`).
- **Reusable widget:** `AnswerCard` – gets `answer`, `color`, `revealed`, `isChosen`, `onTap`.
- **Conditional rendering:** percentages and the "Your pick" label only appear after answering; the **Next** button appears only after answering (`if (answered) ...`).
- `ElevatedButton` with `onPressed`, `Expanded`, `Row/Column` layout.

### 🎤 Speech (about 1 minute)
> "Thank you Arya. My name is Blnd Abbas, and I will explain the play screen, where the game happens. [Pick a category and start playing]
> At the top, the app bar shows **which question the user is on**, for example 'Question 1 of 10', and under it there is a **progress bar**.
>
> `PlayScreen` is a **StatefulWidget**, because it changes all the time. It keeps three values in its state: the **current question number**, the **selected answer**, and the **list of picks**. Every time the user taps an answer, we call **`_choose()`**, which saves the answer inside **`setState()`**, and Flutter rebuilds the screen.
>
> [Tap an answer] See what happened: now the **percentages appear** and the user's pick is marked. This is **conditional rendering**: the percentages and the **Next button** only show **after** the user answers, using a simple **`if`** in the widget tree. The two answers are **shuffled** every time using the **spread operator and `shuffle()`**, so the red and blue places change.
>
> The answer boxes are a **reusable widget** called **`AnswerCard`**. It also has a small hover effect before the user answers. When the user presses **Next**, an **`ElevatedButton`** with **`onPressed`** moves to the next question, and after question 10 it sends all the picks to the parent. There is also a **TextButton** called Quit to go back home. Now Ameer will show the result."

---

## Member 5 – Ameer Salar Muhamadgharib – Result Screen & Testing
**Files:** `lib/screens/result_screen.dart`, `lib/widgets/result_tile.dart`, `test/widget_test.dart`

**Explain:**
- `ResultScreen` is a **StatelessWidget** that receives `questions` and `picks` from the parent.
- Calculating the average percentage with a `for` loop (`_average`) and counting with `where(...)` (`_withCrowdCount`).
- Getters (`get _message`) and **conditional rendering** of the message based on the score.
- **Reusable widget:** `ResultTile` – shows the picked answer and "X% agree with you" / "Only X% chose this".
- `map()` with `asMap().entries` to generate a tile for each question.
- Buttons: `ElevatedButton` (Play Again), `OutlinedButton` (Choose Another Category).
- Quick mention of the automated test: plays a whole category and checks 10 categories × 10 questions.

### 🎤 Speech (about 1 minute)
> "Thank you Blnd. My name is Ameer Salar, and I built the result screen. [Finish the 10th question and show the result]
> After question 10, the user sees this screen. The big circle shows **how much the user agrees with other people**. To calculate it, we use a **`for` loop** that adds the percentage of every answer the user picked, and then we divide by the number of questions. We also use **`where`** to count how many times the user chose the same answer as most people.
>
> The message under the circle changes depending on the score, for example 'You think like most people' or 'You are one of a kind'. This is **conditional rendering** with a **getter** and **`if`** statements.
>
> Below, we show every question with the user's answer. Each row is a **reusable widget** called **`ResultTile`**, and we create them with **`map()`**. `ResultScreen` is a **StatelessWidget**, because it only receives the data from the parent and shows it.
>
> At the bottom we have two buttons: an **`ElevatedButton`**, 'Play Again', for the main action, and an **`OutlinedButton`**, 'Choose Another Category', for the second action. [Press Play Again to show it restarts]
>
> We also wrote an **automated test** that plays a whole category and checks that we have 10 categories with 10 questions each. In summary, our app uses all the required widgets and Dart concepts, and we are ready for your questions. Thank you."

---

## Widgets & Concepts Checklist (who covers what)

| Requirement | Who explains it |
|---|---|
| `main()` / `runApp()` | Ahmad (1) |
| StatelessWidget vs StatefulWidget | Ahmad (AppRoot), Arya (Home), Blnd (Play), Ameer (Result) |
| `setState()` | Ahmad, Blnd |
| Lifting state up / callbacks | Ahmad (and Arya, Blnd, Ameer show the child side) |
| Classes, constructors, named & positional args | Amir (2) |
| Lists, objects, data models | Amir |
| `Text`, `Image.asset`, `pubspec.yaml` assets | Arya (3) |
| `Scaffold`, `AppBar` | Arya, Blnd |
| `Container`, `Center`, `Padding`, `SizedBox` | Arya, Ameer |
| `Row`, `Column` | Arya, Blnd |
| `map()` to build widgets | Arya, Ameer |
| Spread operator `...` and `shuffle()` | Ahmad, Arya, Blnd |
| Reusable custom widgets | Arya (CategoryCard), Blnd (AnswerCard), Ameer (ResultTile) |
| Conditional rendering | Blnd, Ameer |
| `ElevatedButton` | Blnd, Ameer |
| `OutlinedButton` | Ameer |
| `TextButton` (Quit) | Blnd |
| `onPressed` event handling | Blnd, Ameer |

---

## Possible teacher questions – short answers

| Question | Short answer |
|---|---|
| Difference between StatelessWidget and StatefulWidget? | Stateless never changes by itself. Stateful keeps data (state) and rebuilds when we call `setState()`. |
| What does `setState()` do? | It tells Flutter the data changed, so it runs `build()` again and updates the screen. |
| How does a child tell the parent something happened? | The parent gives the child a function (callback), for example `onTap`. The child calls it, and the parent updates its state. |
| Why do you use `map()`? | To create many widgets from a list without writing each one by hand. |
| What is the spread operator `...`? | It puts all items of a list inside another list. We use it to copy a list before `shuffle()` and to put cards inside a `Column`/`ListView`. |
| Why is `UniqueKey()` used for the PlayScreen? | So Flutter creates a fresh state (question 1, score reset) every time a new game starts. |
| Why is it a reusable widget? | We write it once and use it many times with different data, like `CategoryCard` for 10 categories. |
| Where do the percentages come from? | They are sample data we wrote ourselves, not real votes. |
| Why did you register the logo in `pubspec.yaml`? | Flutter only includes images that are listed under `assets`. |

## Tips for the demo
1. Run `flutter run` on your laptop **before** the presentation and make sure it works. For the hover effect, run it on **Windows** or **Chrome**: `flutter run -d windows`.
2. Speak in the order: Ahmad → Amir → Arya → Blnd → Ameer (follows the app flow).
3. Ahmad: replace **[Group Name]** with your real group name before the presentation.
4. Keep the app on the home screen at the start, so Arya can show it. Ahmad only shows code.
5. Speak slowly and look at the teacher, not the screen. If you forget a word, just explain the idea in simple words.
