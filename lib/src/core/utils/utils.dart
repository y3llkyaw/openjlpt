library utils;

String efToString({int? repetitions, double? easeFactor}) {
  if (repetitions == null || easeFactor == null) return "add";
  if (repetitions == 0) return "new";
  if (repetitions == 1 || easeFactor < 2.0) return "learning";
  if (repetitions == 2 || easeFactor <= 2.5) return "familiar";
  if (easeFactor < 2.8) return "strong";
  return "mastered";
}

enum VocabType { noun, verb1, verb2, verb3, iAdj, naAdji, speaking, suffix }


enum AppThemeType {
  system,
  dark,
  light
}