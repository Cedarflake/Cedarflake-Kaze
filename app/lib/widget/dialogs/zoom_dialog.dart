import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_app/widget/web_download_requests.dart';
import 'package:material_ui/material_ui.dart';

class ZoomDialog extends StatelessWidget {
  final String label;
  final bool listenIncomingWebDownloadRequests;
  final String? pin;

  const ZoomDialog({
    required this.label,
    this.listenIncomingWebDownloadRequests = false,
    this.pin,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width * .80;
    final fontSize = width / 400 * 48;

    return TransferForm(
      title: Text(t.dialogs.zoom.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: FittedBox(
              fit: BoxFit.fill,
              clipBehavior: Clip.antiAlias,
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: fontSize),
              ),
            ),
          ),
          const SizedBox(height: 10),
          if (pin != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: FittedBox(
                fit: BoxFit.fill,
                clipBehavior: Clip.antiAlias,
                child: Text('🔑 $pin', textAlign: TextAlign.center, style: const TextStyle(fontSize: 100)),
              ),
            ),
        ],
      ),
      actions: [SharePreviewAction(listenForRequests: listenIncomingWebDownloadRequests)],
    );
  }
}
