import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_test/core/network/dio_client.dart' show DioClient;

final dioProvider = Provider<Dio>((ref) {
  return DioClient().dio;
});
