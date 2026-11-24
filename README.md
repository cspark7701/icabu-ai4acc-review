# AI for Accelerators: Review and Korean Activities (ICABU 2026)

Working title: **Artificial Intelligence for Particle Accelerators: A Review
with Applications in the Korean Accelerator Community and Report of the 2026 AI
Tutorial and Mini-Hackathon**.

## Purpose and Structure

A review paper for the ICABU 2026 special issue of the Journal of the Korean
Physical Society (JKPS). An introduction establishes the motivation, scope and
organization, followed by three main parts:

1. **Review of AI applications for particle accelerators:** surrogates,
   Bayesian optimization, reinforcement learning, virtual diagnostics and
   phase-space reconstruction, anomaly detection, physics-informed and
   differentiable modeling, agentic AI, and common challenges.
2. **AI activities in the Korean accelerator community:** published work at
   KOMAC, PAL (PAL-XFEL, Korea-4GSR) and RAON, with a summary table.
3. **AI Tutorial Session and Mini-Hackathon, 19 November 2026 (KOMAC/KAERI):**
   program, beam-orbit-alignment benchmark, reference controllers, the
   organizers' AI-agent tests, outcomes and lessons.

## Status

Revised working draft (2026-11-25). The requested order is preserved:
international AI applications, Korean accelerator studies, then the
19 November tutorial and mini-hackathon. Korean cases now distinguish
simulation, beam measurements and equipment-signal analysis. Three verified
KOMAC journal papers were added; the 2023 LEBT metadata and the overview
publication year were corrected, and Osprey now cites its published article.
Unverified proceedings claims are excluded from the published-study table.

The Korean survey remains selective. Participant attendance, team counts,
leaderboard and feedback still need event records. Red TODOs mark these gaps,
public RAON proceedings, and authorship/funding inputs.

## Sources

- References: publisher checks and inherited verification are distinguished in
  `provenance/sources.json` under `revision_audit`. Unverified leads are tracked
  as tasks and excluded from scientific conclusions.
- Event material: `/home/cspark/Work/schools/ai4acc-mini-hackathon` at commit
  `0c1a1dd359f1889790f5317291ca49cfb0c1933d` (clean). The reference-controller table and trajectory figure are
  organizer pre-event results, not participant results.
- Figures in `figures/` are copies of the hackathon images, with hashes in
  `provenance/sources.json`.
- No RAON-confidential data is used. A public RAON conference listing was
  located, but the draft makes no result claims pending a published paper.
- The benchmark is synthetic response-matrix transport. Track 2's supplied
  reference is hand-coded feedback; Track 3 uses a fixed GP with zero
  exploration weight. The paper keeps track labels separate from algorithms.
- No new benchmark runs were performed. Scores are transcribed organizer
  summaries, and are not participant outcomes or repeated training trials.

## Files

- [Manuscript source](manuscript.tex)
- [Bibliography](references.bib)
- [Tasks](tasks/README.md)
- [Build rules](Makefile)

## Build

Run `make` from this directory to produce `build/manuscript.pdf` using pdflatex
and BibTeX. The current layout is generic; switch to the JKPS template before
submission.

The full rebuild is currently blocked by a command-sandbox infrastructure
error. A pdflatex-only check in `/tmp` succeeds, but cannot resolve citations
without BibTeX. **`build/manuscript.pdf` is still the previous draft.**
See the build-check record in `tasks/README.md`.

## Authorship

Chong Shik Park (Korea University). Co-authors (for example the Lecture 2
lecturer and the hosts) are to be confirmed by the author.
