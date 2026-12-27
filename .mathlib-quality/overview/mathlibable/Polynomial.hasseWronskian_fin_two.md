# `Polynomial.hasseWronskian_fin_two`

[Inventory P06](../../../PROJECT_OVERVIEW.md#p06) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Arity and normalization](../evidence/ForMathlib/Checks.lean#L730-L752) · [Mapped pairs](../evidence/ForMathlib/Checks.lean#L936-L963)

## Baseline · Phase 0

[ForMathlib/RingTheory/Polynomial/Wronskian.lean:96](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L96) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The determinant of the first Hasse derivatives detects dependence over characteristic-zero domains.

## Statement · Phase 1

For two polynomials the Hasse Wronskian coincides with their ordinary Wronskian. The family has exactly two polynomials over a commutative ring.

```lean
∀ {R : Type u_1} [CommRing R] (φ : Fin 2 → Polynomial R), Polynomial.hasseWronskian φ = (φ 0).wronskian (φ 1)
```

Expand by `Matrix.det_fin_two`. The zeroth Hasse derivative is the identity and the first is ordinary differentiation, giving the defining two terms of `Polynomial.wronskian`.

## Preliminary checks · Phase 2

1 body line. The one-line definition test does not apply.

**SMALL** · A compatibility theorem at the first nontrivial size.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `Wronskian two polynomial functions determinant f g prime Hasse derivative first ordinary derivative` | [§5.2](https://www.hydro-wiki.de/_media/en/lectures/a_textbook_on_ordinary_differential_equations_second_edition.pdf#page=97) uses the sign f g′ − f′ g. |
| General | `Wronskian polynomial ordinary iterated derivatives Hasse derivatives determinant product factorial relation characteristic arbitrary` | [IMPA §1.2](https://library.impa.br/cbm/25CBM/25CBM_10.pdf#page=25) treats the ordinary family determinant. |
| Aliases | `normalized divided derivatives Wronskian order two determinant polynomials Abel identity binary Wronskian` | [DLMF §1.13](https://dlmf.nist.gov/1.13) discusses the binary Wronskian in Abel's identity. |
| nLab | `site:ncatlab.org Wronskian two functions determinant derivative polynomials` | [Wronskian](https://ncatlab.org/nlab/show/Wronskian) indexes rows by derivative order. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) Wronskian two functions determinant derivative polynomials` | Classical independence and chain rules. No alternate polynomial normalization found. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 Wronskian two functions determinant derivative polynomials` | [Gegenbauer polynomials and Wronskians](https://arxiv.org/abs/2501.11092) studies ordinary determinants. |
| Local | `clean.tex` | `Wronskian`, lines 157–163. Row factorials 0! and 1! equal one. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Binary determinant calculation, no algebraic geometry or higher categories. |

The pair agrees in both conventions in every characteristic. At arbitrary arity the ordinary determinant equals the Hasse determinant times the product of row factorials, as proved in [Checks.lean 737–750](../evidence/ForMathlib/Checks.lean#L737), alongside values 1 and φ 0 for the empty family and singleton.

## Generality and essentiality · Phases 4 and 5.5c

| Argument | Role and necessity |
|---|---|
| R, CommRing | Both definitions require it. Commutativity puts the second product in the binary order. |
| φ, Fin 2 | Any ordered pair, including repeated and zero polynomials. The target is intrinsically binary. |

**MAXIMALLY GENERAL** for this bridge. The all-arity factorial rule has a different target.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Native ring instance. |
| 2 Filters | No limits. |
| 3 Universal property | No object constructed. |
| 4 Substructures | No substructure. |
| 5 Scalars | No characteristic or nonvanishing restriction. |
| 6 Categories | No categories. |
| 7 Index | Two inputs fixed by the target. |
| 8 Witness | One explicit hasseWronskian and one wronskian in the sole proof line. Both unfolded. |
| 9 Guard | For 1, X, X² over ℤ the Hasse determinant is 1 and the ordinary one 2. Unscaled equality fails. |

**Current idiom** · Use the named binary operation to access its algebraic rules.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Expand the determinant and simplify orders zero and one. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | Matrix.det_fin_two, Polynomial.hasseDeriv_zero and Polynomial.hasseDeriv_one suffice up to factor order. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Hasse Wronskian for two polynomials equals the ordinary binary Wronskian from the first derivative` | `Polynomial.wronskianBilin_apply`, `Polynomial.wronskian`, `Polynomial.wronskianBilin`, `Polynomial.wronskian_self_eq_zero` |
| Lean Finder v4.28 | `The determinant of iterated ordinary derivatives of a finite family of polynomials equals the product of row factorials times the Hasse derivative determinant` | `Matrix.det_matrixOfPolynomials`, `Polynomial.wronskian`, `Polynomial.sylvesterDeriv`, `Polynomial.factorial_smul_hasseDeriv` |
| Loogle | `Polynomial.wronskian, Matrix.det` | No result |
| LeanSearch | `Hasse Wronskian for two polynomials equals the ordinary binary Wronskian from the first derivative` | `Polynomial.wronskian`, `Polynomial.wronskianBilin`, `Polynomial.wronskianBilin_apply`, `Polynomial.hasseDeriv_one` |
| LeanSearch | `The determinant of iterated ordinary derivatives of a finite family of polynomials equals the product of row factorials times the Hasse derivative determinant` | `LaurentSeries.derivative_iterate`, `Polynomial.iterate_derivative_prod_X_sub_C`, `iteratedDerivWithin_smul`, `Polynomial.iterate_derivative_mul` |
| Local source (symbol index warming) | `wronskian` | `Polynomial.wronskian`, `Polynomial.wronskianBilin`, `Polynomial.wronskian_neg_eq`, `Polynomial.wronskian_add_left` |
| Pinned tree `rg` | `wronskian.*(two\|det\|map)\|hasseWronskian\|hasseDeriv_(one\|zero)\|^(theorem\|lemma) det_fin_two\|^(def\|theorem) wronskian(Bilin)?\b\|factorial_smul_hasseDeriv` | `RingTheory/Polynomial/Wronskian.lean:43`, `Algebra/Polynomial/HasseDeriv.lean:86,100,133`, `LinearAlgebra/Matrix/Determinant/Basic.lean:806`. No family-to-pair rule. |



Loogle `Polynomial.hasseDeriv, Matrix.det` and `Polynomial.wronskian, Polynomial.map` gave no hits. `Matrix.det, Polynomial.derivative` returned the det-one-add derivative identity.

**Phase 5.5** · Normal form OK, binary wronskian on the right. Syntax OK, arbitrary φ simplifies without matching a literal vector ![a,b]. No superfluous arguments. **SHIP-AS-STATED** if retained, with the map compatibility rule below.

## Call sites · Phase 6

No same-file callers.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Grep in both trees for `hasseWronskian_fin_two`, `wronskian.*Fin 2` and `det_fin_two` found no inline derivation.

**COMPOSABLE, trivial simp case** · In `trials/P06.lean` the expanded P05 goal passed using only mathlib.

```lean
example (φ : Fin 2 → R[X]) :
    (Matrix.of fun i j : Fin 2 ↦ hasseDeriv i (φ j)).det = wronskian (φ 0) (φ 1) := by
  simp [Matrix.det_fin_two, wronskian, mul_comm]
```

**Rewrite test** · `trials/P06Map.lean` checked that simp reduces the Hasse Wronskian of ![a,0] to 0. On mapped pairs it chose P06 before P07, leaving the following equality. Adding this checked rule made both paths agree.

```lean
@[simp] theorem wronskian_map (a b : R[X]) (f : R →+* S) :
    wronskian (a.map f) (b.map f) = (wronskian a b).map f := by
  simp [wronskian]
```

## Verdict · BORDERLINE-needs-human

Phases 3–4 confirm the sign and range. Phase 5 supplies every calculation and Phase 6 finds no callers. I favor keeping this bridge with P05 so existing binary lemmas apply by simp.

1. Should the pair API be the automatic simplification target at length two?

If yes, include P06 and the binary map rule with the length zero and one lemmas. Otherwise leave the expansion as a regression test. Rerun `$mathlib-quality-for-codex:mathlibable Polynomial.hasseWronskian_fin_two` with the choice.
