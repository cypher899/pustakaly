// API Constants for Backend Connection
class ApiConstants {
  // Environment detection
  static bool get isDebugMode {
    bool inDebugMode = false;
    assert(inDebugMode = true);
    return inDebugMode;
  }
  
  // Backend URL based on environment
  static String get baseUrl {
    if (isDebugMode) {
      // Development - Local network
      return 'https://smritipustakalaya.ssipmt.in/api';
    } else {
      // Production - Remote server
      return 'https://smritipustakalaya.ssipmt.in/api';
    }
  }
  
  // API Endpoints
  static const String loginEndpoint = '/p_login.php';
  static const String searchDonorEndpoint = '/search_donor.php';
  static const String addDonorEndpoint = '/add_donor.php';
  static const String searchBooksEndpoint = '/search_books.php';
  static const String addBookEndpoint = '/add_book.php';
  static const String uploadCertificateEndpoint = '/upload_certificate.php';
  static const String addDonationEndpoint = '/add_donation.php';
  static const String dashboardEndpoint = '/dashboard.php';

  // Headers
  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
  
  // Request timeout
  static const Duration requestTimeout = Duration(seconds: 30);
  
  // Debug method to check current environment
  static void printCurrentEnvironment() {
    if (isDebugMode) {
      print('🔧 DEBUG MODE: Using local server - $baseUrl');
    } else {
      print('🚀 RELEASE MODE: Using production server - $baseUrl');
    }
  }
}
