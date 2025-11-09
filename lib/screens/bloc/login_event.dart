import 'package:blocEx/screens/bloc/model/login_req_model.dart';
import 'package:equatable/equatable.dart';

abstract class loginEvent extends Equatable{

}
//request
class loginRrqEvent extends loginEvent{
 LoginReqModel? loginReqModel;

  loginRrqEvent({required this.loginReqModel});

  @override
  List<Object?> get props => [ loginReqModel];

}