import 'package:mvvm/data/network/BaseApiServices.dart';
import 'package:mvvm/data/network/NetworkApiService.dart';
import 'package:mvvm/res/app_url.dart';

class AuthRepository {
  BaseApiServices apiServices =NetworkApiService();

  Future<dynamic> loginApi(dynamic data) async{

    try{
      dynamic response = await apiServices.getPostApiResponse(AppUrl.loginEndPoint, data);
      return response;
      // Response response = await post(
      //     Uri.parse(""qwqw),
      //     body: data
      // ).timeout (Duration(seconds: 10));
      //
      // var data = jsonDecode(response.body);
      //
      // if(response.statusCode == 200){
      //   return data;
      // } else if(response.statusCode == 400){
      //   return data;
      // }
    } catch(e){
      throw e;
    }
  }


  Future<dynamic> signUpApi(dynamic data) async{
    try{
      dynamic response = await apiServices.getPostApiResponse(AppUrl.registerApiEndPoint, data);
      return response;
    } catch(e){
      throw e;
    }
  }
}