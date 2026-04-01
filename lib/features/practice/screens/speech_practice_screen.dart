import 'package:flutter/material.dart';

import '../../../app/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/illustration_placeholder.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/rounded_card.dart';
import '../../../core/widgets/secondary_button.dart';
import '../../../data/mock/mock_data.dart';
import '../../../data/mock/mock_session_store.dart';
import '../../../data/mock/mock_speech_evaluation_service.dart';
import '../../../data/models/navigation_args.dart';
import '../../../data/models/practice_session.dart';
import '../widgets/mic_recorder_card.dart';

enum PracticeStage { idle, recording, recorded, sending, completed, error }

class SpeechPracticeScreen extends StatefulWidget {
  const SpeechPracticeScreen({super.key, required this.args});

  final SpeechPracticeArgs args;

  @override
  State<SpeechPracticeScreen> createState() => _SpeechPracticeScreenState();
}

class _SpeechPracticeScreenState extends State<SpeechPracticeScreen> {
  final MockSpeechEvaluationService _speechService = const MockSpeechEvaluationService();

  PracticeStage _stage = PracticeStage.idle;
  String _recognizedText = '';
  String _timerLabel = '--:--';
  double _score = 0.0;
  String _feedback = '';
  String _errorMessage = '';
  int _durationSeconds = 8;

  final int _currentItem = 2;
  final int _totalItems = 10;

  String get _statusText {
    switch (_stage) {
      case PracticeStage.idle:
        return 'Tap the mic to start';
      case PracticeStage.recording:
        return 'Recording... speak clearly';
      case PracticeStage.recorded:
        return 'Nice! Ready to send';
      case PracticeStage.sending:
        return 'Sending your voice';
      case PracticeStage.completed:
        return 'All set!';
      case PracticeStage.error:
        return 'Something went wrong';
    }
  }

  String get _encouragement {
    switch (_stage) {
      case PracticeStage.recording:
        return 'Keep going! You are doing great.';
      case PracticeStage.sending:
        return 'Almost there. We are checking your voice.';
      case PracticeStage.completed:
        return 'Great job! Let\'s see your results.';
      case PracticeStage.error:
        return 'Let\'s try again. You\'ve got this!';
      default:
        return MockData.motivationalLines.first;
    }
  }

  void _startRecording() {
    setState(() {
      _stage = PracticeStage.recording;
      _timerLabel = '00:08';
      _recognizedText = '';
      _score = 0.0;
      _feedback = '';
      _errorMessage = '';
      _durationSeconds = 8;
    });
  }

  void _stopRecording() {
    setState(() {
      _stage = PracticeStage.recorded;
      _timerLabel = '00:08';
    });
  }

  Future<void> _sendRecording() async {
    setState(() {
      _stage = PracticeStage.sending;
      _errorMessage = '';
    });

    try {
      final result = await _speechService.evaluate(
        item: widget.args.item,
        durationSeconds: _durationSeconds,
      );

      if (!mounted) return;

      setState(() {
        _stage = PracticeStage.completed;
        _recognizedText = result.recognizedText;
        _score = result.score;
        _feedback = result.feedback;
      });

      final child = MockData.children.first;
      MockSessionStore.add(
        PracticeSession(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          childId: child.id,
          practiceItemId: widget.args.item.id,
          language: widget.args.item.language,
          type: widget.args.item.type,
          expectedText: widget.args.item.text,
          recognizedText: result.recognizedText,
          score: result.score,
          createdAt: DateTime.now(),
          durationSeconds: _durationSeconds,
        ),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _stage = PracticeStage.error;
        _errorMessage = 'We couldn\'t process that audio. Try again.';
      });
    }
  }

  void _resetAfterError() {
    setState(() {
      _stage = PracticeStage.idle;
      _timerLabel = '--:--';
      _errorMessage = '';
    });
  }

  void _openResult() {
    Navigator.pushNamed(
      context,
      AppRoutes.practiceResult,
      arguments: ResultArgs(
        item: widget.args.item,
        recognizedText: _recognizedText,
        score: _score,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.args.item;
    final child = MockData.children.first;
    final progressValue = _currentItem / _totalItems;

    return AppScaffold(
      appBar: AppBar(
        title: Text('${child.name}\'s Practice'),
      ),
      child: ListView(
        children: [
          RoundedCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Item $_currentItem of $_totalItems',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    Text('${(progressValue * 100).round()}%'),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: LinearProgressIndicator(
                    value: progressValue,
                    minHeight: 10,
                    backgroundColor: AppColors.divider,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          const IllustrationPlaceholder(
            label: 'Target Image',
            icon: Icons.photo_rounded,
            height: 180,
          ),
          const SizedBox(height: 12),
          RoundedCard(
            child: Text(
              item.text,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
          ),
          const SizedBox(height: 12),
          SecondaryButton(
            label: 'Listen',
            icon: Icons.volume_up_rounded,
            onPressed: () {},
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          MicRecorderCard(
            statusText: _statusText,
            timerLabel: _timerLabel,
            isRecording: _stage == PracticeStage.recording,
            isSending: _stage == PracticeStage.sending,
            onMic: _stage == PracticeStage.recording || _stage == PracticeStage.sending
                ? null
                : _startRecording,
            onStop: _stage == PracticeStage.recording ? _stopRecording : null,
            onSend: _stage == PracticeStage.recorded ? _sendRecording : null,
          ),
          const SizedBox(height: AppSizes.sectionSpacing),
          RoundedCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Recognized Text',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 8),
                if (_stage == PracticeStage.sending)
                  Row(
                    children: [
                      const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 3),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Listening...',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  )
                else
                  Text(
                    _recognizedText.isEmpty ? '---' : _recognizedText,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
              ],
            ),
          ),
          if (_stage == PracticeStage.error) ...[
            const SizedBox(height: AppSizes.sectionSpacing),
            RoundedCard(
              color: AppColors.accentPink.withOpacity(0.15),
              child: Row(
                children: [
                  const Icon(Icons.error_rounded, color: AppColors.accentPink),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _errorMessage,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SecondaryButton(
              label: 'Try Again',
              icon: Icons.replay_rounded,
              onPressed: _resetAfterError,
            ),
          ],
          const SizedBox(height: AppSizes.sectionSpacing),
          RoundedCard(
            color: AppColors.accentPink.withOpacity(0.15),
            child: Row(
              children: [
                const Icon(Icons.sentiment_very_satisfied_rounded, color: AppColors.accentPink),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _encouragement,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
              ],
            ),
          ),
          if (_feedback.isNotEmpty) ...[
            const SizedBox(height: 12),
            RoundedCard(
              color: AppColors.accentGreen.withOpacity(0.15),
              child: Row(
                children: [
                  const Icon(Icons.auto_awesome_rounded, color: AppColors.accentGreen),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _feedback,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: AppSizes.sectionSpacing),
          if (_stage == PracticeStage.completed)
            PrimaryButton(
              label: 'View Result',
              icon: Icons.star_rounded,
              onPressed: _openResult,
            ),
        ],
      ),
    );
  }
}
