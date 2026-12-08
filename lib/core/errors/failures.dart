import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Unable to connect to the server. Please try again.']);
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Error accessing cached storage.']);
}

class ValidationFailure extends Failure {
  const ValidationFailure([super.message = 'Invalid data provided.']);
}
