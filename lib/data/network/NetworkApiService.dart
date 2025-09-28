import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart';
import 'package:mvvm/data/app_exceptions.dart';
import 'package:mvvm/data/network/BaseApiServices.dart';
import 'package:http/http.dart'as http;

class NetworkApiService extends  BaseApiServices{
  @override
  Future getGetApiResponse(String url) async{

    dynamic responseJSON;

    try {
      final response = await http.get(Uri.parse(url)).timeout(Duration(seconds: 10));
      responseJSON = returnResponse(response);
    } on SocketException{
      throw FetchDataException('No Internet Connection');
    }
    return responseJSON;

  }

  @override
  Future getPostApiResponse(String url, dynamic data,) async{
    dynamic responseJSON;
    try {
      Response response = await post(
        Uri.parse(url),
        headers: { 'x-api-key': 'reqres-free-v1'},
        body: (data)
      ).timeout (Duration(seconds: 10));
      responseJSON = returnResponse(response);
    } on SocketException{
      throw FetchDataException('No Internet Connection');
    }
    return responseJSON;
  }


  dynamic returnResponse (http.Response response){
   switch (response.statusCode){
     case 200:
       dynamic responseJson = jsonDecode(response.body);
       return responseJson;
     case 400:
       throw BadRequestException(response.body.toString());

     case 404:
       throw BadRequestException(response.body.toString());

     default:
       throw FetchDataException('Error Occurred while Communicating With Server' +
           'with Satus Code' +response.statusCode.toString());

   }
  }
}