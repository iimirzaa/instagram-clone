import 'dart:async';

import 'package:flutter/widgets.dart';

import 'package:template/core/di/service_locator.dart';
import 'package:template/core/routes/app_navigator.dart';
import 'package:template/core/routes/routes_name.dart';
import 'package:template/features/auth/session/data/auth_event_bus.dart';

/// Wraps the app once and turns [AuthEvent.sessionExpired] into navigation.
class SessionExpiryListener extends StatefulWidget {
  final Widget child;

  const SessionExpiryListener({super.key, required this.child});

  @override
  State<SessionExpiryListener> createState() => _SessionExpiryListenerState();
}

class _SessionExpiryListenerState extends State<SessionExpiryListener> {
  StreamSubscription<AuthEvent>? _subscription;

  @override
  void initState() {
    super.initState();
    _subscription = sl<AuthEventBus>().stream.listen((event) {
      switch (event) {
        case AuthEvent.sessionExpired:
          AppNavigator.resetTo(RoutesName.login);
      }
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
