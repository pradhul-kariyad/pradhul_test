export 'network_checker_stub.dart'
    if (dart.library.io) 'network_checker_io.dart'
    if (dart.library.js_interop) 'network_checker_web.dart';
