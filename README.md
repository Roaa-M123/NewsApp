# 📰 NewsApp

A Flutter news app with **live headlines**, **search**, **per-user favorites**, **AI article summaries**, **dark mode** and **English / Arabic (RTL)** support.

State management: **Cubit (`flutter_bloc`)** · Architecture: **Clean Architecture** (Presentation / Domain / Data) · DI: **get_it**

---

## 1. App idea

NewsApp lets a signed-in user read the latest headlines in three categories (General, Business, Technology), search every article, save the ones they like, and get a short **AI summary** of any article in their own language.

### Features

| Feature             | Details                                                                                                    |
| ------------------- | ---------------------------------------------------------------------------------------------------------- |
| Authentication      | Email / password sign up and login with Firebase Auth, "remember me", logout                               |
| Onboarding + Splash | Shown once, then never again (saved locally)                                                               |
| Top headlines       | 3 categories, each tab keeps its own list and scroll position, infinite scroll pagination, pull-to-refresh |
| Search              | Debounced live search (500 ms), sort by date / relevancy / popularity, ignores stale responses             |
| Favorites           | Saved in Firestore under the user's account (`users/{uid}`), so they follow the user across devices        |
| AI summary          | 2–3 sentence summary of an article (Groq API), written in the current app language                         |
| Article details     | Hero image animation + in-app WebView for the full article                                                 |
| Theme + language    | Light / dark and English / Arabic, saved **per account**                                                   |
| Error handling      | Loading shimmer, empty state, no-internet state, retry button, rate-limit and timeout messages             |
| Responsive          | Bottom navigation bar on phones, navigation rail on tablets / landscape / web                              |

### APIs used

