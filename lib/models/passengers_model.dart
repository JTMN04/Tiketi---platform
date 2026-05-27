class PassengersModel {
  String fullName;
  String? email;
  String phoneNumber;

  PassengersModel({
    required this.fullName,
    this.email,
    required this.phoneNumber
  });
}