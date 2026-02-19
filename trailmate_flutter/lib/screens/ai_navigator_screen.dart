import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:image_picker/image_picker.dart';

import 'package:trailmate_flutter/l10n/app_localizations.dart';
import '../theme/app_theme.dart';
import '../models/chat_message.dart';
import '../services/api_service.dart';

class AINavigatorScreen extends StatefulWidget {
  const AINavigatorScreen({super.key});

  @override
  State<AINavigatorScreen> createState() => _AINavigatorScreenState();
}

class _AINavigatorScreenState extends State<AINavigatorScreen> {
  String _activeFeature = 'chat';
  late List<ChatMessage> _chatMessages;
  bool _chatInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_chatInitialized) {
      _chatInitialized = true;
      _chatMessages = [
        ChatMessage(
          text: AppLocalizations.of(context)!.aiWelcomeMessage,
          isUser: false,
        ),
      ];
    }
  }

  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final ImagePicker _imagePicker = ImagePicker();
  bool _isTyping = false;
  String? _pendingMediaBase64;
  String? _pendingMimeType;
  String? _pendingMediaName;

  Future<void> _pickImage() async {
    final picked = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024,
      imageQuality: 80,
    );
    if (picked != null) {
      final bytes = await picked.readAsBytes();
      final base64 = base64Encode(bytes);
      final ext = picked.path.split('.').last.toLowerCase();
      final mime = ext == 'png'
          ? 'image/png'
          : ext == 'gif'
          ? 'image/gif'
          : 'image/jpeg';
      setState(() {
        _pendingMediaBase64 = base64;
        _pendingMimeType = mime;
        _pendingMediaName = picked.name;
      });
    }
  }

  Future<void> _takePhoto() async {
    final picked = await _imagePicker.pickImage(
      source: ImageSource.camera,
      maxWidth: 1024,
      imageQuality: 80,
    );
    if (picked != null) {
      final bytes = await picked.readAsBytes();
      final base64 = base64Encode(bytes);
      setState(() {
        _pendingMediaBase64 = base64;
        _pendingMimeType = 'image/jpeg';
        _pendingMediaName = picked.name;
      });
    }
  }

  void _clearPendingMedia() {
    setState(() {
      _pendingMediaBase64 = null;
      _pendingMimeType = null;
      _pendingMediaName = null;
    });
  }

  Future<void> _sendMessage() async {
    final text = _messageController.text.trim();
    final hasMedia = _pendingMediaBase64 != null;
    if (text.isEmpty && !hasMedia) return;

    final mediaBase64 = _pendingMediaBase64;
    final mimeType = _pendingMimeType;
    final mediaName = _pendingMediaName;

    setState(() {
      final displayText = hasMedia
          ? (text.isNotEmpty ? '📷 $mediaName\n$text' : '📷 $mediaName')
          : text;
      _chatMessages.add(ChatMessage(text: displayText, isUser: true));
      _isTyping = true;
      _pendingMediaBase64 = null;
      _pendingMimeType = null;
      _pendingMediaName = null;
    });
    _messageController.clear();
    _scrollToBottom();

    try {
      final reply = await ApiService().aiChat(
        text.isNotEmpty
            ? text
            : AppLocalizations.of(context)!.aiImageDescribeHint,
        context: _activeFeature == 'chat' ? null : _activeFeature,
        mediaBase64: mediaBase64,
        mimeType: mimeType,
      );
      if (mounted) {
        setState(() {
          _chatMessages.add(ChatMessage(text: reply, isUser: false));
          _isTyping = false;
        });
        _scrollToBottom();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _chatMessages.add(
            ChatMessage(
              text: AppLocalizations.of(context)!.aiErrorConnection,
              isUser: false,
            ),
          );
          _isTyping = false;
        });
        _scrollToBottom();
      }
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _sendQuickMessage(String text) {
    _messageController.text = text;
    _sendMessage();
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Feature Selection
        Container(
          color: Colors.white,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _FeatureButton(
                  icon: Icons.chat,
                  label: AppLocalizations.of(context)!.aiChat,
                  isActive: _activeFeature == 'chat',
                  onTap: () => setState(() => _activeFeature = 'chat'),
                ),
                const SizedBox(width: 8),
                _FeatureButton(
                  icon: Icons.route,
                  label: AppLocalizations.of(context)!.aiRoutes,
                  isActive: _activeFeature == 'route-planner',
                  onTap: () => setState(() => _activeFeature = 'route-planner'),
                ),
                const SizedBox(width: 8),
                _FeatureButton(
                  icon: Icons.camera_alt,
                  label: AppLocalizations.of(context)!.aiNature,
                  isActive: _activeFeature == 'nature-expert',
                  onTap: () => setState(() => _activeFeature = 'nature-expert'),
                ),
                const SizedBox(width: 8),
                _FeatureButton(
                  icon: Icons.shield,
                  label: AppLocalizations.of(context)!.aiSafety,
                  isActive: _activeFeature == 'safety-coach',
                  onTap: () => setState(() => _activeFeature = 'safety-coach'),
                ),
                const SizedBox(width: 8),
                _FeatureButton(
                  icon: Icons.eco,
                  label: AppLocalizations.of(context)!.aiEco,
                  isActive: _activeFeature == 'eco-guide',
                  onTap: () => setState(() => _activeFeature = 'eco-guide'),
                ),
              ],
            ),
          ),
        ),
        Divider(height: 1, color: AppTheme.gray200),

        // Content Area
        Expanded(child: _buildFeatureContent()),
      ],
    );
  }

  Widget _buildFeatureContent() {
    switch (_activeFeature) {
      case 'chat':
        return _buildChatView();
      case 'route-planner':
        return _buildRoutePlanner();
      case 'nature-expert':
        return _buildNatureExpert();
      case 'safety-coach':
        return _buildSafetyCoach();
      case 'eco-guide':
        return _buildEcoGuide();
      default:
        return _buildChatView();
    }
  }

  // ============ CHAT VIEW ============
  Widget _buildChatView() {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            controller: _scrollController,
            padding: const EdgeInsets.all(16),
            itemCount: _chatMessages.length + (_isTyping ? 1 : 0),
            itemBuilder: (context, index) {
              if (index == _chatMessages.length && _isTyping) {
                return _buildTypingIndicator();
              }
              return _buildChatBubble(_chatMessages[index]);
            },
          ),
        ),
        // Quick suggestion chips
        if (_chatMessages.length <= 2)
          Builder(
            builder: (context) {
              final l10n = AppLocalizations.of(context)!;
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildSuggestionChip(l10n.aiQuickTip1),
                      const SizedBox(width: 8),
                      _buildSuggestionChip(l10n.aiQuickTip2),
                      const SizedBox(width: 8),
                      _buildSuggestionChip(l10n.aiQuickTip3),
                      const SizedBox(width: 8),
                      _buildSuggestionChip(l10n.aiQuickTip4),
                    ],
                  ),
                ),
              );
            },
          ),
        _buildMessageInput(),
      ],
    );
  }

  Widget _buildChatBubble(ChatMessage message) {
    final isUser = message.isUser;
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.78,
        ),
        decoration: BoxDecoration(
          color: isUser ? AppTheme.primary : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isUser ? 16 : 4),
            bottomRight: Radius.circular(isUser ? 4 : 16),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: SelectableText(
          message.text,
          style: TextStyle(
            color: isUser ? Colors.white : AppTheme.gray800,
            fontSize: 15,
            height: 1.4,
          ),
        ),
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppTheme.primary,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              AppLocalizations.of(context)!.aiThinking,
              style: TextStyle(
                color: AppTheme.gray500,
                fontSize: 14,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuggestionChip(String text) {
    return ActionChip(
      label: Text(text, style: const TextStyle(fontSize: 13)),
      backgroundColor: AppTheme.green50,
      side: BorderSide(color: AppTheme.green200),
      onPressed: () => _sendQuickMessage(text),
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Media preview
            if (_pendingMediaName != null)
              Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.blue50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.blue100),
                ),
                child: Row(
                  children: [
                    Icon(Icons.image, size: 20, color: AppTheme.blue600),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _pendingMediaName!,
                        style: TextStyle(fontSize: 13, color: AppTheme.blue600),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    GestureDetector(
                      onTap: _clearPendingMedia,
                      child: Icon(
                        Icons.close,
                        size: 18,
                        color: AppTheme.gray500,
                      ),
                    ),
                  ],
                ),
              ),
            Row(
              children: [
                // Camera button
                if (!kIsWeb)
                  Container(
                    margin: const EdgeInsets.only(right: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.gray100,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      onPressed: _isTyping ? null : _takePhoto,
                      icon: Icon(
                        Icons.camera_alt,
                        color: AppTheme.gray600,
                        size: 20,
                      ),
                      padding: const EdgeInsets.all(8),
                      constraints: const BoxConstraints(),
                    ),
                  ),
                // Gallery button
                Container(
                  margin: const EdgeInsets.only(right: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.gray100,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: _isTyping ? null : _pickImage,
                    icon: Icon(
                      Icons.photo_library,
                      color: AppTheme.gray600,
                      size: 20,
                    ),
                    padding: const EdgeInsets.all(8),
                    constraints: const BoxConstraints(),
                  ),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: _pendingMediaBase64 != null
                          ? AppLocalizations.of(context)!.aiInputHintWithMedia
                          : AppLocalizations.of(context)!.aiInputHint,
                      hintStyle: TextStyle(color: AppTheme.gray400),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide(color: AppTheme.gray200),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide(color: AppTheme.gray200),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide(color: AppTheme.primary),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      filled: true,
                      fillColor: AppTheme.gray50,
                    ),
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _sendMessage(),
                    enabled: !_isTyping,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  decoration: BoxDecoration(
                    color: _isTyping ? AppTheme.gray300 : AppTheme.primary,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: _isTyping ? null : _sendMessage,
                    icon: const Icon(Icons.send, color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ============ ROUTE PLANNER ============
  Widget _buildRoutePlanner() {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppTheme.blue50, AppTheme.purple50],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.wb_sunny,
                            color: AppTheme.yellow500,
                            size: 28,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppLocalizations.of(context)!.aiRoutesTitle,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.headlineSmall,
                                ),
                                Text(
                                  AppLocalizations.of(
                                    context,
                                  )!.aiRoutesSubtitle,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildSuggestionChip(
                      AppLocalizations.of(context)!.aiRoutesTip1,
                    ),
                    _buildSuggestionChip(
                      AppLocalizations.of(context)!.aiRoutesTip2,
                    ),
                    _buildSuggestionChip(
                      AppLocalizations.of(context)!.aiRoutesTip3,
                    ),
                    _buildSuggestionChip(
                      AppLocalizations.of(context)!.aiRoutesTip4,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Show chat messages if any were sent in this mode
                ..._chatMessages.skip(1).map((m) => _buildChatBubble(m)),
                if (_isTyping) _buildTypingIndicator(),
              ],
            ),
          ),
        ),
        _buildMessageInput(),
      ],
    );
  }

  // ============ NATURE EXPERT ============
  Widget _buildNatureExpert() {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.green50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.green200),
                  ),
                  child: Column(
                    children: [
                      Icon(Icons.eco, size: 48, color: AppTheme.primary),
                      const SizedBox(height: 12),
                      Text(
                        AppLocalizations.of(context)!.aiNatureTitle,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        AppLocalizations.of(context)!.aiNatureSubtitle,
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.orange50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.warning, color: AppTheme.orange600, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          AppLocalizations.of(context)!.aiNatureWarning,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: AppTheme.orange600),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildSuggestionChip(
                      AppLocalizations.of(context)!.aiNatureTip1,
                    ),
                    _buildSuggestionChip(
                      AppLocalizations.of(context)!.aiNatureTip2,
                    ),
                    _buildSuggestionChip(
                      AppLocalizations.of(context)!.aiNatureTip3,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ..._chatMessages.skip(1).map((m) => _buildChatBubble(m)),
                if (_isTyping) _buildTypingIndicator(),
              ],
            ),
          ),
        ),
        _buildMessageInput(),
      ],
    );
  }

  // ============ SAFETY COACH ============
  Widget _buildSafetyCoach() {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.of(context)!.aiSafetyTitle,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 16),
                _buildSafetyCard(
                  AppLocalizations.of(context)!.aiSafetyEmergencyPlan,
                  AppLocalizations.of(context)!.aiSafetyEmergencySubtitle,
                  Icons.emergency,
                  AppTheme.red600,
                ),
                const SizedBox(height: 12),
                _buildSafetyCard(
                  AppLocalizations.of(context)!.aiSafetyGearList,
                  AppLocalizations.of(context)!.aiSafetyGearSubtitle,
                  Icons.checklist,
                  AppTheme.blue600,
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildSuggestionChip(
                      AppLocalizations.of(context)!.aiSafetyTip1,
                    ),
                    _buildSuggestionChip(
                      AppLocalizations.of(context)!.aiSafetyTip2,
                    ),
                    _buildSuggestionChip(
                      AppLocalizations.of(context)!.aiSafetyTip3,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ..._chatMessages.skip(1).map((m) => _buildChatBubble(m)),
                if (_isTyping) _buildTypingIndicator(),
              ],
            ),
          ),
        ),
        _buildMessageInput(),
      ],
    );
  }

  // ============ ECO GUIDE ============
  Widget _buildEcoGuide() {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppTheme.green50, AppTheme.blue50],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Icon(Icons.eco, size: 48, color: AppTheme.green600),
                      const SizedBox(height: 12),
                      Text(
                        AppLocalizations.of(context)!.aiEcoTitle,
                        style: Theme.of(context).textTheme.headlineSmall,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        AppLocalizations.of(context)!.aiEcoSubtitle,
                        style: Theme.of(context).textTheme.bodySmall,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildSuggestionChip(
                      AppLocalizations.of(context)!.aiEcoTip1,
                    ),
                    _buildSuggestionChip(
                      AppLocalizations.of(context)!.aiEcoTip2,
                    ),
                    _buildSuggestionChip(
                      AppLocalizations.of(context)!.aiEcoTip3,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ..._chatMessages.skip(1).map((m) => _buildChatBubble(m)),
                if (_isTyping) _buildTypingIndicator(),
              ],
            ),
          ),
        ),
        _buildMessageInput(),
      ],
    );
  }

  // ============ SHARED WIDGETS ============
  Widget _buildSafetyCard(
    String title,
    String subtitle,
    IconData icon,
    Color color,
  ) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _sendQuickMessage(
          AppLocalizations.of(context)!.aiSafetyMoreDetails(title),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: AppTheme.gray400),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _FeatureButton({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? AppTheme.green600 : AppTheme.gray100,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 18,
              color: isActive ? Colors.white : AppTheme.gray600,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: isActive ? Colors.white : AppTheme.gray700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
