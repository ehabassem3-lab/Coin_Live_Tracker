abstract class Result<T> {}

class InitialState<T> extends Result<T> {}

class LoadingState<T> extends Result<T> {}

class SuccessState<T> extends Result<T> {
  final T data;

  SuccessState(this.data);
}

class ErrorState<T> extends Result<T> {
  final String message;

  ErrorState(this.message);
}
