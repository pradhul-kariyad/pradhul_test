import 'package:equatable/equatable.dart';
import 'package:pradhul_test/bloc/user/user_state.dart';
import 'package:pradhul_test/model/user_model.dart';

abstract class UserEvent extends Equatable {
  const UserEvent();

  @override
  List<Object?> get props => [];
}

class LoadUsersEvent extends UserEvent {
  const LoadUsersEvent({this.refresh = false});

  final bool refresh;

  @override
  List<Object?> get props => [refresh];
}

class LoadMoreUsersEvent extends UserEvent {
  const LoadMoreUsersEvent();
}

class AddUserEvent extends UserEvent {
  const AddUserEvent(this.user);

  final UserModel user;

  @override
  List<Object?> get props => [user];
}

class SearchUsersEvent extends UserEvent {
  const SearchUsersEvent(this.query);

  final String query;

  @override
  List<Object?> get props => [query];
}

class SortUsersEvent extends UserEvent {
  const SortUsersEvent(this.filter);

  final AgeFilter filter;

  @override
  List<Object?> get props => [filter];
}
