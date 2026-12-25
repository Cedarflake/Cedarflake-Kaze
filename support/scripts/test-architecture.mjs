import assert from 'node:assert/strict';
import test from 'node:test';
import {scan, compareDebt} from './check-architecture.mjs';

function sites(entries) {
  return scan(new Map(Object.entries(entries)));
}
const app='app/lib/';

test('recognizes absolute and relative conditional imports and export edges', () => {
  const result=sites({
    [app+'provider/demo.dart']: "import '../pages/demo.dart'; export 'package:localsend_app/widget/control.dart';",
    [app+'pages/demo.dart']: "import 'package:localsend_isolates/model/device.dart' if (dart.library.io) 'package:localsend_isolates/rust/api/filename.dart';",
    [app+'widget/control.dart']: 'class Control {}',
  });
  assert(result.some(x=>x.rule==='lower-to-ui'&&x.detail===app+'pages/demo.dart'));
  assert(result.some(x=>x.rule==='lower-to-ui'&&x.detail===app+'widget/control.dart'));
  assert(result.some(x=>x.rule==='raw-transport-import'&&x.source===app+'pages/demo.dart'));
});

test('checks calls inside handwritten parts under their owning layer', () => {
  const result=sites({
    [app+'pages/tabs/panel.dart']: "part 'share.dart'; part 'panel.mapper.dart';",
    [app+'pages/tabs/share.dart']: "part of 'panel.dart'; Future<void> send() async { await AndroidShare.beginSend(); await ForegroundService.settleStart(); }",
    [app+'pages/tabs/panel.mapper.dart']: 'part of "panel.dart"; // generated',
  });
  assert.deepEqual(result.map(x=>[x.rule,x.source,x.detail]),[
    ['ui-host-lifecycle',app+'pages/tabs/share.dart','AndroidShare.beginSend'],
    ['ui-host-lifecycle',app+'pages/tabs/share.dart','ForegroundService.settleStart'],
  ]);
});

test('rejects a part that changes layer or has no declared owning library', () => {
  const result=sites({
    [app+'pages/panel.dart']: "part '../util/native/part.dart';",
    [app+'util/native/part.dart']: "part of '../pages/panel.dart';",
    [app+'pages/orphan.dart']: "part of 'other.dart';",
  });
  assert(result.some(x=>x.rule==='part-ownership'&&x.source===app+'util/native/part.dart'));
  assert(result.some(x=>x.rule==='part-ownership'&&x.source===app+'pages/orphan.dart'));
});

test('detects task reversal via relative URI and service locator/cross-layer imports', () => {
  const result=sites({
    'packages/localsend_isolates/lib/src/task/discovery/discovery.dart': "import '../../isolate/child/sync_provider.dart';",
    [app+'service/network/service.dart']: "import '../../provider/settings_provider.dart'; void run(Ref ref) {}",
    [app+'util/native/native.dart']: 'void run() { RefenaScope.defaultRef.read(settingsProvider); }',
  });
  assert(result.some(x=>x.rule==='task-to-dispatch'));
  assert(result.some(x=>x.rule==='infra-to-app'));
  assert.equal(result.filter(x=>x.rule==='infra-ref').length,2);
});

test('allows visual file rendering, pure models, native adapter and root composition', () => {
  assert.deepEqual(sites({
    [app+'widget/file_thumbnail.dart']: "import 'dart:io'; Widget render(String p) => Image.file(File(p));",
    [app+'model/persistence/value.dart']: "import 'package:localsend_isolates/model/device.dart';",
    [app+'util/native/filename.dart']: "import 'package:localsend_isolates/rust/api/filename.dart';",
    [app+'config/init.dart']: "import 'package:localsend_isolates/isolate.dart'; import '../pages/home.dart';",
  }),[]);
  const duplicate=sites({[app+'widget/file_thumbnail.dart']:'void read(String p) { File(p); File(p); }'});
  assert.equal(duplicate[0].count,1);
});

test('ordinary strings, comments and generated parts do not hide or create violations', () => {
  assert.deepEqual(sites({
    [app+'pages/demo.dart']: "/* import 'package:localsend_isolates/isolate.dart'; /* nested */ */ const text = r'AndroidShare.beginSend()'; // File('x')",
  }),[]);
  assert(sites({[app+'pages/demo.dart']:'// harmless\nvoid reset() { context.read(persistenceProvider).clear(); }'}).some(x=>x.rule==='ui-critical-reset'));
});

