# Rs Stationers

Shopper app (Android and iOS) for the Rs Stationers store, built with Flutter,
Riverpod, go_router and Dio. The API is described in
[docs/storefront-api](docs/storefront-api/developer-guide.md).
Addresses follow the newer [address API](docs/storefront-api/mobile-address-api.md), which
needs the backend release it describes.

## Run

```bash
flutter pub get
```

```bash
dart run build_runner build
```

```bash
flutter run
```

While developing, keep the code generator running in a second terminal:

```bash
dart run build_runner watch
```

The app talks to the live API by default. For a local server:

```bash
flutter run --dart-define=API_BASE_URL=http://localhost:3000/api/v1
```

Browsing is safe against the live API; placing an order creates a real one.

iOS needs version 15.0 or later.

## Checks

```bash
flutter analyze
```

```bash
flutter test
```

Tests run against a fake server (`test/support`), never the real one.

## Notifications

The app uses the Firebase project `rs-stationers`. Its settings are in
`android/app/google-services.json` and `ios/Runner/GoogleService-Info.plist`.
Never add the service account key; it belongs to the server.

The splash page registers each phone's push token with `POST /appstart`, and it
is sent again after sign in, sign out and a token change. See
[the integration notes](docs/storefront-api/mobile-app-integration.md).

iOS does not receive a push token yet. It needs a paid Apple Developer account,
then:

1. In Xcode, add the Push Notifications capability, and Background Modes with
   Remote notifications.
2. Upload an APNs key in the Firebase console.
3. Ask for permission on iOS too, in
   `lib/core/push/device_registration.dart`.

## Release (Android)

Release builds are signed with two files that are not committed to git:

- `android/app/upload-keystore.jks`: the signing key
- `android/key.properties`: its passwords and alias

Back both up outside this folder, and copy them in on any other machine that
makes release builds.

For the Play Store:

```bash
flutter build appbundle --release
```

For installing directly on a phone:

```bash
flutter build apk --release
```

Raise `version` in `pubspec.yaml` before each store upload.

## Structure

```
lib/
  app/        App widget and router
  core/       Config, network, session, errors, theme, shared widgets
  features/
    <feature>/
      domain/        Entities, repository interfaces, use cases (pure Dart)
      data/          Repository implementations
      presentation/  Providers, pages, widgets
      <feature>_injection.dart   Wires the layers together
```

- One freezed class per API shape, in `domain/entities`. JSON keys are
  PascalCase (`build.yaml`).
- Use cases exist only where there is logic (sign in, place order, change
  password); otherwise providers call the repository interface.
- All requests go through `ApiClient`, which adds the headers, handles the
  `Data` envelope and throws a `Failure`.
- Anything that depends on who is shopping watches `sessionProvider`.
- Money is shown from the server's `Formatted*` strings and never calculated.

## Add a feature

1. `domain/`: the entity and the repository interface.
2. `data/`: the repository implementation.
3. `<feature>_injection.dart`: providers for the above.
4. `presentation/`: providers, then pages and widgets.
5. Add the path to `app/router/routes.dart` and the route to `app_router.dart`.
6. Run `dart run build_runner build`.
