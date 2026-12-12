import 'package:flutter/material.dart';
import '../../../../l10n/app_localizations.dart';

class AiChatMessage {
  final bool isUser;
  final String text;

  const AiChatMessage({required this.isUser, required this.text});
}

class AiChatSection extends StatelessWidget {
  final List<AiChatMessage> messages;
  final TextEditingController chatController;
  final bool isSending;
  final ValueChanged<String> onSendMessage;

  const AiChatSection({
    super.key,
    required this.messages,
    required this.chatController,
    required this.isSending,
    required this.onSendMessage,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isHindi = Localizations.localeOf(context).languageCode == 'hi';

    final quickPrompts = isHindi
        ? [
            'क्या यह दूसरे पशुओं में फैलता है?',
            'अभी क्या देखभाल करें?',
            'दवा और इलाज क्या है?',
            'नए लक्षण बढ़ रहे हैं',
          ]
        : [
            'Is this contagious?',
            'What care should I give now?',
            'Medicine & treatment safety?',
            'New symptoms appeared',
          ];

    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF2563EB).withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.smart_toy_outlined, color: Color(0xFF2563EB), size: 20),
              const SizedBox(width: 8),
              Text(
                l10n.aiFollowUpChat,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            l10n.aiChatSubtitle,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: quickPrompts
                .map(
                  (prompt) => ActionChip(
                    label: Text(prompt, style: const TextStyle(fontSize: 12, color: Color(0xFF1D4ED8))),
                    backgroundColor: const Color(0xFFEBF2FE),
                    side: BorderSide(color: const Color(0xFF2563EB).withValues(alpha: 0.2)),
                    onPressed: isSending ? null : () => onSendMessage(prompt),
                  ),
                )
                .toList(),
          ),
          if (messages.isNotEmpty) ...[
            const SizedBox(height: 14),
            ...messages.map((msg) => Align(
                  alignment: msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    constraints: const BoxConstraints(maxWidth: 300),
                    decoration: BoxDecoration(
                      color: msg.isUser ? const Color(0xFF2563EB) : const Color(0xFFF3F4F6),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      msg.text,
                      style: TextStyle(
                        color: msg.isUser ? Colors.white : Colors.black87,
                        fontSize: 13.5,
                        height: 1.35,
                      ),
                    ),
                  ),
                )),
          ],
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFF2563EB).withValues(alpha: 0.35)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: chatController,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (value) {
                      if (!isSending && value.trim().isNotEmpty) {
                        onSendMessage(value.trim());
                      }
                    },
                    decoration: InputDecoration(
                      hintText: l10n.askAiAboutDiagnosis,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      filled: false,
                      hintStyle: const TextStyle(color: Colors.black54, fontSize: 14),
                    ),
                    style: const TextStyle(color: Colors.black87, fontSize: 14),
                  ),
                ),
                isSending
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : IconButton(
                        icon: const Icon(Icons.send, color: Color(0xFF2563EB)),
                        onPressed: () {
                          final text = chatController.text.trim();
                          if (text.isNotEmpty) onSendMessage(text);
                        },
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
