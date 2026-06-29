import 'package:tiketi_plan_book_track/models/operator_model.dart';
import 'package:tiketi_plan_book_track/models/ticket_model.dart';

class BookingBundle {
  List<TicketModel> ticketList;
  OperatorModel? operatorDetails;

  BookingBundle({required this.ticketList, this.operatorDetails});

  factory BookingBundle.dummy() {
    return BookingBundle(
      ticketList: [TicketModel.dummy()],
      operatorDetails: OperatorModel.dummy(),
    );
  }
}
