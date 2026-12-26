# IdeaSpark — Hackathon Ideas Hub

A full-stack hackathon idea hub built with **Serverpod 4.2.0** (PostgreSQL backend) and **Flutter Web** (Material 3 + Google Fonts).

- **GitHub Repository:** https://github.com/nikunjgoyal19/nikunj-ideaspark-hub
- **Serverpod Cloud Target:** https://nikunj-ideaspark-hub.serverpod.space

## Features

- **Serverpod Backend (`IdeaEndpoint`)**
  - Full CRUD (`create`, `list`, `getById`, `update`, `setStatus`, `upvote`, `delete`)
  - Filtering by track/category, workflow stage, case-insensitive search, and sorting (`newest`, `popular`, `title`)
  - Idempotent `seedSamples()` with 8 curated hackathon ideas
  - `random()` spark picker (auto-seeds if database is empty)
  - Live server-side analytics (`stats()` returning KPI totals, track/stage distributions, and top-voted leaderboard)
  - Typed input validation via `IdeaException`

- **Flutter Web Frontend (`IdeaSpark`)**
  - **Discover** view with live KPI cards, track chips, search, stage/sort filters, upvote toggle, pitch copy, edit & delete dialogs
  - **Board** view with 4-column Kanban pipeline (`Idea → Shortlisted → Building → Shipped`) and one-tap stage advancement
  - **Insights** view with distribution bars and top-voted leaderboard
  - **Random Spark** modal & Light/Dark theme toggle

## Project Structure

- `ideaspark_server/` — Serverpod backend, database models (`.spy.yaml`), migrations, and compiled Flutter web bundle (`web/app/`)
- `ideaspark_client/` — Auto-generated typed Dart client
- `ideaspark_flutter/` — Responsive Flutter Web application

## Local Development

```bash
cd ideaspark_server
serverpod start
```

## Build Flutter Web Bundle

```bash
cd ideaspark_flutter
flutter build web --base-href / --output ../ideaspark_server/web/app
```

## Deploy to Serverpod Cloud

```bash
cd ideaspark_server
scloud auth login
scloud deploy
```
