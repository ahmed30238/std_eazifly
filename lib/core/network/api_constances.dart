class ApiConstance {
  ApiConstance._();
  static const String apiUrl = "$baseUrl/user/";
  static const String baseUrl = "https://api.hodaelnas.online/api";
}

class NetworkConfig {
  static const int maxRetries = 5;
  static const Duration retryInitialDelay = Duration(seconds: 1);
  static const Duration retryMaxDelay = Duration(seconds: 5);
}
