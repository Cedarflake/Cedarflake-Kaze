import 'package:localsend_isolates/model/file_type.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

extension FileTypeExt on FileType {
  IconData get icon {
    return switch (this) {
      FileType.image => Symbols.image_rounded,
      FileType.video => Symbols.movie_rounded,
      FileType.pdf => Symbols.description_rounded,
      FileType.text => Symbols.subject_rounded,
      FileType.apk => Symbols.android_rounded,
      FileType.other => Symbols.draft_rounded,
    };
  }
}
