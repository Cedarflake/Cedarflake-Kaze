import 'package:localsend_app/feature/transfer/application/session_commands.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/state/send/send_session_state.dart';
import 'package:localsend_app/model/state/server/receive_session_state.dart';
import 'package:localsend_app/provider/network/send_provider.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/widget/dialogs/custom_bottom_sheet.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

class CancelSessionGuard extends StatelessWidget {
  const CancelSessionGuard({required this.session, required this.child, super.key});

  final SessionState session;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final active = switch (session) {
      ReceiveSessionState incoming => context.watch(serverProvider.select((server) => canConfirmStop(server?.session, incoming))),
      SendSessionState outgoing => context.watch(sendProvider.select((sends) => canConfirmStop(sends[outgoing.sessionId], outgoing))),
      _ => false,
    };
    if (!active && TransferSteps.isCurrent(context)) {
      // Another request can cover the prompt, or its host can close in this frame.
      WidgetsBinding.instance.addPostFrameCallback((_) => TransferSteps.finish(context));
    }
    return child;
  }
}

class CancelSessionDialog extends StatelessWidget {
  const CancelSessionDialog();

  @override
  Widget build(BuildContext context) {
    return CustomBottomSheet(
      title: t.dialogs.cancelSession.title,
      description: t.dialogs.cancelSession.content,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          TextButton(
            onPressed: () => TransferSteps.finish(context, false),
            child: Text(t.general.continueStr),
          ),
          FilledButton.icon(
            onPressed: () => TransferSteps.finish(context, true),
            icon: const Icon(Icons.close),
            label: Text(t.general.stop),
          ),
        ],
      ),
    );
  }
}
