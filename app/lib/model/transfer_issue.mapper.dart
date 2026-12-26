// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'transfer_issue.dart';

class TransferIssueMapper extends EnumMapper<TransferIssue> {
  TransferIssueMapper._();

  static TransferIssueMapper? _instance;
  static TransferIssueMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = TransferIssueMapper._());
    }
    return _instance!;
  }

  static TransferIssue fromValue(dynamic value) {
    ensureInitialized();
    return MapperContainer.globals.fromValue(value);
  }

  @override
  TransferIssue decode(dynamic value) {
    switch (value) {
      case r'unreachable':
        return TransferIssue.unreachable;
      case r'address':
        return TransferIssue.address;
      case r'localAddress':
        return TransferIssue.localAddress;
      case r'identity':
        return TransferIssue.identity;
      case r'timeout':
        return TransferIssue.timeout;
      case r'interrupted':
        return TransferIssue.interrupted;
      case r'previousTransfer':
        return TransferIssue.previousTransfer;
      case r'expired':
        return TransferIssue.expired;
      case r'checksum':
        return TransferIssue.checksum;
      case r'storage':
        return TransferIssue.storage;
      case r'save':
        return TransferIssue.save;
      case r'unreadable':
        return TransferIssue.unreadable;
      case r'send':
        return TransferIssue.send;
      case r'receive':
        return TransferIssue.receive;
      case r'unconfirmed':
        return TransferIssue.unconfirmed;
      default:
        throw MapperException.unknownEnumValue(value);
    }
  }

  @override
  dynamic encode(TransferIssue self) {
    switch (self) {
      case TransferIssue.unreachable:
        return r'unreachable';
      case TransferIssue.address:
        return r'address';
      case TransferIssue.localAddress:
        return r'localAddress';
      case TransferIssue.identity:
        return r'identity';
      case TransferIssue.timeout:
        return r'timeout';
      case TransferIssue.interrupted:
        return r'interrupted';
      case TransferIssue.previousTransfer:
        return r'previousTransfer';
      case TransferIssue.expired:
        return r'expired';
      case TransferIssue.checksum:
        return r'checksum';
      case TransferIssue.storage:
        return r'storage';
      case TransferIssue.save:
        return r'save';
      case TransferIssue.unreadable:
        return r'unreadable';
      case TransferIssue.send:
        return r'send';
      case TransferIssue.receive:
        return r'receive';
      case TransferIssue.unconfirmed:
        return r'unconfirmed';
    }
  }
}

extension TransferIssueMapperExtension on TransferIssue {
  String toValue() {
    TransferIssueMapper.ensureInitialized();
    return MapperContainer.globals.toValue<TransferIssue>(this) as String;
  }
}
