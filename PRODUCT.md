# Product

<!-- impeccable:product-schema 1 -->

## Platform

adaptive

One Flutter codebase serves Android, iOS, web and desktop. Design priority is confirmed as **Android first, then iOS and web; desktop is secondary**. The product adapts its layout per screen size and OS.

## Users

Primary users: **small produce vendors in Nigeria**, mostly on a **phone**.

- They sell fresh produce from a market stall or a small shop.
- They use the app **between customers**, in short bursts, often holding the phone in one hand.
- Secondary audiences are not confirmed.

## Product Purpose

Frenlo Vendor is the vendor-facing app of the Frenlo agricultural marketplace.

- It lets a vendor run their store from one place: manage products and stock, take and move orders through their lifecycle, track sales and earnings, and change store details.
- Success means a vendor can do these tasks quickly on a phone with little effort and little data.

## Positioning

Not confirmed. No competitor comparison or unique claim has been agreed yet. Do not invent one.

## Operating Context

- Market or shop floor: noisy, busy, frequent interruptions. A task may be stopped and resumed later.
- Phone-first use. Data cost and phone performance matter.
- The app is a UI prototype. All data is mocked in memory (see `ARCHITECTURE.md`). There is no backend yet.
- Money is shown in Naira. Support phone is a Nigerian +234 number. The app is English only.
- A vendor account can be pending approval or suspended. A new vendor signs up, verifies email, and completes a 4-step store onboarding.

## Capabilities and Constraints

Confirmed, built functionality (details in `README.md` and `ARCHITECTURE.md`):

- **Auth:** login, register, email verification, forgot/reset password, pending-approval and suspended states.
- **Onboarding:** business info, contact details, verification, success.
- **Dashboard:** key metrics, category ring, sales trend chart with All / 7 / 14 / 30-day ranges.
- **Products:** browse with bundled stock photos, search, add, edit, delete; low-stock marker at 10 and a limit of 50 products.
- **Orders:** list with status filters; lifecycle Pending → Accepted → Preparing → Ready for Pickup → Completed or Cancelled; order details.
- **Sales:** summary cards, transaction history, bar chart; today / week / month / all filters; 10 % commission.
- **Store:** open/closed toggle, profile edit, operating hours, logo and banner photos (compressed to size budgets).
- **Notifications:** unread badges, mark as read, delete, clear all.
- **Settings & help:** light / dark / system theme, help and support screen.
- **Persistence:** only theme mode, store profile and photos, and decided order statuses survive a restart.

Terminology to keep: vendor, store, produce, order, status names above, "Ready for Pickup", commission.

Open decisions:

- Real backend, auth and payment flow: not defined.
- Secondary audiences: not confirmed.
- Any future feature not listed above: not confirmed.

## Brand Commitments

- App name: **Frenlo Vendor**. Wordmark: **FRENLO**. Tagline: "Agricultural Marketplace".
- Copyright line: `© 2026 UIAN. All rights reserved.` Owner: UIAN.
- Brand green: `#1C4815`. Dark-mode primary: `#9AEB8D`. Deliberate produce colours stay.
- Light and dark themes both exist and must be kept.
- Support contacts in the app: `support@frenlo.com`, `vendor@frenlo.com`, `+234 800 FRENLO (476 9269)`.
- Logo and splash images exist under `assets/images/` (`frenlo_logo*.png`). They were renamed only; the artwork may still show the old "GrowBox" wordmark and needs a redraw. This is an open item.
- Voice: not formally confirmed beyond the plain, short labels now in `lib/core/constants/app_strings.dart`.

## Evidence on Hand

- Bundled produce photos: `assets/images/produce/` (real image files for products and categories).
- Logo and splash art: `assets/images/`.
- Mock data: `lib/data/mock/`, demo orders built in `OrdersProvider`, transactions derived from orders.
- Docs: `README.md`, `ARCHITECTURE.md`.
- Not available: real vendor users, testimonials, sales data from production, real store photos, store-listing text. Do not fabricate these.

## Product Principles

1. **Phone first, one thumb.** Every task must be complete on a phone in short bursts between customers.
2. **Fast on low-end phones and low data.** Keep screens light, images small and motion modest.
3. **Nigerian market truth.** Naira prices, +234 contacts, English only, local produce and store context.
4. **Keep Frenlo's identity.** Keep the name, wordmark, brand green `#1C4815`, `#9AEB8D` dark primary, and both light and dark themes.
5. **Numbers must agree.** Dashboard, Sales and Orders read from one source, so figures never conflict.

## Accessibility & Inclusion

- Flutter widget tests pin text scaling at 1.0 / 1.5 / 2.0× and widths 320 / 360 / 390 / 1440 px in both themes, with no overflow.
- No formal accessibility standard (for example WCAG level) has been agreed. Open decision.
- Outdoor sunlight use (glare on a phone screen) is likely from the operating context, but is not yet a confirmed requirement.
