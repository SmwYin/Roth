# `MvPolynomial.kroneckerExp_apply`

[Inventory M08](../../../PROJECT_OVERVIEW.md#m08) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Weight formula](../evidence/ForMathlib/Checks.lean#L253-L257)

## Baseline · Phase 0

[ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:95](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L95) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Kronecker substitution and a chain rule give a nonzero generalized Wronskian with bounded derivative orders.

## Statement · Phase 1

The encoded exponent is the sum of the digits times their positional weights over all variables. A finite enumerated variable type, an exponent vector and a natural base.

```lean
∀ {σ : Type u_1} [Fintype σ] (k : ℕ) (d : σ →₀ ℕ), (MvPolynomial.kroneckerExp k) d = ∑ j, d j * k ^ ↑((Fintype.equivFin σ) j)
```

Expand `Finsupp.weight_apply` and extend the support sum to all variables via `Finsupp.sum_fintype` since omitted digits are zero.

## Preliminary checks · Phase 2

1 body line. The one-line definition test does not apply.

**SMALL** · This is the finite-index expansion of an existing additive map.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `Kronecker substitution exponent sum individual degrees multiplied by powers of base multivariate polynomial weighted degree` | [Kronecker substitution, §2.3.2](https://www.iitgoa.ac.in/~arpita/articles/PITAndLowerBoundsForSumABPs.pdf#page=37) uses positional powers in monomial encoding. |
| General | `monomial weighted degree sum of exponents times weights polynomial arbitrary natural weights` | [MIT, §1.7.8](https://math.mit.edu/classes/18.721/ag-nov9-2020.pdf#page=24) gives weighted degree in a more general setting. |
| Aliases | `Kronecker code base b monomial substitution integer encoding sum multivariate powers` | [Cslib Frontier](https://www.cslib.io/cslib-frontier/CslibFrontier/Computability/Circuit/Arithmetic/PIT/SparseAllCharInterpolation.html) gives the same sum with Fin n positions in the indexed excerpt. Direct page access failed. |
| nLab | `site:ncatlab.org Kronecker substitution exponent weighted degree sparse polynomial encoding` | Kronecker symbols and pairings only. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) Kronecker substitution exponent weighted degree sparse polynomial encoding` | Polynomial representation questions, no sharper identity found. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 Kronecker substitution exponent weighted degree sparse polynomial encoding` | The filter returned older multiplication work. [Fast interpolation (2023), p. 18](https://arxiv.org/pdf/2312.17664#page=18) discusses Kronecker-style exponent encoding. |
| Local | `clean.tex` | `coefficient` and `representation` at 238–255 show the positional sum before using digit bounds. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | No higher categorical or geometric inputs to a finite sum identity. |

The formula does not require unique digit representation.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ`, `Fintype σ` | Needed for the sum over every variable. With arbitrary indices use the support sum in weight_apply. |
| `k` | Any natural base supplies a weight function. No positivity or digit bound is needed. |
| `d` | Finitely supported exponents. Mathlib allows values in a semiring acting on a module. |

**STRICTLY NARROWER** · The general theorem already exists. The [compiled specialization](../evidence/ForMathlib/Checks.lean#L253) uses `smul_eq_mul` for natural scalars.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Fintype suffices for the displayed full sum. |
| 2 Filters | No limits. |
| 3 Universal property | No universal construction. |
| 4 Substructures | No substructure. |
| 5 Scalars | General module action specializes to natural multiplication. |
| 6 Categories | No categories. |
| 7 Index | Arbitrary weights replace radix powers. |
| 8 Witness | Zero kroneckerExp occurrences in the body. Only weight_apply and sum_fintype are used. |
| 9 Guard | The same enumeration and natural weights recover the exact sum, including zero digits. |

**MODERN-IDIOM** · `Finsupp.weight_eq_sum` packages precisely these two proof steps.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Specialize the existing weight formula directly. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | Finsupp.weight_eq_sum. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `The Kronecker exponent of a monomial is a finite sum of its exponents multiplied by powers of the base` | `MvPolynomial.monomial_pow`, `MvPolynomial.expand_monomial`, `MvPolynomial.monomial_sum_index`, `MvPowerSeries.monomial_smul_eq` |
| Lean Finder v4.28 | `The weight of a finitely supported function on a finite index type equals the sum over the entire type of values acting on weights` | `Finsupp.weight_apply`, `Finsupp.weight`, `Finsupp.weight_single_index`, `Finsupp.weight_single_one_apply` |
| Loogle | `Finsupp.weight, _ = ∑ _, _` | `Finsupp.weight_eq_sum` |
| LeanSearch | `The Kronecker exponent of a monomial is a finite sum of its exponents multiplied by powers of the base` | `MvPolynomial.totalDegree_monomial`, `MvPolynomial.degreeOf_monomial_eq`, `MvPolynomial.totalDegree_monomial_le`, `MvPolynomial.degrees_monomial` |
| LeanSearch | `The weight of a finitely supported function on a finite index type equals the sum over the entire type of values acting on weights` | `Finsupp.weight_apply`, `finsum_mem_support`, `finsum_eq_sum`, `Finsupp.univ_sum_single` |
| Local source (symbol index warming) | `weight_eq_sum` | `Finsupp.weight_eq_sum`, `Finset.weightedVSubOfPoint_eq_of_sum_eq_zero`, `Finset.weightedVSubOfPoint_vadd_eq_of_sum_eq_one`, `Finset.weightedVSub_eq_weightedVSubOfPoint_of_sum_eq_zero` |
| Pinned tree `rg` | `(def\|theorem\|lemma) (weight\|weight_eq_sum\|weight_apply\|sum_fintype)\b\|Finsupp.weight_eq_sum\|sum_r_mul_ne` | Mathlib/Data/Finsupp/Weight.lean 100 proves the full sum for finite indices, using weight_apply at 85 and sum_fintype. |



**Phase 5.5** · Standard expansion orientation. No redundant arguments in the specialization. **RESTATE-BEFORE-SHIP** using the existing theorem directly.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.kroneckerSubst_monomial`, `MvPolynomial.kroneckerExp_injOn`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/GenWronskian.lean:19](../../../Roth/GenWronskian.lean#L19) | Export · `kroneckerExp kroneckerExp_apply kroneckerSubst_monomial kroneckerExp_injOn coeff_kroneckerSubst` |

Grepping both trees for `kroneckerExp_apply`, `weight_eq_sum`, `weight_apply` and `sum_fintype` found no repeated positional proof. Roth/Index.lean 126 already uses the general lemma with other weights.

**COMPOSABLE** · A direct term suffices by definitional equality. This exact proof passed in `M08Inline.lean`.

```lean
  Finsupp.weight_eq_sum (fun j ↦ k ^ (Fintype.equivFin σ j : ℕ)) d
```

## Verdict · NO-mathlib-has-it

Use `Finsupp.weight_eq_sum` from Mathlib/Data/Finsupp/Weight.lean 100. A scratch copy of the full module and updated export block compiled without the theorem. At line 103 replace its simp entry with `kroneckerExp, Finsupp.weight_eq_sum`. At line 114 also include `smul_eq_mul` in the restricted simp set. Remove the theorem and its export at Roth/GenWronskian.lean 19. If the abbreviation is also inlined, omit `kroneckerExp` from both simp sets.
