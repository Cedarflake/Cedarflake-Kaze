import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/provider/security_provider.dart';
import 'package:localsend_app/util/ui/snackbar.dart';
import 'package:localsend_app/widget/debug_entry.dart';
import 'package:localsend_app/widget/dialogs/diagnostic_reset_dialog.dart';
import 'package:localsend_app/widget/responsive_list_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

class SecurityDebugPage extends StatelessWidget {
  const SecurityDebugPage({super.key});

  @override
  Widget build(BuildContext context) {
    final securityContext = context.ref.watch(securityProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(t.changelogPage.security),
      ),
      body: ResponsiveListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        maxWidth: 700,
        children: [
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: FilledButton(
              onPressed: () async {
                if (!await DiagnosticResetDialog.confirm(context, identity: true) || !context.mounted) return;
                if (context.read(securityProvider).certificateHash != securityContext.certificateHash) return;
                try {
                  await context.ref.redux(securityProvider).dispatchAsync(ResetSecurityContextAction());
                } catch (_) {
                  if (context.mounted) context.showSnackBar(t.failures.setting);
                }
              },
              child: Text(t.diagnostics.resetIdentity),
            ),
          ),
          DebugEntry(
            name: t.diagnostics.fingerprint,
            value: securityContext.certificateHash,
          ),
          DebugEntry(
            name: t.diagnostics.certificate,
            value: securityContext.certificate,
          ),
          DebugEntry(
            name: t.diagnostics.publicKey,
            value: securityContext.publicKey,
          ),
        ],
      ),
    );
  }
}
