import 'dart:convert';

import 'package:amazon_clone_app/common/utils/logger.dart';
import 'package:amazon_clone_app/common/widgets/bottom_bar.dart';
import 'package:amazon_clone_app/constants/error_handling.dart';
import 'package:amazon_clone_app/constants/global_variables.dart';
import 'package:amazon_clone_app/constants/utils.dart';
import 'package:amazon_clone_app/features/home/screens/home_screen.dart';
import 'package:amazon_clone_app/models/user.dart';
import 'package:amazon_clone_app/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  //signUp
  Future<void> signUp({
    required BuildContext context,
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      print('function called');
      User user = User(
        id: '',
        name: name,
        email: email,
        password: password,
        address: '',
        type: '',
        token: '',
      );
      AppLogger.i('SignUp API called with: name=$name, email=$email');
      http.Response res = await http.post(
        Uri.parse('$uri/api/signup'),
        body: user.toJson(),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );
      AppLogger.d('SignUp Response: ${res.statusCode} - ${res.body}');
      httpErrorHandler(
        response: res,
        context: context,
        onSuccess: () {
          showSnackbar(context, 'Account has been created successfully!');
        },
      );
    } catch (e) {
      showSnackbar(context, e.toString());
    }
  }

  //LogIn

  Future<void> logIn({
    required BuildContext context,
    required String email,
    required String password,
  }) async {
    try {
      AppLogger.i('Login API called with email=$email');
      AppLogger.d(
        'Request body: ${jsonEncode({'email': email, 'password': password})}',
      );
      http.Response res = await http.post(
        Uri.parse('$uri/api/logIn'),
        body: jsonEncode({'email': email, 'password': password}),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );
      AppLogger.d('Login Response: ${res.statusCode} - ${res.body}');
      print('response: $res');
      httpErrorHandler(
        response: res,
        context: context,
        onSuccess: () async {
          SharedPreferences preferences = await SharedPreferences.getInstance();
          Provider.of<UserProvider>(context, listen: false).setUser(res.body);
          await preferences.setString(
            'x-auth-token',
            jsonDecode(res.body)['token'],
          );
          Navigator.pushNamedAndRemoveUntil(
            context,
            BottomBar.routeName,
            (route) => false,
          );
        },
      );
    } catch (e) {
      showSnackbar(context, e.toString());
    }
  }

  //getUserData

  void getUserDetails(BuildContext context) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('x-auth-token');

      if (token == null) {
        prefs.setString('x-auth-token', '');
      }
      AppLogger.i('Fetching user details...');
      AppLogger.d('Token: $token');

      var tokenRes = await http.post(
        Uri.parse('$uri/tokenIsValid'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': token!,
        },
      );
      AppLogger.d('Token validation response: ${tokenRes.body}');

      var response = jsonDecode(tokenRes.body);
      print('response: $response');

      if (response == true) {
        http.Response userRes = await http.get(
          Uri.parse('$uri/'),
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
            'x-auth-token': token,
          },
        );

        var userProvider = Provider.of<UserProvider>(context, listen: false);
        userProvider.setUser(userRes.body);
      }
    } catch (e) {
      showSnackbar(context, e.toString());
    }
  }
}
