import 'package:blog_app/core/theme/app_pallete.dart';
import 'package:blog_app/features/auth/presentation/pages/login.dart';
import 'package:blog_app/features/auth/presentation/widgets/auth_field.dart';
import 'package:blog_app/features/auth/presentation/widgets/auth_gradient_button.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class SignUpPage extends StatefulWidget {


  static route()=> MaterialPageRoute(builder: (context)=> const SignUpPage(),
                    );
  const new({super.key});

  @override
  State<SignUpPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignUpPage> {
  final formkey=GlobalKey<FormState>();
  final emailContoller=TextEditingController();
  final nameContoller=TextEditingController();
  final passwordContoller=TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    emailContoller.dispose();
    nameContoller.dispose();
    passwordContoller.dispose();
    super.dispose();
  }



  @override
  Widget build(BuildContext context) {
    
    return Scaffold(

      appBar: AppBar(
        

      ),
      body: Container(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: formkey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            // crossAxisAlignment: CrossAxisAlignment.center,
             children: [
              Text("Sign Up",
              style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
          
          
              ),
              
              ),
          
              SizedBox(height: 30,),
              AuthField(hintText: 'Name',controller: nameContoller,),
              SizedBox(height: 15,),
              AuthField(hintText: "Email",controller: emailContoller,),
              SizedBox(height: 15,),
              AuthField(hintText: "Password",controller: passwordContoller,isPassWord: true,),
              SizedBox(height: 15,),
              AuthGradientButton(btn_name: "Sign Up",),
              SizedBox(height: 20,),
              GestureDetector(

                onTap: () {
                  Navigator.push(context,
                  Login.route()
                  );
                },
                child: RichText(text: TextSpan(
                    text: "Allready have a account?",
                    style: Theme.of(context).textTheme.titleMedium,
                    children: [
                          
                      TextSpan(
                        text: " Sign In",
                         style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppPallete.gradient1,
                          fontWeight: FontWeight.bold,
                         )
                         
                      )
                    ]
                ),
                
                ),
              )
              
              
             ], //childrens
          
          ),
        ),
      )
    );
  }
}