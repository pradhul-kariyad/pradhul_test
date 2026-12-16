import 'dart:js_interop';

@JS('navigator.onLine')
external bool get _navigatorOnLine;

Future<bool> hasInternetConnection() async {
  try {
    return _navigatorOnLine;
  } catch (_) {
    return true;
  }
}
