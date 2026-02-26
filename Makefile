# ============================================================
# Organizational Health Screening Instrument -- Makefile
# ============================================================
#
# Usage:
#   make          -- build PDF with pdflatex (two passes)
#   make latexmk  -- build with latexmk (preferred, handles reruns)
#   make clean    -- remove auxiliary files
#   make distclean -- remove auxiliary files + PDF
#
# Requirements:
#   pdflatex + the standard LaTeX packages listed in preamble.tex
#   (geometry, xcolor, array, booktabs, longtable, ragged2e,
#    amssymb, microtype, parskip, titlesec, fancyhdr, hyperref)
#
# All packages ship with TeX Live (2020+) and MiKTeX.
# ============================================================

MAIN     := main
LATEX    := pdflatex
FLAGS    := -interaction=nonstopmode -halt-on-error
SECTIONS := sections/q1_knowledge.tex \
            sections/q2_process.tex \
            sections/q3_resources.tex \
            sections/q4_leadership.tex \
            sections/q5_culture.tex \
            sections/q6_information.tex \
            sections/q7_implementation.tex \
            sections/q8_impairment.tex \
            sections/revision_notes.tex

# ---- Default target -------------------------------------------
.PHONY: all
all: $(MAIN).pdf

$(MAIN).pdf: $(MAIN).tex preamble.tex $(SECTIONS)
	$(LATEX) $(FLAGS) $(MAIN).tex
	$(LATEX) $(FLAGS) $(MAIN).tex   # second pass for cross-references

# ---- latexmk (recommended) ------------------------------------
.PHONY: latexmk
latexmk:
	latexmk -pdf -interaction=nonstopmode $(MAIN).tex

# ---- Continuous preview (requires latexmk + a PDF viewer) -----
.PHONY: watch
watch:
	latexmk -pdf -pvc -interaction=nonstopmode $(MAIN).tex

# ---- Cleanup --------------------------------------------------
AUX_EXTS := aux log out toc lof lot fdb_latexmk fls synctex.gz \
            4tc idv lg tmp xref

.PHONY: clean
clean:
	$(foreach ext,$(AUX_EXTS),$(RM) $(MAIN).$(ext);)

.PHONY: distclean
distclean: clean
	$(RM) $(MAIN).pdf
