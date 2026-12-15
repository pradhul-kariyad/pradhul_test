import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pradhul_test/bloc/user/user_event.dart';
import 'package:pradhul_test/bloc/user/user_state.dart';
import 'package:pradhul_test/model/user_model.dart';
import 'package:pradhul_test/repository/user_repository.dart';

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
      emit(
        state.copyWith(
          status: UserStatus.loaded,
          allUsers: result.users,
          filteredUsers: _applyFilters(
            result.users,
            state.searchQuery,
            state.ageFilter,
          ),
          lastDoc: result.lastDoc,
          hasMore: result.hasMore,
        ),
      );
    } catch (e) {
      emit(state.copyWith(status: UserStatus.error, errorMessage: e.toString()));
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
      emit(state.copyWith(status: UserStatus.error, errorMessage: e.toString()));
    }
  }

  Future<void> _onAddUser(
    AddUserEvent event,
    Emitter<UserState> emit,
  ) async {
    emit(state.copyWith(status: UserStatus.adding));
    try {
      await _repository.addUser(event.user);
      add(const LoadUsersEvent(refresh: true));
    } catch (e) {
      emit(state.copyWith(status: UserStatus.error, errorMessage: e.toString()));
    }
  }

  void _onSearchUsers(
    SearchUsersEvent event,
    Emitter<UserState> emit,
  ) {
    emit(
      state.copyWith(
        searchQuery: event.query,
        filteredUsers: _applyFilters(
          state.allUsers,
          event.query,
          state.ageFilter,
        ),
      ),
    );
  }

  void _onSortUsers(
    SortUsersEvent event,
    Emitter<UserState> emit,
  ) {
    emit(
      state.copyWith(
        ageFilter: event.filter,
        filteredUsers: _applyFilters(
          state.allUsers,
          state.searchQuery,
          event.filter,
        ),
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
      final matchesQuery = trimmed.isEmpty ||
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
