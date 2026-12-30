# DMOR CONTROL

**The Master Control Center**<br>
*One Control. One Connected World.*

Flutter foundation for the private DMOR LAND owner-control application.

## Included
- DMOR CONTROL branding and the supplied launcher icon.
- Arabic, Turkish and English interface strings; system locale is used when supported.
- Email/password sign-in and password-reset request through Supabase Auth.
- Fail-closed administrator gate using the server-side `public.is_admin()` RPC.
- Dashboard module placeholders that are clearly marked as not yet integrated.
- Codemagic workflow for analysis, widget tests and Android Debug APK output.
- Android platform generation script, app label and five launcher icon densities.

## Requirements
- Flutter stable (Dart 3.9 or newer).
- Python 3 for the Android branding helper (available on standard Codemagic macOS build machines).

## Local setup

```bash
flutter create --platforms=android --org com.dmor --project-name dmor_control --android-language kotlin --no-pub .
bash tool/prepare_android.sh
flutter pub get
flutter analyze
flutter test
flutter run
```

## Supabase build configuration

Pass the project URL and **Publishable** key at build time. Never add a service-role key or database password to this app or repository.

```bash
flutter run \
  --dart-define=SUPABASE_URL=https://YOUR_PROJECT_REF.supabase.co \
  --dart-define=SUPABASE_PUBLISHABLE_KEY=YOUR_PUBLISHABLE_KEY
```

For Codemagic, add these environment variables in the app's environment-variable settings:
- `SUPABASE_URL`
- `SUPABASE_PUBLISHABLE_KEY`

The application requires the authenticated session to pass the `public.is_admin()` RPC. If the RPC is absent, returns false, or errors, access is denied. This client check is an additional gate; RLS must independently protect every table and storage object.

## Build

The committed `codemagic.yaml` is at the repository root. It generates the Android host project when absent, runs formatting/analyzer/tests, and stores the Debug APK artifact. A production Release build still needs Android signing configuration and separate verification before distribution.

## Feature checklist

See [`docs/FEATURE_STATUS.md`](docs/FEATURE_STATUS.md) for the status of each requested module.

## Current implementation boundary

The login flow, password-reset request, server-side admin check, branding, navigation shell, and CI definition are implemented as a foundation. The management modules are placeholders. Real messaging, uploads, content editing, notifications, analytics, realtime and other database operations are **not** claimed as complete. No Supabase migration is included or executed.
