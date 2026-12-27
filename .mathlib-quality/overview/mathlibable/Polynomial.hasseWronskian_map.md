# `Polynomial.hasseWronskian_map`

[Inventory P07](../../../PROJECT_OVERVIEW.md#p07) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Mapped pairs](../evidence/ForMathlib/Checks.lean#L936-L963)

## Baseline · Phase 0

[ForMathlib/RingTheory/Polynomial/Wronskian.lean:102](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L102) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The determinant of the first Hasse derivatives detects dependence over characteristic-zero domains.

## Statement · Phase 1

Applying a coefficient homomorphism to every polynomial commutes with the Hasse Wronskian. A ring homomorphism connects two commutative rings and the input is a finite ordered family over the source.

```lean
∀ {l : ℕ} {R : Type u_1} [CommRing R] {S : Type u_2} [CommRing S] (f : R →+* S) (φ : Fin l → Polynomial R), (Polynomial.hasseWronskian fun i ↦ Polynomial.map f (φ i)) = Polynomial.map f (Polynomial.hasseWronskian φ)
```

Commute each derivative with the coefficient map using `Polynomial.hasseDeriv_map`, then use `(mapRingHom f).map_det` to move that map through the determinant.

## Preliminary checks · Phase 2

2 body lines. The one-line definition test does not apply.

**SMALL** · Naturality under coefficient maps.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `Hasse derivatives polynomial Wronskian commutes with coefficient homomorphism specialization base change` | [Salame §2.2](https://www.math.tau.ac.il/~amnon/Students/roie.salame.pdf#page=10) defines Hasse derivatives by polynomial coefficients. |
| General | `Hasse Schmidt derivatives determinant Wronskians compatible with base change polynomial algebra arbitrary ring` | [Roquette §8.3](https://www.mathi.uni-heidelberg.de/~roquette/2017rv_with_pictures.pdf#page=154) discusses determinants of higher derivations. |
| Aliases | `Wronskian determinant polynomials specialization reduction modulo prime Wronski map Hasse derivatives` | [Wronskian matrices, Appendix C.1](https://eccc.weizmann.ac.il/report/2021/025/download/#page=24) concerns rank under derivations. |
| nLab | `site:ncatlab.org Wronskian specialization base change Hasse derivatives polynomial determinant` | [Wronskian](https://ncatlab.org/nlab/show/Wronskian) gives the ordinary determinant. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) Wronskian specialization base change Hasse derivatives polynomial determinant` | Chain rules involve changing variables, a different operation. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 Wronskian specialization base change Hasse derivatives polynomial determinant` | [Erman, Sam and Snowden, revised 2022](https://arxiv.org/abs/1801.09852) discuss Hasse derivatives on polynomial rings, without this determinant statement. |
| Stacks | `site:stacks.math.columbia.edu Wronskian specialization base change Hasse derivatives polynomial determinant` | Jacobian and resultant hits. No family specialization rule found. |
| Local | `clean.tex` | `coefficient maps`, `Wronskian`, lines 154–163. Transport between ℤ, ℚ and ℝ motivates the general rule. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab | N/A | No higher categories. |

The formula follows from the two standard naturality statements. Hasse coefficients use natural multipliers and a determinant uses signed sums of products, all preserved by ring homomorphisms.

## Generality and essentiality · Phases 4 and 5.5c

| Argument | Role and necessity |
|---|---|
| R, S, CommRing instances | Source and target of signed determinants. Neither must be a field. |
| f | Any unital ring homomorphism, even noninjective. The empty determinant alone requires preserving 1. |
| l, φ | Arbitrary ordered finite family. No independence needed. |

**MAXIMALLY GENERAL** for coefficient change.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Standard instances. |
| 2 Filters | No topology. |
| 3 Universal property | mapRingHom lifts the given homomorphism. |
| 4 Substructures | No substructure. |
| 5 Scalars | Both determinants require rings. |
| 6 Categories | No categories. |
| 7 Index | Any l, including 0. |
| 8 Witness | One hasseWronskian occurrence followed by the abstract map_det rule. Its specialization uses hasseDeriv_map. |
| 9 Guard | An arbitrary polynomial substitution fails. Over ℚ sending X to X² changes W(1,X) from 1 to 2X, whereas mapping 1 gives 1. |

**Current idiom** · Retain the explicit coefficient homomorphism.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Commute Hasse derivatives with mapping and use the determinant identity in reverse. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | Polynomial.mapRingHom bundles the coefficient map. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Mapping the coefficients of every polynomial in a family by a ring homomorphism commutes with taking the Wronskian of their Hasse derivatives` | `Polynomial.wronskianBilin_apply`, `Polynomial.wronskianBilin`, `Polynomial.wronskian`, `Polynomial.wronskian_add_left` |
| Lean Finder v4.28 | `Mapping a determinant through a ring homomorphism is the determinant of the pointwise mapped matrix and commutes with Hasse derivative polynomial coefficient maps` | `Algebra.Norm.Transitivity.eval_zero_comp_det`, `RingHom.map_det`, `Algebra.Norm.Transitivity.eval_zero_det_det`, `AlgHom.map_det` |
| Loogle | `Polynomial.hasseDeriv, Polynomial.map` | `Polynomial.hasseDeriv_map` |
| LeanSearch | `Mapping the coefficients of every polynomial in a family by a ring homomorphism commutes with taking the Wronskian of their Hasse derivatives` | `PowerSeries.map`, `WeierstrassCurve.map_Φ`, `Polynomial.map`, `Polynomial.wronskian` |
| LeanSearch | `Mapping a determinant through a ring homomorphism is the determinant of the pointwise mapped matrix and commutes with Hasse derivative polynomial coefficient maps` | `Matrix.GeneralLinearGroup.map_det`, `RingHom.map_det`, `RingEquiv.map_det`, `Matrix.det_det` |
| Local source (symbol index warming) | `hasseDeriv_map` | `LaurentSeries.hasseDeriv_map`, `Polynomial.hasseDeriv_map` |
| Pinned tree `rg` | `hasseWronskian\|wronskian_map\|map_wronskian\|theorem (hasseDeriv_map\|RingHom.map_det\|AlgHom.map_det)\|def mapRingHom\|lemma RingHom.map_det\|theorem map_det` | `Algebra/Polynomial/HasseDeriv.lean:128` and `Algebra/Polynomial/Eval/Defs.lean:534` give the derivative and lifted map. An additional `rg map_det` found `RingHom.map_det` in `LinearAlgebra/Matrix/Determinant/Basic.lean:318`. |



Loogle `Matrix.det, RingHom.mapMatrix` confirms `RingHom.map_det`. `Polynomial.wronskian, Polynomial.map` gave no binary counterpart.

**Phase 5.5** · Normal form OK, one outer map agrees with `Polynomial.hasseDeriv_map`. Syntax OK, the pointwise lambda matches the caller directly while mapMatrix would expose the underlying determinant. No superfluous arguments. **SHIP-AS-STATED** if retained. [Checks.lean 936–963](../evidence/ForMathlib/Checks.lean#L936) shows simp selects P06 first on mapped pairs. Adding `wronskian (a.map f) (b.map f) = (wronskian a b).map f` by `simp [wronskian]` joins the two paths.

## Call sites · Phase 6

Direct same-file users include `Polynomial.hasseWronskian_ne_zero_of_linearIndependent`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Line 211 transports vanishing to the fraction field. Grepping both trees for `hasseWronskian_map`, `map_det` and `hasseDeriv_map` found a multivariate analogue, no separate univariate derivation.

**COMPOSABLE, trivial simp case** · After expanding the proposed definition, `trials/P07.lean` passed with mathlib alone.

```lean
  simp only [hasseDeriv_map]
  exact ((mapRingHom f).map_det _).symm
```

The following direct replacement for the vanishing step also compiled in `trials/P07Call.lean`, taking f to be `algebraMap R (FractionRing R)`.

```lean
  have hw := congrArg (mapRingHom f) hzero
  rw [hasseWronskian, RingHom.map_det, map_zero] at hw
  simpa only [hasseWronskian, hasseDeriv_map] using! hw
```

## Verdict · BORDERLINE-needs-human

Phases 3–4 support the full mapping formula. Phases 5–6 show a short composition, one real caller and a choice of simp interface. I favor retaining the rule alongside P05 so the fraction-field argument stays independent of the matrix representation.

1. Should coefficient transport simplify automatically across the family and binary APIs?

If yes, include both map rules with P05 and P06. Otherwise inline the checked vanishing step. Rerun `$mathlib-quality-for-codex:mathlibable Polynomial.hasseWronskian_map` with that choice.
