import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as https;
import 'package:payvice_auth/auth/model/registerModel.dart';
import 'package:payvice_auth/config.dart';


class AuthHelper {
  static var client = https.Client();

  static Future<bool> createUser(User model) async{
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
        return true;
      }else{
        log(response.body);
        return false;
      }
    } catch (e) {
       log("Error in createUser: ${e.toString()}");
    return false;
    }
  }

  static Future<bool> loginUser(model) async{
    try {
      Map<String, String> requesHeaders ={
        'Content-Type': 'application/json',
      };
      var url = Uri.parse('${Config.apiUrl}${Config.loginUrl}');
      var jsonBody = jsonEncode(model.toJson());

      var response = 
      await client.post(url,headers: requesHeaders, body: jsonBody);

      if(response.statusCode ==200 || response.statusCode ==201){
        return true;
      }else{
        return false;
      }
    } catch (e) {
      log("Error in LogIn: ${e.toString()}");
      return false;
    }
  }
}