import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../models/payment_response_model.dart';

class CheckoutRemoteDataSource {
  final ApiClient _apiClient;

  CheckoutRemoteDataSource(this._apiClient);

  Future<PaymentResponseModel> createPayment({
    required List<int> registrationIds,
    required String method,
  }) async {
    final response = await _apiClient.post(
      ApiEndpoints.payments,
      data: {'registrationIds': registrationIds, 'method': method},
    );

    return PaymentResponseModel.fromJson(response.data);
  }

  Future<PaymentResponseModel> processPayment({
    required int paymentId,
    required String cardNumber,
    required String expiryDate,
    required String cvv,
    required String cardholderName,
  }) async {
    final response = await _apiClient.post(
      ApiEndpoints.paymentProcess(paymentId),
      data: {
        'cardNumber': cardNumber,
        'expiryDate': expiryDate,
        'cvv': cvv,
        'cardholderName': cardholderName,
      },
    );

    return PaymentResponseModel.fromJson(response.data);
  }

  Future<void> bulkRegister({
    required List<int> courseIds,
    required String semester,
    required int year,
  }) async {
    await _apiClient.post(
      ApiEndpoints.registrationsBulk,
      data: {
        'courseIds': courseIds,
        'semester': semester,
        'year': year,
        'isPaid': false,
      },
    );
  }
}
