import 'package:aurora/core/data/result.dart';
import 'package:dio/dio.dart';

Future<Result<T>> runWithErrorHandling<T>(Future<T> method) async {
  try {
    final result = await method;
    return Result<T>.success(result);
  } on DioException catch (error) {
    final responseError = error.response?.data['error'];
    final message =
        error.message ?? error.error?.toString() ?? 'Unknown exception';
    return Result<T>.failure(responseError ?? message);
  } catch (error, stackTrace) {
    return Result<T>.failure('$error - $stackTrace');
  }
}
