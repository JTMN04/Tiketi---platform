class BusLayout {
  final String busName;
  final int totalSeats;
  final int rows;
  final int columns;
  final List<int> aisleIndices;

  BusLayout({
    required this.busName,
    required this.totalSeats,
    required this.rows,
    required this.columns,
    required this.aisleIndices,
  });

  //Create a map or json for database storage
  Map<String, dynamic> toMap() {
    return {
      'busName': busName,
      'totalSeats': totalSeats,
      'rows': rows,
      'columns': columns,
      'aisleIndices': aisleIndices,
    };
  }

  //Create a BusLayout object from the downloaded database
  factory BusLayout.fromMap(Map<String, dynamic> map) {
    return BusLayout(
      busName: map['busName'] ?? '',
      totalSeats: map['totalSeats'] ?? 0,
      rows: map['rows'] ?? 0,
      columns: map['columns'] ?? 0,
      aisleIndices: List<int>.from(map['aisleIndices'] ?? []),
    );
  }
}
