import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:mvvm/model/user_model.dart';
import 'package:mvvm/utils/routes/routes_name.dart';
import 'package:mvvm/view_model/user_view_model.dart';

class SplashServices{

  Future<UserModel> getUserData () => UserViewModel().getUser();

  void checkAuthentication(BuildContext context) {
    getUserData().then((value){
      print('token');
      if(value.token.toString() == 'null' || value.token.toString() == ''){
        Future.delayed(Duration(seconds: 3));
        Navigator.pushNamed(context, RoutesName.login);
      } else {
        Future.delayed(Duration(seconds: 3));
        Navigator.pushNamed(context, RoutesName.home);
      }


    }).onError((error, stackTrace){
      if(kDebugMode) {
        print(error.toString());
      }
    });
  }
}




