// part of 'event_list_bloc.dart';
import 'package:equatable/equatable.dart';
import '../data/event_models.dart';

abstract class EventListEvent extends Equatable {
  const EventListEvent();
  @override
  List<Object?> get props => [];
}

class EventListStarted extends EventListEvent {
  const EventListStarted();
}

class EventQueryChanged extends EventListEvent {
  final String query;
  const EventQueryChanged(this.query);
  @override
  List<Object?> get props => [query];
}

class EventCategoryChanged extends EventListEvent {
  final String category;
  const EventCategoryChanged(this.category);
  @override
  List<Object?> get props => [category];
}

class EventScheduleChanged extends EventListEvent {
  final String schedule;
  const EventScheduleChanged(this.schedule);
  @override
  List<Object?> get props => [schedule];
}

class EventTypeChanged extends EventListEvent {
  final String eventType;
  const EventTypeChanged(this.eventType);
  @override
  List<Object?> get props => [eventType];
}

class EventLocationChanged extends EventListEvent {
  final String location;
  const EventLocationChanged(this.location);
  @override
  List<Object?> get props => [location];
}

class EventFeedChanged extends EventListEvent {
  final EventFeed feed;
  const EventFeedChanged(this.feed);
  @override
  List<Object?> get props => [feed];
}

class EventRefreshRequested extends EventListEvent {
  const EventRefreshRequested();
}
