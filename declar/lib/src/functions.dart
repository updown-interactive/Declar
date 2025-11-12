// ------------------------------------------------------------ //
//  functions.dart
//
//  Created by Siva Sankar on 2025-11-11.
// ------------------------------------------------------------ //

T? when<T>({
  required bool condition,
  required T Function() then,
  T Function()? otherwise,
}) {
  return condition ? then() : otherwise?.call();
}

extension Maybe<T> on T? {
  R? map<R>(R Function(T) fn) => this != null ? fn(this as T) : null;
  T unwrapOr(T fallback) => this ?? fallback;
}

class ConditionBuilder<T> {
  final List<_ConditionCase<T>> _cases = [];
  T? _default;

  ConditionBuilder<T> when(bool test, T value) {
    _cases.add(_ConditionCase(test, value));
    return this;
  }

  ConditionBuilder<T> otherwise(T value) {
    _default = value;
    return this;
  }

  T build() => _cases
      .firstWhere(
        (c) => c.test,
        orElse: () => _ConditionCase(true, _default as T),
      )
      .value;
}

class _ConditionCase<T> {
  final bool test;
  final T value;
  _ConditionCase(this.test, this.value);
}
