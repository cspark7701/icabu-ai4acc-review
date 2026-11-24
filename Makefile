# Build with pdflatex; bibliography processing is enabled by the LaTeX source.
.DEFAULT_GOAL := all

MANUSCRIPT ?= manuscript
BUILD_DIR ?= build
PDFLATEX ?= pdflatex
BIBTEX ?= bibtex
LATEX_FLAGS := -interaction=nonstopmode -halt-on-error -file-line-error

.PHONY: all pdf clean help

all: pdf

# Run the full sequence so changes to citations and cross-references settle.
pdf:
	@test -f "$(MANUSCRIPT).tex" || { printf 'Missing source: %s.tex\n' "$(MANUSCRIPT)" >&2; exit 1; }
	mkdir -p "$(BUILD_DIR)"
	$(PDFLATEX) $(LATEX_FLAGS) -output-directory="$(BUILD_DIR)" "$(MANUSCRIPT).tex"
	@if grep -Fq '\bibdata{' "$(BUILD_DIR)/$(MANUSCRIPT).aux"; then \
		$(BIBTEX) "$(BUILD_DIR)/$(MANUSCRIPT)"; \
	fi
	$(PDFLATEX) $(LATEX_FLAGS) -output-directory="$(BUILD_DIR)" "$(MANUSCRIPT).tex"
	$(PDFLATEX) $(LATEX_FLAGS) -output-directory="$(BUILD_DIR)" "$(MANUSCRIPT).tex"
	@printf '\nPDF: %s/%s.pdf\n' "$(BUILD_DIR)" "$(MANUSCRIPT)"

# Keep the PDF and remove only known auxiliary files for this manuscript.
clean:
	rm -f $(foreach ext,aux bbl blg log out toc lof lot fls fdb_latexmk synctex.gz,"$(BUILD_DIR)/$(MANUSCRIPT).$(ext)")

help:
	@printf '%s\n' \
		'make          Build build/manuscript.pdf with pdflatex and BibTeX.' \
		'make clean    Remove auxiliary files; preserve the PDF.' \
		'make MANUSCRIPT=other BUILD_DIR=build   Build other.tex.'