- [NewsAPI.org](https://newsapi.org) – headlines and search
- [Groq API](https://console.groq.com) – AI summaries
- Firebase Authentication + Cloud Firestore – users and favorites

---

## Screenshots

### 1. Splash & Onboarding

<p align="center">
  <img src="https://github.com/user-attachments/assets/1b6c2e89-1c17-4682-95f0-865b467eba1f" width="180" alt="Splash"/>
  <img src="https://github.com/user-attachments/assets/c2441a10-4018-48dd-8f4c-7d66d7b11eff" width="180" alt="Onboarding 1"/>
  <img src="https://github.com/user-attachments/assets/68b1d48c-9569-4b13-aac5-82dd544a02e1" width="180" alt="Onboarding 2"/>
  <img src="https://github.com/user-attachments/assets/b5d80bb7-f9bd-45be-9be5-14715092ee76" width="180" alt="Onboarding 3"/>
</p>

### 2. Authentication

<p align="center">
  <img src="https://github.com/user-attachments/assets/154e6ebd-afc2-46d2-83b5-1bc02e5389a0" width="180" alt="Login"/>
  <img src="https://github.com/user-attachments/assets/ea54b985-8573-4a10-b5c9-9133a77ce852" width="180" alt="Login validation"/>
  <img src="https://github.com/user-attachments/assets/9b40b1b9-da1b-4c4c-ab1e-922e6949aa25" width="180" alt="Sign up"/>
  <img src="https://github.com/user-attachments/assets/ebdfd13a-c65c-42b8-bea8-efbf8123c834" width="180" alt="Sign up validation"/>
</p>

### 3. Home Screen

<p align="center">
  <img src="https://github.com/user-attachments/assets/094bffbf-59f0-46a2-8845-1f0dc957bd6e" width="180" alt="Home light 1"/>
  <img src="https://github.com/user-attachments/assets/3c7ff372-9291-4849-8998-85fef142d5f8" width="180" alt="Home light 2"/>
  <img src="https://github.com/user-attachments/assets/98a3d727-f965-486b-a20d-74c186f836b2" width="180" alt="Home dark"/>
</p>

### 4. Search & Article Details

<p align="center">
  <img src="https://github.com/user-attachments/assets/015e9048-570c-47e2-b081-9ff324c35849" width="180" alt="Search 1"/>
  <img src="https://github.com/user-attachments/assets/dd7a8bac-9119-45f3-9369-ca7a878c65c4" width="180" alt="Search 2"/>
  <img src="https://github.com/user-attachments/assets/ba9a96f2-c184-4f76-8455-23d7f11954cc" width="180" alt="Search 3"/>
  <img src="https://github.com/user-attachments/assets/b2d3adee-3417-4c27-a136-41864787b274" width="180" alt="Article details"/>
</p>

### 5. AI Summary & Favorites

<p align="center">
  <img src="https://github.com/user-attachments/assets/db8e905f-b509-4260-ad42-9d645b66b0b1" width="180" alt="AI summary"/>
  <img src="https://github.com/user-attachments/assets/5d3df2f3-5b59-4051-b5ea-fec0c58ce9d5" width="180" alt="Favorites 1"/>
  <img src="https://github.com/user-attachments/assets/f65849ac-761d-4fb9-a0f9-d39f62532d5e" width="180" alt="Favorites 2"/>
  <img src="https://github.com/user-attachments/assets/b41191ca-5c18-45b3-bcb4-b6b435b8faab" width="180" alt="Favorites 3"/>
</p>

### 6. Arabic (RTL) & Error Handling

<p align="center">
  <img src="https://github.com/user-attachments/assets/a1b46d86-d64b-442f-951b-d5deb389b982" width="180" alt="Arabic RTL"/>
  <img src="https://github.com/user-attachments/assets/cf129434-f258-4265-a32c-29b7b0756d6f" width="180" alt="Arabic interface"/>
  <img src="https://github.com/user-attachments/assets/52696558-7419-410d-97f1-09f2c214602f" width="180" alt="Error state"/>
  <img src="https://github.com/user-attachments/assets/053845c5-1830-4726-b809-956bf56a9431" width="180" alt="No internet state"/>
</p>

---

## 3. Packages used

| Package                          | Why it is used                                                                           |
| -------------------------------- | ---------------------------------------------------------------------------------------- |
| `flutter_bloc` / `bloc`          | **State management (Cubit)** – see section 4                                             |
| `get_it`                         | Dependency injection: creates repositories, use cases and cubits and wires them together |
| `go_router`                      | Declarative navigation and the redirect **guard** (onboarding → login → app)             |
| `dio`                            | HTTP client for NewsAPI and Groq (interceptors, timeouts, typed errors)                  |
| `dartz`                          | `Either<Failure, T>` so the data layer returns errors as values instead of throwing      |
| `firebase_core`, `firebase_auth` | Sign up / login / logout and the current user id                                         |
| `cloud_firestore`                | Stores each user's favorites                                                             |
| `shared_preferences`             | Onboarding flag, remembered email, theme and language (per account)                      |
| `flutter_dotenv`                 | Loads API keys from `.env` so they are not hard-coded in source                          |
| `cached_network_image`           | Image loading + disk cache for article images                                            |
| `shimmer`                        | Loading skeleton while headlines load                                                    |
| `lottie`                         | Animations (splash, empty search, empty favorites)                                       |
| `smooth_page_indicator`          | Dots indicator in onboarding                                                             |
| `webview_flutter`                | Opens the full article inside the app                                                    |
| `url_launcher`                   | Opens external links                                                                     |
| `intl` + `flutter_localizations` | English / Arabic localization (`.arb` files) and date formatting                         |
| `flutter_launcher_icons` (dev)   | Generates the app icon                                                                   |
| `flutter_lints` (dev)            | Static analysis rules                                                                    |

---

## 4. State management: Cubit (`flutter_bloc`)

I used **Cubit** from the `flutter_bloc` package.

### 4.1 Why Cubit

1. **One small class per feature.** A Cubit is just a class with methods and `emit(newState)`. There is no extra "provider" layer to learn on top of it: `NewsCubit` has `loadFirstPage()`, `loadMore()`, `refresh()` and every UI state (loading / success / failure / loading-more) is a value of `NewsState`.
2. **The widgets stay normal Flutter widgets.** I read state with `BlocBuilder`, `BlocListener` and `context.read<...>()`. A `StatefulWidget` stays a `StatefulWidget` (for example `NewsCategoryScreen` needs a `ScrollController`), and no widget has to be changed into a special `ConsumerWidget` / `ConsumerStatefulWidget` just to reach the state.
3. **It fits Clean Architecture and `get_it`.** Cubits are plain Dart classes that receive use cases / repositories through the constructor, so the Presentation layer never creates or knows about data sources. Dependencies are registered once in `service_locator.dart`.
4. **State is explicit and one-directional.** The UI can only _call a method_; only the Cubit can _emit a state_; the UI only _renders a state_. This makes bugs easy to trace, and `MyBlocObserver` (in `core/bloc_observer.dart`) logs every state change.
5. **Clear lifecycle.** The Cubit lives exactly as long as the `BlocProvider` that owns it, and then `close()` is called (timers and stream subscriptions are cancelled in `close()`).
6. **Easy to test.** A Cubit has no dependency on the widget tree, so it can be unit-tested by faking its repository / use case.

### 4.2 How state flows in the app

The flow is **one-directional**: the UI only _sends events_, the Cubit is the only one that _emits states_, and the UI only _renders_ them.

<img width="1238" height="1624" alt="01-state-flow" src="https://github.com/user-attachments/assets/cc731a39-59e6-4531-8b52-53a98ee79e38" />


**Read it in order:** A → B → C → D → E → F → G.

|   Step    | What happens                                                               | Example in the app                                                  |
| :-------: | -------------------------------------------------------------------------- | ------------------------------------------------------------------- |
|   **A**   | The user does something and the widget calls a Cubit method                | Scrolling near the end calls `context.read<NewsCubit>().loadMore()` |
|   **B**   | The Cubit immediately emits a "busy" state                                 | `NewsState(status: loading)` or `isLoadingMore: true`               |
|   **C**   | The Cubit asks the use case / repository for the data                      | `GetTopHeadlinesUseCase(category, page)`                            |
| **D / E** | The data source talks to the outside world and gets a response             | `GET /top-headlines` on NewsAPI                                     |
|   **F**   | The result comes back as an `Either`, so errors are values, not exceptions | `Right(NewsPageEntity)` or `Left(Failure)`                          |
|   **G**   | The Cubit emits the final state, and the UI redraws                        | list of articles, or `ErrorRetryView` with a retry button           |

#### Example: the states of `NewsCubit`

**A) First load, refresh and retry**

<img width="2062" height="504" alt="02-newscubit-first-load" src="https://github.com/user-attachments/assets/fcbe19ce-abcb-4a61-b30c-4c76af4ba659" />


**B) Loading the next page (pagination)**

