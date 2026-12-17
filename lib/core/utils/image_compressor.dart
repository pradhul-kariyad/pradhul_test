import 'dart:typed_data';
import 'package:total_xtest/core/utils/image_compressor_stub.dart'
    if (dart.library.io) 'package:total_xtest/core/utils/image_compressor_io.dart'
    if (dart.library.js_interop) 'package:total_xtest/core/utils/image_compressor_web.dart';

class ImageCompressor {
  ImageCompressor._();

  static Future<Uint8List> compress(Uint8List bytes) {
    return compressImageBytes(bytes);
  }
}
