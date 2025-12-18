import 'dart:async';
import 'package:bloc/bloc.dart';

import '../data/event_repository.dart';
import 'event_list_event.dart';
import 'event_list_state.dart';
import '../data/event_models.dart';

class EventListBloc extends Bloc<EventListEvent, EventListState> {
  final EventRepository repository;

  EventListBloc({required this.repository}) : super(const EventListState()) {
    // start & refresh
    on<EventListStarted>(_onStarted);
    on<EventRefreshRequested>(_onRefresh);

    // filters & search
    on<EventQueryChanged>(_onQueryChanged);
    on<EventCategoryChanged>(_onCategoryChanged);
    on<EventScheduleChanged>(_onScheduleChanged);
    on<EventTypeChanged>(_onEventTypeChanged);
    on<EventLocationChanged>(_onLocationChanged);

    // ganti feed: kampus / komunitas
    on<EventFeedChanged>(_onFeedChanged);
  }

  Future<void> _fetch(Emitter<EventListState> emit) async {
    // set status & refreshing flag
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
      // panggil repository TANPA feed (karena param feed tidak ada di repo)
      final items = await repository.fetchEvents(
        query: state.query,
        category: state.category,
        schedule: state.schedule,
        eventType: state.eventType,
        location: state.location,
      );

      // filter di sisi BLoC sesuai feed yang sedang dipilih
      final filtered = items.where((e) {
        if (state.feed == EventFeed.kampus) {
          return e.feed == EventFeed.kampus;
        }
        return e.feed == EventFeed.komunitas;
      }).toList();

      emit(
        state.copyWith(
          status: EventListStatus.success,
          refreshing: false,
          items: filtered,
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

  // ---- handlers ----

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

  Future<void> _onFeedChanged(
    EventFeedChanged event,
    Emitter<EventListState> emit,
  ) async {
    emit(state.copyWith(feed: event.feed));
    await _fetch(emit);
  }
}
