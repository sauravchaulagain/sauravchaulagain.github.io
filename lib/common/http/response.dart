import 'package:portfolio/common/enum/status_enum.dart';

class DataResponse<T> {
  DataResponse.success(this.data) : status = Status.success, message = null;

  DataResponse.error(this.message) : status = Status.error, data = null;

  final Status status;
  final T? data;
  final String? message;
}
