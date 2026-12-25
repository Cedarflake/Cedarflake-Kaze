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
