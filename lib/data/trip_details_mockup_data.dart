// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:tiketi_plan_book_track/models/trip_details_model.dart';
// import 'package:tiketi_plan_book_track/models/bus_type_model.dart';

// class TripDatabaseSeeder {
//   static Future<void> seedTrips() async {
//     final CollectionReference<Map<String, dynamic>> tripsCollection =
//         FirebaseFirestore.instance.collection('trips');

//     final List<TripDetailsModel> mockTrips = [
//       // 1. PowerTools (op1) - Morning Run
//       TripDetailsModel(
//         tripId: 'trip_pt_001',
//         tripStartTime: '05:00 AM',
//         tripOrigin: 'Kitwe',
//         tripDestination: 'Lusaka',
//         dateOfTravel: '2026-06-25',
//         availibleSeats: 48,
//         tripPrice: 260.00,
//         tripDuration: '5h 30m',
//         tripStops: 'Ndola, Kabwe',
//         route: 'Great North Road T2',
//         id: 'op1',
//         operatorName: 'PowerTools',
//         imgUrl:
//             'https://lh3.googleusercontent.com/aida-public/AB6AXuDfvKR9i4T4JlPBGxC3N8I4fbje3xJeqp9cH9MJ7YYfxBYVg1Q0sVk6o0Xt1G9OA2239V_5iIGy8NzSdw07drYseucnY78TxPERuJNbgQRWPHDbFPEKKWKjBWxhsqQeUl3RT2OkivU5MZjlHSJ7-DrPx9H_2ronAPXKh9citXZLXpqmA_KRGx1OrIkkgUkNcWjhzqIvx6vhTnIrX3a96rjrzhx8BeDn5FPOACQd3bXy_PwbV_-Nx91d0hlQ_hs8ThTfBlJG7XbCVW0u',
//         busAmenities: ['power', 'ac_unit', 'snacks'],
//         busLayout: BusLayout(
//           busId: 'ABA 123',
//           busName: 'Scania',
//           totalSeats: 65,
//           rows: 13,
//           columns: 6,
//           aisleIndices: [3],
//         ),
//       ),
//       // 2. PowerTools (op1) - Solwezi Route
//       TripDetailsModel(
//         tripId: 'trip_pt_002',
//         tripStartTime: '07:30 AM',
//         tripOrigin: 'Kitwe',
//         tripDestination: 'Solwezi',
//         dateOfTravel: '2026-06-25',
//         availibleSeats: 60,
//         tripPrice: 220.00,
//         tripDuration: '4h 00m',
//         tripStops: 'Chingola',
//         route: 'T5 Highway',
//         id: 'op1',
//         operatorName: 'PowerTools',
//         imgUrl:
//             'https://lh3.googleusercontent.com/aida-public/AB6AXuDfvKR9i4T4JlPBGxC3N8I4fbje3xJeqp9cH9MJ7YYfxBYVg1Q0sVk6o0Xt1G9OA2239V_5iIGy8NzSdw07drYseucnY78TxPERuJNbgQRWPHDbFPEKKWKjBWxhsqQeUl3RT2OkivU5MZjlHSJ7-DrPx9H_2ronAPXKh9citXZLXpqmA_KRGx1OrIkkgUkNcWjhzqIvx6vhTnIrX3a96rjrzhx8BeDn5FPOACQd3bXy_PwbV_-Nx91d0hlQ_hs8ThTfBlJG7XbCVW0u',
//         busAmenities: ['power', 'ac_unit', 'snacks'],
//         busLayout: BusLayout(
//           busId: 'GSD 342',
//           busName: 'Scania',
//           totalSeats: 65,
//           rows: 13,
//           columns: 6,
//           aisleIndices: [3],
//         ),
//       ),
//       // 3. UBZ (op2) - Flagship Capital Connection
//       TripDetailsModel(
//         tripId: 'trip_ubz_001',
//         tripStartTime: '06:30 AM',
//         tripOrigin: 'Lusaka',
//         tripDestination: 'Kitwe',
//         dateOfTravel: '2026-06-25',
//         availibleSeats: 35,
//         tripPrice: 250.00,
//         tripDuration: '5h 45m',
//         tripStops: 'Kabwe, Kapiri Mposhi, Ndola',
//         route: 'Great North Road T2/T3',
//         id: 'op2',
//         operatorName: 'UBZ',
//         imgUrl:
//             'https://lh3.googleusercontent.com/aida-public/AB6AXuDfvKR9i4T4JlPBGxC3N8I4fbje3xJeqp9cH9MJ7YYfxBYVg1Q0sVk6o0Xt1G9OA2239V_5iIGy8NzSdw07drYseucnY78TxPERuJNbgQRWPHDbFPEKKWKjBWxhsqQeUl3RT2OkivU5MZjlHSJ7-DrPx9H_2ronAPXKh9citXZLXpqmA_KRGx1OrIkkgUkNcWjhzqIvx6vhTnIrX3a96rjrzhx8BeDn5FPOACQd3bXy_PwbV_-Nx91d0hlQ_hs8ThTfBlJG7XbCVW0u',
//         busAmenities: ['wifi', 'power'],
//         busLayout: BusLayout(
//           busId: 'ADA 334',
//           busName: 'Scania',
//           totalSeats: 65,
//           rows: 13,
//           columns: 6,
//           aisleIndices: [3],
//         ),
//       ),
//       // 4. Likili (op3) - Northern Corridor
//       TripDetailsModel(
//         tripId: 'trip_lk_001',
//         tripStartTime: '04:00 AM',
//         tripOrigin: 'Kitwe',
//         tripDestination: 'Nakonde',
//         dateOfTravel: '2026-06-26',
//         availibleSeats: 65,
//         tripPrice: 380.00,
//         tripDuration: '14h 30m',
//         tripStops: 'Ndola, Kapiri, Mkushi, Serenje, Mpika, Chinsali',
//         route: 'T2 Border Highway',
//         id: 'op3',
//         operatorName: 'Likili',
//         imgUrl:
//             'https://lh3.googleusercontent.com/aida-public/AB6AXuDfvKR9i4T4JlPBGxC3N8I4fbje3xJeqp9cH9MJ7YYfxBYVg1Q0sVk6o0Xt1G9OA2239V_5iIGy8NzSdw07drYseucnY78TxPERuJNbgQRWPHDbFPEKKWKjBWxhsqQeUl3RT2OkivU5MZjlHSJ7-DrPx9H_2ronAPXKh9citXZLXpqmA_KRGx1OrIkkgUkNcWjhzqIvx6vhTnIrX3a96rjrzhx8BeDn5FPOACQd3bXy_PwbV_-Nx91d0hlQ_hs8ThTfBlJG7XbCVW0u',
//         busAmenities: [],
//         busLayout: BusLayout(
//           busId: 'SSA 422',
//           busName: 'Scania',
//           totalSeats: 65,
//           rows: 13,
//           columns: 6,
//           aisleIndices: [3],
//         ),
//       ),
//       // 5. Mazhandu Family Bus Services (op4) - Tourist Special
//       TripDetailsModel(
//         tripId: 'trip_mz_001',
//         tripStartTime: '08:00 AM',
//         tripOrigin: 'Lusaka',
//         tripDestination: 'Livingstone',
//         dateOfTravel: '2026-06-25',
//         availibleSeats: 21,
//         tripPrice: 310.00,
//         tripDuration: '7h 15m',
//         tripStops: 'Mazabuka, Monze, Choma',
//         route: 'Livingstone Road T1',
//         id: 'op4',
//         operatorName: 'Mazhandu Family Bus Services',
//         imgUrl:
//             'https://lh3.googleusercontent.com/aida-public/AB6AXuDfvKR9i4T4JlPBGxC3N8I4fbje3xJeqp9cH9MJ7YYfxBYVg1Q0sVk6o0Xt1G9OA2239V_5iIGy8NzSdw07drYseucnY78TxPERuJNbgQRWPHDbFPEKKWKjBWxhsqQeUl3RT2OkivU5MZjlHSJ7-DrPx9H_2ronAPXKh9citXZLXpqmA_KRGx1OrIkkgUkNcWjhzqIvx6vhTnIrX3a96rjrzhx8BeDn5FPOACQd3bXy_PwbV_-Nx91d0hlQ_hs8ThTfBlJG7XbCVW0u',
//         busAmenities: ['power', 'ac_unit'],
//         busLayout: BusLayout(
//           busId: 'AVS 534',
//           busName: 'Scania',
//           totalSeats: 65,
//           rows: 13,
//           columns: 6,
//           aisleIndices: [3],
//         ),
//       ),
//       // 6. Juldan Motors (op5) - Luxury Express
//       TripDetailsModel(
//         tripId: 'trip_jm_001',
//         tripStartTime: '06:00 AM',
//         tripOrigin: 'Kitwe',
//         tripDestination: 'Lusaka',
//         dateOfTravel: '2026-06-25',
//         availibleSeats: 15,
//         tripPrice: 290.00,
//         tripDuration: '5h 15m',
//         tripStops: 'Direct via Ndola Bypass',
//         route: 'Great North Express',
//         id: 'op5',
//         operatorName: 'Juldan Motors',
//         imgUrl:
//             'https://lh3.googleusercontent.com/aida-public/AB6AXuDfvKR9i4T4JlPBGxC3N8I4fbje3xJeqp9cH9MJ7YYfxBYVg1Q0sVk6o0Xt1G9OA2239V_5iIGy8NzSdw07drYseucnY78TxPERuJNbgQRWPHDbFPEKKWKjBWxhsqQeUl3RT2OkivU5MZjlHSJ7-DrPx9H_2ronAPXKh9citXZLXpqmA_KRGx1OrIkkgUkNcWjhzqIvx6vhTnIrX3a96rjrzhx8BeDn5FPOACQd3bXy_PwbV_-Nx91d0hlQ_hs8ThTfBlJG7XbCVW0u',
//         busAmenities: ['wifi', 'power', 'ac_unit', 'snacks'],
//         busLayout: BusLayout(
//           busId: 'GAW 433',
//           busName: 'Scania',
//           totalSeats: 65,
//           rows: 13,
//           columns: 6,
//           aisleIndices: [3],
//         ),
//       ),
//       // 7. Shalom Bus Services (op6) - Western Gateway
//       TripDetailsModel(
//         tripId: 'trip_sh_001',
//         tripStartTime: '05:30 AM',
//         tripOrigin: 'Lusaka',
//         tripDestination: 'Mongu',
//         dateOfTravel: '2026-06-27',
//         availibleSeats: 52,
//         tripPrice: 340.00,
//         tripDuration: '9h 00m',
//         tripStops: 'Mumbwa, Kaoma',
//         route: 'Mongu Road M9',
//         id: 'op6',
//         operatorName: 'Shalom Bus Services',
//         imgUrl:
//             'https://lh3.googleusercontent.com/aida-public/AB6AXuDfvKR9i4T4JlPBGxC3N8I4fbje3xJeqp9cH9MJ7YYfxBYVg1Q0sVk6o0Xt1G9OA2239V_5iIGy8NzSdw07drYseucnY78TxPERuJNbgQRWPHDbFPEKKWKjBWxhsqQeUl3RT2OkivU5MZjlHSJ7-DrPx9H_2ronAPXKh9citXZLXpqmA_KRGx1OrIkkgUkNcWjhzqIvx6vhTnIrX3a96rjrzhx8BeDn5FPOACQd3bXy_PwbV_-Nx91d0hlQ_hs8ThTfBlJG7XbCVW0u',
//         busAmenities: ['power', 'ac_unit', 'snacks'],
//         busLayout: BusLayout(
//           busId: 'ABB 433',
//           busName: 'Scania',
//           totalSeats: 65,
//           rows: 13,
//           columns: 6,
//           aisleIndices: [3],
//         ),
//       ),
//     ];

//     try {
//       print("Frebase adding");
//       // Loop and batch-upload the items safely using the model mapping function
//       for (var trip in mockTrips) {
//         await tripsCollection.doc(trip.tripId).set(trip.tripDetailsToJson());
//       }
//       print(
//         "Firestore Trip Seeding Complete! 7 intercity trips linked to your operator profiles.",
//       );
//     } catch (e) {
//       print("Failed uploading trip seed data configuration: $e");
//     }
//   }
// }
