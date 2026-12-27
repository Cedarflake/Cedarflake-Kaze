import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/model/transfer_issue.dart';

export 'package:localsend_app/model/transfer_issue.dart' show TransferIssue;

typedef TransferFeedback = ({String title, String hint});

extension TransferIssueText on TransferIssue {
  String get description {
    final message = feedback;
    return '${message.title}\n${message.hint}';
  }

  TransferFeedback get feedback {
    final messages = t.failures;
    return switch (this) {
      TransferIssue.unreachable => (title: messages.unreachable, hint: messages.unreachableHint),
      TransferIssue.address => (title: messages.address, hint: messages.addressHint),
      TransferIssue.localAddress => (title: messages.localAddress, hint: messages.localAddressHint),
      TransferIssue.identity => (title: messages.identity, hint: messages.identityHint),
      TransferIssue.timeout => (title: messages.timeout, hint: messages.timeoutHint),
      TransferIssue.interrupted => (title: messages.interrupted, hint: messages.interruptedHint),
      TransferIssue.previousTransfer => (title: messages.busy, hint: messages.busyHint),
      TransferIssue.expired => (title: messages.expired, hint: messages.expiredHint),
      TransferIssue.checksum => (title: messages.checksum, hint: messages.checksumHint),
      TransferIssue.storage => (title: messages.storage, hint: messages.storageHint),
      TransferIssue.save => (title: messages.save, hint: messages.saveHint),
      TransferIssue.unreadable => (title: messages.unreadable, hint: messages.unreadableHint),
      TransferIssue.send => (title: messages.send, hint: messages.sendHint),
      TransferIssue.receive => (title: messages.receive, hint: messages.receiveHint),
      TransferIssue.unconfirmed => (title: messages.unconfirmed, hint: messages.unconfirmedHint),
    };
  }
}
