class ApiResponse<T> {
  Status status;
  T? data;
  String? message;
  Map? errorResponse;

  ApiResponse.loading(this.message) : status = Status.loading;
  ApiResponse.completed(this.data) : status = Status.completed;
  ApiResponse.completedWith(this.data) : status = Status.completedWith;
  ApiResponse.error(this.message) : status = Status.error;
  ApiResponse.errorResponse(this.errorResponse) : status = Status.errorResponse;

  @override
  String toString() {
    return "Status : $status \n Message : $message \n Data : $data";
  }
}

enum Status { loading, completed, completedWith, error, errorResponse }
