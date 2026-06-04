abstract class Failure {
  final String message;

  Failure(this.message);

  @override
  String toString() => message;
}

class AuthFailure extends Failure {
  AuthFailure(super.message);
}

class FirestoreFailure extends Failure {
  FirestoreFailure(super.message);
}

class NetworkFailure extends Failure {
  NetworkFailure(super.message);
}

class ValidationFailure extends Failure {
  ValidationFailure(super.message);
}

class UnknownFailure extends Failure {
  UnknownFailure(super.message);
}
