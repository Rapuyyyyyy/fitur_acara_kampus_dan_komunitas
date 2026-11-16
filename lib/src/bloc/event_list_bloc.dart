import 'dart:async';
import 'package:bloc/bloc.dart';

import '../data/event_repository.dart';
import 'event_list_event.dart';
import 'event_list_state.dart';

class EventListBloc extends Bloc<EventListEvent, EventListState> {
  final EventRepository repository;

  EventListBloc({required this.repository}) : super(const EventListState()) {
    on<EventListStarted>(_onStarted);
    on<EventRefreshRequested>(_onRefresh);

    on<EventQueryChanged>(_onQueryChanged);
    on<EventCategoryChanged>(_onCategoryChanged);
    on<EventScheduleChanged>(_onScheduleChanged);
    on<EventTypeChanged>(_onEventTypeChanged);
    on<EventLocationChanged>(_onLocationChanged);
    on<EventUniversityChanged>(_onUniversityChanged);
    on<EventFiltersChanged>(_onFiltersChanged);
    on<EventFiltersReset>(_onFiltersReset);

    on<EventFeedChanged>(_onFeedChanged);
  }

  Future<void> _fetch(Emitter<EventListState> emit) async {
    emit(
      state.copyWith(
        status: state.status == EventListStatus.initial
            ? EventListStatus.loading
            : state.status,
        refreshing: state.status == EventListStatus.success,
        error: null,
      ),
    );

    try {
      final items = await repository.fetchEvents(
        query: state.query,
        category: state.category,
        schedule: state.schedule,
        eventType: state.eventType,
        location: state.location,
        university: state.university,
        feed: state.feed,
      );

      emit(
        state.copyWith(
          status: EventListStatus.success,
          refreshing: false,
          items: items,
          error: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: EventListStatus.failure,
          refreshing: false,
          error: e.toString(),
        ),
      );
    }
  }

  Future<void> _onStarted(
    EventListStarted event,
    Emitter<EventListState> emit,
  ) async {
    await _fetch(emit);
  }

  Future<void> _onRefresh(
    EventRefreshRequested event,
    Emitter<EventListState> emit,
  ) async {
    await _fetch(emit);
  }

  Future<void> _onQueryChanged(
    EventQueryChanged event,
    Emitter<EventListState> emit,
  ) async {
    emit(state.copyWith(query: event.query));
    await _fetch(emit);
  }

  Future<void> _onCategoryChanged(
    EventCategoryChanged event,
    Emitter<EventListState> emit,
  ) async {
    emit(state.copyWith(category: event.category));
    await _fetch(emit);
  }

  Future<void> _onScheduleChanged(
    EventScheduleChanged event,
    Emitter<EventListState> emit,
  ) async {
    emit(state.copyWith(schedule: event.schedule));
    await _fetch(emit);
  }

  Future<void> _onEventTypeChanged(
    EventTypeChanged event,
    Emitter<EventListState> emit,
  ) async {
    emit(state.copyWith(eventType: event.eventType));
    await _fetch(emit);
  }

  Future<void> _onLocationChanged(
    EventLocationChanged event,
    Emitter<EventListState> emit,
  ) async {
    emit(state.copyWith(location: event.location));
    await _fetch(emit);
  }

  Future<void> _onUniversityChanged(
    EventUniversityChanged event,
    Emitter<EventListState> emit,
  ) async {
    emit(state.copyWith(university: event.university));
    await _fetch(emit);
  }

  Future<void> _onFiltersChanged(
    EventFiltersChanged event,
    Emitter<EventListState> emit,
  ) async {
    emit(
      state.copyWith(
        category: event.category,
        schedule: event.schedule,
        eventType: event.eventType,
        location: event.location,
        university: event.university,
      ),
    );
    await _fetch(emit);
  }

  Future<void> _onFiltersReset(
    EventFiltersReset event,
    Emitter<EventListState> emit,
  ) async {
    emit(
      state.copyWith(
        category: 'Semua',
        schedule: 'Semua',
        eventType: 'Semua',
        location: 'Semua',
        university: 'Semua',
      ),
    );
    await _fetch(emit);
  }

  Future<void> _onFeedChanged(
    EventFeedChanged event,
    Emitter<EventListState> emit,
  ) async {
    emit(state.copyWith(feed: event.feed));
    await _fetch(emit);
  }
}
