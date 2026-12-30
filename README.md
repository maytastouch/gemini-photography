# Gemini Photography (Jaspr)

Editorial & lifestyle photography storefront, interactive calendar booking studio, and photographer CMS dashboard built with **Jaspr (Dart)** using **Clean Architecture** and **Test-Driven Development (TDD)**.

## Architecture Overview

```text
lib/
├── core/
│   ├── config/          # BrandConfig & AssetRegistry (swap client branding/photos here)
│   ├── theme/           # DesignTokens & type-safe Dart CSS (global_styles.dart)
│   └── utils/           # CurrencyFormatter & DateFormatter
├── domain/
│   ├── entities/        # PhotographyPackage, Booking, TimeSlot, PortfolioItem, Testimonial, FaqItem
│   ├── repositories/    # Pure interfaces (swap mock repos for real backend/CMS later)
│   └── usecases/        # GetAvailableSlots, CreateBooking, UpdateBookingStatus, FilterPortfolio
├── data/
│   ├── datasources/     # MockStudioSeed (placeholder packages, gallery, bookings, FAQs)
│   └── repositories/    # InMemory*Repository implementations (reactive storefront <-> CMS sync)
└── presentation/
    ├── state/           # BookingController, PortfolioController, CmsController, AppDependencies
    ├── components/      # Storefront sections, CalendarWidget, and Photographer CMS components
    └── pages/           # StorefrontPage & CmsPage
```

## Plugging In Real Client Assets Later

1. **Brand identity & studio copy**: Update `lib/core/config/brand_config.dart` (name, contact email/phone, studio address, deposit %, studio hours).
2. **Colors & typography**: Adjust `lib/core/theme/design_tokens.dart` (`accent`, `canvas`, `serifFont`, `sansFont`).
3. **Client photography**: Drop real JPG/WebP photos into `web/assets/photos/` and update the `src` paths in `lib/core/config/asset_registry.dart`—every component pulls from `AssetRegistry.resolve(...)` with zero UI code edits required.
4. **Backend / CMS integration**: Implement `PackageRepository`, `BookingRepository`, and `StudioContentRepository` against your API/database and wire them in `lib/presentation/state/app_dependencies.dart`.

## Running Tests & Static Analysis

```bash
dart test
dart analyze --fatal-infos
```

## Building & Previewing Locally

```bash
dart compile js -O2 --no-source-maps lib/main.client.dart -o web/main.client.dart.js
dart run tool/serve.dart 8080
```

Then open `http://localhost:8080`.

## Deploying to GitHub Pages (Free)

The `web/` folder is pre-built with a minified production bundle, relative asset paths, `.nojekyll`, and `404.html`, alongside `.github/workflows/deploy-pages.yml`:

1. Initialize Git, commit the project, and push to a GitHub repository on the `main` branch.
2. In your GitHub repo, open **Settings → Pages → Build and deployment → Source** and select **GitHub Actions**.
3. The included workflow deploys `web/` automatically and prints your live `https://<username>.github.io/<repo>/` preview URL to share with your client.
