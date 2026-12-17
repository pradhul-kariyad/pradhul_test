import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

class ImageCompressor {
  ImageCompressor._();

  static const int _webDirectLimitBytes = 450 * 1024;

  static Future<Uint8List> compress(Uint8List bytes) async {
    if (kIsWeb && bytes.lengthInBytes <= _webDirectLimitBytes) {
      return bytes;
    }
    return compute(_compressInIsolate, bytes);
  }

  static Uint8List _compressInIsolate(Uint8List bytes) {
    final decoded = img.decodeImage(bytes);
    if (decoded == null) return bytes;

    final resized = decoded.width > 400
        ? img.copyResize(decoded, width: 400)
        : decoded;

    final rgba = resized.convert(numChannels: 4);
    final flattened = img.Image(
      width: rgba.width,
      height: rgba.height,
      numChannels: 3,
    )..clear(img.ColorRgb8(255, 255, 255));
    img.compositeImage(flattened, rgba);

    return Uint8List.fromList(img.encodeJpg(flattened, quality: 65));
  }
}
