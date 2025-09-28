import 'package:flutter/material.dart';
import 'package:mvvm/res/components/round_button.dart';
import 'package:mvvm/utils/routes/routes_name.dart';
import 'package:mvvm/utils/utils.dart';
import 'package:mvvm/view_model/auth_view_model.dart';
import 'package:provider/provider.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {

  ValueNotifier<bool> obsecurePassword = ValueNotifier<bool>(true);

  TextEditingController emailController = TextEditingController(text: "eve.holt@reqres.in");
  TextEditingController passwordController = TextEditingController(text: "cityslicka");


  FocusNode emailFocusNode= FocusNode();
  FocusNode passwordFocusNode= FocusNode();

  @override
  void dispose(){
    super.dispose();

    emailController.dispose();
    passwordController.dispose();

    emailFocusNode.dispose();
    passwordFocusNode.dispose();

    obsecurePassword.dispose();
  }


  @override
  Widget build(BuildContext context) {

    final authViewModel = Provider.of<AuthViewModel>(context);
    final height = MediaQuery.of(context).size.height*1;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text('Login Screen', style: TextStyle(color: Colors.white),),
        centerTitle: true,
      ),
      body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  focusNode: emailFocusNode,
                  decoration: InputDecoration(
                    hintText: 'Email',
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.alternate_email)
                  ),

                  onFieldSubmitted: (value){
                    // FocusScope.of(context).requestFocus(passwordFocusNode);
                    Utils.fieldFocusChnage(context, emailFocusNode, passwordFocusNode);
                  },

                ),
                SizedBox(
                  height: 10,
                ),
                ValueListenableBuilder(
                  valueListenable: obsecurePassword,
                  builder: (context, value, child){
                    return TextFormField(
                      decoration: InputDecoration(
                        hintText: 'Password',
                        labelText: 'Password',
                        prefixIcon: Icon(Icons.lock_open),
                        suffixIcon: InkWell(
                          onTap: (){
                            obsecurePassword.value= !obsecurePassword.value;
                          },

                            child: Icon(
                                obsecurePassword.value ? Icons.visibility_off: Icons.visibility)
                        ),
                      ),
                      obscureText: obsecurePassword.value,
                      obscuringCharacter: '*',
                      controller: passwordController,
                      focusNode: passwordFocusNode,
                    );
                  }
                ),
                SizedBox(
                  height: height*.085,
                ),

                RoundButton(
                  title: 'Login',
                  loading: authViewModel.loading,
                  onPress: (){
                    if(emailController.text.isEmpty){
                      Utils.flushBarErrorMessage('Please Enter Email', context);
                    } else if(passwordController.text.isEmpty){
                      Utils.flushBarErrorMessage('Please Enter Password', context);
                    } else if(passwordController.text.length <6){
                      Utils.flushBarErrorMessage('Please Enter 6 Digit Password', context);
                    } else{
                      print('Api Hit');
                      print(emailController.text.toString());
                      print(passwordController.text.toString());


                      Map data = {
                        "email": emailController.text.trim(),
                        "password": passwordController.text.trim(),
                      };
                      print(data.toString());
                     authViewModel.loginApi(data, context);
                    }
                  },
                ),
                SizedBox(
                  height: height*.02,
                ),

                InkWell(
                  onTap: (){
                    Navigator.pushNamed(context, RoutesName.signup);
                  },
                    child: Text("Don't Have an Account ? Sign Up")
                ),


              ],
            ),
      ),
    );
  }
}





// InkWell(
//   onTap: (){
//
//     Utils.snackBar('No Internet Connection', context);
//
//     Utils.flushBarErrorMessages('No Internet Connection', context);
//
//     Utils.toastMessage('Click me');
//
//     // Navigator.pushNamed(context, RoutesName.home);
//   },
//
//     child: Text('Click', style: TextStyle(fontSize: 40),)
// ),