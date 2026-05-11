import 'package:dio/dio.dart';
import 'package:notifyus_flutter/env.dart';
import 'package:notifyus_flutter/logger/app_logger.dart';

class PushService {
  static Future<void> sendPush({
    required String title,
    required String? body,
    String? imageUrl,
    String? color,
  }) async {
    final dio = Dio();

    try {
      final response = await dio.post(
        '${Env.baseUrl}/send',
        data: {
          "title": title,
          "body": body,
          "imageUrl": imageUrl,
          "color": color,
        },
      );

      AppLogger.i('Status: ${response.statusCode}');
      AppLogger.i('Response: ${response.data}');
    } on DioException catch (e) {
      AppLogger.e('Erro Dio: ${e.response?.data}');
      AppLogger.e('Mensagem: ${e.message}');
    } catch (e) {
      AppLogger.e('Erro inesperado: $e');
    }
  }
}
