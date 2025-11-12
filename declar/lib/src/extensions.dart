// ------------------------------------------------------------ //
//  extensions.dart
//
//  Created by Siva Sankar on 2025-11-11.
// ------------------------------------------------------------ //


// String Extensions
extension StringExtension on String {
  // Validation
  bool get isEmail {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(this);
  }

  bool get isPhoneNumber {
    return RegExp(r'^\+?[\d\s\-\(\)]{10,}$').hasMatch(this);
  }

  bool get isUrl {
    return RegExp(r'^https?://').hasMatch(this);
  }

  bool get isNumeric {
    return double.tryParse(this) != null;
  }

  bool get isAlphabetic {
    return RegExp(r'^[a-zA-Z]+$').hasMatch(this);
  }

  bool get isAlphanumeric {
    return RegExp(r'^[a-zA-Z0-9]+$').hasMatch(this);
  }

  // Formatting
  String get capitalize {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1).toLowerCase();
  }

  String get capitalizeWords {
    return split(' ').map((word) => word.capitalize).join(' ');
  }

  String get camelCase {
    List<String> words = split(RegExp(r'[\s_-]+'));
    if (words.isEmpty) return this;
    return words.first.toLowerCase() +
        words.skip(1).map((word) => word.capitalize).join('');
  }

  String get snakeCase {
    return replaceAllMapped(
      RegExp(r'[A-Z]'),
      (match) => '_${match.group(0)!.toLowerCase()}',
    ).replaceAll(RegExp(r'[\s-]+'), '_').toLowerCase();
  }

  String get kebabCase {
    return replaceAllMapped(
      RegExp(r'[A-Z]'),
      (match) => '-${match.group(0)!.toLowerCase()}',
    ).replaceAll(RegExp(r'[\s_]+'), '-').toLowerCase();
  }

  // Utility
  String truncate(int length, {String suffix = '...'}) {
    if (this.length <= length) return this;
    return substring(0, length) + suffix;
  }

  String removeWhitespace() {
    return replaceAll(RegExp(r'\s+'), '');
  }

  String get reversed {
    return split('').reversed.join();
  }

  String repeat(int times) {
    return List.filled(times, this).join();
  }

  // Parsing
  int? get toInt => int.tryParse(this);
  double? get toDouble => double.tryParse(this);
  bool? get toBool {
    String lower = toLowerCase();
    if (lower == 'true' || lower == '1') return true;
    if (lower == 'false' || lower == '0') return false;
    return null;
  }

  // File operations
  String get fileExtension {
    int lastDot = lastIndexOf('.');
    if (lastDot == -1) return '';
    return substring(lastDot + 1);
  }

  String get fileName {
    int lastSlash = lastIndexOf('/');
    if (lastSlash == -1) return this;
    return substring(lastSlash + 1);
  }

  String get fileNameWithoutExtension {
    String name = fileName;
    int lastDot = name.lastIndexOf('.');
    if (lastDot == -1) return name;
    return name.substring(0, lastDot);
  }
}

// Integer Extensions
extension IntExtension on int {
  // Time
  Duration get milliseconds => Duration(milliseconds: this);
  Duration get seconds => Duration(seconds: this);
  Duration get minutes => Duration(minutes: this);
  Duration get hours => Duration(hours: this);
  Duration get days => Duration(days: this);

  // Utility
  bool get isEven => this % 2 == 0;
  bool get isOdd => this % 2 != 0;
  bool get isPrime {
    if (this < 2) return false;
    for (int i = 2; i * i <= this; i++) {
      if (this % i == 0) return false;
    }
    return true;
  }

  String get ordinal {
    if (this >= 11 && this <= 13) return '${this}th';
    switch (this % 10) {
      case 1:
        return '${this}st';
      case 2:
        return '${this}nd';
      case 3:
        return '${this}rd';
      default:
        return '${this}th';
    }
  }

  List<int> get digits {
    return toString().split('').map(int.parse).toList();
  }

  // Range
  bool isBetween(int min, int max) => this >= min && this <= max;

  // Iterations
  void times(void Function(int index) callback) {
    for (int i = 0; i < this; i++) {
      callback(i);
    }
  }
}

// Double Extensions
extension DoubleExtension on double {
  // Formatting
  String toPrecision(int precision) {
    return toStringAsFixed(precision);
  }

  String get toPercentage => '${(this * 100).toStringAsFixed(1)}%';

  // Currency formatting (basic)
  String toCurrency({String symbol = '\$', int decimals = 2}) {
    return '$symbol${toStringAsFixed(decimals)}';
  }

  // Utility
  bool get isInteger => this == toInt();
  bool isBetween(double min, double max) => this >= min && this <= max;

  double clamp(double min, double max) {
    if (this < min) return min;
    if (this > max) return max;
    return this;
  }

  // Math
  double get abs => this < 0 ? -this : this;
  double get sqrt => this < 0 ? double.nan : this;

  // Responsive design helpers
  double get sw => this; // Screen width percentage (use with MediaQuery)
  double get sh => this; // Screen height percentage (use with MediaQuery)
}


// List Extensions
extension ListExtension<T> on List<T> {
  T? get firstOrNull => isEmpty ? null : first;
  T? get lastOrNull => isEmpty ? null : last;

  List<T> get unique => toSet().toList();

  T? firstWhereOrNull(bool Function(T element) test) {
    for (T element in this) {
      if (test(element)) return element;
    }
    return null;
  }

  List<List<T>> chunk(int size) {
    List<List<T>> chunks = [];
    for (int i = 0; i < length; i += size) {
      chunks.add(sublist(i, (i + size > length) ? length : i + size));
    }
    return chunks;
  }

  List<T> sortedBy<R extends Comparable<R>>(R Function(T element) selector) {
    final list = List<T>.from(this);
    list.sort((a, b) => selector(a).compareTo(selector(b)));
    return list;
  }
}
