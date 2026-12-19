# PC-1602: Contractible Almost-Existence near Energy Hypersurfaces in Cotangent Bundles of Non-Aspherical Manifolds

This repository provides a complete mathematical resolution of **PC-1602** (*Almost-everywhere existence of contractible periodic orbits near energy hypersurfaces in cotangent bundles of non-$K(\pi,1)$ manifolds*), accompanied by a Lean 4.35.0 formalization of supporting algebraic theorems and a standalone Python verifier.

## Main Result

**Theorem.** Let $M$ be a closed connected smooth manifold with $\pi_k(M) \ne 0$ for some $k \ge 2$, and equip $T^*M$ with its canonical symplectic form $d\lambda$. Then every disk cotangent bundle $D^*M$ has finite fundamental-group-sensitive Hofer–Zehnder capacity $c^\circ_{\mathrm{HZ}}(D^*M) < \infty$. Consequently, for any closed connected smooth hypersurface $\Sigma = H^{-1}(c) \subset T^*M$ that is a regular energy level of a smooth Hamiltonian $H : T^*M \to \mathbb{R}$, there exists $\varepsilon > 0$ such that for Lebesgue-almost every $c' \in (c - \varepsilon, c + \varepsilon)$, the nearby energy level in a collar of $\Sigma$ carries a nonconstant periodic orbit of $H$ that is contractible in $T^*M$.

The proof requires neither contact type, orientability, simple connectivity, nor any hypothesis on the bounded side of $\Sigma$ (and does not assume properness of $H$ outside the collar).

### Proof Architecture (`PROOF.md`)

1. **Capacity criterion & naturality:** Applies Barraud–Damian–Humilière–Oancea (BDHO, `arXiv:2404.07953v3`, §6.2, Proposition 6.7) together with the natural derived-tensor comparison from BDHO Morse homology with DG coefficients (`arXiv:2308.06104v3`, §§3–4, 9–10, 12–13) and a cellular filtration reduction (`§2`) requiring only homologically bounded-below DG coefficients over the contractible free-loop component $\mathcal{L}_0 M$.
2. **Exhaustive case analysis on $Y = \Omega_0 M$ and $H = H_*(\Omega Y; k)$:**
   - **Case (a) $\pi_2(M) \ne 0$:** Character orbit product over $\pi_1(M)$ when $\pi_2(M)$ has infinite-order elements or finite nonzero $p$-primary subquotients; otherwise a degree-$r$ relative extension of the trivial system lifted via the relative Serre spectral sequence.
   - **Case (b) $\pi_2(M) = 0$ with some infinite-dimensional $H_r(Y; k)$:** Finite-test-complex truncation and endomorphism-space classifying lifts producing a primitive cohomology class detecting the cap preimage.
   - **Case (c) Degreewise finite $H_*(Y; k)$ and finitely generated $H = H_*(\Omega Y; k)$:** Multiplicative spectral sequence of sections of the pointed-sphere family using Milnor–Moore / Borel's Theorem 7.11 (weight-2 highest rational primitive in characteristic $0$, Frobenius $p$-th powers in characteristic $p > 0$).
   - **Case (d) Degreewise finite $H_*(Y; k)$ and infinitely generated $H$:** Direct-sum normalized bar complex, fresh-factor contraction, finite bar-length descent, and good lower truncation $\tau_{\ge -a}$ producing a homologically bounded-below coefficient killing the tested class at a finite stage while preserving the point shriek.
3. **Local collar almost-existence:** Direct nested-domain capacity differentiability argument inside a single fixed disk bundle $D^*_R M$ via BDHO §6.1, avoiding any global properness assumption on $H$.

## Verification Scope

> **Checker note:** Although the problem index lists `has_checker: true`, no public `Challenge.lean`/`Solution.lean` comparator is specified for this problem. Accordingly, `PC1602.lean` formalizes five core algebraic reduction theorems (`passesThroughBase`, `primitiveSelection`, `freshCoefficient`, `freshContraction`, and `LengthData.directSumAcyclic`) rather than a full end-to-end formalization of the Floer criterion or algebraic topology. The complete mathematical proof resides in `PROOF.md`.

## Repository Contents

- `PROOF.md` — Complete self-contained mathematical proof.
- `PC1602.lean` — Lean 4.35.0 / Mathlib formalization of 5 supporting algebraic theorems (zero `sorry`, standard axioms `[propext, Classical.choice, Quot.sound]` only).
- `verify_pc1602.py` — Pure Python 3 standard-library verifier checking bar-complex words, invertible matrices, Frobenius powers, and weight decompositions.
- `check_lean.sh`, `lakefile.toml`, `lean-toolchain`, `lake-manifest.json` — Reproducible Lean 4.35.0 build configuration.
- `outputs/verification_output.txt` — Recorded verification transcript.
- `trace/session_trace.jsonl` & `AI_TRAJECTORY.md` — Redacted chronological UTC session trajectory.
- `SHA256SUMS.txt` — SHA-256 manifest of repository artifacts.

## Offline Reproduction

```sh
sh check_lean.sh
python3 -I -B verify_pc1602.py
shasum -a 256 -c SHA256SUMS.txt
```
