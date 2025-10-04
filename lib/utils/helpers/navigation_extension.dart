import 'package:flutter/material.dart';

extension Navigation on BuildContext {
  Future<T?> pushNamed<T extends Object?>(
    String routeName, {Object? arguments}
  ) =>  Navigator.of(this).pushNamed(routeName, arguments: arguments);
  
  Future<T?> pushReplacementNamed<T extends Object?, TO extends Object?>(
    String routeName, {Object? arguments, TO? result}
  ) => Navigator.of(this)
        .pushReplacementNamed(routeName, arguments: arguments, result: result);
  
  Future<T?> pushNamedAndRemoveUntil<T extends Object?>(
    String routeName, {
      Object? arguments,
      RoutePredicate? predicate,
    }
  ) => Navigator.of(this).pushNamedAndRemoveUntil(
      routeName,
      predicate ?? (route) => false,
      arguments: arguments,
    );
  
  Future<T?> push<T>(Widget page) =>  Navigator.of(this).push(
      MaterialPageRoute(builder: (_) => page),
    );
  
  void pop<T extends Object?>([T? result]) => Navigator.of(this).pop(result);
}
