# 2026-12-11 — Beads Dolt sync rollout

Status: locked. Beads: RockyRoadImport-zuu, RockyRoadImport-q4j.

GrilleDS-proven model applied: Dolt remote (`refs/dolt/data`, git+https) is the
task-sync channel between Andrew's machine (muse-ember) and the Muse VM
(muse-vm); `.beads/issues.jsonl` is a passive export. bd pinned 1.4.0
(schema v74), per-machine actor/node_id, claim protocol in CLAUDE.md.

- muse-vm-beads GitHub App installed; ruleset "Muse VM Beads Rules" fences
  main/dev (bypass Repository admin); App push to dev verified rejected.
- Ember migrated store v66→v74 with outside-repo backup, memories empty
  pre-seed, seeded `refs/dolt/data` via standalone dolt (Windows embedded
  push fails; wrapper `scripts/bd-sync.ps1`, short-path copy fallback when
  sandbox-owned fslock blocks the real-user process).
- VM bootstrapped fresh from seeded remote, stats matched (52).
- Canary RockyRoadImport-q4j round-trip verified both directions; closed.
- No scheduled sync: sync at job/session start, after claim/close, session end.
