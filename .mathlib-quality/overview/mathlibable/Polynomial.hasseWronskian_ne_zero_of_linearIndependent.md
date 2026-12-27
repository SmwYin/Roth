# `Polynomial.hasseWronskian_ne_zero_of_linearIndependent`

[Inventory P14](../../../PROJECT_OVERVIEW.md#p14) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Elimination, localization and characteristic p](../evidence/ForMathlib/Checks.lean#L285-L332)

## Baseline · Phase 0

[ForMathlib/RingTheory/Polynomial/Wronskian.lean:203](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L203) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The determinant of the first Hasse derivatives detects dependence over characteristic-zero domains.

## Statement · Phase 1

A linearly independent family over a characteristic-zero domain has nonzero Hasse Wronskian. The coefficient ring is an integral domain of characteristic zero and the family is linearly independent over it.

```lean
∀ {l : ℕ} {R : Type u_1} [CommRing R] [IsDomain R] [CharZero R] {φ : Fin l → Polynomial R}, LinearIndependent R φ → Polynomial.hasseWronskian φ ≠ 0
```

Embed the coefficients in the fraction field and use injectivity and `LinearIndependent.iff_fractionRing` to preserve independence. The field case excludes vanishing there, and `hasseWronskian_map` transports any zero from the original domain.

## Preliminary checks · Phase 2

7 body lines. The one-line definition test does not apply.

**SMALL** · The field argument at lines 184–196 supplies the main induction.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `Wronskian of linearly independent polynomials nonzero characteristic zero arbitrary integral domain Hasse derivatives` | [Theorem 9.2](https://www.imsc.res.in/xmlui/bitstream/handle/123456789/408/HBNI%20Th122.pdf?isAllowed=y&sequence=1#page=92) gives a polynomial criterion over fields. |
| General | `Guruswami Kopparty Lemma 10 Wronskian linearly independent polynomials finite fields characteristic degree bound` | [Guruswami and Kopparty, Lemma 10](https://sites.math.rutgers.edu/~sk1233/subspace-designs.pdf#page=7) assumes degrees below m and m below the characteristic. |
| Aliases | `criterion polynomial Wronskian independence Hasse derivative small characteristic pth powers generalized derivative` | [The same paper, §3](https://www.math.toronto.edu/swastik/subspace-designs.pdf#page=7) explains the invertible row factors relating ordinary and Hasse derivatives in this range. |
| nLab | `site:ncatlab.org Wronskian polynomial linear independence positive characteristic degree bound` | [nLab](https://ncatlab.org/nlab/show/Wronskian) discusses the ordinary Wronskian. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) Wronskian polynomial linear independence positive characteristic degree bound` | Basis tests and multivariate variants appeared, no sharper univariate bound found. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 Wronskian polynomial linear independence positive characteristic degree bound` | [Karp, revised 2023](https://arxiv.org/abs/2110.02301) studies real polynomial flags, outside finite characteristic. |
| Local | `clean.tex` | `Wronskian`, `distinct degrees`, `Vandermonde` at 157–194 give the rational criterion via column elimination. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | The argument is elementary polynomial algebra without higher categories or schemes. |

The published finite-field case and the domain case have a common extension. The checked bound permits m equal to the characteristic.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `l`, `φ` | Any finite tuple including the empty one. Its length fixes the consecutive derivative orders. |
| `R`, `CommRing`, `IsDomain` | Fraction-field descent. Dropping the domain assumption in the bounded form fails over ℤ/6 with bound 5. Independent monomials `1, X³, X⁴` have determinant `6X⁴ = 0` despite injective casts below 5. |
| `CharZero` | Replace by injectivity below a strict degree bound B. Over 𝔽ₚ, `1, X^p` are independent with zero Wronskian, so a restriction is essential. |
| `h` | Duplicated columns give zero. P10 supplies the general converse. |

**STRICTLY NARROWER THAN STANDARD** · [Checked generalization](../evidence/ForMathlib/Checks.lean#L290) uses P12 on distinct degrees. Equal-degree elimination preserves the bound by the maximum-degree estimate. The fraction-field embedding preserves cast injectivity and cannot increase degrees.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Keep domain instances, localize the cast condition. |
| 2 Filters | No limits. |
| 3 Universal property | Use IsFractionRing through the canonical field. |
| 4 Substructures | No substructure. |
| 5 Scalars | Set.InjOn of Nat.cast matches CharP.natCast_injOn_Iio. |
| 6 Categories | No category. |
| 7 Index | Fin l determines the first l derivatives. |
| 8 Witness | Zero standalone hasseWronskian occurrences, one map and one field-criterion invocation. An abstract descent lemma would take these two specialized properties as hypotheses. The reusable independence step is already LinearIndependent.iff_fractionRing. |
| 9 Guard | The bounded result concerns the identical determinant and retains the characteristic-zero theorem by taking B one above the supremum of the degrees. |

**MODERN-IDIOM** · The local cast hypothesis supports the [verified characteristic-p instance](../evidence/ForMathlib/Checks.lean#L327) and the [weighted substitution application](../evidence/ForMathlib/Checks.lean#L380).

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Transfer independence to the fraction field and reflect nonvanishing by polynomial mapping. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | P07, the bounded field induction and LinearIndependent.iff_fractionRing. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Over a characteristic zero integral domain a linearly independent tuple of polynomials has nonvanishing Wronskian` | `IsCoprime.wronskian_eq_zero_iff`, `Polynomial.isAlt_wronskianBilin`, `Polynomial.Sequence.linearIndependent`, `Polynomial.natDegree_wronskian_lt_add` |
| Lean Finder v4.28 | `Nonvanishing of polynomial Wronskian over a domain for an independent family with degrees below the characteristic or any bound on which the natural cast is injective` | `Polynomial.natDegree_wronskian_lt_add`, `IsCoprime.wronskian_eq_zero_iff`, `Polynomial.resultant_ne_zero`, `Polynomial.wronskian` |
| Loogle | `Polynomial.wronskian, LinearIndependent` | No result |
| LeanSearch | `Over a characteristic zero integral domain a linearly independent tuple of polynomials has nonvanishing Wronskian` | `Polynomial.wronskian`, `Polynomial.wronskianBilin`, `IsCoprime.wronskian_eq_zero_iff`, `Polynomial.wronskian_add_right` |
| LeanSearch | `Nonvanishing of polynomial Wronskian over a domain for an independent family with degrees below the characteristic or any bound on which the natural cast is injective` | `Polynomial.wronskian`, `IsCoprime.wronskian_eq_zero_iff`, `Matrix.det_vandermonde_ne_zero_iff`, `Polynomial.natDegree_wronskian_lt_add` |
| Local source (symbol index warming) | `wronskian` | `Polynomial.wronskian`, `Polynomial.wronskianBilin`, `Polynomial.wronskian_neg_eq`, `Polynomial.wronskian_add_left` |
| Pinned tree `rg` | `hasseWronskian\|[wW]ronskian.*[iI]ndependent\|[iI]ndependent.*[wW]ronskian\|iff_fractionRing\|natCast_injOn_Iio\|wronskian_eq_zero_iff` | RingTheory/Localization/Module.lean 194 transfers independence. Algebra/CharP/Basic.lean 59 supplies the cast bound. RingTheory/Polynomial/Wronskian.lean 125 concerns coprime pairs. |



Extra Loogle checks found `LinearIndependent.iff_fractionRing` for `IsFractionRing, LinearIndependent` and nothing for `Polynomial.hasseDeriv, LinearIndependent`.

**Phase 5.5** · Nonvanishing and implicit family are canonical. No redundant arguments. **RESTATE-BEFORE-SHIP** for the scalar bound, keeping the existing specialization for callers.

## Call sites · Phase 6

Direct same-file users include `Polynomial.hasseWronskian_eq_zero_iff`.

2 references across 2 other files, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:256](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L256) | `MvPolynomial.exists_genWronskian_ne_zero_of_finite` · `apply Polynomial.hasseWronskian_ne_zero_of_linearIndependent` |
| [Roth/Wronskian.lean:31](../../../Roth/Wronskian.lean#L31) | `Roth.wronskian_ne_zero_of_linearIndependent` · `Polynomial.hasseWronskian_ne_zero_of_linearIndependent h` |

Searching both trees for Wronskian nonvanishing, independence and `det_vandermonde_ne_zero_iff` found no repeated proof. The Roth wrapper feeds Separation.lean 363. Multivariate substitution at line 256 uses the unbounded version.

**NOT-COMPOSABLE** · `LinearIndependent.map'`, `Polynomial.map_injective` and `LinearIndependent.iff_fractionRing` only establish independence upstairs. The field criterion and determinant transport are additional project results.

## Verdict · YES-but-generalise-first

**LITERATURE-WEAKENING and MODERN-IDIOM · MODERATE** · Update the field proof together with P12. The following is the nonvanishing direction at [lines 315–325](../evidence/ForMathlib/Checks.lean#L315).

```lean
theorem Polynomial.hasseWronskian_ne_zero_of_linearIndependent_of_bound
    {l B : ℕ} {R : Type*} [CommRing R] [IsDomain R] {φ : Fin l → R[X]}
    (hcast : Set.InjOn (Nat.cast : ℕ → R) (Set.Iio B))
    (hd : ∀ i, (φ i).natDegree < B) (h : LinearIndependent R φ) :
    Polynomial.hasseWronskian φ ≠ 0
```

Run `$mathlib-quality-for-codex:generalise Polynomial.hasseWronskian_ne_zero_of_linearIndependent` before submission.
