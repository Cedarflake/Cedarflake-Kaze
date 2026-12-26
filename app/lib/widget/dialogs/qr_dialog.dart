import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/widget/web_download_requests.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';

class QrDialog extends StatelessWidget {
  final String data;
  final String? label;
  final bool listenIncomingWebDownloadRequests;
  final String? pin;

  const QrDialog({
    required this.data,
    this.label,
    this.listenIncomingWebDownloadRequests = false,
    this.pin,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      scrollable: true,
      title: Text(t.dialogs.qr.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox.square(
              dimension: 232,
              child: PrettyQrView.data(
                errorCorrectLevel: QrErrorCorrectLevel.Q,
                data: data,
                decoration: const PrettyQrDecoration(
                  background: Colors.white,
                  quietZone: PrettyQrQuietZone.standard,
                  shape: PrettyQrSmoothSymbol(roundFactor: 0, color: Colors.black),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          SelectableText(label ?? data, textDirection: TextDirection.ltr, textAlign: TextAlign.center),
          if (pin != null)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.vpn_key),
                  const SizedBox(width: 5),
                  Flexible(child: Text(pin!)),
                ],
              ),
            ),
        ],
      ),
      actions: [SharePreviewAction(listenForRequests: listenIncomingWebDownloadRequests)],
    );
  }
}
