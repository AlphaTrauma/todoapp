import 'dart:async';

import 'package:flutter/material.dart';

class RefreshStream extends ChangeNotifier {
  late final StreamSubscription<dynamic> _subscription;

  RefreshStream(Stream<dynamic> stream) {
    _subscription = stream.listen((_) => notifyListeners());
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}