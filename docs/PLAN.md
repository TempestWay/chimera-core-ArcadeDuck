# ArcadeDuck integration

The single guest links the ArcadeDuck adapter and exports its ABI through
waterbox/dispatch.c. The machine setting selects a board. The boot path
checks the selected board against the database entry for the first ZIP.
Additional archives and CHDs are mounted alongside it. Firmware is selected
by board. ArcadeDuck reads its own embedded arcadedb.yaml.

For an update, check the upstream license and notices, the arcade sources
in CMakeLists.txt, the input layouts and the per-board firmware archives.
Verify the flat filesystem adapter and the live NVRAM components, including
save export and initial data import. Test unfamiliar boards separately.
Keep the build pinned to an immutable release commit.

Previous console-specific implementation notes remain in Git history.
