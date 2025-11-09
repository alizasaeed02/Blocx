import 'package:bloc/bloc.dart';
import 'package:blocEx/screens/bloc/login_event.dart';
import 'package:blocEx/screens/bloc/login_state.dart';
import 'package:blocEx/screens/bloc/model/login_response_model.dart';

import '../repo/loginRepo.dart';

class LoginBloc extends Bloc<loginEvent,loginState>{
  LoginBloc():super(LoginInitialState()){
    on<loginRrqEvent>((event ,emit)async {
      emit (LoginLoadingState());
      try{
     LoginRespModel loginRespModel= await  LoginRepo().login(
         event.loginReqModel?.username??"",
         event.loginReqModel?.password??"");
     emit(LoginLoadedState(loginRespModel: loginRespModel));
      }
      catch(e)
      {
        emit(LoginErrorState(errorMsg: e.toString()));
      }

    });
  }

}