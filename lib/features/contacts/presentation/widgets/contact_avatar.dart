import 'dart:io';
import 'package:flutter/material.dart';
import '../../domain/entities/contact.dart';
import '../../../../core/theme/app_theme.dart';

class ContactAvatar extends StatelessWidget {
  final Contact contact;
  final double radius;
  final bool showBorder;

  const ContactAvatar({
    super.key,
    required this.contact,
    this.radius = 24,
    this.showBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    final nameTrimmed = contact.name.trim();
    String initials = '?';
    if (nameTrimmed.isNotEmpty) {
      final parts = nameTrimmed.split(RegExp(r'\s+'));
      if (parts.length > 1) {
        initials = '${parts[0][0]}${parts[1][0]}'.toUpperCase();
      } else {
        initials = parts[0].substring(0, parts[0].length > 1 ? 2 : 1).toUpperCase();
      }
    }

    final colorIdx = contact.colorIndex % AppTheme.avatarColors.length;
    final backgroundColor = AppTheme.avatarColors[colorIdx];
    final textColor = AppTheme.avatarTextColors[colorIdx];

    Widget avatarChild;

    if (contact.profilePicture != null &&
        contact.profilePicture!.isNotEmpty &&
        File(contact.profilePicture!).existsSync()) {
      avatarChild = CircleAvatar(
        radius: radius,
        backgroundImage: FileImage(File(contact.profilePicture!)),
        backgroundColor: Colors.transparent,
      );
    } else {
      avatarChild = CircleAvatar(
        radius: radius,
        backgroundColor: backgroundColor,
        child: Text(
          initials,
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.w600,
            fontSize: radius * 0.8,
          ),
        ),
      );
    }

    if (showBorder) {
      return Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: Theme.of(context).colorScheme.primary,
            width: 2,
          ),
        ),
        child: avatarChild,
      );
    }

    return avatarChild;
  }
}
