import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:total_xtest/bloc/user/user_event.dart';
import 'package:total_xtest/bloc/user/user_state.dart';
import 'package:total_xtest/model/user_model.dart';
import 'package:total_xtest/repository/user_repository.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  UserBloc(this._repository) : super(const UserState()) {
    on<LoadUsersEvent>(_onLoadUsers);
    on<LoadMoreUsersEvent>(_onLoadMoreUsers);
    on<AddUserEvent>(_onAddUser);
    on<SearchUsersEvent>(_onSearchUsers);
    on<SortUsersEvent>(_onSortUsers);
  }

  final UserRepository _repository;

  Future<void> _onLoadUsers(
    LoadUsersEvent event,
    Emitter<UserState> emit,
  ) async {
    emit(state.copyWith(status: UserStatus.loading, clearLastDoc: true));
    try {
      final result = await _repository.fetchUsers();
      await _emitWithBackfill(
        emit: emit,
        initialUsers: result.users,
        lastDoc: result.lastDoc,
        hasMore: result.hasMore,
        query: state.searchQuery,
        filter: state.ageFilter,
      );
    } catch (e) {
      emit(
        state.copyWith(status: UserStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onLoadMoreUsers(
    LoadMoreUsersEvent event,
    Emitter<UserState> emit,
  ) async {
    if (!state.hasMore ||
        state.status == UserStatus.loadingMore ||
        state.status == UserStatus.loading) {
      return;
    }

    emit(state.copyWith(status: UserStatus.loadingMore));
    try {
      final result = await _repository.fetchUsers(lastDoc: state.lastDoc);
      final updated = [...state.allUsers, ...result.users];
      emit(
        state.copyWith(
          status: UserStatus.loaded,
          allUsers: updated,
          filteredUsers: _applyFilters(
            updated,
            state.searchQuery,
            state.ageFilter,
          ),
          lastDoc: result.lastDoc,
          hasMore: result.hasMore,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: UserStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onAddUser(AddUserEvent event, Emitter<UserState> emit) async {
    emit(state.copyWith(status: UserStatus.adding));
    try {
      await _repository.addUser(event.user);
      add(const LoadUsersEvent(refresh: true));
    } catch (e) {
      emit(
        state.copyWith(status: UserStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onSearchUsers(
    SearchUsersEvent event,
    Emitter<UserState> emit,
  ) async {
    await _emitWithBackfill(
      emit: emit,
      initialUsers: state.allUsers,
      lastDoc: state.lastDoc,
      hasMore: state.hasMore,
      query: event.query,
      filter: state.ageFilter,
    );
  }

  Future<void> _onSortUsers(
    SortUsersEvent event,
    Emitter<UserState> emit,
  ) async {
    await _emitWithBackfill(
      emit: emit,
      initialUsers: state.allUsers,
      lastDoc: state.lastDoc,
      hasMore: state.hasMore,
      query: state.searchQuery,
      filter: event.filter,
    );
  }

  Future<void> _emitWithBackfill({
    required Emitter<UserState> emit,
    required List<UserModel> initialUsers,
    required DocumentSnapshot<Map<String, dynamic>>? lastDoc,
    required bool hasMore,
    required String query,
    required AgeFilter filter,
  }) async {
    var allUsers = List<UserModel>.from(initialUsers);
    var currentLastDoc = lastDoc;
    var currentHasMore = hasMore;
    final isFiltering = query.trim().isNotEmpty || filter != AgeFilter.all;

    while (isFiltering && currentHasMore) {
      final next = await _repository.fetchUsers(lastDoc: currentLastDoc);
      allUsers = [...allUsers, ...next.users];
      currentLastDoc = next.lastDoc;
      currentHasMore = next.hasMore;
    }

    final filtered = _applyFilters(allUsers, query, filter);

    emit(
      state.copyWith(
        status: UserStatus.loaded,
        searchQuery: query,
        ageFilter: filter,
        allUsers: allUsers,
        filteredUsers: filtered,
        lastDoc: currentLastDoc,
        hasMore: currentHasMore,
      ),
    );
  }

  List<UserModel> _applyFilters(
    List<UserModel> users,
    String query,
    AgeFilter filter,
  ) {
    final trimmed = query.trim().toLowerCase();
    return users.where((user) {
      final matchesQuery =
          trimmed.isEmpty ||
          user.name.toLowerCase().contains(trimmed) ||
          user.phone.toLowerCase().contains(trimmed);

      final matchesAge = switch (filter) {
        AgeFilter.all => true,
        AgeFilter.older => user.age > 60,
        AgeFilter.younger => user.age <= 60,
      };

      return matchesQuery && matchesAge;
    }).toList();
  }
}
