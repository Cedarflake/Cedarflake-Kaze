import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/widget/dialogs/transfer_steps.dart';
import 'package:localsend_app/widget/web_download_requests.dart';
import 'package:localsend_app/widget/workspace_surface.dart';
import 'package:material_symbols_icons/symbols.dart';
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
    final code = ClipRRect(
      key: const ValueKey('share-qr-code'),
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
    );

    Widget summary({required bool paired}) => TransferForm(
      title: Text(t.dialogs.qr.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 12,
        crossAxisAlignment: paired ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          if (!paired) code,
          SelectableText(label ?? data, textDirection: TextDirection.ltr, textAlign: paired ? TextAlign.start : TextAlign.center),
          if (pin != null)
            Row(
              mainAxisAlignment: paired ? MainAxisAlignment.start : MainAxisAlignment.center,
              spacing: 8,
              children: [
                const Icon(Symbols.key_rounded),
                Flexible(child: Text(pin!)),
              ],
            ),
        ],
      ),
      actions: [SharePreviewAction(listenForRequests: listenIncomingWebDownloadRequests)],
    );
    if (!TransferSteps.inSheetOf(context)) return summary(paired: false);
    return LayoutBuilder(
      builder: (context, bounds) {
        if (!CompactTransferColumns.fits(context, bounds.maxWidth)) return summary(paired: false);
        // Keep all four quiet zones visible independently of the address and the request button.
        return CompactTransferColumns(
          start: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 0, 12),
            child: Center(
              heightFactor: 1,
              child: FittedBox(fit: BoxFit.scaleDown, child: code),
            ),
          ),
          end: SizedBox(height: bounds.maxHeight.clamp(0.0, 256.0), child: summary(paired: true)),
        );
      },
    );
  }
}
