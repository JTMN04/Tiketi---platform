class HistoryChip{
  final String from;
  final String to;
  final String date;

  HistoryChip({required this.from, required this.to, required this.date});

  //Convert history from json for UI use
  factory HistoryChip.fromJson(Map<String, dynamic> json) {
    return HistoryChip(
      from: json['from'],
      to: json['to'],
      date: json['date']
    );
  }

  //Convert history to json for storage
  Map<String, dynamic> toJson() {
    return {
      'from': from,
      'to': to,
      'date': date
    };
  }
}