import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:tube_mate/core/network/custom_interceptor.dart';
import 'package:tube_mate/data/datasources/remote/api_client.dart';

import 'di_controller.config.dart';

final di = GetIt.instance;

@InjectableInit(
  initializerName: "init",
  asExtension: true,
  preferRelativeImports: true,
)
void _init() => di.init();

class DiController {
  DiController._();

  static final _mainBaseUrl = dotenv.get("BASE_URL");

  static Future<void> initDi({String? baseUrl}) async {
    await _regDiServices(baseUrl ?? _mainBaseUrl);
    _init();
  }

  static Future<void> _regDiServices(String baseUrl) async {
    di.registerLazySingleton<ApiClient>(
      () => ApiClient(
        Dio(BaseOptions(baseUrl: baseUrl))
          ..interceptors.add(CustomInterceptors()),
      ),
    );
  }
}
