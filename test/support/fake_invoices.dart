import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:rs_stationers/core/files/invoice_files.dart';
import 'package:rs_stationers/core/push/local_notifications.dart';

/// Keeps invoices in memory: real files do not finish inside a widget test.
class FakeInvoiceFiles implements InvoiceFiles {
  final saved = <String, List<int>>{};
  final opened = <String>[];
  var openResult = InvoiceOpenResult.opened;

  @override
  Future<void> save(String name, List<int> bytes) async => saved[name] = bytes;

  @override
  Future<InvoiceOpenResult> open(String name) async {
    opened.add(name);
    return openResult;
  }

  @override
  Future<void> deleteAll() async => saved.clear();
}

class FakeNotifications implements LocalNotifications {
  final shown = <({int id, String title, String payload})>[];
  final remote = <RemoteMessage>[];
  var cleared = false;

  /// What a tap on a notification calls.
  late void Function(String payload) tap;

  @override
  Future<void> initialize(void Function(String payload) onTap) async =>
      tap = onTap;

  @override
  Future<void> show({
    required int id,
    required String title,
    required String body,
    required String payload,
  }) async => shown.add((id: id, title: title, payload: payload));

  @override
  Future<void> showRemote(RemoteMessage message) async => remote.add(message);

  @override
  Future<void> cancelAll() async => cleared = true;
}
