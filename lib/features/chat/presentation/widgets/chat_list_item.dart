import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/chat_contact.dart';
import 'package:intl/intl.dart';

import '../pages/chat_detail_page.dart';

class ChatListItem extends StatelessWidget {
  final ChatContact contact;

  const ChatListItem({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ChatDetailPage(contact: contact)),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 20, left: 20, right: 20),
        child: Row(
          children: [
            // Avatar
            Container(
              padding: const EdgeInsets.all(2.5),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFF25D366),
                  width: 2.2, // Slightly thicker as seen in design
                ),
              ),
              child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl: contact.avatarUrl,
                  width: 58, // Matching status avatars
                  height: 58,
                  memCacheWidth: 116, // 2x for retina/high-density
                  memCacheHeight: 116,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    color: Colors
                        .grey
                        .shade100, // Subtle background instead of ring
                  ),
                  errorWidget: (context, url, error) =>
                      _buildInitialAvatar(contact.name),
                ),
              ),
            ),
            const SizedBox(width: 15),
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        contact.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                      ),
                      Text(
                        _formatDate(contact.time),
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          contact.lastMessage,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: contact.unreadCount > 0
                                ? Colors.black87
                                : Colors.grey,
                            fontWeight: contact.unreadCount > 0
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                      if (contact.unreadCount > 0)
                        Container(
                          width: 20,
                          height: 20,
                          decoration: const BoxDecoration(
                            color: AppColors.badgeColor,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              contact.unreadCount.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        )
                      else
                        Icon(
                          Icons.done_all,
                          color:
                              contact
                                  .isOnline // Use online status as proxy for "Read" in dummy data
                              ? const Color(0xFF34B7F1) // WhatsApp Blue
                              : const Color(0xFFB0B0B0), // Grey
                          size: 18,
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Divider(height: 1, color: Color(0xFFF2F2F2)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInitialAvatar(String name) {
    final List<Color> colors = [
      const Color(0xFF128C7E),
      const Color(0xFF075E54),
      const Color(0xFF34B7F1),
      const Color(0xFF25D366),
      const Color(0xFFDC6EBE),
    ];
    final Color bgColor = colors[name.length % colors.length];

    return Container(
      width: 58,
      height: 58,
      decoration: BoxDecoration(
        color: bgColor.withOpacity(0.8),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          name.isNotEmpty ? name.substring(0, 1).toUpperCase() : '?',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime time) {
    // "Oct 2" format
    return DateFormat('MMM d').format(time);
  }
}
