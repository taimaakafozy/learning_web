import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class Api {
  Future<dynamic> get(
      {required String Url, @required Map<String, String>? headers}) async {
    http.Response response = await http.get(Uri.parse(Url), headers: headers);
    print(response.body);
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception(
          'there is a problem with status code ${response.statusCode}');
    }
  }

  Future<dynamic> delete(
      {required String Url, @required Map<String, String>? headers}) async {
    http.Response response =
        await http.delete(Uri.parse(Url), headers: headers);
    print(response.body);
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception(
          'there is a problem with status code ${response.statusCode}');
    }
  }

  Future<String> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    print('Retrieved Token: ${prefs.getString('access_token')}');
    return prefs.getString('access_token') ?? '';
  }

  Future<dynamic> post(
      {required String Url,
      @required dynamic body,
      // ignore: invalid_required_named_param
      @required String? token,
      @required Map<String, String>? headers}) async {
    Map<String, String> requestHeaders = headers ?? {};
    if (token != null) {
      requestHeaders.addAll({'Authorization': 'bearer$token'});
    }
    requestHeaders.addAll({'Content-Type': 'application/json'});
    http.Response response = await http.post(Uri.parse(Url),
        body: jsonEncode(body), headers: requestHeaders);
    print(response.body);
    if (response.statusCode == 200) {
      Map<String, dynamic> data = jsonDecode(response.body);
      print(data);
      return data;
    } else {
      throw Exception(
          'there is a problem with status code ${response.statusCode} with body ${jsonDecode(response.body)}');
    }
  }
}
