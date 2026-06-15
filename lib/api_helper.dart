import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:quotesapiwithbloc/app_exception.dart';


class ApiHelper {

   Future<dynamic> getApi( {required String url})async{
    try{
     var response =await  http.get(Uri.parse(url));
     return returnJsonResponse(response);
    }on SocketException catch(e){
     throw NetworkException(errorMsg: 'No Internet');
    }
    }

  dynamic  returnJsonResponse( http.Response response){
     switch (response.statusCode){
      case 200:
   var data =    jsonDecode(response.body);
   return data;

      case 400:
       throw BadRequestException(errorMsg: response.body.toString());
      case 401:
      case 403:
       throw UnAuthorizedException(errorMsg: response.body.toString());
      case 500:
       default:
        throw NetworkException(errorMsg: 'Error while communicating with server with code: ${response.statusCode}');
     }
    }
}





