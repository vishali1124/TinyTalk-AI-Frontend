import 'app_enums.dart';

class PracticeItem {
  const PracticeItem({
    required this.id,
    required this.language,
    required this.type,
    required this.level,
    required this.text,
    this.imageUrl,
    this.audioAsset,
  });

  final String id;
  final Language language;
  final PracticeType type;
  final int level;
  final String text;
  final String? imageUrl;
  final String? audioAsset;
}
