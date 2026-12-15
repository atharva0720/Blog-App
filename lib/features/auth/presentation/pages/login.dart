import 'package:blog_app/core/theme/app_pallete.dart';
import 'package:blog_app/features/auth/presentation/pages/signup_page.dart';
import 'package:blog_app/features/auth/presentation/widgets/auth_field.dart';
import 'package:blog_app/features/auth/presentation/widgets/auth_gradient_button.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class Login extends StatefulWidget {

  static route()=> MaterialPageRoute(builder: (context)=> const Login(),
                    );
  const new({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final formkey=GlobalKey<FormState>();
  final emailContoller=TextEditingController();
 
  final passwordContoller=TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    emailContoller.dispose();
    
    passwordContoller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: formkey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            // crossAxisAlignment: CrossAxisAlignment.center,
             children: [
              Text("Sign In",
              style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
          
          
              ),
              
              ),
          
              SizedBox(height: 30,),
              
              AuthField(hintText: "Email",controller: emailContoller,),
              SizedBox(height: 15,),
              AuthField(hintText: "Password",controller: passwordContoller,isPassWord: true,),
              SizedBox(height: 15,),
              AuthGradientButton(btn_name: "Sign In",),
              SizedBox(height: 20,),
              GestureDetector(

                onTap: () {
                  Navigator.push(
                    
                    context,
                      SignUpPage.route()
                    );


                },
                child: RichText(text: TextSpan(
                    text: "Don't have a account?",
                    style: Theme.of(context).textTheme.titleMedium,
                    children: [
                          
                      TextSpan(
                        text: " Sign Up",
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