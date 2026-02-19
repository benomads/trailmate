import 'package:flutter/material.dart';
import 'package:trailmate_flutter/l10n/app_localizations.dart';

import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

  static const _faqs = [
    {
      'question': 'How do I find trails near me?',
      'answer':
          'Go to the Discover tab and browse available trails. You can filter by difficulty level using the category chips at the top. Each trail shows distance, duration, and difficulty rating.',
    },
    {
      'question': 'How do I connect with hiking partners?',
      'answer':
          'Visit the Partners tab to browse available hiking partners. You can tap "Connect" to send them a message and start planning a hike together.',
    },
    {
      'question': 'How does the AI Navigator work?',
      'answer':
          'The AI Navigator uses Gemini AI to answer your hiking questions. You can ask about trail recommendations, safety tips, weather advice, gear suggestions, and more. It supports both English and Russian.',
    },
    {
      'question': 'How do I buy/sell hiking gear?',
      'answer':
          'Go to the Shop tab to browse products. You can filter by category (Backpacks, Footwear, Clothing, Camping). To sell your own gear, tap the "Sell Item" button and fill in the product details.',
    },
    {
      'question': 'How do I save favorite trails and products?',
      'answer':
          'Tap the heart icon on any trail or product to add it to your favorites. You can view all your favorites from your profile.',
    },
    {
      'question': 'How do I change my password or email?',
      'answer':
          'Go to Profile > Settings > Account section. There you\'ll find options to change your password and email address.',
    },
    {
      'question': 'How do I start navigation on a trail?',
      'answer':
          'Open a trail\'s details page and tap "Start Route" at the bottom. This will open the trail location in your device\'s maps app (Google Maps or Apple Maps) for navigation.',
    },
    {
      'question': 'Is my data safe?',
      'answer':
          'Yes, we take data security seriously. Your password is encrypted, and we never share your personal information with third parties without your consent. You can download or delete your data anytime from Settings.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.helpTitle),
        backgroundColor: AppTheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.primary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                const Icon(Icons.help_outline, size: 48, color: Colors.white),
                const SizedBox(height: 12),
                Text(
                  l10n.helpHowCanWeHelp,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.helpFindAnswers,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            l10n.helpFAQTitle,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 12),
          ..._faqs.map(
            (faq) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ExpansionTile(
                title: Text(
                  faq['question']!,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                children: [
                  Text(
                    faq['answer']!,
                    style: TextStyle(color: AppTheme.gray700, height: 1.5),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            l10n.helpStillNeedHelp,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: Icon(Icons.email_outlined, color: AppTheme.primary),
              title: Text(l10n.helpEmailSupport),
              subtitle: const Text('support@trailmate.app'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () async {
                final uri = Uri(
                  scheme: 'mailto',
                  path: 'support@trailmate.app',
                  query: 'subject=TrailMate Support Request',
                );
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri);
                }
              },
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
