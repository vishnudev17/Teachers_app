import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:either_dart/either.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/model/token.dart';
import 'package:goethe_teachers_mobile_app/utils/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Response {
  int statusCode;
  Map<String, dynamic> body;
  Response({
    required this.statusCode,
    required this.body,
  });
  factory Response.fromJson(
      {required int statusCode, required Map<String, dynamic> body}) {
    return Response(statusCode: statusCode, body: body);
  }
}

class Error {
  int statusCode;
  String error;

  Error({required this.statusCode, required this.error});

  factory Error.fromJson({required int statusCode, required String error}) {
    return Error(statusCode: statusCode, error: error);
  }
}

class NetworkService {
  static final NetworkService _networkService = NetworkService._();
  late Dio _dio;

  Map<String, dynamic> headers = {};

  factory NetworkService() {
    return _networkService;
  }

  NetworkService._() {
    _dio = Dio();
  }

  Future<Options> setToken() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String? json = sharedPreferences.getString(SharedPreferenceKey.TOKEN);
    headers.clear();
    Options options = Options();
    if (json != null) {
      Token? token = Token.fromLocalStorage(jsonDecode(json));
      // options.headers?.addAll({"AccessToken": token.accessToken});
      headers.addAll({"AccessToken": token.accessToken});
      options.headers = headers;
    }
    return options;
  }

  Future<Either<Error, Response>> getRequest(
      {required String path, Map<String, dynamic>? parameters}) async {
    Options options = await setToken();
    try {
      var response = await _dio.get(baseUrl + path,
          queryParameters: parameters, options: options);
      if (response.data['statusCode'] == 200) {
        return Right(Response.fromJson(
            statusCode: response.data['statusCode'], body: response.data));
      }
      return Left(Error(
          statusCode: response.data['statusCode'],
          error: response.data['comment']));
    } on DioError catch (e) {
      return Left(Error(statusCode: 500, error:e.message!));
    } catch (_) {
      return Left(Error(statusCode: 500, error: 'Something went wrong'));
    }
  }

  Future<Either<Error, Response>> postRequest(
      {required String path,
      Map<String, dynamic>? body,
      Map<String, dynamic>? parameters}) async {
    Options options = await setToken();
    try {
      var response = await _dio.post(baseUrl + path,
          data: body, queryParameters: parameters, options: options);
      if (response.data['statusCode'] == 200) {
        return Right(Response.fromJson(
            statusCode: response.data['statusCode'], body: response.data));
      } else if (response.data['statusCode'] == 400 &&
          response.data['content'] != null) {
        return Left(Error(
            statusCode: response.data['statusCode'],
            error: response.data['content']));
      }
      return Left(Error(
          statusCode: response.data['statusCode'],
          error: response.data['comment']));
    } on DioError catch (e) {
      return Left(Error(statusCode: 600, error:e.message!));
    } catch (_) {
      return Left(Error(statusCode: 500, error: 'Something went wrong'));
    }
  }

  Future<Either<Error, Response>> postMultipartRequest(
      {required String path,
      required FormData body,
      Map<String, dynamic>? parameters}) async {
    Options options = await setToken();
    options.headers!.addAll({
      "Content-Type": "multipart/form-data",
    });
    try {
      var response = await _dio.post(baseUrl + path,
          data: body, queryParameters: parameters, options: options);
      if (response.data['statusCode'] == 200) {
        return Right(Response.fromJson(
            statusCode: response.data['statusCode'], body: response.data));
      } else if (response.data['statusCode'] == 400 &&
          response.data['content'] != null) {
        return Left(Error(
            statusCode: response.data['statusCode'],
            error: response.data['content']));
      }
      return Left(Error(
          statusCode: response.data['statusCode'],
          error: response.data['comment']));
    } on DioError catch (e) {
      return Left(Error(statusCode: 600, error: e.message!));
    } catch (_) {
      return Left(Error(statusCode: 500, error: 'Something went wrong'));
    }
  }
}
