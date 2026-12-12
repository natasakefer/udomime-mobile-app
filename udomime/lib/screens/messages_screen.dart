import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../consts/app_colors.dart';
import '../providers/messages_provider.dart';
import '../widgets/subtitle_text.dart';
import '../widgets/titles_text.dart';
import 'chat_conversation_screen.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});
  static const routeName = '/messages';

  void _openConversation(BuildContext context, String threadId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChatConversationScreen(threadId: threadId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MessagesProvider>();
    final threads = provider.threads;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: AppColors.surfaceMint,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.ink, width: 2.5),
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.ink,
                    offset: Offset(3.5, 3.5),
                    blurRadius: 0,
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: TitelesTextWidget('Poruke', fontSize: 26),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surfacePeachSoft,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.ink, width: 1.8),
                    ),
                    child: SubtitleTextWidget(
                      '${threads.length}',
                      fontSize: 12,
                      color: AppColors.ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            if (threads.isEmpty)
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.cardWhite,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.ink, width: 2.5),
                ),
                child: const Center(
                  child: SubtitleTextWidget('Još nema započetih razgovora.'),
                ),
              )
            else
              ...threads.map((thread) {
                final last = thread.lastMessage;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.cardWhite,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.ink, width: 2.5),
                      boxShadow: const [
                        BoxShadow(
                          color: AppColors.ink,
                          offset: Offset(3.5, 3.5),
                          blurRadius: 0,
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: () => _openConversation(context, thread.id),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: AppColors.surfaceGreenSoft,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.ink,
                                    width: 2,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.person_outline,
                                  color: AppColors.forestGreen,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: SubtitleTextWidget(
                                            thread.advertiserName,
                                            fontSize: 15,
                                            color: AppColors.ink,
                                            fontWeight: FontWeight.w700,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        if (last != null)
                                          SubtitleTextWidget(
                                            last.timeLabel,
                                            fontSize: 11,
                                            color: AppColors.inkMuted,
                                            fontWeight: FontWeight.w700,
                                          ),
                                      ],
                                    ),
                                    const SizedBox(height: 2),
                                    SubtitleTextWidget(
                                      '${thread.petName} · ${thread.petLocation}',
                                      fontSize: 12,
                                      color: AppColors.forestGreen,
                                      fontWeight: FontWeight.w700,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 5),
                                    SubtitleTextWidget(
                                      last?.text ?? 'Nema poruka',
                                      fontSize: 13,
                                      color: AppColors.inkMuted,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Icon(
                                Icons.chevron_right_rounded,
                                color: AppColors.ink,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}
