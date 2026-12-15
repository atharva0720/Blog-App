import 'package:blog_app/core/theme/app_pallete.dart';
import 'package:material_ui/material_ui.dart';



class AuthGradientButton extends StatelessWidget {
  final String btn_name;
  const AuthGradientButton({super.key , required this.btn_name});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(

        gradient: LinearGradient(colors: [
          AppPallete.gradient1,
          AppPallete.gradient2,

        ], //grandeing colors

        begin: Alignment.bottomLeft,
        end: Alignment.topRight,
        ),
        borderRadius: BorderRadius.circular(7)
      ),
      child: ElevatedButton(onPressed: ()=> print("CLick"), 
      style: ElevatedButton.styleFrom(
        fixedSize: Size(394, 55),
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
       
      ),
      child: Text(btn_name,
      style: TextStyle(
        fontSize: 17,
        fontWeight:FontWeight.w600
      
      ),
      ),
      ),
    );
  }
}