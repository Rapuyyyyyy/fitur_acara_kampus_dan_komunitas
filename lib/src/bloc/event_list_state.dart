import 'package:equatable/equatable.dart';
import '../data/event_models.dart';

enum EventListStatus { initial, loading, success, failure }

class EventListState extends Equatable {
  final EventListStatus status;
  final bool refreshing;
  final List<EventItem> items;
  final String query;
  final String category;
  final String schedule;
  final String eventType;
  final String location;
  final String university;
  final EventFeed feed;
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
    this.university = 'Semua',
    this.feed = EventFeed.kampus,
    this.error,
  });

  int get activeFilterCount {
    int count = 0;
    if (category != 'Semua' && category != 'Event') count++;
    if (schedule != 'Semua') count++;
    if (eventType != 'Semua') count++;
    if (location != 'Semua') count++;
    if (university != 'Semua') count++;
    return count;
  }

  EventListState copyWith({
    EventListStatus? status,
    bool? refreshing,
    List<EventItem>? items,
    String? query,
    String? category,
    String? schedule,
    String? eventType,
    String? location,
    String? university,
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
      university: university ?? this.university,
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
        university,
        feed,
        error,
      ];
}
