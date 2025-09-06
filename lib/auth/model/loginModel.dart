class LoginModel {
    LoginModel({
        required this.status,
        required this.message,
        required this.user,
    });

    final bool? status;
    final String? message;
    final LogUser? user;

    factory LoginModel.fromJson(Map<String, dynamic> json){ 
        return LoginModel(
            status: json["status"],
            message: json["message"],
            user: json["user"] == null ? null : LogUser.fromJson(json["user"]),
        );
    }

}

class LogUser {
    LogUser({
         this.username,
        required this.email,
        required this.password,
    });

    final String? username;
    final String? email;
    final String? password;

    factory LogUser.fromJson(Map<String, dynamic> json){ 
        return LogUser(
            username: json["username"],
            email: json["email"],
            password: json["password"],
        );
    }

      Map<String, dynamic> toJson() {
    return {
      'username': username,
      'email': email,
      'password': password,
    };
  }

}
