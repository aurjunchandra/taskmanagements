
//{"status":"success","data":
//{"_id":"69458fad880cc5d30a305647",
//"email":"aurjun@gmail.com",
//"firstName":"ab",
// "lastName":"bc",
// "mobile":"01818944895",
// "createdDate":"2025-10-02T06:21:41.011Z"},
// "token":"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJleHAiOjE3NjYyNTI5MjgsImRhdGEiOiJhdXJqdW5AZ21haWwuY29tIiwiaWF0IjoxNzY2MTY2NTI4fQ.ypGb6-n7oU_h4sH3aRqRGmvgXPG2X6nIp8CJR8V8A8g"}
class UserModel{
  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final String mobile;
  final String photo;

  UserModel({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.mobile,
    required this.photo
  });
  //final String id;
factory UserModel.fromJson(Map<String, dynamic> jsonData){
  return UserModel(
  id: jsonData['_id'],
  email: jsonData ['email'],
  firstName:jsonData ['firstName'],
  lastName: jsonData ['lastName'],
  mobile: jsonData ['mobile'],
  photo: jsonData['photo'] ?? '',
  );
  }

  Map<String, dynamic> toJson(){
  return {
    "_id" :id,
    "email":email,
    "firstName":firstName,
    "lastName": lastName,
    "mobile": mobile,
    "photo" : photo

  };
  }

}