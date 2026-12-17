import 'dart:async';
import 'dart:convert';
import 'dart:js_interop';
import 'dart:typed_data';

@JS('Blob')
extension type _JSBlob._(JSObject _) implements JSObject {
  external factory _JSBlob(JSArray<JSAny> parts);
}

@JS('URL.createObjectURL')
external String _createObjectURL(_JSBlob blob);

@JS('URL.revokeObjectURL')
external void _revokeObjectURL(String url);

@JS('Image')
extension type _JSImage._(JSObject _) implements JSObject {
  external factory _JSImage();
  external set src(String value);
  external int get width;
  external int get height;
  external set onload(JSFunction? value);
  external set onerror(JSFunction? value);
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
  external void drawImage(_JSImage image, num dx, num dy, num dw, num dh);
}

Future<Uint8List> compressImageBytes(Uint8List bytes) async {
  final blob = _JSBlob(<JSAny>[bytes.toJS].toJS);
  final objectUrl = _createObjectURL(blob);
  final completer = Completer<Uint8List>();
  final image = _JSImage();

  image.onload = (() {
    try {
      final srcW = image.width;
      final srcH = image.height;
      if (srcW <= 0 || srcH <= 0) {
        completer.complete(bytes);
        return;
      }
      final targetW = srcW > 400 ? 400 : srcW;
      final targetH = (srcH * targetW / srcW).round();
      final canvas = _createElement('canvas')
        ..width = targetW
        ..height = targetH;
      final ctx = canvas.getContext('2d')
        ..fillStyle = '#FFFFFF'
        ..fillRect(0, 0, targetW, targetH);
      ctx.drawImage(image, 0, 0, targetW, targetH);

      final dataUrl = canvas.toDataURL('image/jpeg', 0.7);
      final commaIndex = dataUrl.indexOf(',');
      if (commaIndex == -1) {
        completer.complete(bytes);
        return;
      }
      completer.complete(base64Decode(dataUrl.substring(commaIndex + 1)));
    } catch (_) {
      if (!completer.isCompleted) completer.complete(bytes);
    } finally {
      _revokeObjectURL(objectUrl);
    }
  }).toJS;

  image.onerror = (() {
    _revokeObjectURL(objectUrl);
    if (!completer.isCompleted) completer.complete(bytes);
  }).toJS;

  image.src = objectUrl;
  return completer.future.timeout(
    const Duration(seconds: 5),
    onTimeout: () {
      _revokeObjectURL(objectUrl);
      return bytes;
    },
  );
}
