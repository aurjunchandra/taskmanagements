import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart';
import 'package:logger/logger.dart';
import 'package:task_manager/ui/controller/auth_controller.dart';

import '../../app.dart';

class APICaller{
  static final Logger _logger = Logger();
  static Future<APIResponse> getRequest({required String url}) async {
  try{
    Uri uri = Uri.parse(url);
    _logRequest(url);
    Response response = await get(uri, headers: {
      "token": AuthController.accessToken?? ''
    });
    _logResponse(url, response);
    final int statusCode = response.statusCode;
    final decodeData = jsonDecode(response.body);
    if(statusCode == 200){

      return APIResponse(
          responseCode: statusCode,
          responseData: decodeData,
          isSuccess: true
      );
    }else if(statusCode==401){
      await _moveLogin();
      return APIResponse(
        responseCode: -1,
        responseData: null,
        isSuccess: false,
      );
    }
    else{
      return APIResponse(
          responseCode: statusCode,
          responseData: decodeData,
          isSuccess: false
      );
    }

  } catch(e){
    return APIResponse(
        responseCode: -1,
        responseData: null,
        isSuccess: false,
        errorMessage: e.toString()

    );
  }
  }

  static Future<APIResponse> postRequest({required String url, Map<String, dynamic>?body}) async {
    try{
      _logRequest(url, body: body);
      Uri uri = Uri.parse(url);
      Response response = await post(uri,
        headers: {
        "Accept": "application/json",
          "content-type": "application/json",
          "token": AuthController.accessToken?? ''
        },
        body: body !=null ? jsonEncode(body):null,
      );
      _logResponse(url, response);
      //_logResponse('token', AuthController.accessToken ??);
      final int statusCode = response.statusCode;
      final decodeData = jsonDecode(response.body);
      if(statusCode == 200 || statusCode==201){

        return APIResponse(
            responseCode: statusCode,
            responseData: decodeData,
            isSuccess: true
        );
      }else if(statusCode==401){
            await _moveLogin();
            return APIResponse(
                responseCode: -1,
                responseData: null,
                isSuccess: false,
            );
      }
      else{
        return APIResponse(
            responseCode: statusCode,
            responseData: decodeData,
            isSuccess: false
        );
      }

    } catch(e){
      return APIResponse(
          responseCode: -1,
          responseData: null,
          isSuccess: false,
          errorMessage: e.toString()

      );
    }
  }

  // request print korar jonno

  static void _logRequest(String Url, {Map <String, dynamic>? body }){
    _logger.i(
    'URL => $Url\n'
    'Request Body => $body\n',
    );
  }
  // response print korar jonno
  static void _logResponse(String Url, Response response){
    _logger.i(
      'URL => $Url\n'
          'Status Code => ${response.statusCode}\n'
          'Response Body => ${response.body}\n',

    );
  }
  static Future<void> _moveLogin() async {
    await AuthController.clearUserData();
    Navigator.pushNamedAndRemoveUntil(TaskManagerApp.navigator.currentContext!, '/Login', (predicate)=>false);
  }
}

//API Response
  //  -> body
    //-> code
class APIResponse{
  final int responseCode;
  final dynamic responseData;
  final bool isSuccess;
  final String? errorMessage;

  APIResponse(
      { required this.responseCode, required this.responseData, required this.isSuccess, this.errorMessage ='Something Error'

}
);
}
