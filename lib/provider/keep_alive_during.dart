import 'package:riverpod_annotation/riverpod_annotation.dart';

/// 非同期処理中にプロバイダーが自動破棄されるのを防ぎます。
extension KeepAliveDuring on Ref {
  /// 処理が成功・失敗のどちらで終わっても、保持を解除します。
  Future<T> keepAliveDuring<T>(Future<T> Function() action) async {
    final link = keepAlive();
    try {
      return await action();
    } finally {
      link.close();
    }
  }
}
