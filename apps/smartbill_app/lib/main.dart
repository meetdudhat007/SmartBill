import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smartbill_app/app/app.dart';

void main() {
  runZonedGuarded(
    () {
      WidgetsFlutterBinding.ensureInitialized();

      FlutterError.onError = (FlutterErrorDetails details) {
        FlutterError.presentError(details);
        if (kDebugMode) {
          debugPrint('FlutterError: ${details.exceptionAsString()}');
        }
      };

      PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
        if (kDebugMode) {
          debugPrint('Uncaught platform error: $error');
        }
        return true;
      };

      runApp(const ProviderScope(child: SmartBillApp()));
    },
    (Object error, StackTrace stack) {
      if (kDebugMode) {
        debugPrint('Uncaught zoned error: $error');
      }
    },
  );
}
