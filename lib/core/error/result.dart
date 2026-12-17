import 'failure.dart';

sealed class Result<T> {
  const Result();
}

final class Success<T> extends Result<T> {
  const Success(this.value);
  final T value;
}

final class Err<T> extends Result<T> {
  const Err(this.failure);
  final Failure failure;
}

/// Runs [action] and converts any thrown error into an [Err].
Future<Result<T>> guard<T>(
    Future<T> Function() action, {
      required Failure Function(Object error) onError,
    }) async {
  try {
    return Success(await action());
  } catch (e) {
    return Err(onError(e));
  }
}