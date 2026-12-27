# Task services

Task services own transfer operations and platform adapters. They may call
native bindings and utility functions, but must not dispatch isolate tasks or
events, import the child entry point, hold a parent UI session or select a route.

The server child receives typed commands and invokes the HTTP service and
the receive session coordinator. Receive storage is split by responsibility
under `server/storage/`: name and path policy, private target ownership,
per-file attempt queue, platform-publication lease and actual publication.
The `server/file_saver.dart` entry point only re-exports the established
storage APIs. Never create a second cleanup or path policy at an isolate or
UI caller.

Test the owner of a behavior in `test/task/`. Preserve exact identity,
writer release, grant, acknowledgement and ownership boundaries during
moves. Keep platform-mocked, native-loopback and real-device checks distinct.
