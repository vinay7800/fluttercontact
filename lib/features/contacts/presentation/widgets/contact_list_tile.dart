import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/contact.dart';
import '../bloc/contact_bloc.dart';
import '../bloc/contact_event.dart';
import '../pages/contact_detail_page.dart';
import 'contact_avatar.dart';

class ContactListTile extends StatelessWidget {
  final Contact contact;

  const ContactListTile({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Hero(
        tag: 'avatar_${contact.id}',
        child: ContactAvatar(contact: contact, radius: 20),
      ),
      title: Text(
        contact.name,
        style: theme.textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.w500,
          color: theme.colorScheme.onBackground,
        ),
      ),
      subtitle: (contact.company != null && contact.company!.isNotEmpty)
          ? Text(
              contact.company! +
                  (contact.jobTitle != null && contact.jobTitle!.isNotEmpty
                      ? ' - ${contact.jobTitle}'
                      : ''),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            )
          : (contact.phone.isNotEmpty
              ? Text(
                  contact.phone,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                )
              : null),
      trailing: IconButton(
        icon: Icon(
          contact.isFavorite ? Icons.star : Icons.star_border,
          color: contact.isFavorite
              ? Colors.amber[700]
              : theme.colorScheme.onSurfaceVariant.withOpacity(0.6),
        ),
        onPressed: () {
          context.read<ContactBloc>().add(ToggleFavoriteEvent(contact));
        },
      ),
      onTap: () {
        Navigator.of(context).push(
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 350),
            reverseTransitionDuration: const Duration(milliseconds: 300),
            pageBuilder: (context, animation, secondaryAnimation) =>
                ContactDetailPage(contact: contact),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
          ),
        );
      },
    );
  }
}
