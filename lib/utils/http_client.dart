import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'constants.dart';

class HttpClient extends GetxService {
  String appBaseUrl = ApiConstants.baseUrl;
  final SharedPreferences sharedPreferences;
  final String noInternetMessage =
      'Connection to API server failed due to internet connection';
  final int timeoutInSeconds = 30;
  // BaseDeviceInfo deiceInfo;
  // final String uniqueId;
  String? token;
  Map<String, String>? _mainHeaders;

  HttpClient({
    required this.appBaseUrl,
    required this.sharedPreferences,
  }) {
    _mainHeaders = {
      'Content-Type': 'application/json; charset=UTF-8',
      'Authorization': 'Bearer $token',
    };
  }

  void updateHeader(String token) {
    _mainHeaders = {
      'Content-Type': 'application/json; charset=UTF-8',
      'Authorization': 'Bearer $token',
    };
  }
  //
  // Stream<String> getStream(String uri,
  //     {Map<String, String>? queryParameters,
  //     Map<String, String>? headers}) async* {
  //   final requestUri = Uri.parse(appBaseUrl + uri);
  //
  //   try {
  //     final request = http.Request('POST', requestUri);
  //     request.body = jsonEncode(queryParameters);
  //     request.headers.addAll(headers ?? _mainHeaders ?? {});
  //
  //     final response = await request.send();
  //
  //     if (response.statusCode == 200) {
  //       // Read response stream and decode JSON
  //       var responseData = '';
  //       await for (var chunk in response.stream.transform(utf8.decoder)) {
  //         responseData += chunk;
  //       }
  //
  //       // Parse the JSON response
  //       Map<String, dynamic> jsonResponse = jsonDecode(responseData);
  //
  //       // Check if 'data' and 'user' fields exist
  //       if (jsonResponse.containsKey('data') &&
  //           jsonResponse['data'] is Map<String, dynamic> &&
  //           jsonResponse['data'].containsKey('user')) {
  //         var userData = jsonResponse['data'];
  //         yield jsonEncode(userData['response']);
  //       } else {
  //         print("Invalid response format");
  //         throw CatchExceptionError('Invalid response format');
  //       }
  //     } else {
  //       print("response.statusCode ${response.statusCode}");
  //       throw CatchExceptionError(
  //           'Error ${response.statusCode}: ${response.reasonPhrase}');
  //     }
  //   } catch (e) {
  //     Get.snackbar('Session Expired', "Your session has expired",
  //         colorText: Colors.black);
  //     throw CatchExceptionError(e.toString());
  //   }
  // }

  Future<Map<String, dynamic>> post(String uri,
      {dynamic body, Map<String, String>? headers}) async {
    try {
      debugPrint('====> GetX Base URL: $appBaseUrl');
      debugPrint('====> GetX Call: $uri');
      debugPrint('====> GetX Body: $body');

      http.Response response0 = await http
          .post(
            Uri.parse(appBaseUrl + uri),
            body: jsonEncode(body),
            headers: headers ?? _mainHeaders,
          )
          .timeout(Duration(seconds: timeoutInSeconds));
      if (kDebugMode) {
        print(response0.body);
      }

      if (response0.statusCode < 200 || response0.statusCode >= 300) {
        Map<String, dynamic> responseMap = jsonDecode(response0.body);
        return {
          "code": response0.statusCode,
          "responseDesc": responseMap['message'] ??
              responseMap['error'] ??
              "General Processing Error"
        };
      } else {
        return handleResponse(response0, uri);
      }
    } catch (e) {
      Get.snackbar('Error', "There was an error!", colorText: Colors.white);
      debugPrint(CatchExceptionError(e.toString()).message);
      throw CatchExceptionError(e.toString());
    }
  }

  Future<Map<String, dynamic>> get(String uri,
      {Map<String, String>? headers}) async {
    try {
      debugPrint('====> GetX Base URL: $appBaseUrl');
      debugPrint('====> GetX Call: $uri');

      http.Response response0 = await http
          .get(
            Uri.parse(appBaseUrl + uri),
            headers: headers ?? _mainHeaders,
          )
          .timeout(Duration(seconds: timeoutInSeconds));
      if (kDebugMode) {
        print(response0.body);
      }

      if (response0.statusCode < 200 || response0.statusCode >= 300) {
        Map<String, dynamic> responseMap = jsonDecode(response0.body);
        return {
          "code": response0.statusCode,
          "responseDesc": responseMap['message'] ??
              responseMap['error'] ??
              "General Processing Error"
        };
      } else {
        return handleResponse(response0, uri);
      }
    } catch (e) {
      Get.snackbar('Error', "There was an error!", colorText: Colors.white);
      debugPrint(CatchExceptionError(e.toString()).message);
      throw CatchExceptionError(e.toString());
    }
  }

  Future<Map<String, dynamic>> delete(String uri,
      {dynamic body, Map<String, String>? headers}) async {
    try {
      debugPrint('====> GetX Base URL: $appBaseUrl');
      debugPrint('====> GetX Call: $uri');
      debugPrint('====> GetX Body: $body');

      final request = http.Request('DELETE', Uri.parse(appBaseUrl + uri));

      if (headers != null) {
        request.headers.addAll(headers);
      } else {
        // Add default headers if necessary
        request.headers['Content-Type'] = 'application/json';
      }

      if (body != null) {
        request.body = jsonEncode(body);
      }

      final streamedResponse =
          await request.send().timeout(Duration(seconds: timeoutInSeconds));
      final response = await http.Response.fromStream(streamedResponse);

      return handleResponse(response, uri);
    } catch (e) {
      Get.snackbar('Error', "There was an error!", colorText: Colors.white);
      debugPrint(CatchExceptionError(e.toString()).message);
      throw CatchExceptionError(e.toString());
    }
  }

  Map<String, dynamic> handleResponse(http.Response response, String uri) {
    dynamic body;
    try {
      // body = jsonDecode(response.body);
      if (response.body.isNotEmpty) {
        body = jsonDecode(response.body);
      } else {
        return {"code": 200, "responseDesc": "Success"};
      }
    } catch (e) {
      debugPrint('error ---> $e');
    }

    debugPrint(
        '====> API Response: [${response.statusCode}] $uri\n${response.body}');

    return body;
  }
}

class MultipartBody {
  String key;
  File? file;

  MultipartBody(this.key, this.file);
}

class CatchExceptionError implements Exception {
  final String message;

  CatchExceptionError(this.message);
}
