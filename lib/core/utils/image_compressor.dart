import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

class ImageCompressor {
  ImageCompressor._();

  static Future<Uint8List> compress(Uint8List bytes) {
    return compute(_compressInIsolate, bytes);
  }

  static Uint8List _compressInIsolate(Uint8List bytes) {
    final decoded = img.decodeImage(bytes);
    if (decoded == null) return bytes;

    final resized = decoded.width > 400
        ? img.copyResize(decoded, width: 400)
        : decoded;

    return Uint8List.fromList(img.encodeJpg(resized, quality: 65));
  }
}
