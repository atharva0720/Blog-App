import 'package:blog_app/core/error/failures.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class AuthRepository {

  //coding for making user through Sing UP or Registration
  Future< Either<Failures,String> >signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,


  });
  // coding for login user with eamil and password
   Future< Either<Failures,String> >loginWithEMailPassword({
    required String name,
    required String email,
    required String password,


  });
}