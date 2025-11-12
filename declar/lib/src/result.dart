// ------------------------------------------------------------ //
//  result.dart
//
//  Created by Siva Sankar on 2025-11-11.
// ------------------------------------------------------------ //

class Result<T> {
  final T? value;
  final Object? error;

  const Result._({this.value, this.error});

  /// Creates a successful result (but optionally includes a non-fatal error).
  const Result.ok(T value, [Object? warning])
    : this._(value: value, error: warning);

  /// Creates an error result.
  const Result.err(Object error) : this._(error: error);

  bool get isOk => value != null && error == null;
  bool get isErr => error != null;

  /// Unwrap the value, throwing if there's a fatal error.
  T unwrap() {
    if (isOk) return value as T;
    throw error!;
  }

  /// Returns both value and error for Go-style use.
  (T?, Object?) get both => (value, error);

  @override
  String toString() => 'Result(value: $value, error: $error)';
}
