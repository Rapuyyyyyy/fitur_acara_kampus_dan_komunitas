import 'package:equatable/equatable.dart';
import '../data/event_models.dart';

enum EventListStatus { initial, loading, success, failure }

class EventListState extends Equatable {
  final EventListStatus status;
  final bool refreshing;          // untuk pull-to-refresh / ganti filter
  final List<EventItem> items;
  final String query;
  final String category;
  final String schedule;
  final String eventType;
  final String location;
  final EventFeed feed;           // kampus / komunitas
  final String? error;

  const EventListState({
    this.status = EventListStatus.initial,
    this.refreshing = false,
    this.items = const [],
    this.query = '',
    this.category = 'Semua',
    this.schedule = 'Semua',
    this.eventType = 'Semua',
    this.location = 'Semua',
    this.feed = EventFeed.kampus, // default: halaman kampus
    this.error,
  });

  EventListState copyWith({
    EventListStatus? status,
    bool? refreshing,
    List<EventItem>? items,
    String? query,
    String? category,
    String? schedule,
    String? eventType,
    String? location,
    EventFeed? feed,
    String? error,
  }) {
    return EventListState(
      status: status ?? this.status,
      refreshing: refreshing ?? this.refreshing,
      items: items ?? this.items,
      query: query ?? this.query,
      category: category ?? this.category,
      schedule: schedule ?? this.schedule,
      eventType: eventType ?? this.eventType,
      location: location ?? this.location,
      feed: feed ?? this.feed,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [
        status,
        refreshing,
        items,
        query,
        category,
        schedule,
        eventType,
        location,
        feed,
        error,
      ];
}
