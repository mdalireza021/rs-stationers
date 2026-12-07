# Rs Stationers

E-commerce mobile app (Android and iOS) built with Flutter, Riverpod, go_router
and Dio.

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

The app uses sample data by default. To use a real API:

```bash
flutter run --dart-define=USE_MOCK=false --dart-define=API_BASE_URL=https://your.api
```

## Checks

```bash
flutter analyze
```

```bash
flutter test
```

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
  core/       Config, network, errors, theme, shared widgets
  features/
    <feature>/
      domain/        Entities, repository interfaces, use cases (pure Dart)
      data/          Models, data sources, repository implementations
      presentation/  Providers, pages, widgets
      <feature>_injection.dart   Wires the layers together
```

`products` is the complete example. `auth`, `home`, `cart`, `orders` and
`profile` have placeholder pages only.

Dependencies point inward: `presentation` and `data` use `domain`; `domain`
uses neither. Errors cross layers as `Failure` (`core/error`).

## Add a feature

1. `domain/`: the entity, the repository interface and the use cases.
2. `data/`: the model, the data source and the repository implementation.
3. `<feature>_injection.dart`: providers for the above.
4. `presentation/`: providers that call the use cases, then pages and widgets.
5. Add the path to `app/router/routes.dart` and the route to `app_router.dart`.
6. Run `dart run build_runner build`.
