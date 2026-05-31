import '../../domain/entities/contact.dart';

class ContactModel extends Contact {
  const ContactModel({
    super.id,
    required super.name,
    required super.phone,
    super.email,
    super.company,
    super.jobTitle,
    super.notes,
    super.isFavorite,
    super.profilePicture,
    required super.colorIndex,
  });

  factory ContactModel.fromMap(Map<String, dynamic> map) {
    return ContactModel(
      id: map['id'] as int?,
      name: map['name'] as String,
      phone: map['phone'] as String,
      email: map['email'] as String?,
      company: map['company'] as String?,
      jobTitle: map['job_title'] as String?,
      notes: map['notes'] as String?,
      isFavorite: (map['is_favorite'] as int) == 1,
      profilePicture: map['profile_picture'] as String?,
      colorIndex: map['color_index'] as int,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      'company': company,
      'job_title': jobTitle,
      'notes': notes,
      'is_favorite': isFavorite ? 1 : 0,
      'profile_picture': profilePicture,
      'color_index': colorIndex,
    };
  }

  factory ContactModel.fromEntity(Contact contact) {
    return ContactModel(
      id: contact.id,
      name: contact.name,
      phone: contact.phone,
      email: contact.email,
      company: contact.company,
      jobTitle: contact.jobTitle,
      notes: contact.notes,
      isFavorite: contact.isFavorite,
      profilePicture: contact.profilePicture,
      colorIndex: contact.colorIndex,
    );
  }
}
