#!/usr/bin/env node
// Architecture ratchet: inspect actual Dart library/part ownership, not path
// names alone. This is intentionally a conservative structural check; reviews
// must also follow the calls and state/permission/transport ownership.
import fs from 'node:fs';
import path from 'node:path';
import {fileURLToPath} from 'node:url';

const posix = path.posix;
const roots = ['app/lib', 'packages/localsend_isolates/lib', 'packages/typed_isolates/lib'];
const app = 'app/lib/';
const isolates = 'packages/localsend_isolates/lib/';
const packages = new Map([
  ['localsend_app', app],
  ['localsend_isolates', isolates],
  ['typed_isolates', 'packages/typed_isolates/lib/'],
]);
const rootDirectory = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '../..');
const baselineFile = path.join(rootDirectory, 'support/docs/architecture-debt.json');

const starts = (value, prefixes) => prefixes.some(prefix => value.startsWith(prefix));
const generated = file => file.includes('/gen/') || /(?:\.mapper|\.g|\.freezed)\.dart$/.test(file)
  || /\/frb_generated(?:\.[\w]+)?\.dart$/.test(file)
  || file.startsWith(isolates + 'rust/');

// These are scoped exceptions, not blanket directory bypasses. Generated Dart
// is checked through its handwritten library/directives, never hand-edited.
const composition = new Set([app + 'config/init.dart', app + 'config/refena.dart', app + 'main.dart']);
const uiHelpers = new Set([app + 'config/theme.dart', app + 'util/system_date_time_formatter.dart']);
const visualFileException = new Map([[app + 'widget/file_thumbnail.dart', 1]]);
const adapterPrefixes = [app + 'util/native/', app + 'service/transport/'];
const runtimeImports = [
  'dart:io', 'dart:ui', 'package:flutter/', 'package:refena/', 'package:refena_flutter/',
  'package:material_ui/', 'package:material_navigation/', 'package:wechat_assets_picker/',
  'package:window_manager/', 'package:tray_manager/', 'package:flutter_displaymode/',
  'package:desktop_drop/', 'package:device_info_plus/', 'package:image_picker/',
  'package:pasteboard/', 'package:open_file/', 'package:photo_manager/',
  'package:url_launcher/', 'package:win32_registry/',
];

function featureLayer(file) {
  return /^app\/lib\/feature\/[^/]+\/(domain|application)\//.exec(file)?.[1];
}

function partOwner(file) {
  return file.startsWith(app+'feature/') ? file.split('/').slice(0,5).join('/') : layer(file);
}

function layer(file) {
  if (composition.has(file)) return 'composition';
  if (uiHelpers.has(file) || starts(file, [app + 'pages/', app + 'widget/', app + 'util/ui/'])) return 'ui';
  if (featureLayer(file) === 'domain') return 'domain';
  if (starts(file, [app + 'provider/', app + 'feature/'])) return 'application';
  if (starts(file, [app + 'service/', app + 'util/native/'])) return 'infrastructure';
  if (file.startsWith(app + 'model/')) return 'domain';
  if (file.startsWith(app)) return 'app-utility';
  if (starts(file, [isolates + 'src/task/', isolates + 'util/'])) return 'isolate-task';
  if (starts(file, [isolates + 'src/isolate/parent/', isolates + 'src/isolate/child/'])) return 'isolate-dispatch';
  return 'shared';
}

