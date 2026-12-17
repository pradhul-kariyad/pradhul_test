import 'dart:async';
import 'dart:convert';
import 'dart:js_interop';
import 'dart:typed_data';

const int _webDirectLimitBytes = 450 * 1024;

@JS('Blob')
extension type _JSBlob._(JSObject _) implements JSObject {
  external factory _JSBlob(JSArray<JSAny> parts);
}

@JS('createImageBitmap')
external JSPromise<_JSImageBitmap> _createImageBitmap(_JSBlob blob);

extension type _JSImageBitmap._(JSObject _) implements JSObject {
  external int get width;
  external int get height;
  external void close();
}

@JS('document.createElement')
external _JSCanvas _createElement(String tag);

extension type _JSCanvas._(JSObject _) implements JSObject {
  external set width(int value);
  external set height(int value);
  external _JSContext2D getContext(String type);
  external String toDataURL(String type, double quality);
}

extension type _JSContext2D._(JSObject _) implements JSObject {
  external set fillStyle(String value);
  external void fillRect(num x, num y, num w, num h);
  external void drawImage(_JSImageBitmap image, num dx, num dy, num dw, num dh);
}

Future<Uint8List> compressImageBytes(Uint8List bytes) async {
  if (bytes.lengthInBytes <= _webDirectLimitBytes) {
    return bytes;
  }

  _JSImageBitmap? bitmap;
  try {
    final blob = _JSBlob(<JSAny>[bytes.toJS].toJS);
    bitmap = await _createImageBitmap(blob).toDart.timeout(
      const Duration(seconds: 5),
    );
    final srcW = bitmap.width;
    final srcH = bitmap.height;
    if (srcW <= 0 || srcH <= 0) return bytes;

    final targetW = srcW > 400 ? 400 : srcW;
    final targetH = (srcH * targetW / srcW).round();
    final canvas = _createElement('canvas')
      ..width = targetW
      ..height = targetH;
    final ctx = canvas.getContext('2d')
      ..fillStyle = '#FFFFFF'
      ..fillRect(0, 0, targetW, targetH);
    ctx.drawImage(bitmap, 0, 0, targetW, targetH);

    final dataUrl = canvas.toDataURL('image/jpeg', 0.7);
    final commaIndex = dataUrl.indexOf(',');
    if (commaIndex == -1) return bytes;
    return base64Decode(dataUrl.substring(commaIndex + 1));
  } catch (_) {
    return bytes;
  } finally {
    bitmap?.close();
  }
}
