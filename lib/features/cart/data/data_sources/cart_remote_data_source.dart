import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';

class CartRemoteDataSource {
  final ApiClient _apiClient;

  CartRemoteDataSource(this._apiClient);

  Future<void> addToCart(int courseId) async {
    await _apiClient.post(
      ApiEndpoints.registrations,
      data: {'courseId': courseId, 'semester': 'winter', 'year': 2025},
    );
  }

  Future<void> removeFromCart(int registrationId) async {
    await _apiClient.delete(ApiEndpoints.registrationDrop(registrationId));
  }

  Future<Map<String, dynamic>> getCartSummary() async {
    final response = await _apiClient.get(
      ApiEndpoints.registrationsMeSummary,
      queryParameters: {'semester': 'winter', 'year': 2025},
    );
    return response.data;
  }
}
