import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class UserModel extends Equatable {
  const UserModel({
    this.id = '',
    required this.name,
    required this.phone,
    required this.age,
    this.imageBase64 = '',
    this.createdAt,
  });

  final String id;
  final String name;
  final String phone;
  final int age;
  final String imageBase64;
  final DateTime? createdAt;

  factory UserModel.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    final timestamp = data['createdAt'] as Timestamp?;
    return UserModel(
      id: doc.id,
      name: (data['name'] ?? '') as String,
      phone: (data['phone'] ?? '') as String,
      age: (data['age'] as num?)?.toInt() ?? 0,
      imageBase64: (data['imageBase64'] ?? '') as String,
      createdAt: timestamp?.toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'nameLower': name.toLowerCase(),
      'phone': phone,
      'age': age,
      'imageBase64': imageBase64,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  @override
  List<Object?> get props => [id, name, phone, age, imageBase64, createdAt];
}
