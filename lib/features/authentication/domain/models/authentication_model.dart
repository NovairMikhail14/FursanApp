class LogOutModel {
  bool status;
  LogOutModel(this.status);
}

class UserLoginModel {
  UserLoginModel(this.message, this.token);

  String message;
  String token;
}

class UserSignUpModel {
  UserSignUpModel(this.status, this.token, this.user);

  String status;
  String token;
  UserModel user;
}

class UserModel {
  UserModel(this.firstName, this.lastName, this.email, this.status, this.role,
      this.updatedAt, this.createdAt, this.id);

  String firstName;
  String lastName;
  String email;
  String status;
  String role;
  String updatedAt;
  String createdAt;
  int id;
}
