import 'package:blocEx/screens/bloc/login_bloc.dart';
import 'package:blocEx/screens/bloc/login_event.dart';
import 'package:blocEx/screens/bloc/login_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/model/login_req_model.dart';
class uiscreen extends StatelessWidget {
  uiscreen({super.key});
TextEditingController userNameController=TextEditingController();
  TextEditingController userpassController=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:Text("login page")),
          body: BlocBuilder<LoginBloc,loginState>(
            builder: (BuildContext context ,state){
              if(state is LoginInitialState){
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                  children: [
                  TextField(
                  controller: userNameController,
                  decoration: InputDecoration(
                      hintText: "enter user name"
                  ),
                ),
              SizedBox(height: 20,),
              TextField(
              controller: userpassController,
              decoration: InputDecoration(
              hintText: "enter password"
              ),
              ),
              SizedBox(height: 20,),
              ElevatedButton(onPressed: (){
              var bloc = BlocProvider.of<LoginBloc>(context);
              bloc.add(loginRrqEvent(
              loginReqModel:
              LoginReqModel(username:userNameController.text ,password:userpassController.text)));
              }
              , child:Text('login'),

              ),
              ],
              ),
              );
              }
              else if (state is LoginLoadingState){
                return CircularProgressIndicator();
              }else if (state is LoginLoadedState ){
                return Center(child :Text(state.loginRespModel?.email??"NA",style :TextStyle(color: Colors.red)),) ;

              }else if (state is LoginErrorState){
                return Center(child :Text(state.errorMsg??"",style :TextStyle(color: Colors.red ),)) ;

              }
              else {
                   return Container();
              }
            }

          ),
    );
  }
}
