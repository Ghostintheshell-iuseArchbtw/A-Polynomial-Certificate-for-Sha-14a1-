## Release Notes: Sha Certificate for 14a1 v1.0

### What's included
- `ShaCertificate_Writeup.tex` / `.pdf` — Standalone LaTeX paper
- `Shaproof/ShaCertificate.lean` — Lean 4 formalization (zero sorry)

### What is proven
Conditional on Cassels' theorem (|Sha| is a perfect square) and the BSD-Universal Formula scaling law at k=7, the Tate-Shafarevich group of elliptic curve 14a1 has order |Sha(14a1)| = 1.

### Build
- Lean: `lake exe cache get && lake build`
- LaTeX: `pdflatex ShaCertificate_Writeup.tex`

### Citation
See CITATION.cff. Zenodo DOI will be assigned automatically on release.
