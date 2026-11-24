# Review Paper Tasks

Status: first draft revised 2026-11-25. No simulations, training or experiments
are required for this paper.

## Ordered Task List

1. [ ] **Complete the Korean survey.** Contact or search PAL (PLS-II, PAL-XFEL,
   Korea-4GSR), KOMAC, IBS (RAON), KAERI, KIRAMS and medical-accelerator groups
   for published AI/ML work not yet included. Acceptance: every row of the Korean-study table
   cites a verified primary source; unpublished leads remain TODOs.
2. [ ] **Finish the reference audit.**
   - [x] Verify the 2021 KOMAC injector-model paper against the publisher.
   - [x] Resolve the 2023 LEBT authors, pages (647–653) and DOI.
   - [x] Add the 2025 DTQ and T-CVAE anomaly-detection journal papers.
   - [x] Confirm the Park–Suk–Chung issue year as 2026.
   - [x] Replace the Osprey preprint with its 2026 journal publication.
   - [x] Check THPL030: JACoW labels it unpublished; exclude it as a
     proceedings citation.
   - [ ] Locate released LINAC2026 RAON papers MOPO062 and THPO059.
   - [x] Recheck the PAL-XFEL publisher record and its 2026 correction;
     cite the corrected study and record the transport-model issue.
   - Evidence and retrieval limitations: `provenance/sources.json`,
     `revision_audit`.
3. [ ] **Record the event outcomes.** Attendance and affiliations, number of
   teams, final leaderboard (export from the W&B project, without credentials),
   awards and feedback. Acceptance: Section 3.5 filled from records, with
   participant results kept separate from organizer reference results.
4. [ ] **Confirm authorship and acknowledgments.** Co-authors (for example
   T. Hellert, KOMAC hosts), acknowledgments and funding.
5. [ ] **Check permissions for figures and names.** Event photos, if used, and
   naming of participants or teams.
6. [ ] **Finalize the observations and outlook** after tasks
   1-3; have facility contacts check the statements about their work.
7. [ ] **Format for JKPS.** Apply the journal template, length limits and the
   ICABU 2026 special-issue guidelines (submission deadline listed as
   31 December 2026; confirm). Run `make` and check warnings.
8. [ ] **Journal-fit check.** If reviewed under the workspace rules, reviewers
   recommend 5 journals from `../journal_recommendations/`; the intended venue
   is the JKPS ICABU 2026 special issue.

## Simulation Requirements

| Task | New simulations? | Notes |
| --- | --- | --- |
| 1-8 | No | Literature, records, writing and formatting only. |

## First Revision Evidence

The first revision preserves the three-part structure, removes unsupported
facility rankings, and separates organizer tests from participant outcomes.
Inspection of the environment, controllers, evaluation code and participant
notebook establishes that the benchmark uses an analytic response matrix,
the Track 2 reference is hand-coded feedback, and the fixed GP reference
uses zero exploration weight. Scores are transcribed, not rerun. A full
controller-comparison study is outside this literature revision.

Task 00 does not apply to this literature/event review; no Task 00 file or
study worktrees were created. No simulations, training or physical experiments
were performed. Completion of the first revision does not complete the survey
or event-outcome tasks above.

## Build Check (2026-11-25)

`make` and `make all` could not start because the command sandbox returned
`bwrap: loopback: Failed RTM_NEWADDR: Operation not permitted`.
`bibtex /tmp/manuscript` returned the same infrastructure error.
A separate pdflatex check to `/tmp` compiled the revised text successfully;
the initially overfull commit-hash line was shortened. Citation warnings
remain in this temporary PDF because BibTeX could not run. All source citation
keys resolve to unique bibliography entries, and `git diff --check` passes.
The author subsequently ran `make` successfully on the workstation. The final
log records 13 pages in `build/manuscript.pdf`. The auxiliary file records the
introduction as Section 1 and resolves all 26 cited keys. BibTeX used
`references.bib` with `unsrt.bst`. The final logs contain no citation,
cross-reference, bibliography, or overfull-box warnings.
