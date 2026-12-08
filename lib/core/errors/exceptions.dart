class ServerException implements Exception {
  final String message;
  const ServerException([this.message = 'An unexpected server error occurred']);
}

class CacheException implements Exception {
  final String message;
  const CacheException([this.message = 'Failed to load local cached data']);
}

class EmptyDataException implements Exception {
  final String message;
  const EmptyDataException([this.message = 'No data found']);
}
