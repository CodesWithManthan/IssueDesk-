sealed class Failure {
  const Failure(this.message);
  final String message;
}

final class DatabaseFailure extends Failure {
  const DatabaseFailure([super.message = 'Could not access local data.']);
}

final class AuthFailure extends Failure {
  const AuthFailure([super.message = 'Sign-in failed. Please try again.']);
}

final class StorageFailure extends Failure {
  const StorageFailure([super.message = 'Could not save the file.']);
}

final class BiometricFailure extends Failure {
  const BiometricFailure([super.message = 'Authentication was not completed.']);
}

final class UnknownFailure extends Failure {
  const UnknownFailure([super.message = 'Something went wrong.']);
}