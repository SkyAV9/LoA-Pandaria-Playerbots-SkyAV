# Custom fixes on top of 1LineAtaTime's playerbot branch

This branch (`skyav-custom`) is `playerbot` plus our own changes, one commit each, so any of them can be reverted on its own (`git revert <commit>`).

- **Code fixes**: commits touching `src/` and `modules/` (C1, C9, C12, C15 and the Sale Pending mail). They take effect in a build of this branch.
- **Database fixes**: `world/apply/Dxx_*.sql` with a matching `world/revert/Dxx_*_revert.sql`. The combined `world/custom-fixes_apply.sql`, `custom-fixes_revert.sql` and `custom-fixes_check.sql` are what gets run on the server (MySQL only, world server stopped); the `.bat` launchers that run them come with the zips and are not kept here.

These files live outside `sql/` so the worldserver's database updater never runs them on its own.

Each fix is described in the MoP Server issue tracker under its ID.
