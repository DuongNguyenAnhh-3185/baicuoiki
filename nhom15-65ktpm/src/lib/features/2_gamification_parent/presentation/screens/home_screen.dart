import 'package:flutter/material.dart';
import 'package:soroban_kids_app/core/constants/app_colors.dart';
import 'package:soroban_kids_app/features/3_lessons_flash_anzan/presentation/screens/lesson_play_screen.dart';

/// Temporary navigation mock while the remaining modules are developed.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                const Text('🐼', textAlign: TextAlign.center, style: TextStyle(fontSize: 72)),
                Text(
                  'Finger Math Kids',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: AppColors.textDark,
                        fontWeight: FontWeight.w900,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Chọn hoạt động bé muốn khám phá nhé!',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.textLight,
                      ),
                ),
                const SizedBox(height: 28),
                _ActivityCard(
                  title: 'CẤP ĐỘ 1: CỘNG VÀ TRỪ CƠ BẢN',
                  subtitle: 'Các phép tính trong phạm vi 0–9',
                  emoji: '✌️',
                  color: AppColors.secondary,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const LessonPlayScreen(),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const _ActivityCard(
                  title: 'CẤP ĐỘ 2: CÔNG THỨC NGÓN TAY',
                  subtitle: 'Giao diện minh họa · Chưa triển khai',
                  emoji: '👍',
                  color: AppColors.primary,
                  enabled: false,
                ),
                const SizedBox(height: 14),
                const _ActivityCard(
                  title: 'FLASH ANZAN',
                  subtitle: 'Giao diện minh họa · Chưa triển khai',
                  emoji: '⚡',
                  color: AppColors.accentPurple,
                  enabled: false,
                ),
                const SizedBox(height: 14),
                const _ActivityCard(
                  title: 'KHU VỰC PHỤ HUYNH',
                  subtitle: 'Bảng theo dõi và cài đặt · Chưa triển khai',
                  emoji: '👨‍👩‍👧',
                  color: AppColors.success,
                  enabled: false,
                ),
                const SizedBox(height: 14),
                const _ActivityCard(
                  title: 'TRỢ LÝ GIỌNG NÓI',
                  subtitle: 'Giao diện minh họa · Chưa triển khai',
                  emoji: '🎙️',
                  color: AppColors.accentOrange,
                  enabled: false,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard({
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.color,
    this.onTap,
    this.enabled = true,
  });

  final String title;
  final String subtitle;
  final String emoji;
  final Color color;
  final VoidCallback? onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: enabled ? 1 : 0.65,
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(24),
        child: InkWell(
          onTap: enabled ? onTap : null,
          borderRadius: BorderRadius.circular(24),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Text(emoji, style: const TextStyle(fontSize: 36)),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
                if (enabled)
                  const Icon(Icons.arrow_forward_ios, color: Colors.white)
                else
                  const Icon(Icons.lock_outline, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
