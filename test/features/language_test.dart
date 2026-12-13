import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rs_stationers/core/l10n/english_strings.dart';
import 'package:rs_stationers/core/l10n/language_provider.dart';
import 'package:rs_stationers/core/l10n/string_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fake_api.dart';
import '../support/pump_app.dart';

Map<String, dynamic> lang(
  int id,
  String code,
  String native, {
  bool isDefault = false,
  bool rtl = false,
}) => {
  'Id': id,
  'Name': native,
  'NativeName': native,
  'Code': code,
  'Locale': code,
  'IsRtl': rtl,
  'IsDefault': isDefault,
};

FakeApi languageApi({
  List<Map<String, dynamic>>? languages,
  Map<String, String> bnLabels = const {'nav.home': 'হোম'},
}) {
  final list =
      languages ??
      [lang(2, 'en', 'English', isDefault: true), lang(3, 'bn', 'বাংলা')];
  return storeApi((route, request) {
    if (route == 'GET /storefront/languages') {
      return FakeReply.ok({'Languages': list, 'DefaultLanguageId': 2});
    }
    if (route == 'GET /storefront/language-resources') {
      final asked = request.headers['Accept-Language'];
      return FakeReply.ok({
        'LanguageCode': asked ?? 'en',
        'Resources': asked == 'bn' ? bnLabels : <String, String>{},
      });
    }
    return null;
  });
}

Iterable<String?> sent(FakeApi api, String route) => api.requests
    .where((r) => '${r.method} ${r.path}' == route)
    .map((r) => r.headers['Accept-Language'] as String?);

/// Minimal CSV: quoted fields may hold commas, quotes (doubled) and new lines.
List<List<String>> parseCsv(String text) {
  final rows = <List<String>>[];
  var row = <String>[];
  final field = StringBuffer();
  var quoted = false;
  for (var i = 0; i < text.length; i++) {
    final c = text[i];
    if (quoted) {
      if (c == '"' && i + 1 < text.length && text[i + 1] == '"') {
        field.write('"');
        i++;
      } else if (c == '"') {
        quoted = false;
      } else {
        field.write(c);
      }
    } else if (c == '"') {
      quoted = true;
    } else if (c == ',') {
      row.add(field.toString());
      field.clear();
    } else if (c == '\n' || c == '\r') {
      if (c == '\r' && i + 1 < text.length && text[i + 1] == '\n') i++;
      row.add(field.toString());
      field.clear();
      rows.add(row);
      row = <String>[];
    } else {
      field.write(c);
    }
  }
  return rows;
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('no Accept-Language is sent before a language is chosen', (
    tester,
  ) async {
    final api = languageApi();
    await pumpApp(tester, api);

    expect(api.requests, isNotEmpty);
    expect(
      api.requests.map((r) => r.headers['Accept-Language']),
      everyElement(isNull),
    );
  });

  testWidgets('a saved language is sent on every request', (tester) async {
    final api = languageApi();
    await pumpApp(
      tester,
      api,
      overrides: [initialLanguageCodeProvider.overrideWithValue('bn')],
    );

    expect(
      api.requests.map((r) => r.headers['Accept-Language']),
      everyElement('bn'),
    );
  });

  testWidgets('choosing a language reloads text, labels and saves the code', (
    tester,
  ) async {
    final api = languageApi();
    await pumpApp(tester, api);
    expect(find.byTooltip('Home'), findsWidgets);

    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    await tester.tap(find.text('বাংলা'));
    await tester.pumpAndSettle();

    expect(find.byTooltip('হোম'), findsWidgets);
    // A key the language has not translated stays English.
    expect(find.byTooltip('Account'), findsWidgets);
    expect(sent(api, 'GET /home/sliders').last, 'bn');
    expect(sent(api, 'GET /storefront/language-resources').last, 'bn');
    final preferences = await SharedPreferences.getInstance();
    expect(readLanguageCode(preferences), 'bn');
  });

  testWidgets('choosing the default language forgets the choice', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'language_code': 'bn'});
    final api = languageApi();
    await pumpApp(
      tester,
      api,
      overrides: [initialLanguageCodeProvider.overrideWithValue('bn')],
    );
    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    final preferences = await SharedPreferences.getInstance();
    expect(readLanguageCode(preferences), isNull);
    expect(sent(api, 'GET /home/sliders').last, isNull);
  });

  testWidgets('a saved language the store switched off is dropped', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'language_code': 'fr'});
    final api = languageApi();
    await pumpApp(
      tester,
      api,
      overrides: [initialLanguageCodeProvider.overrideWithValue('fr')],
    );

    final preferences = await SharedPreferences.getInstance();
    expect(readLanguageCode(preferences), isNull);
    expect(sent(api, 'GET /home/sliders').last, isNull);
  });

  testWidgets('a first launch uses the phone language when the store has it', (
    tester,
  ) async {
    final api = languageApi();
    await pumpApp(
      tester,
      api,
      overrides: [deviceLocaleProvider.overrideWithValue(const Locale('bn'))],
    );

    expect(sent(api, 'GET /home/sliders').last, 'bn');
    expect(find.byTooltip('হোম'), findsWidgets);
    // The phone's guess is not saved as a choice.
    final preferences = await SharedPreferences.getInstance();
    expect(readLanguageCode(preferences), isNull);
  });

  testWidgets('the picker is hidden when the store has one language', (
    tester,
  ) async {
    final api = languageApi(
      languages: [lang(2, 'en', 'English', isDefault: true)],
    );
    await pumpApp(tester, api);
    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();

    expect(find.byType(ChoiceChip), findsNothing);
  });

  testWidgets('a right to left language mirrors the layout', (tester) async {
    final api = languageApi(
      languages: [
        lang(2, 'en', 'English', isDefault: true),
        lang(4, 'ar', 'العربية', rtl: true),
      ],
    );
    await pumpApp(
      tester,
      api,
      overrides: [initialLanguageCodeProvider.overrideWithValue('ar')],
    );

    final context = tester.element(find.byType(Scaffold).first);
    expect(Directionality.of(context), TextDirection.rtl);
  });

  test('every key has English text, and the CSV for translators matches', () {
    final rows = parseCsv(File('docs/l10n/strings.csv').readAsStringSync());
    expect(rows.first.take(2), ['key', 'en']);
    final csv = {for (final row in rows.skip(1)) row[0]: row[1]};
    expect(csv, englishStrings);
    expect(englishStrings[StringKeys.cartCheckout], 'Checkout');
    expect(
      englishStrings.keys,
      everyElement(matches(RegExp(r'^[a-z]+(\.[a-z_]+)+$'))),
    );
  });
}
