import 'dart:io';
import 'package:dio/dio.dart';
import 'package:medigo/core/errors/failure.dart';

class AuthErrorHandler {
  static Failure handleException(Object e) {
    if (e is DioException) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        return ServerFailure('Connection timed out. Please try again.');
      }
      
      final response = e.response;
      if (response != null) {
        final message = response.data['message'] ?? response.data['error'];
        if (message != null) {
          return ServerFailure(message.toString());
        }
        
        if (response.statusCode == 401) {
          return ServerFailure('Incorrect email or password.');
        } else if (response.statusCode == 400) {
          return ServerFailure('Invalid request. Please check your data.');
        } else if (response.statusCode == 409) {
          return ServerFailure('This email is already registered.');
        }
      }
      
      if (e.error is SocketException) {
        return ServerFailure('No internet connection. Please check your network.');
      }
      
      return ServerFailure('Server error. Please try again later.');
    } else if (e is SocketException) {
      return ServerFailure('No internet connection. Please check your network.');
    } else {
      return ServerFailure('An unexpected error occurred. Please try again.');
    }
  }
}

