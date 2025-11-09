import 'package:equatable/equatable.dart';

import 'model/login_response_model.dart';

abstract class loginState extends Equatable{

}
class LoginInitialState extends loginState{
  @override

  List<Object?> get props => [];

}
class LoginLoadingState extends loginState{
  @override

  List<Object?> get props => [];

}
class LoginLoadedState extends loginState{
   LoginRespModel ? loginRespModel;
   LoginLoadedState({required this.loginRespModel});

  @override

  List<Object?> get props => [loginRespModel];
}
class LoginErrorState extends loginState{
  String? errorMsg;
  LoginErrorState({required this.errorMsg});
  @override

  List<Object?> get props => [errorMsg];

}