test('debt ratchet detects an additional occurrence, a new destination, and a removed entry', () => {
  const initial=sites({[app+'pages/share.dart']:'void send() { AndroidShare.beginSend(); AndroidShare.endSend(); }'});
  const later=sites({[app+'pages/share.dart']:'void send() { AndroidShare.beginSend(); AndroidShare.beginSend(); AndroidShare.promoteToHome(); }'});
  const {added,resolved}=compareDebt(later,initial);
  assert.deepEqual(added.map(x=>[x.detail,x.count]),[['AndroidShare.beginSend',2],['AndroidShare.promoteToHome',1]]);
  assert.deepEqual(resolved.map(x=>x.detail),['AndroidShare.endSend']);
  assert.deepEqual(compareDebt(initial,initial),{added:[],resolved:[]});
});

test('only the transport binding can compose the parent dispatcher, not raw commands or other app callers', () => {
  const result = sites({
    [app+'provider/transport_provider.dart']: "import 'package:localsend_isolates/isolate.dart' show parentIsolateProvider; import 'package:localsend_isolates/rust/api/http.dart'; import 'package:localsend_isolates/isolate.dart';",
    [app+'provider/other.dart']: "import 'package:localsend_isolates/src/isolate/parent/parent_isolate_provider.dart';",
  });
  assert.deepEqual(result.map(x=>[x.rule,x.source,x.detail]),[
    ['raw-transport-import',app+'provider/other.dart','packages/localsend_isolates/lib/src/isolate/parent/parent_isolate_provider.dart'],
    ['raw-transport-import',app+'provider/transport_provider.dart','packages/localsend_isolates/lib/isolate.dart'],
    ['raw-transport-import',app+'provider/transport_provider.dart','packages/localsend_isolates/lib/rust/api/http.dart'],
  ]);
  assert(result.every(x=>x.count===1));
});

test('new semantic workflows cannot reintroduce application Ref or universal state mutation', () => {
  const result = sites({
    [app+'feature/transfer/incoming_receive_workflow.dart']: 'class Workflow { final Ref ref; void accept() => server.setState(next); }',
    [app+'feature/transfer/server_session_owner.dart']: 'class Owner { final Object Function() _readState; final void Function(Object) _writeState; void finish() => _writeState(next); }',
  });
  assert.deepEqual(result.map(x=>[x.rule,x.detail]), [
    ['generic-server-locator','arbitrary setState'],
    ['generic-server-locator','Ref/global locator'],
  ]);
});
test('share and installed-application plugins stay behind host adapters', () => {
  const result=sites({
    [app+'feature/workspace/share.dart']: "import 'package:share_handler/share_handler.dart';",
    [app+'pages/apk.dart']: "import 'package:device_apps/device_apps.dart';",
    [app+'util/native/share.dart']: "import 'package:share_handler/share_handler.dart';",
  });
  assert.deepEqual(result.map(x=>x.rule), ['platform-plugin-import','platform-plugin-import']);
});
test('picker UI can present a visual prompt, but cannot own host operations, conversion or selection mutation', () => {
  const result=sites({
    [app+'util/ui/file_picker.dart']: 'void pick() { native.pickAndroidDocumentUris(); requestLegacyStoragePermission(); CrossFileConverters.convertXFile(file); ref.redux(selectedSendingFilesProvider).dispatch(AddFilesAction()); }',
    [app+'pages/apk_picker_page.dart']: 'void add() => CrossFileConverters.convertApplication(app);',
    [app+'feature/selection/selection_picker_workflow.dart']: 'class Workflow { final Ref ref; final BuildContext context; }',
    [app+'util/ui/media_prompt.dart']: 'Future<List<PickedFile>> prompt(BuildContext context) async => pickedAssetFiles(await AssetPicker.pickAssets(context));',
    [app+'util/native/selection_picker_host.dart']: 'void pick() => native.pickAndroidDocumentUris();',
  });
  assert.deepEqual(result.map(x=>[x.rule,x.detail,x.count]), [
    ['generic-server-locator','presentation context in selection workflow',1],
    ['generic-server-locator','Ref/global locator',1],
    ['ui-host-lifecycle','raw selection conversion',1],
    ['ui-host-lifecycle','picker direct selection dispatch',1],
    ['ui-host-lifecycle','picker direct selection mutation',1],
    ['ui-host-lifecycle','raw selection conversion',1],
    ['ui-host-lifecycle','raw selection picker operations',2],
  ]);
});
