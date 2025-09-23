import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as https;
import 'package:payvice_auth/auth/model/registerModel.dart';
import 'package:payvice_auth/config.dart';


class AuthHelper {
  static var client = https.Client();

  static Future<String> createUser(User model) async{
    try {
      Map<String, String> requesHeaders ={
        'Content-Type': 'application/json',
      };
      var url = Uri.parse('${Config.apiUrl}${Config.registerUrl}');
      var jsonBody = jsonEncode(model.toJson());
      var response = 
      await client.post(url,headers: requesHeaders,body:jsonBody);

      if(response.statusCode ==200 || response.statusCode ==201){
        RegisterModel registerResponse = RegisterModel.fromJson(json.decode(response.body));    
        User user = registerResponse.user;
        log("User Created: ${user.username}, Email: ${user.email}");
        return response.statusCode.toString();
      }else{  
        log(response.body);
        return response.body;
      }
    } catch (e) {
       log("Error in createUser: ${e.toString()}");
    return e.toString();
    }
  }

  static Future<String> loginUser(model) async{
    try {
      Map<String, String> requesHeaders ={
        'Content-Type': 'application/json',
      };
      var url = Uri.parse('${Config.apiUrl}${Config.loginUrl}');
      var jsonBody = jsonEncode(model.toJson());

      var response = 
      await client.post(url,headers: requesHeaders, body: jsonBody);

      if(response.statusCode ==200 || response.statusCode ==201){
        return response.statusCode.toString();
      }else{
        return response.body;
      }
    } catch (e) {
      log("Error in LogIn: ${e.toString()}");
      return e.toString();
    }
  }
}