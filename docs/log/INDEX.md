# Build log index

Append-only record of closed and paused milestones. Every material fact lands here — set-up,
verification, surprises, dead ends — stated once and tightly. A paused entry records where the work
stands and what resumes it. Planning docs stay clean: decisions, status, and pointers here only.

| Date | Milestone | Beads |
|---|---|---|
| 2026-09-30 | Partial migration: triage, restructure, tagging, scripts, lessons (steps 1–5) | — |
| 2026-09-30 | Migration done: beads, contract, archive (steps 6–8) | RockyRoadImport-ngd, RockyRoadImport-wxl, RockyRoadImport-9im, RockyRoadImport-df9 |
| 2026-10-01 | MusicXML Phases 1–2: export survey + core entry, hammer-on patch, tests | RockyRoadImport-e6d, RockyRoadImport-ic6 |
| 2026-10-01 | MusicXML Phases 4–5: tab wiring, dead-note workaround, limits surfacing | RockyRoadImport-e86, RockyRoadImport-l1i |
| 2026-10-01 | MusicXML real-file test surfaces staff-index bug, fixed | RockyRoadImport-3yj |
| 2026-10-01 | MusicXML: lyrics decisions, ic6 closed, alphaTab fork fix prepared | RockyRoadImport-0fx, RockyRoadImport-msr, RockyRoadImport-ic6 |
| 2026-10-02 | MusicXML Phase 6: hand-authored fixture, XML-to-Score test green | RockyRoadImport-1mi |
| 2026-10-03 | MusicXML msr patch + fork prep, vocals-consumer bead, 2 lessons | RockyRoadImport-msr, RockyRoadImport-m2g |
| 2026-10-03 | MusicXML vocals consumer built, tested, bead closed, 1 lesson | RockyRoadImport-m2g |
| 2026-10-03 | MusicXML msr gap close-out verified, upstream deferred to workstream end | RockyRoadImport-msr |
| 2026-10-03 | MusicXML piano scoped + sequenced (Phase 8), repeats bug filed | RockyRoadImport-0fx, RockyRoadImport-ngd, RockyRoadImport-3sp, RockyRoadImport-aio |
| 2026-10-04 | MusicXML piano detection + gate, grand-staff fixture, 52 tests green | RockyRoadImport-ngd.2 |
| 2026-10-04 | MusicXML piano note mapping implemented + tests written, verification pending (no shell in sandbox); MIDI hand-split follow-up filed | RockyRoadImport-ngd.3, RockyRoadImport-hnd |
| 2026-10-09 | Piano library survey: 69 .mxl files mapped to ngd.3–ngd.6/3sp attributes, bead notes appended; gaps are pedal-change, damper-pedal sound, 1-/3-staff fixtures | RockyRoadImport-ngd.3, RockyRoadImport-ngd.4, RockyRoadImport-ngd.5, RockyRoadImport-ngd.6, RockyRoadImport-3sp |
| 2026-10-09 | MusicXML piano note mapping verified on 2 real files, bead closed, ngd.4/ngd.5 unblocked | RockyRoadImport-ngd.3 |
| 2026-10-09 | MusicXML piano dynamics: velocity table + cross-staff patch, 64 tests green, bead started; lessons split | RockyRoadImport-ngd.4 |
| 2026-10-09 | MusicXML piano output: keys.json merge + shared song.json builder, 69 tests green, 1 lesson; bead uncommitted, still blocked on ngd.4/ngd.5 | RockyRoadImport-ngd.6 |
| 2026-10-09 | MusicXML piano dynamics bead closed: per-mark split verified on moonlight 3rd (throwaway 6/6), ngd.6 wiring landed | RockyRoadImport-ngd.4 |
| 2026-10-09 | MusicXML piano pedal: SustainActive timeline, cross-bar stop patch, 4 tests green, 1 lesson; bead left open | RockyRoadImport-ngd.5 |
| 2026-10-10 | Score repeats/voltas played out in performance order, 76 tests green, 1 lesson, 69-file sweep clean | RockyRoadImport-3sp |
| 2026-10-10 | MusicXML docs pass + ngd piano audit: tie-across-repeat fix, GP/MusicXML status gates, 77 tests green, 1 lesson | RockyRoadImport-tak |
| 2026-10-10 | MusicXML piano umbrella closed: all 6 children done, audit fixes landed in 4074aa9 | RockyRoadImport-ngd |
| 2026-10-10 | MusicXML piano shared dynamics marks across staves, 79 tests green, 69-file sweep, 1 lesson | RockyRoadImport-dej |
| 2026-10-10 | alphaTab upstream recheck: ic6/pedal fixed on develop, 2 issues left (dynamics bug, syllabic feature), issue-first process | RockyRoadImport-aio |
| 2026-10-10 | MusicXML tab status trimmed to only actionable info (blank on clean parse); README format list stopped singling out MusicXML's keys.json detail; alphaTab's MusicXML slap/pop/harmonic gap reconfirmed unpatched | RockyRoadImport-we6 |
| 2026-10-31 | React migration closed: SongConverter on React Aria, src/ui extraction-ready, lints in build, human A/B check passed; plan archived | RockyRoadImport-74l |
| 2026-11-01 | Error and status copy audit: one `Couldn't …: reason.` voice in `messages.ts`, real plurals, source-scan test | RockyRoadImport-jmf |
| 2026-11-01 | alphaTab #2979 fixed upstream (in 1.9.0, display per staff, playback part-wide); #2980 syllabic reply drafted around GP's in-band `-` convention | RockyRoadImport-aio |
| 2026-11-01 | alphaTab 1.9.0: patch cut to the syllabic hunk, dej dynamics timeline retired for beat.dynamics, old/new sweep notes | RockyRoadImport-xdv |
| 2026-12-11 | Beads Dolt sync rollout locked: App + ruleset, Ember seed, VM bootstrap, canary round-trip | RockyRoadImport-zuu, RockyRoadImport-q4j |
