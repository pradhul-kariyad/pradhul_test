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

    final flattened = img.Image(
      width: resized.width,
      height: resized.height,
    )..clear(img.ColorRgb8(255, 255, 255));
    img.compositeImage(flattened, resized);

    return Uint8List.fromList(img.encodeJpg(flattened, quality: 65));
  }
}
