import 'dart:convert';

import 'package:deliver/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class APIResponseHandler {
  static void handleIncomingApiResponse(
      {required http.Response response, required BuildContext context, required VoidCallback onSuccess}) {
    switch (response.statusCode) {
      case 200:
        onSuccess();
        break;
      case 400:
        Utils.showSnackBar(context, json.decode(response.body)["msg"]);
        break;

      case 500:
        Utils.showSnackBar(context, json.decode(response.body)["error"]);
        break;

      default:
        Utils.showSnackBar(context, response.body);
    }
  }
}
