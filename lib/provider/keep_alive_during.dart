import 'package:riverpod_annotation/riverpod_annotation.dart';

extension KeepAliveDuring on Ref {
  /// Keeps an auto-dispose provider alive until its asynchronous work finishes.
  Future<T> keepAliveDuring<T>(Future<T> Function() action) async {
    final link = keepAlive();
    try {
      return await action();
    } finally {
      link.close();
    }
  }
}
