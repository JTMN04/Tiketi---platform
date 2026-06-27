// import 'package:tiketi_plan_book_track/models/bus_type_model.dart';
// import 'package:tiketi_plan_book_track/models/operator_model.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// class OperatorDatabaseSeeder {
//   static Future<void> seedOperators() async {
//     final CollectionReference busOperators = FirebaseFirestore.instance
//         .collection('busOperators');

//     final List<OperatorModel> mockOperators = [
//       OperatorModel(
//         id: 'op1',
//         operatorName: 'PowerTools',
//         imgUrl: 'https://googleusercontent.com',
//         rating: 4.5,
//         reviews: 888,
//         busAmenities: ['power', 'ac_unit', 'snacks'],
//         busLayout: BusLayout(
//           busName: 'Scania',
//           totalSeats: 65,
//           rows: 13,
//           columns: 6,
//           aisleIndices: [3],
//         ),
//         bio:
//             'The pulse of the Copperbelt. PowerTools provides high-frequency, dependable departures connecting Kitwe, Ndola, Lusaka, and Solwezi.',
//         phoneNumber: '+260 966 445566',
//         email: 'info@powertools.zm',
//         website: null,
//       ),
//       OperatorModel(
//         id: 'op2',
//         operatorName: 'UBZ',
//         imgUrl: 'https://googleusercontent.com',
//         rating: 5.0,
//         reviews: 1033,
//         busAmenities: ['wifi', 'power'],
//         busLayout: BusLayout(
//           busName: 'Scania',
//           totalSeats: 65,
//           rows: 13,
//           columns: 6,
//           aisleIndices: [3],
//         ),
//         bio:
//             'The historic and revitalized national pride of Zambian public transport, connecting major provincial capitals with reliable schedules.',
//         phoneNumber: '+260 211 223344',
//         email: 'info@ubz.co.zm',
//         website: 'https://ubz.co.zm',
//       ),
//       OperatorModel(
//         id: 'op3',
//         operatorName: 'Likili',
//         imgUrl: 'https://googleusercontent.com',
//         rating: 3.5,
//         reviews: 1033,
//         busAmenities: [],
//         busLayout: BusLayout(
//           busName: 'Scania',
//           totalSeats: 65,
//           rows: 13,
//           columns: 6,
//           aisleIndices: [3],
//         ),
//         bio:
//             'A vital passenger transport link servicing Northern routes out of the Copperbelt and Lusaka with direct connections to Nakonde and Mansa.',
//         phoneNumber: '+260 977 454545',
//         email: null,
//         website: null,
//       ),
//       OperatorModel(
//         id: 'op4',
//         operatorName: 'Mazhandu Family Bus Services',
//         imgUrl:
//             'https://googleusercontent.com', // Reusing available valid host structure
//         rating: 4.6,
//         reviews: 310,
//         busAmenities: ['power', 'ac_unit'],
//         busLayout: BusLayout(
//           busName: 'Scania',
//           totalSeats: 65,
//           rows: 13,
//           columns: 6,
//           aisleIndices: [3],
//         ),
//         bio:
//             'A household name in Zambian transit, renowned for safe, daily passenger liner services along the southern route from Lusaka to Livingstone.',
//         phoneNumber: '+260 977 770011',
//         email: 'bookings@mazhandu.com',
//         website: null,
//       ),
//       OperatorModel(
//         id: 'op5',
//         operatorName: 'Juldan Motors',
//         imgUrl:
//             'https://googleusercontent.com', // Reusing available valid host structure
//         rating: 4.5,
//         reviews: 245,
//         busAmenities: ['wifi', 'power', 'ac_unit', 'snacks'],
//         busLayout: BusLayout(
//           busName: 'Scania',
//           totalSeats: 65,
//           rows: 13,
//           columns: 6,
//           aisleIndices: [3],
//         ),
//         bio:
//             'Premium intercity and cross-border transport operator specializing in long-distance luxury travel connecting the Copperbelt to South Africa.',
//         phoneNumber: '+260 212 225566',
//         email: 'support@juldanmotors.zm',
//         website: 'https://www.juldanmotors.zm',
//       ),
//       OperatorModel(
//         id: 'op6',
//         operatorName: 'Shalom Bus Services',
//         imgUrl:
//             'https://googleusercontent.com', // Reusing available valid host structure
//         rating: 4.3,
//         reviews: 98,
//         busAmenities: ['power', 'ac_unit', 'snacks'],
//         busLayout: BusLayout(
//           busName: 'Scania',
//           totalSeats: 65,
//           rows: 13,
//           columns: 6,
//           aisleIndices: [3],
//         ),
//         bio:
//             'Safe and comfortable transit options specializing in routes heading West toward Mongu and South toward the tourist capital, Livingstone.',
//         phoneNumber: '+260 955 889900',
//         email: 'contact@shalombus.zm',
//         website: null,
//       ),
//     ];

//     try {
//       for (OperatorModel operator in mockOperators) {
//         print('Starting upload of operator data to firestore');

//         await busOperators.doc(operator.id).set(operator.toJson());

//         print('Successfully uploaded ${operator.operatorName} details');
//       }
//     } catch (e) {
//       print('Error Uploading to firestore: $e');
//     }
//   }
// }
