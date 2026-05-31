import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../domain/entities/contact.dart';
import '../bloc/contact_bloc.dart';
import '../bloc/contact_event.dart';
import '../bloc/contact_state.dart';
import '../widgets/contact_avatar.dart';
import '../../../../core/theme/app_theme.dart';
import 'contact_form_page.dart';

class ContactDetailPage extends StatefulWidget {
  final Contact contact;

  const ContactDetailPage({super.key, required this.contact});

  @override
  State<ContactDetailPage> createState() => _ContactDetailPageState();
}

class _ContactDetailPageState extends State<ContactDetailPage> {
  Future<void> _makeCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    try {
      await launchUrl(launchUri);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not launch dialer: $e')),
        );
      }
    }
  }

  Future<void> _sendSMS(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'sms',
      path: phoneNumber,
    );
    try {
      await launchUrl(launchUri);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not launch SMS app: $e')),
        );
      }
    }
  }

  Future<void> _sendEmail(String email) async {
    final Uri launchUri = Uri(
      scheme: 'mailto',
      path: email,
    );
    try {
      await launchUrl(launchUri);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not launch email: $e')),
        );
      }
    }
  }

  void _confirmDelete(BuildContext context, int contactId) {
    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          title: const Text('Delete contact?'),
          content: const Text('This contact will be permanently deleted from this device.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogCtx),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                context.read<ContactBloc>().add(DeleteContactEvent(contactId));
                Navigator.pop(dialogCtx);
                Navigator.pop(context);
              },
              child: const Text('Delete', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }

  void _copyToClipboard(String text, String label) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$label copied to clipboard')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return BlocBuilder<ContactBloc, ContactState>(
      builder: (context, state) {
        Contact currentContact = widget.contact;

        if (state is ContactLoaded) {
          final index = state.contacts.indexWhere((c) => c.id == widget.contact.id);
          if (index != -1) {
            currentContact = state.contacts[index];
          }
        }

        final hasEmail = currentContact.email != null && currentContact.email!.trim().isNotEmpty;
        final hasCompany = currentContact.company != null && currentContact.company!.trim().isNotEmpty;
        final hasJobTitle = currentContact.jobTitle != null && currentContact.jobTitle!.trim().isNotEmpty;
        final hasNotes = currentContact.notes != null && currentContact.notes!.trim().isNotEmpty;

        // Custom Cover Banner Gradient mapping
        final colorIdx = currentContact.colorIndex % AppTheme.avatarColors.length;
        final bannerColor = AppTheme.avatarColors[colorIdx];

        return Scaffold(
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            iconTheme: IconThemeData(
              color: isDark ? Colors.white : Colors.black87,
              shadows: const [
                Shadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 1))
              ],
            ),
            actions: [
              IconButton(
                icon: Icon(
                  currentContact.isFavorite ? Icons.star : Icons.star_border,
                  color: currentContact.isFavorite ? Colors.amber[700] : (isDark ? Colors.white : Colors.black87),
                  shadows: const [
                    Shadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 1))
                  ],
                ),
                onPressed: () {
                  context.read<ContactBloc>().add(ToggleFavoriteEvent(currentContact));
                },
              ),
              IconButton(
                icon: Icon(
                  Icons.edit_outlined,
                  color: isDark ? Colors.white : Colors.black87,
                  shadows: const [
                    Shadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 1))
                  ],
                ),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => ContactFormPage(contact: currentContact),
                    ),
                  );
                },
              ),
              IconButton(
                icon: Icon(
                  Icons.delete_outline,
                  color: isDark ? Colors.white : Colors.black87,
                  shadows: const [
                    Shadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 1))
                  ],
                ),
                onPressed: () {
                  if (currentContact.id != null) {
                    _confirmDelete(context, currentContact.id!);
                  }
                },
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Top Stack containing Cover Banner and Avatar
                Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: [
                    // Dynamic Gradient Cover Banner
                    Container(
                      height: 180,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            bannerColor,
                            bannerColor.withOpacity(0.2),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                    // Centered Avatar extending below the banner
                    Positioned(
                      bottom: -50,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: theme.scaffoldBackgroundColor,
                            width: 5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            )
                          ],
                        ),
                        child: Hero(
                          tag: 'avatar_${currentContact.id}',
                          child: ContactAvatar(
                            contact: currentContact,
                            radius: 54,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 64),
                // Name Title
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    currentContact.name,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.onBackground,
                      letterSpacing: -0.5,
                    ),
                  ),
                ),
                // Company Subtitle
                if (hasCompany || hasJobTitle) ...[
                  const SizedBox(height: 6),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      [
                        if (hasJobTitle) currentContact.jobTitle!.trim(),
                        if (hasCompany) currentContact.company!.trim(),
                      ].join(', '),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant.withOpacity(0.8),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 28),
                // Premium Pill Action Bar
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildActionButton(
                      icon: Icons.phone_outlined,
                      label: 'Call',
                      onPressed: () => _makeCall(currentContact.phone),
                      theme: theme,
                    ),
                    const SizedBox(width: 16),
                    _buildActionButton(
                      icon: Icons.message_outlined,
                      label: 'Text',
                      onPressed: () => _sendSMS(currentContact.phone),
                      theme: theme,
                    ),
                    const SizedBox(width: 16),
                    _buildActionButton(
                      icon: Icons.email_outlined,
                      label: 'Email',
                      onPressed: hasEmail ? () => _sendEmail(currentContact.email!) : null,
                      theme: theme,
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                // Contact Details Container
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 16, top: 8, bottom: 8),
                            child: Text(
                              'Contact info',
                              style: theme.textTheme.titleSmall?.copyWith(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                          _buildDetailTile(
                            icon: Icons.phone_outlined,
                            title: currentContact.phone,
                            subtitle: 'Mobile',
                            onTrailingTap: () => _makeCall(currentContact.phone),
                            trailingIcon: Icons.phone_enabled,
                            onLongPress: () => _copyToClipboard(currentContact.phone, 'Phone number'),
                            theme: theme,
                          ),
                          if (hasEmail)
                            _buildDetailTile(
                              icon: Icons.email_outlined,
                              title: currentContact.email!,
                              subtitle: 'Email',
                              onTrailingTap: () => _sendEmail(currentContact.email!),
                              trailingIcon: Icons.email,
                              onLongPress: () => _copyToClipboard(currentContact.email!, 'Email address'),
                              theme: theme,
                            ),
                          if (hasNotes)
                            _buildDetailTile(
                              icon: Icons.notes_outlined,
                              title: currentContact.notes!,
                              subtitle: 'Notes',
                              onLongPress: () => _copyToClipboard(currentContact.notes!, 'Notes'),
                              theme: theme,
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback? onPressed,
    required ThemeData theme,
  }) {
    final isEnabled = onPressed != null;
    final color = isEnabled ? theme.colorScheme.primary : theme.colorScheme.onSurface.withOpacity(0.3);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: onPressed,
          style: IconButton.styleFrom(
            backgroundColor: isEnabled
                ? theme.colorScheme.surfaceVariant
                : theme.colorScheme.surfaceVariant.withOpacity(0.4),
            hoverColor: theme.colorScheme.primary.withOpacity(0.08),
            padding: const EdgeInsets.all(16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          icon: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: isEnabled ? theme.colorScheme.onSurface : theme.colorScheme.onSurface.withOpacity(0.4),
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ],
    );
  }

  Widget _buildDetailTile({
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTrailingTap,
    IconData? trailingIcon,
    VoidCallback? onLongPress,
    required ThemeData theme,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Padding(
        padding: const EdgeInsets.only(top: 4.0),
        child: Icon(icon, color: theme.colorScheme.onSurfaceVariant.withOpacity(0.8)),
      ),
      title: Text(
        title,
        style: theme.textTheme.bodyLarge?.copyWith(
          color: theme.colorScheme.onSurface,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant.withOpacity(0.6),
        ),
      ),
      trailing: onTrailingTap != null && trailingIcon != null
          ? IconButton(
              icon: Icon(trailingIcon, color: theme.colorScheme.primary.withOpacity(0.8)),
              onPressed: onTrailingTap,
            )
          : null,
      onLongPress: onLongPress,
    );
  }
}
