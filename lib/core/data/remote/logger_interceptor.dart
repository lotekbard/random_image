import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class LoggerInterceptor extends PrettyDioLogger {
  LoggerInterceptor()
    : super(
        requestHeader: true,
        requestBody: false,
        responseHeader: true,
        responseBody: true,
        request: true,
        error: true,
        compact: true,
      );
}
