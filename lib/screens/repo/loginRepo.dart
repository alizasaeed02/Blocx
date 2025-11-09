import 'dart:convert';

import 'package:blocEx/screens/bloc/model/login_req_model.dart';
import 'package:blocEx/screens/bloc/model/login_response_model.dart';
import 'package:http/http.dart' as http;

class LoginRepo{
  Future<LoginRespModel> login (String username, String password) async {
    var url = "https://dummyjson.com/auth/login";
    LoginReqModel loginReqModel= LoginReqModel(username: username ,password: password);
    
    http.Response response = await http.post(Uri.parse(url),
    headers: { 'Content-Type': 'application/json' },

    body: jsonEncode(loginReqModel.toJson())
    );
      if(response.statusCode==200){
       var res= response.body;
      var resbody= jsonDecode(res);
        return LoginRespModel.fromJson(resbody);
      }
      else{
throw Exception("invalid data");
      }
    }
  }