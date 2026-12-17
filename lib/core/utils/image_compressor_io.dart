import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

Future<Uint8List> compressImageBytes(Uint8List bytes) {
  return compute(_compressInIsolate, bytes);
}

Uint8List _compressInIsolate(Uint8List bytes) {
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
