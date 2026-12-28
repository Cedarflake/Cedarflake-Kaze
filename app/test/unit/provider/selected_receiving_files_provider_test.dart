import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/provider/selection/selected_receiving_files_provider.dart';
import 'package:refena_flutter/refena_flutter.dart';

void main() {
  test('receive batch renames keep folders and the exact leaf extension', () {
    const names = {
      'readme': 'docs.v1/README',
      'photo': 'Archive/Album/Photo.JPG',
      'hidden': 'profile/.bashrc',
      'settings': 'profile/.config.JSON',
      'windows': r'work.v2\reports\2026.PDF',
    };
    final service = Notifier.test(notifier: SelectedReceivingFilesNotifier(), initialState: names);
    service.notifier.applyCounter(prefix: 'file-', padZero: false, sortFirst: false);
    expect(service.state, {
      'readme': 'docs.v1/file-1',
      'photo': 'Archive/Album/file-2.JPG',
      'hidden': 'profile/file-3',
      'settings': 'profile/file-4.JSON',
      'windows': r'work.v2\reports\file-5.PDF',
    });

    service.notifier.applyRandom();
    expect(service.state['readme'], matches(RegExp(r'^docs\.v1/[a-f0-9-]{36}$')));
    expect(service.state['photo'], matches(RegExp(r'^Archive/Album/[a-f0-9-]{36}\.JPG$')));
  });

  test('pads counters to the width of the file count', () {
    final service = Notifier.test(
      notifier: SelectedReceivingFilesNotifier(),
      initialState: {for (var i = 0; i < 12; i++) '$i': 'original-$i.txt'},
    );

    service.notifier.applyCounter(prefix: 'file-', padZero: true, sortFirst: false);

    expect(service.state.values, [
      'file-01.txt',
      'file-02.txt',
      'file-03.txt',
      'file-04.txt',
      'file-05.txt',
      'file-06.txt',
      'file-07.txt',
      'file-08.txt',
      'file-09.txt',
      'file-10.txt',
      'file-11.txt',
      'file-12.txt',
    ]);
  });
}
