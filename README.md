<div align="center">

# Fleetly

**Manage your vehicles, drivers, trips, rentals and expenses in one place.**

[![Flutter](https://img.shields.io/badge/Flutter-3.47%2B-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.13.7%2B-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![State: GetX](https://img.shields.io/badge/State-GetX-8A2BE2)](https://pub.dev/packages/get)
[![Platforms](https://img.shields.io/badge/Platforms-Android%20%7C%20iOS-lightgrey)](#-requirements)
[![Status](https://img.shields.io/badge/Status-In%20development-orange)](#-roadmap)

</div>

Fleetly is a mobile app for people who own and run a few vehicles: cars, bikes
or trucks that are rented out with a driver, used for tours, or driven
personally. It keeps every vehicle's papers, trips, expenses, rentals and
driver salaries together, reminds you before a document expires, and shows
what each vehicle earns or loses.

It is built for Bangladesh: amounts are in Taka (৳), plates look like
`DHK-METRO-KA-11-2233`, and reminders cover local papers such as the tax
token, fitness certificate, route permit and AIT.

> **Status:** in active development. The design is complete (56 screens and
> sheets) and the app is being built screen by screen. There is no backend yet, so
> screens run on mock data. See the [Roadmap](#-roadmap).

---

## 📑 Table of Contents

- [Design Preview](#-design-preview)
- [Features](#-features)
- [Requirements](#-requirements)
- [Getting Started](#-getting-started)
- [Project Structure](#-project-structure)
- [Design System](#-design-system)
- [Data & Backend](#-data--backend)
- [Testing](#-testing)
- [CI/CD](#-cicd)
- [Tech Stack](#-tech-stack)
- [Roadmap](#-roadmap)
- [License](#-license)

---

## 🎨 Design Preview

Screens from the Fleetly design, which the app is being built to match.

<table width="100%">
  <tr>
    <th width="25%">Welcome</th>
    <th width="25%">Home</th>
    <th width="25%">Garage</th>
    <th width="25%">Add Vehicle</th>
  </tr>
  <tr>
    <td width="25%" valign="top"><img src="docs/screenshots/welcome.png" width="100%" alt="Welcome screen with Facebook, Google and email sign-in"></td>
    <td width="25%" valign="top"><img src="docs/screenshots/home.png" width="100%" alt="Home screen with this month's expenses, quick actions and upcoming reminders"></td>
    <td width="25%" valign="top"><img src="docs/screenshots/garage.png" width="100%" alt="Garage screen listing vehicles with status, plate, driver and document alerts"></td>
    <td width="25%" valign="top"><img src="docs/screenshots/add_vehicle.png" width="100%" alt="Add vehicle form with type, name, brand, model and registration fields"></td>
  </tr>
  <tr>
    <th width="25%">Drivers</th>
    <th width="25%">Rentals</th>
    <th width="25%">Trips</th>
    <th width="25%">Reports</th>
  </tr>
  <tr>
    <td width="25%" valign="top"><img src="docs/screenshots/drivers.png" width="100%" alt="Drivers screen with on-duty count, salary dues and advances"></td>
    <td width="25%" valign="top"><img src="docs/screenshots/rentals.png" width="100%" alt="Rentals screen with active rentals, returning vehicles and dues"></td>
    <td width="25%" valign="top"><img src="docs/screenshots/trips.png" width="100%" alt="Trips screen with rent, tour and personal trips and their income"></td>
    <td width="25%" valign="top"><img src="docs/screenshots/reports.png" width="100%" alt="Reports screen with net profit and income versus expense"></td>
  </tr>
</table>

---

## ✨ Features

The app has five tabs (**Home, Garage, Rentals, Reports, Settings**) plus the
screens opened from them.

### 🏠 Home & Reminders
- This month's expenses at a glance, with trips, distance and fuel used.
- Quick actions: start a trip, add an expense, add a vehicle, add a driver.
- **Document reminders** for fitness, insurance, tax token, route permit, AIT,
  registration renewal and driving license, grouped into *Overdue*,
  *Due Soon* and *Upcoming*, with a notification before each expiry.
- Recent expenses and a notification / history feed.

### 🚙 Garage
- Every vehicle (car, bike, cycle, truck) with its photo, plate, assigned
  driver, odometer and mileage.
- Status filters: *Active*, *On Trip*, *Inactive*.
- An alert on each card when a paper has expired.
- Vehicle details with its documents; add, edit and delete vehicles.

### 👤 Drivers
- Drivers on monthly salary, on contract, or yourself as the owner.
- Salary due, advances paid and who is on duty today.
- Driver details, add and edit.

### 🧭 Trips & Expenses
- Trips by purpose: **Rent**, **Tour** or **Personal**, with route, dates,
  driver and income.
- Expenses by category (fuel, maintenance, toll & parking, fines, washing,
  driver salary, …) and payment method (Cash, bKash, Nagad, Bank).
- Custom expense categories.

### 🤝 Rentals & Customers
- Rentals with or without a driver: daily rate, dates, amount due.
- *Active*, *Upcoming* and *Returned* rentals; return a vehicle when it comes
  back.
- Customer list with their rental history, and an availability calendar per
  vehicle.

### 📊 Reports
- Net profit for this month, last month, 3 months or the year.
- Income vs expense chart, profit or loss per vehicle, and an expense
  breakdown.
- Usage split between rent, tour and personal days.
- Record payments and export a report.

### ⚙️ Settings
- Profile, my account, change password.
- Light / dark theme and language: English, বাংলা, العربية (with RTL).
- Premium plan.

---

## 🧰 Requirements

| Tool | Version |
| --- | --- |
| Flutter | 3.47 or newer (stable) |
| Dart | 3.13.7 or newer |
| Android | `minSdk` = Flutter default (`flutter.minSdkVersion`) |
| iOS | 15.0 or newer |

Fleetly targets **Android and iOS** only.

---

## 🚀 Getting Started

```bash
git clone https://github.com/tonmoybosunia24/Fleetly.git
cd Fleetly
flutter pub get
flutter run --dart-define=ENV=dev
```

`ENV` accepts `dev`, `staging` or `prod` (anything else falls back to `dev`).
It is fixed at compile time, so a release build can't point at a dev server.
To use another server, pass `--dart-define=API_BASE_URL=https://your.api.com`.

**Release builds**

```bash
flutter build appbundle --release --dart-define=ENV=prod
flutter build ipa --release --dart-define=ENV=prod
```

---

## 🏗 Project Structure

Feature-first, with the same `View → Controller → Repository → NetworkCaller`
layering in every feature and GetX for state, dependency injection and routing.

```text
lib/
├── main.dart, app.dart           # Entry point and GetMaterialApp (themes, locales, routes)
├── bindings/app_binding.dart     # App-wide dependencies (NetworkCaller)
├── routes/                       # AppRoutes (names) and AppPages (screen + binding)
├── core/
│   ├── config/                   # EnvConfig: dev / staging / prod and base URL
│   ├── network/                  # NetworkCaller, ApiEndpoints, ResponseData, AppError
│   ├── storage/                  # StorageService (preferences + secure tokens)
│   ├── theme/                    # AppColors, AppColorScheme (light / dark), AppTheme
│   ├── localization/             # en_US, bn_BD, ar_SA
│   ├── utils/                    # AppDimensions, AppStrings, asset paths, ViewStateMixin, …
│   └── widgets/                  # Custom* shared widgets (button, text field, state view, …)
└── features/<feature>/
    ├── binding/  controller/  view/
    └── model/  repository/  widgets/   # when the feature needs them
```

`main` is the shell: the header and the five tabs (Home, Garage, Rentals,
Reports, Settings). `home` and `reminders` (including the add-reminder and
vehicle-picker sheets) are built with mock data; `garage`, `rentals` and
`reports` exist as placeholder tabs; `drivers`, `trips`, `expenses`, `customers`
and `notifications` are still to come. `splash`, `onboarding`, `auth` and
`settings` (profile, theme, language and logout) already exist and are being
restyled to the design.

The full rules (layering, naming, widget placement, data screens) are in
[`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md). [`AGENTS.md`](AGENTS.md) holds
the short version that AI coding agents load automatically.

---

## 🎨 Design System

All colors, text styles and sizes come from the design and live in one place,
so screens never hardcode them.

**Colors** (`lib/core/theme/app_colors.dart`, read with `context.appColors`)

| Role | Light | Used for |
| --- | --- | --- |
| `primary` | `#FA4A0C` | Buttons, selected tab, active chips, links |
| `background` | `#F5F5F5` | Screen background |
| `surface` | `#FFFFFF` | Cards, bottom sheets |
| `border` | `#E0E0E0` | Card and input borders, dividers |
| `textPrimary` | `#090A1C` | Titles and main text |
| `textMuted` | `#7E7D7D` | Meta rows, subtitles |
| `textHint` | `#9E9E9E` | Placeholders |
| `success` / `warning` / `error` / `info` / `indigo` / `teal` | `#34C759` / `#FFCC00` / `#FF383C` / `#0088FF` / `#6155F5` / `#14B8A6` | Status badges, reminder and category icons |

Each status color has a soft tint (`successSoft`, `errorSoft`, …) for the
background behind its icon or badge. `primaryGradient` (`#FA4A0D` →
`#FB7B3E`) fills the summary cards. Every role has a dark-mode value too.

**Typography**: Poppins everywhere, through `CustomText` and
`context.textTheme` (table of styles in
[`docs/ARCHITECTURE.md` §4.2](docs/ARCHITECTURE.md#42-typography--text-customtext)).

**Sizes**: every padding, gap, radius and icon size is a token in
`lib/core/utils/app_dimensions.dart`, scaled for the screen with `getWidth`,
`getHeight`, `getRadius` and `getSp`. The design frame is `412 × 917`.

---

## 🔌 Data & Backend

Fleetly has **no backend yet**. Until it has one, each feature's repository
will return mock data through the same `ResponseData<T>` API the real calls
use, so switching to a server later only changes the repositories.

Every screen that loads data shows the same five states: a skeleton while
loading, then content, empty, error or offline, with pull-to-refresh and a
retry button. In debug builds a ⚙ button on each of these screens forces any
state, so all of them can be checked without a server.

When a backend arrives, `NetworkCaller` (`lib/core/network/network_caller.dart`)
already handles:

- `Authorization: Bearer <token>` on every request; tokens kept in secure
  storage.
- Refreshing an expired token before a request, and one refresh + retry after
  a `401`; parallel requests share a single refresh.
- Logging out only when the refresh is refused (`400` / `401` / `403`);
  network errors, timeouts and `5xx` keep the session.
- Showing the server's `message` field on errors, and an offline error when
  the server can't be reached.

The request and response formats the server must follow are in
[`docs/ARCHITECTURE.md` §6.1 Backend Contract](docs/ARCHITECTURE.md#61-backend-contract).

---

## ✅ Testing

```bash
dart format lib test   # CI fails on unformatted files
flutter analyze        # keep at 0 warnings / 0 errors
flutter test
```

| Area | What is covered |
| --- | --- |
| Architecture | Fails on hardcoded colors, raw `Text`, hardcoded asset paths, `print`, network imports in views or controllers, `_buildXxx()` methods, hoisted sizes, unprefixed feature widgets, malformed doc comments |
| Localization | Every language has every key, with no empty values |
| Network | Response parsing, error mapping, token refresh, logout rules, timeouts, offline handling, upload retry |
| Screen states | Loading, content, empty, error and offline; late and closed replies ignored |
| Features & models | `VehicleDocument` status, `Reminder` status/filtering and `RemindersController` |
| Utils & widgets | Validators, `AppFormatters`, `AppError`, `CustomButton` |

---

## 🔁 CI/CD

[`.github/workflows/flutter-ci.yml`](.github/workflows/flutter-ci.yml) runs on
GitHub Actions:

| Trigger | What runs | Output |
| --- | --- | --- |
| Pull request to `main` / `dev` | format check, `flutter analyze`, `flutter test` | coverage report |
| Push to `dev` | the checks + release APK with `ENV=dev` | APK artifact |
| Push to `main` | the checks + release APK with `ENV=staging` | APK artifact |
| Tag `v1.2.3` | the checks + signed APK and AAB with `ENV=prod` | GitHub Release |

Signed releases need these repository secrets: `ANDROID_KEYSTORE_BASE64`,
`ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD`.
Without them, branch builds use debug keys and tag releases fail. For signed
local builds, create `android/key.properties` (git-ignored).

---

## 📦 Tech Stack

| Concern | Package |
| --- | --- |
| State, DI, routing, translations | [`get`](https://pub.dev/packages/get) |
| Responsive sizing | [`flutter_screenutil`](https://pub.dev/packages/flutter_screenutil) |
| Preferences | [`get_storage`](https://pub.dev/packages/get_storage) |
| Secure token storage | [`flutter_secure_storage`](https://pub.dev/packages/flutter_secure_storage) |
| HTTP and connectivity | [`http`](https://pub.dev/packages/http), [`connectivity_plus`](https://pub.dev/packages/connectivity_plus) |
| SVG icons | [`flutter_svg`](https://pub.dev/packages/flutter_svg) |
| Font | [`google_fonts`](https://pub.dev/packages/google_fonts) (Poppins) |
| Formatting | [`intl`](https://pub.dev/packages/intl) via `AppFormatters` |
| Logging | [`logger`](https://pub.dev/packages/logger) via `AppLogger` |

---

## 🗺 Roadmap

**Done**
- [x] App name, bundle ID (`com.tonmoybosunia.fleetly`) and app icon
- [x] Design tokens: colors, text styles and sizes from the design
- [x] Base: theming, three languages with RTL, network layer, screen states

**Next**
- [x] App shell: header and the Home, Garage, Rentals, Reports and Settings tabs
- [x] Home dashboard, reminders list and add-reminder bottom sheets
- [ ] Notifications and history
- [ ] Garage: vehicle list, details, add / edit / delete, documents
- [ ] Drivers: list, details, add / edit
- [ ] Trips and expenses
- [ ] Rentals, customers, return vehicle, availability calendar
- [ ] Reports, payments and export
- [x] Auth flow from the design: splash, onboarding, welcome, login, register, forgot password with OTP
- [ ] Profile & settings, premium
- [ ] Native splash screen
- [ ] Backend and real data
- [ ] iOS build in CI

---

## 📄 License

Distributed under the **MIT License**. See [`LICENSE`](LICENSE).

Copyright © 2026 Md Tonmoy Bosunia
