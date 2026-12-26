import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/changelog.dart';
import 'package:localsend_app/widget/changelog_release.dart';
import 'package:localsend_app/widget/dialogs/transfer_sheet.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:material_ui/material_ui.dart';

class WhatsNewDialog extends StatelessWidget {
  const WhatsNewDialog({required this.release, super.key});

  final ChangelogRelease release;

  static Future<bool> open(BuildContext context, ChangelogRelease release) async =>
      await openTransferPanel<bool>(context, WhatsNewDialog(release: release)) == true;

  @override
  Widget build(BuildContext context) => TransferForm(
    constraints: const BoxConstraints.tightFor(width: 512),
    title: ChangelogReleaseTitle(
      release: release,
      title: t.whatsNewPage.title(version: release.version),
    ),
    content: ChangelogReleaseBody(release: release),
    actions: [
      TextButton(onPressed: () => TransferSteps.finish(context, true), child: Text(t.changelogPage.title)),
      FilledButton(onPressed: () => TransferSteps.finish(context, false), child: Text(t.general.close)),
    ],
  );
}
