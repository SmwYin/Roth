# `Polynomial.coeff_prod_of_natDegree_le'`

[Inventory P04](../../../PROJECT_OVERVIEW.md#p04) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [List, multiset and finite-set versions](../evidence/ForMathlib/Checks.lean#L850-L892)

## Baseline · Phase 0

[ForMathlib/RingTheory/Polynomial/Wronskian.lean:71](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L71) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The determinant of the first Hasse derivatives detects dependence over characteristic-zero domains.

## Statement · Phase 1

The coefficient of a product at the sum of individual degree bounds is the product of the coefficients at those bounds. A finite set indexes polynomials over a commutative semiring. Each natural degree is bounded by the prescribed value at its index.

```lean
∀ {R : Type u_1} {ι : Type u_2} [CommSemiring R] (s : Finset ι) (f : ι → Polynomial R) (n : ι → ℕ), (∀ i ∈ s, (f i).natDegree ≤ n i) → (∏ i ∈ s, f i).coeff (∑ i ∈ s, n i) = ∏ i ∈ s, (f i).coeff (n i)
```

Induct on the finite set. At each insertion, `natDegree_prod_le` bounds the remaining product and `coeff_mul_add_eq_of_natDegree_le` splits off the new factor.

## Preliminary checks · Phase 2

8 body lines. The one-line definition test does not apply.

**SMALL** · No nonvanishing assumption is needed on the top coefficients.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `coefficient of product of polynomials sum of degree bounds equals product of leading coefficients commutative ring` | [Harvard notes](https://people.seas.harvard.edu/~salil/am106/fall10/PolynomialRings.pdf#page=1) give the convolution rule for two factors. |
| General | `top coefficient product polynomials over semiring zero divisors degree bound leading coefficients polynomial product` | [Cslib Frontier](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/Data/MvPolynomial/TopDegreeProd.html) treats individual bounds for multivariate top-degree stability over commutative semirings. |
| Aliases | `highest degree coefficient polynomial product graded ring associated graded polynomial principal symbol multiplicative` | [Passau notes §2.2](https://www.fim.uni-passau.de/fileadmin/dokumente/fakultaeten/fim/lehrstuhl/sauer/geyer/Vorleseskripteab2012/IdealsNumericalApplication-SS2019.pdf#page=45) discuss degrees and the additive grading. |
| nLab | `site:ncatlab.org polynomial product leading coefficient degree zero divisors` | [Ruitenburg](https://ncatlab.org/nlab/files/Ruitenberg-Roots.pdf#page=5) distinguishes an upper bound from a known nonzero top term. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) polynomial product leading coefficient degree zero divisors` | Zero divisor examples warn against assuming equality of actual degrees. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 polynomial product leading coefficient degree zero divisors` | [2025 hit problem paper](https://arxiv.org/pdf/2510.17908#page=13) studies leading terms in a different monomial order. |
| Local | `clean.tex` | `leading coefficient`, lines 182–194. Different derivative orders give different upper bounds in each determinant term. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Elementary coefficient convolution with no geometric or categorical input. |

In an ordered product the only contribution at the sum of the bounds takes each factor at its bound in order. The list version below extends this convolution argument.

## Generality and essentiality · Phases 4 and 5.5c

| Argument | Role and necessity |
|---|---|
| R, CommSemiring | Commutativity makes both Finset products independent of order. Semiring suffices for List. |
| ι, s, f | Indices, finite selection and factors. Equal factors may have different bounds. |
| n | Individual natural degrees, matching coeff. |
| h | Without it take X and 1 with bounds 0,1. The left side is 1 and the right side 0 over ℕ. |

**MAXIMALLY GENERAL** for unordered products. One verified widening to ordered products. `lake env lean` on `trials/P04.lean` passed cleanly with only the BigOperators import, including Multiset, P04 and the original uniform List and Finset forms.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Native typeclasses. |
| 2 Filters | No limits. |
| 3 Universal property | No object constructed. |
| 4 Substructures | No closure predicate. |
| 5 Scalars | Semiring via List.prod. |
| 6 Categories | Elementary multiplication. |
| 7 Index | Keep arbitrary labels and ℕ exponents. |
| 8 Witness | Six Finset references on four proof lines, no special polynomial witness. |
| 9 Guard | List preserves multiplication order. The checked quotient to Multiset uses commutativity and recovers the exact Finset result. |

**Modern idiom available** · Match the three existing product lemmas, starting with List.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Use coeff_mul_add_eq_of_natDegree_le and carry the tail degree bound through list induction. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | Quotient.inductionOn gives Multiset and s.val gives Finset. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Coefficient of a finite product of polynomials at the sum of individual degree bounds equals the product of their coefficients at the respective bounds` | `Polynomial.coeff_prod_of_natDegree_le`, `Polynomial.coeff_list_prod_of_natDegree_le`, `Polynomial.coeff_multiset_prod_of_natDegree_le`, `Polynomial.coeff_mul_add_eq_of_natDegree_le` |
| Lean Finder v4.28 | `The coefficient of an ordered list product of polynomials over a semiring at the sum of prescribed individual degree upper bounds is the ordered product of the coefficients at those degrees` | `MonomialOrder.coeff_prod_sum_degree`, `Polynomial.coeff_list_prod_of_natDegree_le`, `MonomialOrder.coeff_mul_of_add_of_degree_le`, `Polynomial.coeff_prod_of_natDegree_le` |
| Loogle | `Polynomial, Finset.prod, "coeff"` | `Polynomial.Monic.nextCoeff_prod`, `Polynomial.leadingCoeff_prod`, `Polynomial.leadingCoeff_prod'`, `Polynomial.coeff_zero_prod` |
| LeanSearch | `Coefficient of a finite product of polynomials at the sum of individual degree bounds equals the product of their coefficients at the respective bounds` | `Polynomial.coeff_list_prod_of_natDegree_le`, `Polynomial.coeff_mul_add_eq_of_natDegree_le`, `Polynomial.coeff_multiset_prod_of_natDegree_le`, `Polynomial.coeff_mul_of_natDegree_le` |
| LeanSearch | `The coefficient of an ordered list product of polynomials over a semiring at the sum of prescribed individual degree upper bounds is the ordered product of the coefficients at those degrees` | `Polynomial.coeff_mul_add_eq_of_natDegree_le`, `Polynomial.coeff_list_prod_of_natDegree_le`, `Mathlib.Tactic.ComputeDegree.coeff_mul_add_of_le_natDegree_of_eq_ite`, `Polynomial.coeff_mul_of_natDegree_le` |
| Local source (symbol index warming) | `coeff_prod_of_natDegree_le` | `Polynomial.coeff_prod_of_natDegree_le`, `Polynomial.coeff_list_prod_of_natDegree_le`, `Polynomial.coeff_multiset_prod_of_natDegree_le` |
| Pinned tree `rg` | `coeff_.*[pP]rod.*[dD]egree\|coeff_.*[pP]rod.*[sS]um\|coeff_mul_add_eq_of_natDegree_le\|coeff_list_prod\|coeff_multiset_prod\|natDegree_(list_\|multiset_)?prod_le\|coeff_(prod\|product).*le\|^(theorem\|lemma) .*leadingCoeff_.*prod` | `Algebra/Polynomial/BigOperators.lean:113,225,230` gives only uniform bounds. `Degree/Operations.lean:446` allows distinct bounds for two factors. |



Loogle `Polynomial, List.prod, "coeff"` returned the uniform theorem. Adding `Finset.sum` to the Finset query gave no match for P04. `MonomialOrder.coeff_prod_sum_degree` uses actual multivariate degrees.

**Phase 5.5** · Normal form OK, coefficient of product to product of coefficients. Syntax OK for Finset, since the sum records individual bounds while a cardinality times one bound would lose them. No superfluous arguments. **RESTATE-BEFORE-SHIP** for the foundational List lemma, keeping the Finset signature.

## Call sites · Phase 6

Direct same-file users include `Polynomial.coeff_hasseWronskian_sum_natDegree_sub`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Line 118 uses bounds `(φ i).natDegree - σ i` supplied by `natDegree_hasseDeriv_le`. Grepping both trees for `coeff_prod`, `coeff_mul_add_eq_of_natDegree_le` and `natDegree_prod_le` found no inline copy.

**NOT-COMPOSABLE** · `Polynomial.coeff_prod_of_natDegree_le` at the maximum bound changes the desired index. `Polynomial.coeff_mul_add_eq_of_natDegree_le` with `Polynomial.natDegree_prod_le` and `Finset.sum_le_sum` still requires induction. `Polynomial.leadingCoeff_prod'` needs nonvanishing and selects actual degrees.

## Verdict · YES-but-generalise-first

**MODERN-IDIOM · MODERATE** · The Phase 3 convolution argument admits the Phase 4 ordered version. Phases 5–6 identify the missing indexed counterpart of mathlib's uniform family.

```lean
theorem Polynomial.coeff_list_prod_of_natDegree_le' {R ι : Type*} [Semiring R]
    (l : List ι) (f : ι → R[X]) (n : ι → ℕ)
    (h : ∀ i ∈ l, (f i).natDegree ≤ n i) :
    (l.map f).prod.coeff (l.map n).sum =
      (l.map fun i ↦ (f i).coeff (n i)).prod
```

This permits unequal bounds even for matrix coefficients. Add the three versions together in `Mathlib/Algebra/Polynomial/BigOperators.lean`. Recover the uniform List theorem with `f := id` and constant bounds, and the Finset one by `simpa`, preserving `Polynomial.coeff_det_X_add_C_card`'s existing call. Run `$mathlib-quality-for-codex:generalise Polynomial.coeff_prod_of_natDegree_le'` before submission.
