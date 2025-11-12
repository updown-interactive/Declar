// ------------------------------------------------------------ //
//  typedef.dart
//
//  Created by Siva Sankar on 2025-11-11.
// ------------------------------------------------------------ //
import 'package:declar/src/result.dart';

typedef JSON = Map<String,dynamic>;
typedef JSONArray = List<JSON>;
typedef FromJSON<T> = T Function(JSON json);
typedef ToJSON<T> = JSON Function(T value);

typedef AsyncTask<T> = Future<Result<T>> Function();
typedef Task<T> = Result<T> Function();

