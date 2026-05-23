# Scope RPG

![Banner](./assets/banner.png)

### What is Scope RPG

Scope RPG is a cross-platform gamified habit tracking application for iOS and Android, built with Flutter and ASP.NET Core. It combines productivity tools (habits, tasks, goals, journaling) with deep RPG mechanics (character progression, equipment, turn-based combat, adventure quests), where all game progress is earned exclusively through real-life actions. The gamification layer was designed using the Octalysis framework and evaluated through user testing with 20 testers over 20 days.

This project was developed as a master thesis at the Faculty of Informatics, Masaryk University.

### Links

- Website & Documentation: [scoperpg.com](https://www.scoperpg.com)
- App Store: *Currently in closed testing*
- Google Play: *Currently in closed testing*
- Thesis PDF: [`/thesis/diploma_thesis.pdf`](./thesis/diploma_thesis.pdf)

### Tech Stack

- **Client:** Flutter (Dart), Bloc, Drift (SQLite), Injectable, go_router, Retrofit
- **Backend:** ASP.NET Core (C#), MediatR, Entity Framework Core, PostgreSQL
- **Infrastructure:** Google Cloud Run, Firebase (Auth, Analytics, Crashlytics, App Check, Remote Config, GenAI), Supabase
- **Security:** AES-256-GCM client-side encryption, PBKDF2-HMAC-SHA-256 key derivation, SQLCipher, HMAC request signing
- **CI/CD:** GitHub Actions, Fastlane, Docker, Google Artifact Registry

### Architecture Diagrams

The [`/diagrams`](./diagrams) folder contains high-resolution architecture diagrams for the project, including system architecture, synchronization flow, battle engine pipeline, encryption key transfer sequence, and the full ERD.

### Screenshots

#### Habits & Habit Soldiers
![Habit Screens](./assets/habit_screens.png)
![Habit Soldiers](./assets/habit_soldiers.png)

#### Battle System
![Battle Screen](./assets/2v2.png)

#### Adventure Quests
![Quest Screens](./assets/quest_screens.png)

#### Goals & Dungeons
![Goal Screens](./assets/goal_screens.png)

#### Journaling
![Journal Screens](./assets/journal_screens.png)

#### Avatar, Equipment & Shop
![Avatar Screens](./assets/avatar_screens.png)
![Item Screens](./assets/item_screens.png)

#### Arena, Real-Life Stats & Leaderboard
![Social Screens](./assets/social_screens.png)

#### Authentication & Encryption
![Auth Screens](./assets/auth_screens.png)

### Future Development

This repository is a snapshot from the time of the thesis submission and will not receive updates. Future development continues in the original private repository.
