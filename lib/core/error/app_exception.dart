import 'package:equatable/equatable.dart';

abstract class AppException extends Equatable{
  final String message;
  final int? statusCode;

  const AppException(this.message, [this.statusCode]);

  @override
  List<Object?> get props => [message, statusCode];
}

class ServerException extends AppException {
  const ServerException(String message, [int? statusCode]) : super(message, statusCode);
}
class NetworkException extends AppException {
  const NetworkException(String message) : super(message);
}
