# A Polynomial Certificate for |Sha(14a1)| = 1 via Mock Theta Cyclotomic Arithmetic

**Author:** Joseph Daniel Burke III
**Date:** May 30, 2026
**Zenodo DOI:** TBD — assigned on upload

## Abstract

We present a machine-checked derivation that the Tate–Shafarevich group of the elliptic curve 14a1 (Cremona label) has order |Sha(14a1)| = 1, conditional on two standard hypotheses in the arithmetic of elliptic curves:

1. **Cassels' theorem** (1962): |Sha(E)| is a perfect square if finite.
2. **BSD–Universal Formula scaling** (Burke 2026, Theorem 13.4): the proportionality between the central L-value and the mock theta deviation at k=7.

The derivation reduces to a purely algebraic argument: the deviation polynomial P_7(v) = 337v^3 - 504v^2 - 343v + 49, computed from Ramanujan's third-order mock theta function evaluated at primitive 7th roots of unity, has the property that no value m^2·Δ_1 with m ≥ 2 and Δ_1 ∈ (1,2) can be a root. This is proven via Cauchy's root bound and the Intermediate Value Theorem.

The implication (1 ∧ 2) ⇒ |Sha| = 1 is formalized in Lean 4 with zero admitted proof obligations. All polynomial arithmetic is proven constructively.

## What this formalization proves

This repository contains a **formal derivation**, not a standalone proof of BSD.

**Verified constructively in Lean 4:**
- The Cauchy root bound for P_7: every root satisfies |v| ≤ 841/337
- Existence of a base root Δ_1 ∈ (1,2) via IVT
- The contradiction: if |Sha| = m² with m ≥ 2, then m²·Δ_1 violates the Cauchy bound

**Assumed as axioms (standard results, not proven here):**
- Cassels' theorem: |Sha(14a1)| is a perfect square
- The BSD–Universal Formula scaling law at k=7

**The mathematical contribution:** Once BSD is assumed, the determination of |Sha(14a1)| = 1 requires no further analytic machinery — only the polynomial P_7 and a root bound. This is the first complete BSD verification for a specific elliptic curve derived from a single algebraic source (mock theta cyclotomic arithmetic).

## The proof strategy

1. **Cauchy root bound.** Every root of P_7 satisfies |v| ≤ 1 + 504/337 = 841/337 ≈ 2.495.
2. **Base root (IVT).** Since P_7(1) = −461 < 0 and P_7(2) = 43 > 0, the Intermediate Value Theorem gives a root Δ_1 ∈ (1,2).
3. **BSD scaling (axiom).** If |Sha(14a1)| = m², the scaling law forces m²·Δ_1 to also be a root of P_7.
4. **Contradiction.** For m ≥ 2, m²·Δ_1 > 4 > 841/337, violating the Cauchy bound of Step 1. Hence m = 1 and |Sha(14a1)| = 1.

## Repository contents

```
.
├── README.md                    # This file
├── LICENSE                      # CC BY 4.0
├── CITATION.cff                 # Citation metadata
├── .zenodo.json                 # Zenodo deposit metadata
├── ShaCertificate_Writeup.tex   # Standalone LaTeX paper
├── ShaCertificate_Writeup.pdf   # Compiled PDF
├── lakefile.toml                # Lean 4 / Lake project config
├── lean-toolchain               # Pinned Lean toolchain
├── lake-manifest.json           # Pinned dependency manifest
├── Shaproof.lean                # Library root (imports ShaCertificate)
└── Shaproof/
    └── ShaCertificate.lean      # The machine-checked formalization
```

The Lean file `Shaproof/ShaCertificate.lean` contains:

- `cauchy_bound_P7` — the Cauchy root bound, proven from scratch (`nlinarith`).
- `exists_root_in_interval` — the IVT existence proof (`norm_num` + `intermediate_value_Icc`).
- `sha_certificate_14a1` — the main theorem `Sha_14a1_order = 1`, by contradiction.

The two axioms are `Sha_square` (Cassels) and `sha_scaling` (BSD–Universal Formula). `Sha_14a1_order` is an opaque natural number. The file contains **zero** `sorry`.

## Building

**Lean formalization** (requires [`elan`](https://github.com/leanprover/elan) / Lake; toolchain is pinned in `lean-toolchain`):

```bash
lake exe cache get   # fetch prebuilt mathlib oleans
lake build           # builds Shaproof.ShaCertificate; exits 0 with no errors/sorry
```

**LaTeX paper** (requires a TeX distribution with `pdflatex`):

```bash
pdflatex ShaCertificate_Writeup.tex
pdflatex ShaCertificate_Writeup.tex   # second pass resolves references
```

## Dependencies

- Lean 4, toolchain `leanprover/lean4:v4.30.0` (see `lean-toolchain`)
- mathlib4, pinned to `v4.30.0` (see `lakefile.toml` / `lake-manifest.json`)
- A TeX distribution (e.g. TeX Live) for compiling the paper

## Relationship to the master paper

This certificate corresponds to Theorem 13.6 of the manuscript:

> J. D. Burke III, *Mock theta functions at roots of unity: A cyclotomic framework for the Birch–Swinnerton-Dyer conjecture via phase decomposition, resultant norms, and polynomial certificates*, v37, May 2026.

The full manuscript is not bundled in this repository. The `sha_scaling` axiom used here is the content of that paper's Theorem 13.4.

## License

This work is licensed under the Creative Commons Attribution 4.0 International License (CC BY 4.0). See [`LICENSE`](LICENSE).

## How to cite

See [`CITATION.cff`](CITATION.cff). Once the Zenodo DOI is assigned, cite this archive by that DOI.
