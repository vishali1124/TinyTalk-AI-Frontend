import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

enum UserRole { parent, child, therapist }

enum Language { english, tamil }

enum PracticeType { word, sentence }

extension LanguageX on Language {
  String get label => this == Language.english ? 'English' : 'Tamil';

  Color get color => this == Language.english
      ? AppColors.primary
      : AppColors.accentPurple;

  IconData get icon => Icons.language_rounded;
}

extension PracticeTypeX on PracticeType {
  String get label => this == PracticeType.word ? 'Word' : 'Sentence';

  IconData get icon => this == PracticeType.word
      ? Icons.record_voice_over_rounded
      : Icons.chat_bubble_outline_rounded;
}

extension UserRoleX on UserRole {
  String get label {
    switch (this) {
      case UserRole.parent:
        return 'Parent';
      case UserRole.child:
        return 'Child';
      case UserRole.therapist:
        return 'Therapist';
    }
  }
}
