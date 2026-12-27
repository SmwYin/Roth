# `Polynomial.hasseWronskian_ne_zero_of_natDegree_injective`

[Inventory P12](../../../PROJECT_OVERVIEW.md#p12) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Nonvanishing proof](../evidence/ForMathlib/Checks.lean#L91-L104)

## Baseline · Phase 0

[ForMathlib/RingTheory/Polynomial/Wronskian.lean:178](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L178) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The determinant of the first Hasse derivatives detects dependence over characteristic-zero domains.

## Statement · Phase 1

Nonzero polynomials with pairwise distinct natural degrees have nonzero Hasse Wronskian. The coefficient field has characteristic zero. Each polynomial is nonzero and distinct indices have different degrees.

```lean
∀ {l : ℕ} {K : Type u_1} [Field K] [CharZero K] {φ : Fin l → Polynomial K}, (∀ (ν : Fin l), φ ν ≠ 0) → (Function.Injective fun ν ↦ (φ ν).natDegree) → Polynomial.hasseWronskian φ ≠ 0
```

Substitute `Matrix.det_choose_eq` into `coeff_hasseWronskian_sum_natDegree_sub`. The leading coefficients, factorials and pairwise differences are all nonzero, so the indicated coefficient cannot vanish.

## Preliminary checks · Phase 2

3 body lines. The one-line definition test does not apply.

**SMALL** · The brief proof delegates both determinant computations to local results.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `polynomials distinct degrees Wronskian nonzero Hasse derivative polynomial determinant Vandermonde nonzero` | [Kopparty et al., proof](https://www.math.toronto.edu/swastik/improved-frs-mult.pdf#page=58) use the binomial determinant at the leading degree. |
| General | `polynomials degrees distinct modulo the characteristic finite field Hasse Wronskian matrix nonsingular multiplicity codes` | [Polynomials, Divided Differences, and Codes](https://drops.dagstuhl.de/storage/00lipics/lipics-vol325-itcs2025/html/LIPIcs.ITCS.2025.93/LIPIcs.ITCS.2025.93.html) gives finite-field multiplicity context. |
| Aliases | `Wronskian determinant criterion non-vanishing distinct degree residues mod p Wronskian lemma arbitrary characteristic polynomials` | [Lemma A.1](https://www.math.toronto.edu/swastik/improved-frs-mult.pdf#page=57) gives nonsingularity for degrees distinct modulo a prime. [Theorem 9.2](https://www.imsc.res.in/xmlui/bitstream/handle/123456789/408/HBNI%20Th122.pdf?isAllowed=y&sequence=1#page=92) concerns a bounded-degree criterion. |
| nLab | `site:ncatlab.org Wronskian nonzero distinct degrees polynomial finite characteristic` | [Burgess, p. 16](https://ncatlab.org/nlab/files/Burgess-PDEs.pdf#page=16) discusses ordinary differential equations. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) Wronskian nonzero distinct degrees polynomial finite characteristic` | Questions on independence from nonvanishing, no residue criterion found. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 Wronskian nonzero distinct degrees polynomial finite characteristic` | [Hermoso and Alcázar (2024)](https://arxiv.org/abs/2410.18867) study constant Wronskians, a stronger conclusion in a different setting. |
| Local | `clean.tex` | `Wronskian`, `Vandermonde`, `distinct degrees` at 175–194 give the rational leading-coefficient argument. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | No categorical or scheme-theoretic structure enters this polynomial determinant. |

The prime-field result suggests testing degree casts directly. The domain extension below is independently verified.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `l`, `φ` | Arbitrary tuple. Consecutive rows start at zero and match the column count. |
| `K`, `Field` | Replace by a commutative domain. Zero divisors obstruct the product argument, e.g. `2, 2X` over ℤ/4 have degrees 0 and 1 but zero determinant. |
| `CharZero`, `hd` | Require injective casts on the family. Over 𝔽ₚ the pair `1, X^p` refutes natural degrees alone, while `1, X^(p+1)` satisfies the new test. |
| `hφ` | A zero singleton has injective degrees and zero Wronskian. |

**STRICTLY NARROWER THAN STANDARD** · [Compiled proof](../evidence/ForMathlib/Checks.lean#L71) clears factorials before mapping out of ℤ. If the Wronskian vanished, P08 and the nonzero leading coefficients would force the choose determinant to vanish, hence also the Vandermonde determinant.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Use CommRing and IsDomain, no inverses. |
| 2 Filters | No limits. |
| 3 Universal property | No universal object. |
| 4 Substructures | No substructure. |
| 5 Scalars | Cast into the given domain, avoiding global characteristic restrictions. |
| 6 Categories | No category. |
| 7 Index | Fin l records consecutive orders. |
| 8 Witness | Zero standalone hasseWronskian occurrences, one P08 call. Its coefficient formula is the specific input. An arbitrary polynomial with the same coefficient would only repackage nonvanishing of a product. |
| 9 Guard | Same determinant, sufficient condition only. In characteristic p the pair 1 and X^p + X has equal degree casts but Wronskian 1. |

**MODERN-IDIOM** · Use `Function.Injective` on the composite with natural cast.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Factor the specified coefficient and use the nonzero Vandermonde test. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | P08 and factorial-cleared P03 isolate the two matrix calculations. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `The Hasse Wronskian of a finite tuple of nonzero polynomials with pairwise distinct degrees over a field of characteristic zero is nonzero` | `Polynomial.natDegree_wronskian_lt_add`, `Polynomial.degree_wronskian_lt_add`, `IsCoprime.wronskian_eq_zero_iff`, `Lagrange.nodal_ne_zero` |
| Lean Finder v4.28 | `Nonzero polynomials over an integral domain have nonzero Hasse Wronskian whenever their natural degrees cast into the coefficient ring are pairwise distinct` | `IsCoprime.wronskian_eq_zero_iff`, `Polynomial.natDegree_wronskian_lt_add`, `Polynomial.resultant_ne_zero`, `Polynomial.degree_wronskian_lt_add` |
| Loogle | `Polynomial.natDegree, Polynomial.wronskian` | `Polynomial.natDegree_wronskian_lt_add` |
| LeanSearch | `The Hasse Wronskian of a finite tuple of nonzero polynomials with pairwise distinct degrees over a field of characteristic zero is nonzero` | `Polynomial.wronskian`, `Polynomial.wronskianBilin`, `Polynomial.hasseDeriv`, `IsCoprime.wronskian_eq_zero_iff` |
| LeanSearch | `Nonzero polynomials over an integral domain have nonzero Hasse Wronskian whenever their natural degrees cast into the coefficient ring are pairwise distinct` | `Polynomial.wronskian`, `Polynomial.wronskianBilin`, `Polynomial.resultant_ne_zero`, `Polynomial.wronskian_zero_right` |
| Local source (symbol index warming) | `wronskian_ne_zero` | No result |
| Pinned tree `rg` | `hasseWronskian\|wronskian_ne_zero\|natDegree_wronskian\|wronskian_eq_zero\|det_vandermonde_ne_zero_iff\|linearIndependent.*natDegree\|natDegree.*linearIndependent\|det_eval_matrixOfPolynomials_eq_det_vandermonde` | Polynomial/Wronskian.lean 111,125 covers binary bounds and coprimality. LinearAlgebra/Vandermonde.lean 219,233,280 covers the product, injectivity test and polynomial evaluation. |



Extra Loogle queries returned `Matrix.det_vandermonde_ne_zero_iff` for `Matrix.vandermonde, Function.Injective`, nothing for `Polynomial.hasseDeriv, Matrix.det` and `linearIndependent_pow` for `Polynomial.natDegree, LinearIndependent` after retrying a rate limit.

**Phase 5.5** · Nonzero conclusion and implicit family are canonical. No redundant arguments beyond the scalar assumptions above. **RESTATE-BEFORE-SHIP** to express cast injectivity directly.

## Call sites · Phase 6

Direct same-file users include `Polynomial.hasseWronskian_ne_zero_of_linearIndependent_field`.

1 reference across 1 other file, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/Wronskian.lean:27](../../../Roth/Wronskian.lean#L27) | `Roth.wronskian_ne_zero_of_natDegree_injective` · `Polynomial.hasseWronskian_ne_zero_of_natDegree_injective` |

The field induction uses this at line 188. The external name is an alias. Searching both trees for the degree criterion, `det_choose_eq`, `det_vandermonde_ne_zero_iff` and Wronskian nonvanishing found no duplicate argument.

**NOT-COMPOSABLE** · `Matrix.det_vandermonde_ne_zero_iff`, `Finset.prod_ne_zero_iff` and `Polynomial.leadingCoeff_ne_zero` supply the nonzero factors. Identifying the Wronskian coefficient and clearing the choose determinant require P08 and P03. The binary degree bound already assumes nonvanishing.

## Verdict · YES-but-generalise-first

**LITERATURE-WEAKENING and MODERN-IDIOM · MODERATE** · Group with P08 after the cleared determinant identity. The broadened statement supplies the distinct-degree case of the [checked bounded-degree induction](../evidence/ForMathlib/Checks.lean#L295).

```lean
theorem Polynomial.hasseWronskian_ne_zero_of_natDegree_cast_injective
    {R : Type*} [CommRing R] [IsDomain R] {l : ℕ} {φ : Fin l → R[X]}
    (hφ : ∀ i, φ i ≠ 0)
    (hd : Function.Injective fun i ↦ ((φ i).natDegree : R)) :
    Polynomial.hasseWronskian φ ≠ 0
```

Retain the characteristic-zero corollary by `Nat.cast_injective.comp hd`. Run `$mathlib-quality-for-codex:generalise Polynomial.hasseWronskian_ne_zero_of_natDegree_injective` before submission.