function tokenise(source) {
  // Skip Dart comments (including nested block comments) and preserve quoted
  // URIs as a single token, so comments and ordinary strings do not create
  // false call sites or import edges. Handles raw and triple-quoted strings.
  const result = [];
  let i = 0;
  while (i < source.length) {
    if (/\s/.test(source[i])) { i++; continue; }
    if (source.startsWith('//', i)) {
      const end = source.indexOf('\n', i);
      i = end < 0 ? source.length : end + 1;
      continue;
    }
    if (source.startsWith('/*', i)) {
      let depth = 1;
      i += 2;
      while (i < source.length && depth) {
        if (source.startsWith('/*', i)) { depth++; i += 2; }
        else if (source.startsWith('*/', i)) { depth--; i += 2; }
        else i++;
      }
      continue;
    }
    const raw = /[rR]/.test(source[i]) && (source[i + 1] === "'" || source[i + 1] === '"');
    const quoteAt = i + (raw ? 1 : 0);
    const quote = source[quoteAt];
    if (quote === "'" || quote === '"') {
      const delimiter = source.startsWith(quote.repeat(3), quoteAt) ? quote.repeat(3) : quote;
      i = quoteAt + delimiter.length;
      const start = i;
      while (i < source.length && !source.startsWith(delimiter, i)) {
        if (!raw && source[i] === '\\') i += 2;
        else i++;
      }
      result.push({kind: 'string', value: source.slice(start, i)});
      i += delimiter.length;
      continue;
    }
    const word = /^[A-Za-z_$][A-Za-z0-9_$]*/.exec(source.slice(i));
    if (word) { result.push({kind:'word', value:word[0]}); i += word[0].length; continue; }
    result.push({kind:'punctuation', value:source[i++]});
  }
  return result;
}

function directives(tokens) {
  const result = [];
  for (let i = 0; i < tokens.length; i++) {
    const name = tokens[i];
    if (name.kind !== 'word' || !['import','export','part'].includes(name.value)) continue;
    if (name.value === 'part' && tokens[i + 1]?.value === 'of') {
      result.push({kind:'part-of', uri:tokens[i+2]?.kind === 'string' ? tokens[i+2].value : null});
      continue;
    }
    if (tokens[i+1]?.kind !== 'string') continue;
    // Conditional imports/exports can have several URIs; check all branches.
    for (let j = i+1; j < tokens.length && tokens[j].value !== ';'; j++) {
      if (tokens[j].kind === 'string') result.push({
        kind:name.value,
        uri:tokens[j].value,
        only:tokens[j+1]?.value==='show' && tokens[j+3]?.value===';' ? tokens[j+2]?.value : null,
      });
    }
  }
  return result;
}

function resolve(file, uri) {
  if (uri?.startsWith('package:')) {
    const [name, ...rest] = uri.slice(8).split('/');
    return packages.has(name) ? posix.normalize(packages.get(name) + rest.join('/')) : uri;
  }
  if (!uri || uri.includes(':')) return uri;
  return posix.normalize(posix.join(posix.dirname(file), uri));
}

function rawTransport(target) {
  return starts(target, [
    isolates + 'rust/', isolates + 'src/isolate/parent/', isolates + 'src/isolate/child/',
    isolates + 'isolate.dart', isolates + 'transport_contracts.dart', isolates + 'util/rust.dart', isolates + 'util/rust_init.dart',
    isolates + 'util/android_channel.dart', isolates + 'util/network_interfaces.dart',
    isolates + 'util/foreground_service.dart', isolates + 'util/transfer_notification.dart',
    isolates + 'util/show_instance.dart', 'packages/typed_isolates/lib/', 'package:flutter_rust_bridge/',
  ]);
}

// Follow shared values used by domain rules. A selection model used only
// during staging may carry a picker asset, but a decision must not need it.
function featureDomainSources(parsed) {
  const sources = new Set([...parsed.keys()].filter(file => featureLayer(file)==='domain'));
  for (const file of sources) {
    for (const {kind,uri} of parsed.get(file).dirs) {
      if (kind!=='import' && kind!=='export') continue;
      const target = resolve(file,uri);
      if (parsed.has(target) && ['domain','app-utility','shared'].includes(layer(target))) sources.add(target);
    }
  }
  return sources;
}

