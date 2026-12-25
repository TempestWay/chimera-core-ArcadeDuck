# Building ArcadeDuck 1.0.0

Use the GitHub Actions workflow in .github/workflows/chimera.yml. It checks
out the emulator and dependencies at their gitlinks and obtains the miniBox
submodule from Chimera 414da0c9. It builds Mesa, applies patches-arcade to
the pristine emulator, builds core.wbx, checks the guest and packages it.
Download the ArcadeDuck-1.0.0 artifact from the successful run.

Only the emulator sources and package metadata belong in the repository.
Keep games and firmware outside it. Local smoke test with Python 3 and PyYAML:

    waterbox/tests/run-frontend.sh /path/to/chimera-run /path/to/arcadeduck.chimeraCore /path/to/roms

The test uses tekken2.zip and namcoc76.zip and writes the project, frame
and metadata under waterbox/tests/work. Use the 12 December frontend only.
