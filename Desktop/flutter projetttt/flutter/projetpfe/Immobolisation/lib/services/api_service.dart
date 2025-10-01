import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://عنوان-السيرفر-الخاص-بك.com/api',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );

  Future<List<dynamic>> fetchLocations() async {
    try {
      Response response = await _dio.get('/locations');
      return response.data; // يتوقع أن يرجع الـ Backend بيانات بصيغة JSON
    } catch (e) {
      print('خطأ في جلب البيانات: $e');
      return [];
    }
  }
}
