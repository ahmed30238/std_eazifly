class ServerException implements Exception {
  final String message;
  ServerException({required this.message});
}

class LocalDbException implements Exception {
  final String message;
  LocalDbException({required this.message});
}
