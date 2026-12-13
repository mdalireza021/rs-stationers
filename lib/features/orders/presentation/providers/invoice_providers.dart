import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/files/invoice_files.dart';
import '../../../../core/push/local_notifications.dart';
import '../../../../core/session/session.dart';
import '../../../../core/widgets/feedback.dart';
import '../../orders_injection.dart';
import '../../../../core/l10n/l10n.dart';

part 'invoice_providers.g.dart';

/// Downloads and opens invoices. Lives as long as the app, so a download is
/// finished and a notification tap answered whichever page is showing.
class Invoices {
  Invoices(this._ref);

  final Ref _ref;

  /// The saved file's name, or null when the shopper signed out meanwhile.
  Future<String?> download(int orderId, String? orderNumber) async {
    final session = _ref.read(sessionProvider);
    final bytes = await _ref.read(orderRepositoryProvider).getInvoice(orderId);
    if (_ref.read(sessionProvider) != session) return null;

    final number = orderNumber ?? '$orderId';
    final name = invoiceFileName(number);
    await _ref.read(invoiceFilesProvider).save(name, bytes);
    // Not awaited: it may wait for the shopper to answer a permission prompt.
    unawaited(
      _quietly(
        () => _ref
            .read(localNotificationsProvider)
            .show(
              id: orderId,
              title: tr(StringKeys.ordersInvoiceReady, {'number': number}),
              body: tr(StringKeys.ordersTapToOpen),
              payload: name,
            ),
      ),
    );
    return name;
  }

  /// Opens a saved invoice, and says why when it cannot.
  Future<void> open(String name) async {
    var result = InvoiceOpenResult.failed;
    await _quietly(() async {
      result = await _ref.read(invoiceFilesProvider).open(name);
    });
    final problem = switch (result) {
      InvoiceOpenResult.opened => null,
      InvoiceOpenResult.noViewer => tr(StringKeys.ordersNoPdfApp),
      InvoiceOpenResult.missing => tr(StringKeys.ordersDownloadAgain),
      InvoiceOpenResult.failed => tr(StringKeys.ordersOpenFailed),
    };
    if (problem == null) return;
    _ref.read(messengerKeyProvider).currentState
      ?..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(problem)));
  }

  /// Invoices hold the shopper's address, so none stay after signing out.
  Future<void> _forget() async {
    await _quietly(_ref.read(invoiceFilesProvider).deleteAll);
    await _quietly(_ref.read(localNotificationsProvider).cancelAll);
  }

  /// For work whose failure must not stop the app.
  static Future<void> _quietly(Future<void> Function() work) async {
    try {
      await work();
    } catch (error) {
      debugPrint('Invoice: $error');
    }
  }
}

@Riverpod(keepAlive: true)
Invoices invoices(Ref ref) {
  final invoices = Invoices(ref);
  ref.listen(sessionProvider, (previous, next) {
    if (previous != null && next == null) unawaited(invoices._forget());
  });
  final notifications = ref.watch(localNotificationsProvider);
  unawaited(
    Invoices._quietly(
      () => notifications.initialize((name) => unawaited(invoices.open(name))),
    ),
  );
  return invoices;
}
