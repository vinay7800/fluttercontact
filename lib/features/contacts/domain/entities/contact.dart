import 'package:equatable/equatable.dart';

class Contact extends Equatable {
  final int? id;
  final String name;
  final String phone;
  final String? email;
  final String? company;
  final String? jobTitle;
  final String? notes;
  final bool isFavorite;
  final String? profilePicture;
  final int colorIndex;

  const Contact({
    this.id,
    required this.name,
    required this.phone,
    this.email,
    this.company,
    this.jobTitle,
    this.notes,
    this.isFavorite = false,
    this.profilePicture,
    required this.colorIndex,
  });

  Contact copyWith({
    int? id,
    String? name,
    String? phone,
    String? email,
    String? company,
    String? jobTitle,
    String? notes,
    bool? isFavorite,
    String? profilePicture,
    int? colorIndex,
  }) {
    return Contact(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      company: company ?? this.company,
      jobTitle: jobTitle ?? this.jobTitle,
      notes: notes ?? this.notes,
      isFavorite: isFavorite ?? this.isFavorite,
      profilePicture: profilePicture ?? this.profilePicture,
      colorIndex: colorIndex ?? this.colorIndex,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        phone,
        email,
        company,
        jobTitle,
        notes,
        isFavorite,
        profilePicture,
        colorIndex,
      ];
}