const reasons = {
  'lower-to-ui': 'Lower layer must not depend on concrete presentation or composition.',
  'domain-to-runtime': 'Domain data must not import application, host or service implementation.',
  'feature-location': 'Place feature code in its domain or application directory. Bind adapters in providers.',
  'feature-to-runtime': 'Bind framework state, effects and host services outside feature rules and use cases.',
  'infra-to-app': 'Infrastructure must receive inputs/ports, not resolve application state.',
  'raw-transport-import': 'Only a native/transport adapter or composition root may access raw worker/FRB/protocol implementation.',
  'platform-plugin-import': 'Raw platform/file/network/storage operation belongs behind an adapter.',
  'task-to-dispatch': 'Isolate task/utility must not reach back into concrete parent/child dispatch.',
  'infra-ref': 'Infrastructure must not hold the application Ref or global scope locator.',
  'infra-global-action': 'Application global actions belong in orchestration, not native infrastructure.',
  'ui-host-lifecycle': 'Share handoff, foreground-transfer lifetime and diagnostics are semantic application commands.',
  'ui-raw-io': 'UI may display visual files, not own filesystem/socket/channel operations.',
  'app-raw-io': 'Application workflow must not perform raw file/socket operations.',
  'ui-critical-reset': 'UI must request explicit reset intent rather than clear persisted settings directly.',
  'ui-session-lifecycle': 'UI should request a session-bound action rather than control live sessions directly.',
  'selection-cross-owner': 'Outbound selection must not directly mutate current receive preview.',
  'generic-server-locator': 'Use narrow operation contracts in place of framework state or a service locator.',
  'part-ownership': 'A handwritten part must belong to its declared library and must not cross a layer.',
};

// A public export is visible to callers of the importing use case. Private
// imports of a shared model stay internal to that model.
function exposedToUseCases(parsed) {
  const visible = new Set([...parsed.keys()].filter(file => featureLayer(file)==='application'));
  for (const file of visible) {
    for (const {kind,uri} of parsed.get(file).dirs) {
      if (kind!=='export' && !(kind==='import' && featureLayer(file)==='application')) continue;
      const target=resolve(file,uri);
      if (parsed.has(target)) visible.add(target);
    }
  }
  return visible;
}

