import 'dart:io';

import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'invoice_files.g.dart';

enum InvoiceOpenResult { opened, noViewer, missing, failed }

/// The name an order's invoice is saved under.
String invoiceFileName(String orderNumber) =>
    'invoice-${orderNumber.replaceAll(RegExp('[^A-Za-z0-9_-]'), '_')}.pdf';

/// The invoices kept on this phone.
abstract interface class InvoiceFiles {
  /// Replaces any earlier copy.
  Future<void> save(String name, List<int> bytes);

  /// Opens a saved invoice in the phone's PDF viewer.
  Future<InvoiceOpenResult> open(String name);

  Future<void> deleteAll();
}

class DeviceInvoiceFiles implements InvoiceFiles {
  const DeviceInvoiceFiles({
    this.root = getApplicationSupportDirectory,
    this.openFile = OpenFilex.open,
  });

  /// Private to the app, and not cleared by the system like the cache.
  final Future<Directory> Function() root;
  final Future<OpenResult> Function(String path) openFile;

  Future<Directory> get _folder async =>
      Directory('${(await root()).path}/invoices');

  @override
  Future<void> save(String name, List<int> bytes) async {
    final folder = await (await _folder).create(recursive: true);
    await File('${folder.path}/$name').writeAsBytes(bytes, flush: true);
  }

  @override
  Future<InvoiceOpenResult> open(String name) async {
    // The name comes back from a notification: nothing outside the folder.
    if (name.contains('/') || name.contains(r'\')) {
      return InvoiceOpenResult.missing;
    }
    final file = File('${(await _folder).path}/$name');
    if (!await file.exists()) return InvoiceOpenResult.missing;
    return switch ((await openFile(file.path)).type) {
      ResultType.done => InvoiceOpenResult.opened,
      ResultType.noAppToOpen => InvoiceOpenResult.noViewer,
      ResultType.fileNotFound => InvoiceOpenResult.missing,
      ResultType.permissionDenied ||
      ResultType.error => InvoiceOpenResult.failed,
    };
  }

  @override
  Future<void> deleteAll() async {
    final folder = await _folder;
    if (await folder.exists()) await folder.delete(recursive: true);
  }
}

/// Replaced in tests.
@Riverpod(keepAlive: true)
InvoiceFiles invoiceFiles(Ref ref) => const DeviceInvoiceFiles();
