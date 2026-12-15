import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:pradhul_test/model/user_model.dart';

enum AgeFilter {
  all('All'),
  older('Age: Above 60 (Older)'),
  younger('Age: Below 60 (Younger)');

  const AgeFilter(this.label);
  final String label;
}

enum UserStatus { initial, loading, loaded, loadingMore, adding, error }

class UserState extends Equatable {
  const UserState({
    this.status = UserStatus.initial,
    this.allUsers = const [],
    this.filteredUsers = const [],
    this.searchQuery = '',
    this.ageFilter = AgeFilter.all,
    this.lastDoc,
    this.hasMore = true,
    this.errorMessage,
  });

  final UserStatus status;
  final List<UserModel> allUsers;
  final List<UserModel> filteredUsers;
  final String searchQuery;
  final AgeFilter ageFilter;
  final DocumentSnapshot<Map<String, dynamic>>? lastDoc;
  final bool hasMore;
  final String? errorMessage;

  UserState copyWith({
    UserStatus? status,
    List<UserModel>? allUsers,
    List<UserModel>? filteredUsers,
    String? searchQuery,
    AgeFilter? ageFilter,
    DocumentSnapshot<Map<String, dynamic>>? lastDoc,
    bool clearLastDoc = false,
    bool? hasMore,
    String? errorMessage,
  }) {
    return UserState(
      status: status ?? this.status,
      allUsers: allUsers ?? this.allUsers,
      filteredUsers: filteredUsers ?? this.filteredUsers,
      searchQuery: searchQuery ?? this.searchQuery,
      ageFilter: ageFilter ?? this.ageFilter,
      lastDoc: clearLastDoc ? null : (lastDoc ?? this.lastDoc),
      hasMore: hasMore ?? this.hasMore,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        allUsers,
        filteredUsers,
        searchQuery,
        ageFilter,
        lastDoc,
        hasMore,
        errorMessage,
      ];
}