export function scan(sources) {
  const findings = new Map();
  function hit(rule, source, detail, count=1) {
    const key = JSON.stringify([rule,source,detail]);
    const old = findings.get(key);
    findings.set(key,{rule,source,detail,count:(old?.count??0)+count,reason:reasons[rule]});
  }
  const parsed = new Map(), owners = new Map();
  for (const [file, source] of sources) {
    if (generated(file)) continue;
    if (file.startsWith(app+'feature/') && !featureLayer(file)) hit('feature-location',file,'domain/ or application/');
    const tokens = tokenise(source);
    parsed.set(file,{tokens,dirs:directives(tokens)});
  }
  for (const [file,{dirs}] of parsed) {
    for (const d of dirs.filter(d => d.kind==='part')) {
      const target = resolve(file,d.uri);
      if (generated(target)) continue;
      if (!parsed.has(target)) { hit('part-ownership',file,target); continue; }
      if (owners.has(target) && owners.get(target)!==file) hit('part-ownership',target,'multiple libraries');
      owners.set(target,file);
      if (partOwner(target)!==partOwner(file)) hit('part-ownership',target,file);
    }
  }
  const domainSources = featureDomainSources(parsed);
  const exposed = exposedToUseCases(parsed);
  for (const [file,{tokens,dirs}] of parsed) {
    const library=owners.get(file)??file, ownerLayer=layer(library);
    const part=dirs.find(d=>d.kind==='part-of');
    if (part && (!owners.has(file) || (part.uri && resolve(file,part.uri)!==library))) {
      hit('part-ownership',file,part.uri??'named library without matching part');
    }
    const ui=ownerLayer==='ui', application=ownerLayer==='application', infra=ownerLayer==='infrastructure';
    const domainRule = domainSources.has(library);
    const feature = domainRule || featureLayer(library)==='application';
    const lower=domainRule || ['application','infrastructure','domain','app-utility'].includes(ownerLayer);
    for (const d of dirs.filter(d=>d.kind==='import'||d.kind==='export')) {
      const target=resolve(file,d.uri);
      if (!target) continue;
      const targetLayer=layer(target);
      const reexport=d.kind==='export' && exposed.has(library);
      const visible=feature || reexport;
      if ((lower || reexport) && (targetLayer==='ui'||targetLayer==='composition'||target==='package:routerino/routerino.dart')) hit('lower-to-ui',file,target);
      if ((ownerLayer==='domain'||domainRule) && ['application','infrastructure','composition'].includes(targetLayer)) hit('domain-to-runtime',file,target);
      if (visible && (
        starts(target, runtimeImports) ||
        ((application || reexport) && (targetLayer==='infrastructure' || (targetLayer==='application' && !featureLayer(target))))
      )) hit('feature-to-runtime',file,target);
      if (infra && targetLayer==='application') hit('infra-to-app',file,target);
      if (lower || ui || reexport) {
        const transportBinding = library===app+'provider/transport_provider.dart'
          && d.kind==='import' && target===isolates+'isolate.dart' && d.only==='parentIsolateProvider';
        if (rawTransport(target) && !starts(library,adapterPrefixes) && !transportBinding) hit('raw-transport-import',file,target);
      }
      if ((ui||application||visible) && starts(target,[
        'package:permission_handler/','package:shared_preferences/',
        'package:uri_content/','package:network_info_plus/','package:http/',
        'package:file_picker/','package:file_selector/','package:path_provider/',
        'package:connectivity_plus/','package:share_handler/','package:device_apps/',
      ])) hit('platform-plugin-import',file,target);
      if (ownerLayer==='isolate-task' && targetLayer==='isolate-dispatch') hit('task-to-dispatch',file,target);
      if (library===app+'provider/selection/selected_sending_files_provider.dart' && target===app+'provider/receive_history_provider.dart')
        hit('selection-cross-owner',file,target);
    }

    // Tokens exclude comments/string contents. Match explicit high-risk calls
    // rather than every harmless use of a platform value or visual handle.
    const text=tokens.map(t=>t.kind==='string'?'__string__':t.value).join(' ');
    const count=(pattern)=>[...text.matchAll(pattern)].length;
    function calls(rule,detail,pattern,allow=0) {
      const n=count(pattern)-allow;
      if(n>0)hit(rule,file,detail,n);
    }
    if (infra) {
      calls('infra-ref','RefenaScope.defaultRef',/\bRefenaScope \. defaultRef\b/g);
      calls('infra-ref','application Ref parameter/field',/\bRef\s+[A-Za-z_$][\w$]*\b/g);
      calls('infra-global-action','AsyncGlobalAction',/\bextends AsyncGlobalAction\b/g);
    }
    if(ui){
      calls('ui-host-lifecycle','raw selection picker operations',/\b(?:captureCameraPhoto|readLostCameraPhotos|pickAndroidDocumentUris|readFilesAndroid|pickPlatformFiles|pickDirectoryAndroid|readDirectoryAndroid|readClipboardSelection|convertClipboardFile|requestLegacyStoragePermission) \(/g);
      calls('ui-host-lifecycle','raw selection conversion',/\bCrossFileConverters \./g);
      if([app+'util/ui/file_picker.dart',app+'pages/apk_picker_page.dart'].includes(library)) {
        calls('ui-host-lifecycle','picker direct selection mutation',/\b(?:beginImport|AddMessageAction|AddBinaryAction) \(/g);
        calls('ui-host-lifecycle','picker direct selection dispatch',/\b(?:redux|notifier) \( selectedSendingFilesProvider \)/g);
      }
      for(const method of ['beginSend','endSend','promoteToHome','returnToSource','backgroundTransfer'])
        calls('ui-host-lifecycle','AndroidShare.'+method,new RegExp('\\bAndroidShare \\. '+method+' \\(','g'));
      calls('ui-host-lifecycle','ForegroundService.settleStart',/\bForegroundService \. settleStart \(/g);
      calls('ui-host-lifecycle','openFirewallSettings',/\bopenFirewallSettings \(/g);
      calls('ui-critical-reset','persistenceProvider.clear',/\bpersistenceProvider \) \. clear \(/g);
      for(const method of ['startSession','retryFile','cancelSession','closeSession','clearAllSessions','archiveCompletedSessions'])
        calls('ui-session-lifecycle',method,new RegExp('\\bnotifier \\( (?:serverProvider|sendProvider) \\) \\. '+method+' \\(','g'));
      calls('ui-raw-io','File constructor',/\bFile \(/g,visualFileException.get(file)??0);
      calls('ui-raw-io','Directory/Socket/HttpClient/MethodChannel/EventChannel',/\b(?:Directory|Socket|ServerSocket|HttpClient|MethodChannel|EventChannel) \(/g);
    }
    if(application){
      calls('app-raw-io','File/Directory/Socket/HttpClient constructors',/\b(?:File|Directory|Socket|ServerSocket|HttpClient) \(/g);
      calls('app-raw-io','Socket.connect',/\bSocket \. connect \(/g);
    }
    if(feature){
      calls('generic-server-locator','presentation context in feature',/\bBuildContext\b/g);
      calls('generic-server-locator','Ref/global locator',/\b(?:Ref|RefenaScope|refFunc|getStateOrNull)\b/g);
      calls('generic-server-locator','arbitrary setState',/\bsetState\b/g);
    }
    if(library===app+'provider/network/server/server_utils.dart'){
      calls('generic-server-locator','Ref',/\bRef\b/g);
      calls('generic-server-locator','setState declaration',/\bsetState\b/g);
    }
  }
  return [...findings.values()].sort((a,b)=>(a.rule+'|'+a.source+'|'+a.detail).localeCompare(b.rule+'|'+b.source+'|'+b.detail,'en'));
}
function readSources(root) {
  const entries=new Map();
  function walk(dir) {
    for(const item of fs.readdirSync(path.join(root,dir),{withFileTypes:true})) {
      const file=posix.join(dir,item.name);
      if(item.isDirectory()) walk(file);
      else if(item.isFile()&&file.endsWith('.dart')) entries.set(file,fs.readFileSync(path.join(root,file),'utf8'));
    }
  }
  for(const dir of roots)walk(dir);
  return entries;
}
export function compareDebt(actual,baseline) {
  const exactKey=x=>JSON.stringify([x.rule,x.source,x.detail]);
  const existing=new Map(baseline.map(x=>[exactKey(x),x]));
  const found=new Map(actual.map(x=>[exactKey(x),x]));
  const added=actual.filter(x=>x.count>(existing.get(exactKey(x))?.count??0));
  const resolved=baseline.filter(x=>x.count>(found.get(exactKey(x))?.count??0));
  return {added,resolved};
}
function main() {
  const args=new Set(process.argv.slice(2)), actual=scan(readSources(rootDirectory));
  if(args.has('--initialize-baseline')) {
    if(fs.existsSync(baselineFile))throw Error('Baseline already exists; it can only be pruned.');
    fs.writeFileSync(baselineFile,JSON.stringify(actual,null,2)+'\n');
  }
  const baseline=JSON.parse(fs.readFileSync(baselineFile,'utf8'));
  const {added,resolved}=compareDebt(actual,baseline);
  console.log('Architecture: '+actual.length+' outstanding boundary sites ('+actual.reduce((n,x)=>n+x.count,0)+' occurrences).');
  for(const x of added)console.error('NEW '+x.rule+' '+x.source+' -> '+x.detail+' ('+x.count+')');
  for(const x of resolved)console.log('REMOVED/REDUCED '+x.rule+' '+x.source+' -> '+x.detail);
  if(added.length){process.exitCode=1;return;}
  if(args.has('--prune-baseline')){
    fs.writeFileSync(baselineFile,JSON.stringify(actual,null,2)+'\n');
  }else if(resolved.length){
    console.error('Baseline debt decreased: run --prune-baseline after reviewing the fix.');
    process.exitCode=1;
  }
  if(args.has('--strict')&&actual.length){
    for(const x of actual)console.error('OPEN '+x.rule+' '+x.source+' -> '+x.detail);
    process.exitCode=1;
  }
}
if(process.argv[1]&&path.resolve(process.argv[1])===fileURLToPath(import.meta.url))main();
