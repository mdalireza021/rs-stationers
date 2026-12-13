import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

/// A picture ready to upload.
class AvatarImage {
  const AvatarImage(this.bytes);

  final Uint8List bytes;

  static const filename = 'avatar.jpg';
  static const contentType = 'image/jpeg';
}

/// Resizes and re-encodes [source] as a JPEG of at most [maxBytes], or returns
/// null when it is not a picture or cannot be made small enough.
Future<AvatarImage?> shrinkAvatar(Uint8List source, int maxBytes) async {
  final bytes = await compute(_shrink, (source, maxBytes));
  return bytes == null ? null : AvatarImage(bytes);
}

Uint8List? _shrink((Uint8List, int) args) {
  final (source, maxBytes) = args;
  final decoded = img.decodeImage(source);
  if (decoded == null) return null;
  // Square, centred: the avatar is shown in a circle.
  final side = decoded.width < decoded.height ? decoded.width : decoded.height;
  final square = img.copyCrop(
    decoded,
    x: (decoded.width - side) ~/ 2,
    y: (decoded.height - side) ~/ 2,
    width: side,
    height: side,
  );
  for (final size in const [256, 192, 128, 96, 64]) {
    final resized = img.copyResize(
      square,
      width: size < side ? size : side,
      height: size < side ? size : side,
    );
    for (final quality in const [85, 70, 55, 40, 25]) {
      final out = Uint8List.fromList(img.encodeJpg(resized, quality: quality));
      if (out.length <= maxBytes) return out;
    }
  }
  return null;
}
