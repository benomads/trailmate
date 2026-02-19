import 'package:flutter/material.dart';
import 'package:trailmate_flutter/l10n/app_localizations.dart';

import '../services/api_service.dart';
import '../theme/app_theme.dart';
import 'chat_screen.dart';

class ConversationsScreen extends StatefulWidget {
  const ConversationsScreen({super.key});

  @override
  State<ConversationsScreen> createState() => _ConversationsScreenState();
}

class _ConversationsScreenState extends State<ConversationsScreen> {
  List<Map<String, dynamic>> _conversations = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadConversations();
  }

  Future<void> _loadConversations() async {
    final currentUser = ApiService().getCurrentUser();
    if (currentUser == null) {
      setState(() => _isLoading = false);
      return;
    }

    try {
      final conversations = await ApiService().getConversations(
        currentUser['userId'],
      );
      setState(() {
        _conversations = conversations;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.messagesTitle),
        backgroundColor: AppTheme.primary,
        foregroundColor: Colors.white,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _conversations.isEmpty
          ? Center(
              child: Builder(
                builder: (context) {
                  final l10n = AppLocalizations.of(context)!;
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.forum_outlined,
                        size: 64,
                        color: AppTheme.gray400,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l10n.messagesEmpty,
                        style: TextStyle(fontSize: 18, color: AppTheme.gray500),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.messagesEmptyHint,
                        style: TextStyle(color: AppTheme.gray400),
                      ),
                    ],
                  );
                },
              ),
            )
          : ListView.builder(
              itemCount: _conversations.length,
              itemBuilder: (context, index) {
                final conversation = _conversations[index];
                return _ConversationTile(
                  partnerName: conversation['partnerName'] ?? 'Unknown',
                  partnerAvatar: conversation['partnerAvatar'] ?? 'U',
                  lastMessage: conversation['lastMessage'] ?? '',
                  unreadCount: conversation['unreadCount'] ?? 0,
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChatScreen(
                          partnerId: conversation['partnerId'],
                          partnerName: conversation['partnerName'] ?? 'Unknown',
                          partnerAvatar: conversation['partnerAvatar'] ?? 'U',
                        ),
                      ),
                    );
                    _loadConversations();
                  },
                );
              },
            ),
    );
  }
}

class _ConversationTile extends StatelessWidget {
  final String partnerName;
  final String partnerAvatar;
  final String lastMessage;
  final int unreadCount;
  final VoidCallback onTap;

  const _ConversationTile({
    required this.partnerName,
    required this.partnerAvatar,
    required this.lastMessage,
    required this.unreadCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        backgroundColor: AppTheme.primary,
        child: Text(
          partnerAvatar,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      title: Text(
        partnerName,
        style: TextStyle(
          fontWeight: unreadCount > 0 ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      subtitle: Text(
        lastMessage,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: unreadCount > 0 ? Colors.black87 : AppTheme.gray500,
        ),
      ),
      trailing: unreadCount > 0
          ? Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppTheme.primary,
                shape: BoxShape.circle,
              ),
              child: Text(
                unreadCount.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          : null,
    );
  }
}
