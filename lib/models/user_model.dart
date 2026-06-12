// import 'package:firebase_auth/firebase_auth.dart';

class UserModel {
  String fullName;
  String uid;
  String email;
  String profileUrl;
  String phoneNumber;

  UserModel({
    required this.fullName,
    required this.uid,
    required this.email,
    required this.profileUrl,
    required this.phoneNumber,
  });

  // //Fetch user data
  // factory UserModel.fetchUser() {
  //   String fetchedFullName;
  //   String fetchedUID;
  //   String? fetchedEmail;
  //   String? fetchedProfileUrl;
  //   String fetchedPhoneNumber;
  //   User? user = FirebaseAuth.instance.currentUser;

  //   if(user != null){
  //     fetchedFullName =
  //     fetchedUID = user.uid;
  //     fetchedEmail = user.email;
  //     fetchedProfileUrl = ;
  //     fetchedPhoneNumber = ;
  //   }

  //   return UserModel(
  //     fullName: (fetchedPhoneNumber!=null)?fetchedPhoneNumber:,
  //     uid: fetchedUID,
  //     email: fetchedEmail,
  //     profileUrl: fetchedProfileUrl
  //     phoneNumber: fetchedPhoneNumber
  //   )
  // }
}
