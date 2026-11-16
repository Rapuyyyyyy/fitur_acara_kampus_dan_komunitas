class FilterResult {
  final String category;
  final String schedule;
  final String eventType;
  final String location;
  final String university;

  const FilterResult({
    required this.category,
    required this.schedule,
    required this.eventType,
    required this.location,
    this.university = 'Semua',
  });
}
