import 'dart:developer';

import 'package:flutter/material.dart';

class CustomRouteObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    final routeName = route.settings.name ?? 'Unknown Route';
    log('📍 Navigation: Pushed to -> $routeName', name: 'Navigation');
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    final routeName = route.settings.name ?? 'Unknown Route';
    final previousRouteName = previousRoute?.settings.name ?? 'Unknown Route';
    log(
      '📍 Navigation: Popped from $routeName -> Back to $previousRouteName',
      name: 'Navigation',
    );
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    final newRouteName = newRoute?.settings.name ?? 'Unknown Route';
    final oldRouteName = oldRoute?.settings.name ?? 'Unknown Route';
    log(
      '📍 Navigation: Replaced $oldRouteName -> With $newRouteName',
      name: 'Navigation',
    );
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didRemove(route, previousRoute);
    final routeName = route.settings.name ?? 'Unknown Route';
    log('📍 Navigation: Removed -> $routeName', name: 'Navigation');
  }
}
