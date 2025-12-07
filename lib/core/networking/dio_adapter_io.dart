import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';

void configureDioAdapter(Dio dio) {
  (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () =>
      HttpClient()
        ..badCertificateCallback =
            (X509Certificate cert, String host, int port) => true;
}


