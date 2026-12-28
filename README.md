# Discover More to Life — Faith-rooted, calm-first companion

Bridge is a gentle journey from pain → clarity → purpose → faith. The experience starts neutral and calm, and users control how much is revealed through the Reveal System.

## Run locally

### Website (Next.js)
1. Open the web folder: /web/site
2. Install: npm install
3. Run: npm run dev
4. Visit: http://localhost:3000

Tests:
- Run: npm test
- Coverage: npm run test:coverage

### Mobile (Flutter)
1. Open the app folder: /app/mobile
2. Get packages: flutter pub get
3. Run: flutter run

Tests:
- Run: flutter test
- Coverage: flutter test --coverage

### Firebase emulators (Phase 1)
1. Open the firebase folder: /firebase
2. Install deps: npm install
3. Start emulators: firebase emulators:start --project bridge-demo
4. Seed (optional): npm run seed

Note: Demo mode runs without Firebase. Firebase wiring comes after the core UX is stable.

## Progress
- Milestone 1: Repo structure and README created with web/app/firebase/seed folders.
- Milestone 2: Next.js marketing site with calm tone, SEO-first pages, and local blog data.
- Milestone 3: Flutter app with onboarding, tabs, and demo content in local mode.
- Milestone 4: Reveal System implemented with user-controlled levels and Words of Life screen.
- Milestone 5: Safety flow added with on-device crisis detection and Crisis Support screen.
- Milestone 6: Firebase emulator config, Firestore rules, and seed scripts added.
- Milestone 7: Web and Flutter test suites added with coverage reporting.

## Commit-ready steps
- Stage changes: git add .
- Commit: git commit -m "Add MVP web, app, and emulator scaffolding"
