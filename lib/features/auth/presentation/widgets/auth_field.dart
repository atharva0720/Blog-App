
import 'package:material_ui/material_ui.dart';

class AuthField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final bool isPassWord;
  const AuthField({super.key, required this.hintText, required this.controller, this.isPassWord=false });


  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: isPassWord,
      obscuringCharacter: "*",
      decoration: InputDecoration(
        
        hintText: hintText,
        
        
      ),
     //validation form 
      validator: (value){
          if(value!.isEmpty){
            return "$hintText is Missing";

          }
          return null;
      },
    );
  }
}