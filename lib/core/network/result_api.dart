sealed class ResulteApi<T> {}

class SuccessApi<T> extends ResulteApi {
  SuccessApi(this.data);
  T data;
}

class ErrorApi<T> extends ResulteApi {
  ErrorApi(this.errorMassage);
  String errorMassage;
}
