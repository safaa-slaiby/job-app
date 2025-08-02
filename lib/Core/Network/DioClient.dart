import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';


class Dioclient{

  Dio getinstance() {


    Dio dio =Dio(
    BaseOptions(
        baseUrl: 'https://0a2077b66967.ngrok-free.app/api/',
        connectTimeout: Duration(seconds: 10),
        receiveTimeout: Duration(seconds: 50),

       // contentType: Headers.jsonContentType,
        responseType: ResponseType.json,
     // followRedirects: false,
    validateStatus: (status) {
      return status != null && status < 500;
    },
    ),
    );
    dio.options.followRedirects = true;
    dio.options.maxRedirects = 5;
  dio.interceptors.add(
        InterceptorsWrapper(
        onRequest: (options, handler) async {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          String token = prefs.getString('token') ?? '';
         print("Token from SharedPreferences: $token");



        if (token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
          options.headers['Accept'] = 'application/json';
          }
          return handler.next(options);
        },
        ),
  );
        dio.interceptors.add(PrettyDioLogger(
      //onRequest: (options,handler){
      //   return handler.next(options);
      requestHeader: true,
      requestBody: true,
      responseHeader: true,
      responseBody: true,
      error: true,
      compact: true,
      maxWidth: 90,
      //onResponse: (response, handler){
      //  return handler.next(response);

      //  onError: (DioError e, handler){
      //   return handler.next(e);

    )
    );


    return dio;
  }

}