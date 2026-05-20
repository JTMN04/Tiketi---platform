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
}
