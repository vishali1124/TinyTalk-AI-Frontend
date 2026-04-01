import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/rounded_card.dart';

class MicRecorderCard extends StatelessWidget {
  const MicRecorderCard({
    super.key,
    required this.statusText,
    required this.timerLabel,
    required this.isRecording,
    required this.isSending,
    this.onMic,
    this.onStop,
    this.onSend,
  });

  final String statusText;
  final String timerLabel;
  final bool isRecording;
  final bool isSending;
  final VoidCallback? onMic;
  final VoidCallback? onStop;
  final VoidCallback? onSend;

  @override
  Widget build(BuildContext context) {
    final micColor = isRecording ? AppColors.accentPink : AppColors.primary;
    return RoundedCard(
      child: Column(
        children: [
          Text(
            statusText,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 6),
          Text(
            timerLabel,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _MicButton(
                color: micColor,
                isRecording: isRecording,
                onPressed: onMic,
              ),
              const SizedBox(width: 14),
              _ActionCircle(
                icon: Icons.stop_rounded,
                background: AppColors.secondary,
                iconColor: AppColors.textDark,
                onPressed: onStop,
              ),
              const SizedBox(width: 14),
              _ActionCircle(
                icon: Icons.send_rounded,
                background: AppColors.accentGreen,
                iconColor: Colors.white,
                onPressed: onSend,
              ),
            ],
          ),
          if (isSending) ...[
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(strokeWidth: 3),
                ),
                SizedBox(width: 8),
                Text('Sending your voice...'),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _MicButton extends StatelessWidget {
  const _MicButton({
    required this.color,
    required this.isRecording,
    this.onPressed,
  });

  final Color color;
  final bool isRecording;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(isRecording ? 0.4 : 0.2),
            blurRadius: isRecording ? 18 : 10,
            spreadRadius: isRecording ? 4 : 1,
          ),
        ],
      ),
      child: SizedBox(
        width: 72,
        height: 72,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            shape: const CircleBorder(),
            padding: EdgeInsets.zero,
            backgroundColor: color,
          ),
          child: const Icon(Icons.mic_rounded, color: Colors.white, size: 34),
        ),
      ),
    );
  }
}

class _ActionCircle extends StatelessWidget {
  const _ActionCircle({
    required this.icon,
    required this.background,
    required this.iconColor,
    this.onPressed,
  });

  final IconData icon;
  final Color background;
  final Color iconColor;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 56,
      height: 56,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          shape: const CircleBorder(),
          padding: EdgeInsets.zero,
          backgroundColor: background,
          foregroundColor: iconColor,
        ),
        child: Icon(icon, size: 24),
      ),
    );
  }
}
