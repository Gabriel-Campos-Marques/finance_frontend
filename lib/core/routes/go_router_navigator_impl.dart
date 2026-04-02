import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'i_app_navigator.dart';

class GoRouterNavigatorImpl implements IAppNavigator {
  final GlobalKey<NavigatorState> navigatorKey;

  GoRouterNavigatorImpl(this.navigatorKey);

  BuildContext? get _context => navigatorKey.currentContext;

  @override
  void go(String path) {
    if (_context != null) {
      _context!.go(path);
    }
  }

  @override
  void push(String path) {
    if (_context != null) {
      _context!.push(path);
    }
  }

  @override
  void replace(String path) {
    if (_context != null) {
      _context!.replace(path);
    }
  }

  @override
  void pop() {
    if (_context != null) {
      _context!.pop();
    }
  }
}
