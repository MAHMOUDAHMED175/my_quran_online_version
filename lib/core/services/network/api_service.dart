import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio;

  ApiService(this._dio);

  // Upload Image
  Future<dynamic> uploadImage(FormData formData) async {
    try {
      final response = await _dio.post(
        '/upload-image',
        data: formData,
        options: Options(contentType: 'multipart/form-data'),
      );
      return response.data;
    } catch (e) {
      // ممكن تحط هنا error handling أحسن
      rethrow;
    }
  }

  // Get User Role
  Future<dynamic> userRole() async {
    try {
      final response = await _dio.get('/user/role');
      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  // Login
  Future<dynamic> login(Map<String, dynamic> body) async {
    try {
      final response = await _dio.post('/login', data: body);
      return response.data;
    } catch (e) {
      rethrow;
    }
  }
}
