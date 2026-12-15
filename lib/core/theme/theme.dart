import 'package:blog_app/core/theme/app_pallete.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme{

  static  border([Color color=AppPallete.borderColor,])=>OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: color,
            width: 3,
            
          )
        );
  static final darkThemeMode=ThemeData.dark().copyWith(
   

    scaffoldBackgroundColor: AppPallete.backgroundColor,
     appBarTheme: AppBarTheme(

      backgroundColor: AppPallete.backgroundColor,
    ),
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: EdgeInsets.all(20),

        enabledBorder: border(),
        focusedBorder: border(AppPallete.gradient2),
    ),
  );
    
}