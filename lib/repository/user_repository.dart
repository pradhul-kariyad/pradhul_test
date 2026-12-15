import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pradhul_test/model/user_model.dart';

class UserPageResult {
  const UserPageResult({
    required this.users,
    required this.lastDoc,
    required this.hasMore,
  });

  final List<UserModel> users;
  final DocumentSnapshot<Map<String, dynamic>>? lastDoc;
  final bool hasMore;
}

class UserRepository {
  UserRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;
  static const int pageSize = 10;

  CollectionReference<Map<String, dynamic>> get _usersRef =>
      _firestore.collection('users');

  Future<UserPageResult> fetchUsers({
    DocumentSnapshot<Map<String, dynamic>>? lastDoc,
    int limit = pageSize,
  }) async {
    var query = _usersRef
        .orderBy('createdAt', descending: true)
        .limit(limit);

    if (lastDoc != null) {
      query = query.startAfterDocument(lastDoc);
    }

    final snapshot = await query.get();
    final users = snapshot.docs.map(UserModel.fromDoc).toList();
    final newLastDoc = snapshot.docs.isNotEmpty ? snapshot.docs.last : null;

    return UserPageResult(
      users: users,
      lastDoc: newLastDoc,
      hasMore: snapshot.docs.length == limit,
    );
  }

  Future<void> addUser(UserModel user) async {
    await _usersRef.add(user.toMap());
  }
}
