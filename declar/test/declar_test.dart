import 'package:declar/declar.dart';
import 'package:test/test.dart';

void main() {
  group('StringExtension', () {
    test('isEmail', () {
      expect('test@example.com'.isEmail, isTrue);
      expect('invalid-email'.isEmail, isFalse);
    });

    test('isPhoneNumber', () {
      expect('+1234567890'.isPhoneNumber, isTrue);
      expect('123-456-7890'.isPhoneNumber, isTrue);
      expect('123'.isPhoneNumber, isFalse);
    });

    test('isUrl', () {
      expect('https://example.com'.isUrl, isTrue);
      expect('http://example.com'.isUrl, isTrue);
      expect('example.com'.isUrl, isFalse);
    });

    test('isNumeric', () {
      expect('123'.isNumeric, isTrue);
      expect('123.45'.isNumeric, isTrue);
      expect('abc'.isNumeric, isFalse);
    });

    test('isAlphabetic', () {
      expect('abc'.isAlphabetic, isTrue);
      expect('abc1'.isAlphabetic, isFalse);
    });

    test('isAlphanumeric', () {
      expect('abc1'.isAlphanumeric, isTrue);
      expect('abc!'.isAlphanumeric, isFalse);
    });

    test('capitalize', () {
      expect('hello'.capitalize, 'Hello');
      expect('HELLO'.capitalize, 'Hello');
      expect('hELLO'.capitalize, 'Hello');
      expect(''.capitalize, '');
    });

    test('capitalizeWords', () {
      expect('hello world'.capitalizeWords, 'Hello World');
      expect('HELLO WORLD'.capitalizeWords, 'Hello World');
      expect('hELLO wORLD'.capitalizeWords, 'Hello World');
      expect(''.capitalizeWords, '');
    });

    test('camelCase', () {
      expect('hello world'.camelCase, 'helloWorld');
      expect('hello-world'.camelCase, 'helloWorld');
      expect('hello_world'.camelCase, 'helloWorld');
      expect(''.camelCase, '');
    });

    test('snakeCase', () {
      expect('hello world'.snakeCase, 'hello_world');
      expect('hello-world'.snakeCase, 'hello_world');
      expect('helloWorld'.snakeCase, 'hello_world');
      expect(''.snakeCase, '');
    });

    test('kebabCase', () {
      expect('hello world'.kebabCase, 'hello-world');
      expect('hello_world'.kebabCase, 'hello-world');
      expect('helloWorld'.kebabCase, 'hello-world');
      expect(''.kebabCase, '');
    });

    test('truncate', () {
      expect('hello world'.truncate(5), 'hello...');
      expect('hello'.truncate(5), 'hello');
      expect('hello'.truncate(10), 'hello');
      expect('hello world'.truncate(5, suffix: '...'), 'hello...');
      expect('hello world'.truncate(5, suffix: ''), 'hello');
      expect(''.truncate(5), '');
    });

    test('removeWhitespace', () {
      expect('hello world'.removeWhitespace(), 'helloworld');
      expect('  hello   world  '.removeWhitespace(), 'helloworld');
      expect(''.removeWhitespace(), '');
    });

    test('reversed', () {
      expect('hello'.reversed, 'olleh');
      expect('world'.reversed, 'dlrow');
      expect(''.reversed, '');
    });

    test('repeat', () {
      expect('abc'.repeat(3), 'abcabcabc');
      expect('a'.repeat(0), '');
      expect(''.repeat(5), '');
    });

    test('toInt', () {
      expect('123'.toInt, 123);
      expect('abc'.toInt, isNull);
      expect('123.45'.toInt, isNull);
    });

    test('toDouble', () {
      expect('123'.toDouble, 123.0);
      expect('123.45'.toDouble, 123.45);
      expect('abc'.toDouble, isNull);
    });

    test('toBool', () {
      expect('true'.toBool, isTrue);
      expect('TRUE'.toBool, isTrue);
      expect('1'.toBool, isTrue);
      expect('false'.toBool, isFalse);
      expect('FALSE'.toBool, isFalse);
      expect('0'.toBool, isFalse);
      expect('abc'.toBool, isNull);
    });

    test('fileExtension', () {
      expect('file.txt'.fileExtension, 'txt');
      expect('archive.tar.gz'.fileExtension, 'gz');
      expect('nofileextension'.fileExtension, '');
      expect('.bashrc'.fileExtension, 'bashrc');
      expect(''.fileExtension, '');
    });

    test('fileName', () {
      expect('/path/to/file.txt'.fileName, 'file.txt');
      expect('file.txt'.fileName, 'file.txt');
      expect('/path/to/'.fileName, '');
      expect(''.fileName, '');
    });

    test('fileNameWithoutExtension', () {
      expect('file.txt'.fileNameWithoutExtension, 'file');
      expect('/path/to/file.txt'.fileNameWithoutExtension, 'file');
      expect('archive.tar.gz'.fileNameWithoutExtension, 'archive.tar');
      expect('nofileextension'.fileNameWithoutExtension, 'nofileextension');
      expect(''.fileNameWithoutExtension, '');
    });
  });

  group('IntExtension', () {
    test('time durations', () {
      expect(1.milliseconds, const Duration(milliseconds: 1));
      expect(2.seconds, const Duration(seconds: 2));
      expect(3.minutes, const Duration(minutes: 3));
      expect(4.hours, const Duration(hours: 4));
      expect(5.days, const Duration(days: 5));
    });

    test('isPrime', () {
      expect(2.isPrime, isTrue);
      expect(4.isPrime, isFalse);
      expect(1.isPrime, isFalse);
    });
  });

  group('DoubleExtension', () {
    test('toPrecision', () {
      expect(123.456.toPrecision(2), '123.46');
    });

    test('toCurrency', () {
      expect(123.456.toCurrency(), '\$123.46');
    });
  });

  group('ListExtension', () {
    test('unique', () {
      expect([1, 2, 2, 3, 1].unique, [1, 2, 3]);
    });
  });

  group('Result', () {
    test('Result.ok creates a successful result', () {
      final result = Result.ok(10);
      expect(result.isOk, isTrue);
      expect(result.value, 10);
    });

    test('Result.err creates an error result', () {
      final result = Result.err('Something went wrong');
      expect(result.isErr, isTrue);
      expect(result.error, 'Something went wrong');
    });

    test('unwrap throws error for err result', () {
      final result = Result.err('Failed');
      expect(() => result.unwrap(), throwsA(equals('Failed')));
    });
  });

  group('MaybeExtension', () {
    test('map transforms non-null values', () {
      int? nullable = 5;
      expect(nullable.map((i) => i * 2), 10);
    });

    test('unwrapOr returns fallback', () {
      int? value;
      expect(value.unwrapOr(99), 99);
    });
  });

  group('ConditionBuilder', () {
    test('returns the value of the first true condition', () {
      final result = ConditionBuilder<String>()
          .when(false, 'first')
          .when(true, 'second')
          .otherwise('default')
          .build();
      expect(result, 'second');
    });
  });

  group('Typedefs', () {
    test('JSON type', () {
      JSON myJson = {'name': 'Test', 'value': 123};
      expect(myJson, isA<Map<String, dynamic>>());
    });

    test('AsyncTask typedef', () async {
      AsyncTask<int> asyncTask = () async => Result.ok(42);
      final result = await asyncTask();
      expect(result.isOk, isTrue);
    });
  });

  group('when function', () {
    test('returns correct value', () {
      final result = when(
        condition: true,
        then: () => 'True',
        otherwise: () => 'False',
      );
      expect(result, 'True');
    });
  });
}
