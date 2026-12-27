# `Polynomial.hasseWronskian`

[Inventory P05](../../../PROJECT_OVERVIEW.md#p05) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Alternating map, both Wronskians and an update proof](../evidence/ForMathlib/Checks.lean#L894-L934) · [Arity and normalization](../evidence/ForMathlib/Checks.lean#L730-L752) · [Definition checks](../evidence/ForMathlib/Risks.lean)

## Baseline · Phase 0

[ForMathlib/RingTheory/Polynomial/Wronskian.lean:91](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L91) · public def · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The determinant of the first Hasse derivatives detects dependence over characteristic-zero domains.

## Statement · Phase 1

The Hasse Wronskian records successive Hasse derivatives of a polynomial family in a single polynomial determinant. Any finite ordered family of polynomials over a commutative ring is allowed, including the empty family.

```lean
{l : ℕ} → {R : Type u_1} → [CommRing R] → (Fin l → Polynomial R) → Polynomial R
```

Form a square matrix with entry `Polynomial.hasseDeriv μ (φ ν)` in row μ and column ν, then take `Matrix.det`.

## Preliminary checks · Phase 2

The definition has a one-line body. The table below examines the three exemptions.

**BIG · ONE-LINER WITH-EXEMPTION** · Named mathematical construction.

| Exemption | Applies | Evidence |
|---|---|---|
| Avoid defeq abuse | No | Consumers deliberately unfold the definition. |
| Avoid diamonds | No | It introduces no instance. |
| Stable API | Yes | The Kronecker substitution identity and the separation determinant need the same normalization and orientation. |

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `Hasse Wronskian determinant polynomials consecutive Hasse derivatives characteristic p` | [Roquette, §8.3](https://www.mathi.uni-heidelberg.de/~roquette/2017rv_with_pictures.pdf#page=154) explains the replacement of iterated derivatives by higher derivations in positive characteristic. |
| General | `Wronskian determinant polynomials Hasse derivatives finite family alternating multilinear map arbitrary ring` | [Theorem 9.2 and discussion](https://www.imsc.res.in/xmlui/bitstream/handle/123456789/408/HBNI%20Th122.pdf?isAllowed=y&sequence=1#page=92) compare the two polynomial determinants when factorials are invertible. |
| Aliases | `divided derivative Wronskian normalized Hasse Schwarz Wronskians polynomial jets Hasse derivatives` | [IMPA §1.2](https://library.impa.br/cbm/25CBM/25CBM_10.pdf#page=25) treats function tuples. |
| nLab | `site:ncatlab.org Wronskian Hasse derivatives polynomials determinant` | [Wronskian](https://ncatlab.org/nlab/show/Wronskian) uses ordinary derivative rows. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) Wronskian Hasse derivatives polynomials determinant` | Classical chain rules, no broader Hasse convention found. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 Wronskian Hasse derivatives polynomials determinant` | [Karp, revised 2023](https://arxiv.org/abs/2110.02301) uses ordinary polynomial Wronskians over ℝ. |
| Stacks | `site:stacks.math.columbia.edu Wronskian Hasse derivatives polynomials determinant` | Jacobian and resultant determinants, no matching definition. |
| Local | `clean.tex` | `Wronskian`, lines 157–163, 273–277. Successive derivatives divided by row factorials, l ≥ 1. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab | N/A | No categorical structure. |

Both conventions use orders 0 through l − 1. For polynomials the Hasse convention extends the normalized one to all commutative rings. [Checks.lean 737–750](../evidence/ForMathlib/Checks.lean#L737) proves the ordinary determinant is the product of row factorials times P05, and checks arities 0 and 1 give 1 and φ 0.

## Generality and essentiality · Phases 4 and 5.5c

| Argument | Role and necessity |
|---|---|
| R, CommRing | Signed determinant of polynomial entries. No domain, field or characteristic condition. |
| l, Fin l | Supplies both the column order and the consecutive derivative orders. |
| φ | Polynomial family. Repeats and zero entries allowed. |

**MAXIMALLY GENERAL** for this construction.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Standard ring instances. |
| 2 Filters | No topology. |
| 3 Universal property | No universal property needed. |
| 4 Substructures | No subobject. |
| 5 Scalars | Signed determinant requires additive inverses. |
| 6 Categories | No categories. |
| 7 Index | Arbitrary ordered length, reindexing requires orientation. |
| 8 Witness | One hasseDeriv occurrence in the sole body line. A generic alternating determinant gives the companion below. |
| 9 Guard | Over 𝔽₂ the family 1, X, X² has Hasse determinant 1 and ordinary determinant 0. Arbitrary derivative rows also change the invariant. |

**Modern idiom** · Keep a scalar-valued definition like `Polynomial.wronskian`. The separately checked alternating map in `trials/P05.lean` uses `MultilinearMap.restrictScalars`, `LinearMap.pi` and `AlternatingMap.compLinearMap`. Its application equals P05 by transposition and gives elementary column invariance. Replacing the definition by that map would lose the direct `rfl` orientation used by determinant proofs.

## Definition risks and strategy · Phases 4.5–4.6

[Probes](../evidence/ForMathlib/Risks.lean#L8) and the additional local trial passed.

| Risk | Level | Evidence |
|---|---|---|
| Diamond | None | Synthesis returns Polynomial.commRing. |
| Reducibility | Low | Ordinary def, determinant equation by rfl. |
| Unfolding | Low | Explicit simp expansion at the Kronecker call. No global unfolding attribute. |
| Priority | None | No instance registered. |
| Universes | None | Checks at 0, 1 and arbitrary u succeed. |
| Coercions | None | CoeFun for the derivative linear map uses DFunLike.toCoeFun. Result is an ordinary polynomial. |

**LOW** overall, no high risks.

| Strategy | Assessment |
|---|---|
| Topology and analysis | No limits or estimates. |
| Algebra | Direct determinant, no division. |
| Categories | No abstract category needed. |
| Helpers | Existing Hasse derivatives and determinant suffice. |

**MATHLIB-IDIOMATIC**.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Wronskian of a finite family of polynomials given by the determinant of the consecutive Hasse derivatives` | `Polynomial.wronskian`, `Polynomial.wronskianBilin_apply`, `Polynomial.wronskianBilin`, `Polynomial.wronskian_self_eq_zero` |
| Lean Finder v4.28 | `An alternating multilinear determinant map on families obtained by applying a finite family of linear maps to all vectors` | `LinearMap.detAux`, `Matrix.detRowAlternating`, `exteriorPower.alternatingMapToDual_apply_ιMulti`, `LinearMap.det_pi` |
| Loogle | `Matrix.det, Polynomial.hasseDeriv` | No result |
| LeanSearch | `Wronskian of a finite family of polynomials given by the determinant of the consecutive Hasse derivatives` | `Polynomial.wronskian`, `Polynomial.wronskian_neg_eq`, `Polynomial.degree_wronskian_lt_add`, `Polynomial.wronskian_neg_left` |
| LeanSearch | `An alternating multilinear determinant map on families obtained by applying a finite family of linear maps to all vectors` | `Matrix.detRowAlternating`, `MultilinearMap.alternatization_def`, `LinearMap.compMultilinearMap_alternatization`, `LinearMap.det_pi` |
| Local source (symbol index warming) | `wronskian` | `Polynomial.wronskian`, `Polynomial.wronskianBilin`, `Polynomial.wronskian_neg_eq`, `Polynomial.wronskian_add_left` |
| Pinned tree `rg` | `[wW]ronskian\|hasseDeriv.*det\|det.*hasseDeriv\|det(Row\|Col)Alternating\|factorial_smul_hasseDeriv` | `RingTheory/Polynomial/Wronskian.lean:29,43,48` explicitly requests tuples and supplies only the pair and its bilinear form. `Algebra/Polynomial/HasseDeriv.lean:133` relates individual derivatives. |



Loogle `Matrix.det, AlternatingMap` with and without `LinearMap` found basis and exterior power identities. `Polynomial.hasseDeriv, "factorial"` found `Polynomial.factorial_smul_hasseDeriv`. No family definition.

**Phase 5.5** · Normal form OK, Hasse derivative rows match the normalized formula. Syntax OK, the tuple input allows variable arity and the direct determinant keeps the expected orientation. Use the binary rewrite only at length two. No superfluous arguments. **SHIP-AS-STATED**.

## Call sites · Phase 6

Direct same-file users include `Polynomial.hasseWronskian_fin_two`, `Polynomial.hasseWronskian_map`, `Polynomial.coeff_hasseWronskian_sum_natDegree_sub`, `Polynomial.hasseWronskian_update_sub_smul`, `Polynomial.hasseWronskian_eq_zero_of_not_linearIndependent`, `Polynomial.hasseWronskian_ne_zero_of_natDegree_injective`, `Polynomial.hasseWronskian_ne_zero_of_linearIndependent_field`, `Polynomial.hasseWronskian_ne_zero_of_linearIndependent`, `Polynomial.hasseWronskian_eq_zero_iff`.

8 references across 3 other files, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:235](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L235) | `MvPolynomial.hasseWronskian_kroneckerSubst_eq_sum` · `Polynomial.hasseWronskian (fun ν ↦ kroneckerSubst k (φ ν)) =` |
| [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:237](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L237) | `MvPolynomial.hasseWronskian_kroneckerSubst_eq_sum` · `simpa [Polynomial.hasseWronskian, hc, genWronskian, AlgHom.map_det, Matrix.map] using` |
| [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:244](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L244) | `MvPolynomial.exists_genWronskian_ne_zero_of_finite` · Elaborated dependency at declaration starting here |
| [Roth/Separation.lean:287](../../../Roth/Separation.lean#L287) | `Roth.det_hasseDeriv_separated` · `Polynomial.hasseWronskian, AlgHom.map_det, ← Matrix.det_transpose` |
| [Roth/Wronskian.lean:22](../../../Roth/Wronskian.lean#L22) | `Roth.wronskian` · `Polynomial.hasseWronskian φ` |
| [Roth/Wronskian.lean:24](../../../Roth/Wronskian.lean#L24) | `Roth.coeff_wronskian_sum_natDegree_sub` · Elaborated dependency at declaration starting here |
| [Roth/Wronskian.lean:25](../../../Roth/Wronskian.lean#L25) | `Roth.wronskian_update_sub_smul` · Elaborated dependency at declaration starting here |
| [Roth/Wronskian.lean:26](../../../Roth/Wronskian.lean#L26) | `Roth.wronskian_ne_zero_of_natDegree_injective` · Elaborated dependency at declaration starting here |

Grep for `Matrix.of.*hasseDeriv` and `Polynomial.hasseWronskian` found explicit matrices at polynomial line 135 and separation line 289 within proofs about this definition. The other determinants use multivariate orders. No independent duplicate.

**COMPOSABLE as a raw term only** · `Matrix.det (Matrix.of fun i j : Fin l ↦ Polynomial.hasseDeriv i (φ j))` unfolds the entire definition. Neither `Polynomial.wronskian` nor `Matrix.detRowAlternating` alone supplies the family invariant or the named rewrite interface.

## Verdict · YES-add-as-is

Phases 3–4 distinguish the two normalizations and Phase 5 identifies the tuple TODO. The Phase 2 exemption matters because the Phase 6 callers share a specific row convention. The name supports coefficient transport, the binary rewrite and nonvanishing results. Include the factorial theorem so the scope of the ordinary Wronskian TODO stays explicit.

Proposed PR **feat(RingTheory/Polynomial): define Hasse Wronskians of polynomial families** in `Mathlib/RingTheory/Polynomial/Wronskian.lean`. Group with P06, P07, the arity zero and one lemmas and the normalization identity. The alternating map can follow separately.

- [ ] Run `$mathlib-quality-for-codex:generalise Polynomial.hasseWronskian`.
- [ ] Run `$mathlib-quality-for-codex:cleanup` on the file and theorem.
- [ ] Select a reviewer from recent directory commits.