<img width="2134" height="902" alt="03-newscubit-pagination" src="https://github.com/user-attachments/assets/12ff8819-25b9-4917-b125-dd93db438dd0" />


| State                  | What the user sees                                                 |
| ---------------------- | ------------------------------------------------------------------ |
| `loading`              | Shimmer skeleton list                                              |
| `success`              | The list of articles                                               |
| `failure`              | Error message + Retry button (no internet, timeout, rate limit...) |
| `isLoadingMore = true` | The list plus a small loader at the bottom                         |

Step by step for the **home screen**:

1. `NewsAppLayoutScreen.initState()` creates one `NewsCubit` per category (`getIt<NewsCubit>(param1: category)`) and calls `loadFirstPage()`.
2. `NewsCubit` emits `NewsState(status: loading)` → `BlocBuilder` shows the **shimmer** list.
3. The Cubit calls `GetTopHeadlinesUseCase` → `NewsRepository` → `NewsDataSource` → `DioHelper` → NewsAPI.
4. The data source returns `Either<Failure, NewsArticleModel list>`; the repository maps models to `NewsEntity` (the UI never sees models or JSON).
5. `Right` → `emit(status: success, articles: ...)` → the list is drawn. `Left` → `emit(status: failure, failure: ...)` → `ErrorRetryView` with a retry button.
6. When the user scrolls near the end, `loadMore()` emits `isLoadingMore: true`, appends the next page and emits again. `hasReachedMax` stops further requests (also when NewsAPI's free-plan limit is hit).

### 4.3 Which Cubit does what, and how long it lives

| Cubit            | State type                                                                          | Responsibility                                                         | Scope / lifetime                                                                           |
| ---------------- | ----------------------------------------------------------------------------------- | ---------------------------------------------------------------------- | ------------------------------------------------------------------------------------------ |
| `AuthCubit`      | `AuthState` (Initial, Loading, Success, Failure, RouteResolved, OnBoardingFinished) | Login, signup, logout, onboarding flag, start route                    | **App-wide** (`MultiBlocProvider` in `main.dart`)                                          |
| `ThemeCubit`     | `ThemeMode`                                                                         | Light / dark, saved per account, listens to `userIdChanges`            | **App-wide**                                                                               |
| `LocaleCubit`    | `Locale`                                                                            | English / Arabic, saved per account, listens to `userIdChanges`        | **App-wide**                                                                               |
| `FavoritesCubit` | `FavoritesState`                                                                    | Loads / toggles favorites (optimistic update, then saves to Firestore) | **App-wide** (shared by every list and the Favorites tab)                                  |
| `NewsCubit` (×3) | `NewsState`                                                                         | Headlines + pagination of one category                                 | Created in `NewsAppLayoutScreen`, exposed with `BlocProvider.value`, closed in `dispose()` |
| `SearchCubit`    | `SearchState`                                                                       | Debounce, sort, pagination, ignores stale requests (`_requestId`)      | Created in the **search route**, closed when the page is left                              |
| `SummaryCubit`   | `SummaryState`                                                                      | Asks the AI for a summary of one article                               | Created in **ArticleDetailsScreen**, closed with it                                        |

Rule used: **a Cubit is global only if several screens need the same state** (auth, theme, language, favorites). Everything else is scoped to the screen that uses it, so it is created when needed and freed when the screen closes.

### 4.4 Why not Riverpod?

Riverpod is an excellent library and would also work here. I chose Cubit because, for this app:

- It needs **no change to the widget base classes** – `StatelessWidget` / `StatefulWidget` stay as they are, while Riverpod needs `ConsumerWidget` / `ConsumerStatefulWidget` (or a `Consumer`) to get a `ref`.
- Each feature maps to **one class** (`Cubit` + `State`), instead of a Notifier **plus** a provider declaration for each piece of state.
- I already use `get_it` for dependency injection, so a second DI mechanism (Riverpod providers) would duplicate it.
- The explicit `emit` flow with `BlocObserver` made debugging simple.

---

## 5. Architecture

The code is split into three layers. **Dependencies point inward**: Presentation → Domain ← Data. The Domain layer is pure Dart and knows nothing about Flutter, Dio or Firebase.

```
lib/
├── core/                  # shared: router, DI (get_it), network, theme, l10n, errors, utils
├── domain/
│   ├── entity/            # NewsEntity, NewsPageEntity, NewsCategory ...
│   ├── base_repository/   # abstract repositories (contracts)
│   └── use_case/          # GetTopHeadlines, SearchNews, SummarizeArticle
├── data/
│   ├── models/            # JSON models  ⇄  entities
│   ├── data_source/       # NewsDataSource, AiDataSource, FavoritesRemoteDataSource
│   └── repository/        # implementations of the base repositories
└── presentation/
    ├── controllers/       # Cubits + States
    ├── screens/
    └── widgets/
```

### 5.1 Layers and dependencies
<img width="1850" height="2246" alt="04-architecture-layers" src="https://github.com/user-attachments/assets/862e78e4-e1df-4d97-b8d5-5b9c4f23e07f" />


### 5.2 Dependency injection (`get_it`)

`<img width="2772" height="1406" alt="05-dependency-injection" src="https://github.com/user-attachments/assets/5b4cc7f3-8149-42ff-af84-d5d0958634d8" />


- Network clients, data sources, repositories and use cases are **lazy singletons** (one instance for the whole app).
- Cubits are **factories**: every call to `getIt<...>()` gives a new instance whose lifetime is controlled by the `BlocProvider` / widget that created it.

### 5.3 Where each Cubit lives in the widget tree
<img width="3592" height="1446" alt="06-cubit-widget-tree" src="https://github.com/user-attachments/assets/9bc08af6-c75b-4688-8641-c2d59067cc64" />


### 5.4 Data flow of one request (top headlines)

<img width="3310" height="2250" alt="07-request-sequence" src="https://github.com/user-attachments/assets/a7aa361b-51f6-449c-9de7-d6bb86c8e124" />


### 5.5 Navigation guard (`go_router` redirect)

<img width="1342" height="2632" alt="08-navigation-guard" src="https://github.com/user-attachments/assets/ff31828c-5505-4432-a055-89030ee78128" />

### 5.6 Error handling

Every data source catches `DioException` / `FirebaseException` and returns a `Failure(type, message)` inside an `Either`. `FailureType` is `noConnection`, `timeout`, `unauthorized`, `rateLimited`, `maxResultsReached`, `server` or `unknown`. The Cubit puts it in the state and the UI shows a translated message (`failure.localizedMessage(l10n)`), so **no exception ever reaches the UI**.

---

## 6. Getting started

**Requirements:** Flutter (Dart SDK `^3.13.5`), a Firebase project, a NewsAPI key and a Groq key.

```bash
# 1. clone
git clone https://github.com/<your-username>/<your-repo>.git
cd <your-repo>

# 2. create your .env file from the template and fill in your keys
cp .env.example .env
#   NEWS_API_KEY=your_newsapi_key
#   AI_API_KEY=your_groq_key

# 3. install packages
flutter pub get

# 4. run
flutter run

# 5. build the release APK
flutter build apk --release
# output: build/app/outputs/flutter-apk/app-release.apk
```

Firebase: enable **Email/Password** in Authentication and create a **Firestore** database. Favorites are stored in `users/{uid}`.

> ⚠️ `.env` is listed in `.gitignore` and is never committed. Use `.env.example` as the template.

## 7. Download

📦 **Release APK:** see the [Releases](../../releases) page of this repository.
