# AI for Accelerators: Review and Korean Activities (ICABU 2026)

Working title: **Artificial Intelligence for Particle Accelerators: A Review
with Applications in the Korean Accelerator Community and Report of the 2026 AI
Tutorial and Mini-Hackathon**.

## Purpose and Structure

A review paper for the ICABU 2026 special issue of the Journal of the Korean
Physical Society (JKPS). It has three parts:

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

First draft (2026-11-25), about 3,500 words, 11 pages in the generic article
layout. Red `TODO` marks in the PDF show missing or unverified items: the
completeness of the Korean survey, several KOMAC papers awaiting author
verification, the RAON proceeding's public status, and the event outcomes
(attendance, teams, final leaderboard). See [tasks/README.md](tasks/README.md).

## Sources

- References: only entries verified on 2026-11-25 are cited; see
  `provenance/sources.json`. Unverified leads are tracked as tasks.
- Event material: `/home/cspark/Work/schools/ai4acc-mini-hackathon` at commit
  `0c1a1dd359f1889790f5317291ca49cfb0c1933d` (clean). Table 3 and Figure 2 are
  organizer pre-event results, not participant results.
- Figures in `figures/` are copies of the hackathon images, with hashes in
  `provenance/sources.json`.
- No RAON-confidential data is used. RAON work is described only through
  its LINAC2026 contribution, pending confirmation that it is public.

## Files

- [Manuscript source](manuscript.tex)
- [Bibliography](references.bib)
- [Tasks](tasks/README.md)
- [Build rules](Makefile)

## Build

Run `make` from this directory to produce `build/manuscript.pdf` using pdflatex
and BibTeX. The current layout is generic; switch to the JKPS template before
submission.

## Authorship

Chong Shik Park (Korea University). Co-authors (for example the Lecture 2
lecturer and the hosts) are to be confirmed by the author.
