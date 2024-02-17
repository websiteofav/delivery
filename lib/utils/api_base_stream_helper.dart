import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart';

class ApiStreamBaseHelper {
   Future<Response> streamRequest(
    String apiMethod,
    String apiUrl,
    Map<String, dynamic>? headers, {
    String? body,
  }) async {
    try {
      var request = Request(apiMethod, Uri.parse(apiUrl));

      if (headers != null) {
        headers.forEach((key, value) {
          if (value != null) {
            request.headers[key] = value;
          }
        });
      }

      if (body != null) request.body = body;

      StreamedResponse streamedResponse = await request.send();

      final response = await Response.fromStream(streamedResponse);

      // if (response.statusCode == 401 || response.statusCode == 403) {
      //   Utils.createErrorSnackBar(AppString.sessionExpired, NavigationService.navigatorKey.currentContext!);
      //   Navigator.pushNamedAndRemoveUntil(NavigationService.navigatorKey.currentContext!, loginRoute, (r) => false);
      // }
      return response;
    } on SocketException catch (e) {
      throw e.message;
    } catch (e, s) {
      debugPrint(e.toString());
      debugPrint(s.toString());
      rethrow;
    }
  }
}
