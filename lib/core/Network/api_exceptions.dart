import 'package:dio/dio.dart';
import 'package:hungry/core/Network/api_error.dart';

class ApiExceptions{
  static ApiError handleError(DioError error){
    final statusCode=error.response?.statusCode;
    final data=error.response?.data;
    if(data is Map<String,dynamic>&&data['message']!=null){
      return ApiError(message: data['message'],statusCode: statusCode);
    }

    if(statusCode==302){
      throw ApiError(message: 'this email is already taken');
    }
    print(statusCode);
    print(data);

    switch(error.type){
      case DioErrorType.connectionTimeout:
        return ApiError(message: 'bad connection');
      case DioErrorType.badResponse:
        return ApiError(message: error.toString());
       default:return ApiError(message: 'something went wrong');
    }
  }
}