import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  const ApiException(this.message, {this.statusCode});

  factory ApiException.fromDio(DioException error) {
    final statusCode = error.response?.statusCode;

    String message;

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        message = 'انتهت مهلة الاتصال بالسيرفر. حاول مرة أخرى.';
        break;

      case DioExceptionType.connectionError:
        message = 'تعذر الاتصال بالإنترنت. تحقق من اتصالك.';
        break;

      case DioExceptionType.badResponse:
        if (statusCode == 404) {
          message = 'البيانات المطلوبة غير موجودة.';
        } else if (statusCode != null && statusCode >= 500) {
          message = 'السيرفر يواجه مشكلة. حاول لاحقًا.';
        } else {
          message = 'حدث خطأ أثناء طلب البيانات.';
        }
        break;

      case DioExceptionType.cancel:
        message = 'تم إلغاء الطلب.';
        break;

      case DioExceptionType.badCertificate:
        message = 'تعذر تأمين الاتصال بالسيرفر.';
        break;

      case DioExceptionType.unknown:
        message = 'حدث خطأ غير متوقع أثناء الاتصال بالسيرفر.';
        break;
    }

    return ApiException(message, statusCode: statusCode);
  }

  @override
  String toString() => message;
}

class ApiService {
  late final Dio dio;

  ApiService() {
    dio = Dio(
      BaseOptions(
        baseUrl: 'https://wger.de/api/v2/',
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {'Accept': 'application/json'},
      ),
    );
  }

  Future<Map<String, dynamic>> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await dio.get<dynamic>(
        endpoint,
        queryParameters: queryParameters,
      );

      if (response.data is Map) {
        return Map<String, dynamic>.from(response.data as Map);
      }

      throw const ApiException('استجابة غير صحيحة من السيرفر.');
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    } on FormatException {
      rethrow;
    }
  }
}
