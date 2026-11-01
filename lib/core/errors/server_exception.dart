class ServerException implements Exception {
  final String message;

  ServerException({this.message = "Server error occurred"});
}

class LocationException implements Exception {
  final String message;

  LocationException({this.message = "Location error occurred"});
}




