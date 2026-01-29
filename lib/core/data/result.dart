sealed class Result<S> {
  const Result();

  factory Result.success(S value) => Success(value);

  factory Result.failure(String reason, [int? code]) =>
      Failure(reason, code ?? _unknownErrorCode);

  static const _unknownErrorCode = -1;
}

class Success<S> extends Result<S> {
  const Success(this.value);

  final S value;
}

class Failure<S> extends Result<S> {
  const Failure(this.reason, this.code);

  final String reason;
  final int code;
}
