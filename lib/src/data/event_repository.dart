import 'event_models.dart';

abstract class EventRepository {
  Future<List<EventItem>> fetchEvents({
    String query = '',
    String category = 'Semua',
    String schedule = 'Semua',
    String eventType = 'Semua',
    String location = 'Semua',
    String university = 'Semua',
    EventFeed? feed,
  });
}
