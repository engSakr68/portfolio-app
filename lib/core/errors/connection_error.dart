import 'base_error.dart';

class ConnectionError extends BaseError {
  ConnectionError() : super('Couldn’t reach the website.');
}
