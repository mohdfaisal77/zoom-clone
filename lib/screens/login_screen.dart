import 'package:flutter/material.dart';
import 'package:zoom_clone/auth/auth_methods.dart';
import 'package:zoom_clone/utils/utils.dart';

import '../widgets/custom_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // final AuthMethods _authMethods= AuthMethods();
  bool _isloading=false;

  Future<void> _signInWithGoogle() async{
    setState(() {
      _isloading=true;
    });
    try{
      final userCredential=await AuthMethods.signInWithGoogle(context);
      if(!mounted) return;
      if(userCredential != null){
        if(!mounted)return;
        Navigator.pushNamed(context, '/home');
      }
    }catch(e){
      if(!mounted) return;
      showSnackBar(context, 'Loin Failed');
      print('Sign in error $e');
    } finally{
      if(mounted){
        setState(() {
          _isloading=false;
        });
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Start or Join a meeting",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical:38),
            child: Image.asset('assets/images/onboarding.jpg'),
          ),
          CustomButton(text: 'Google Sign In', onPressed: _signInWithGoogle,
//           async{
//             bool res=await _authMethods.signInWithGoogle(context);
//
//             if(res){
// Navigator.pushNamed(context, '/home');
//             }
//
//           },

          )
        ],
      ),
    );
  }
}
