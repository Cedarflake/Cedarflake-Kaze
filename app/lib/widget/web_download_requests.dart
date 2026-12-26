import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/state/send/web/web_download_session.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:material_ui/material_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// Both the QR and the enlarged link return to the same request list.
class SharePreviewAction extends StatelessWidget {
  const SharePreviewAction({required this.listenForRequests, super.key});

  final bool listenForRequests;

  @override
  Widget build(BuildContext context) {
    final count = listenForRequests
        ? context.ref.watch(serverProvider.select((s) => s?.webDownloadState?.sessions.values.where((r) => r.pending).length ?? 0))
        : 0;
    void close() => TransferSteps.finish(context);
    if (count == 0) return TextButton(onPressed: close, child: Text(t.general.close));
    return FilledButton.tonal(
      onPressed: close,
      child: Text(t.webSharePage.pendingRequests(n: count)),
    );
  }
}

class PendingWebRequests extends StatelessWidget {
  const PendingWebRequests({required this.requests, required this.inset, super.key});

  final List<WebDownloadSession> requests;
  final double inset;

  @override
  Widget build(BuildContext context) {
    final server = context.ref.notifier(serverProvider);
    return SafeArea(
      top: false,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * .42),
        child: SingleChildScrollView(
          primary: false,
          padding: EdgeInsets.fromLTRB(inset, 8, inset, inset),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Semantics(
                liveRegion: true,
                child: Text(t.webSharePage.pendingRequests(n: requests.length), style: Theme.of(context).textTheme.titleSmall),
              ),
              for (final request in requests)
                Padding(
                  key: ValueKey(request.sessionId),
                  padding: const EdgeInsets.only(top: 8),
                  child: _RequestTile(
                    request: request,
                    decline: () => server.declineWebDownloadRequest(request.sessionId),
                    accept: () => server.acceptWebDownloadRequest(request.sessionId),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RequestTile extends StatelessWidget {
  const _RequestTile({required this.request, required this.decline, required this.accept});
  final WebDownloadSession request;
  final VoidCallback decline;
  final VoidCallback accept;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final buttons = OverflowBar(
      alignment: MainAxisAlignment.end,
      overflowAlignment: OverflowBarAlignment.end,
      spacing: 8,
      children: [
        TextButton(onPressed: decline, child: Text(t.general.decline)),
        FilledButton(onPressed: accept, child: Text(t.general.accept)),
      ],
    );
    final peer = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(request.deviceInfo, style: theme.textTheme.titleMedium),
        Text(request.ip, style: theme.textTheme.bodyMedium, textDirection: TextDirection.ltr),
      ],
    );
    return Card.filled(
      margin: EdgeInsets.zero,
      color: theme.colorScheme.surfaceContainerHigh,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 12, 12),
        child: LayoutBuilder(
          builder: (context, box) {
            if (box.maxWidth < 380 || MediaQuery.textScalerOf(context).scale(16) > 20) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [peer, const SizedBox(height: 8), buttons],
              );
            }
            return Row(
              children: [
                Expanded(child: peer),
                const SizedBox(width: 12),
                Flexible(child: buttons),
              ],
            );
          },
        ),
      ),
    );
  }
}
