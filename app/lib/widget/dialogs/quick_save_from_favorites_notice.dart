// Modified by Cedarflake for Kaze: dismiss only the notice inside nested navigation.
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/widget/dialogs/custom_bottom_sheet.dart';
import 'package:material_ui/material_ui.dart';
import 'package:routerino/routerino.dart';

class QuickSaveFromFavoritesNotice extends StatelessWidget {
  const QuickSaveFromFavoritesNotice({super.key});

  static Future<void> open(BuildContext context) async {
    if (checkPlatformIsDesktop()) {
      await showDialog(
        context: context,
        builder: (dialog) => AlertDialog(
          title: Text(t.dialogs.quickSaveFromFavoritesNotice.title),
          content: Text(t.dialogs.quickSaveFromFavoritesNotice.content.join('\n')),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialog).pop(),
              child: Text(t.general.close),
            ),
          ],
        ),
      );
    } else {
      await context.pushBottomSheet(() => const QuickSaveFromFavoritesNotice());
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomBottomSheet(
      title: t.dialogs.quickSaveFromFavoritesNotice.title,
      description: t.dialogs.quickSaveFromFavoritesNotice.content.join('\n'),
      child: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(t.general.close),
        ),
      ),
    );
  }
}
