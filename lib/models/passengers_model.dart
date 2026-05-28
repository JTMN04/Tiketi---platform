class PassengersModel {
  String fullName;
  String? email;
  String phoneNumber;
  int seatNumber;

  PassengersModel({
    required this.fullName,
    this.email,
    required this.phoneNumber,
    required this.seatNumber,
  });
}