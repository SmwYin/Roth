# `MvPolynomial.hasseCoeff_le_two_pow`

[Inventory H33](../../../PROJECT_OVERVIEW.md#h33) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Finite product bound and corollary](../evidence/ForMathlib/Checks.lean#L497-L526)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:332](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L332) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

The natural binomial factor is bounded by two raised to the total degree of the exponent. Both multi-indices have finite support and natural entries over an arbitrary index type.

```lean
∀ {σ : Type u_1} (d k : σ →₀ ℕ), MvPolynomial.hasseCoeff d k ≤ 2 ^ Finsupp.degree k
```

Bounds each term by `Nat.choose_le_two_pow` and combines powers using `Finset.prod_pow_eq_pow_sum`. The sum of exponents on the order’s support is bounded by the total degree via `Finset.sum_le_sum_of_ne_zero`.

## Preliminary checks · Phase 2

5 body lines. The one-line definition test does not apply.

**SMALL** · A combinatorial coefficient estimate.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"multi-index" "binomial coefficient" "upper bound" 2 multivariate binomial theorem product` | Results on bad primes and generic binomial expansion gave no direct estimate. |
| General | `product of binomial coefficients bounded by binomial coefficient sum multivariate Vandermonde inequality` | [Wagner, Theorem 2.6](https://math.sun.ac.za/swagner/NotesComb.pdf#page=10) gives Vandermonde’s identity. Keeping one summand bounds a product of two binomial coefficients. |
| Aliases | `"multi-binomial" coefficient bound multiindex Taylor coefficient powers of 2` | [Definition 3.6](https://arno.uvt.nl/show.cgi?fid=186494#page=13) concerns multi-binomial terminology. |
| nLab | `site:ncatlab.org "multi-index" binomial coefficients inequality product bound` | Field theory and cohomology hits were incidental. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "multi-index" binomial coefficients inequality product bound` | [MSE question](https://math.stackexchange.com/questions/1338372/boundedness-of-binomial-coefficient-multi-index-hold-on) asks for a bound depending on total order. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "multi-index" binomial coefficients inequality product bound` | [Recent convolution hit](https://arxiv.org/pdf/2606.31455#page=4) treats general multi-index series. A follow-up on multivariate hypergeometric sampling also returned [a special case with unit capacities](https://arxiv.org/pdf/2110.02883#page=20). |
| Local | `clean.tex` | `Hasse`, `2^S` at 455–461 give the coarser estimate used for coefficient norms. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Finite counting has no scheme-theoretic or higher categorical input. |

For blocks of sizes `k i`, choosing exactly `d i` elements per block gives a subset of the choices of `∑ i, d i` elements overall. This iterated Vandermonde bound implies the local estimate, even for impossible choices.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ` | Arbitrary index type. |
| `k` | Block sizes, unrestricted. |
| `d` | Counts per block. Its degree also gives the lower argument in the stronger bound. |

**STRICTLY NARROWER THAN STANDARD** · One verified strengthening, with no new assumptions. The total-degree binomial bound is attained for one block. For `k = 4`, `d = 2` in one coordinate it gives 6 instead of 16. `trials/H33.lean` compiled the finite-set inequality, specialization and recovery with `lake env lean` (exit 0, no warnings). LSP diagnostics rejected the external scratch path.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | No extra instances. |
| 2 Filters | Finite sums only. |
| 3 Universal property | No universal property. |
| 4 Substructures | Any finite set of blocks works. |
| 5 Scalars | Natural-number counting. |
| 6 Categories | No categorical structure. |
| 7 Index | Generalize to arbitrary functions on a finite set. |
| 8 Witness | One explicit `hasseCoeff` unfolding and zero further occurrences. The real content applies to arbitrary products of `Nat.choose`. |
| 9 Guard | Preserve the coordinatewise product. `Finsupp.multinomial` counts a different object. |

**Modern idiom available** · A `Finset` lemma accepts arbitrary block sizes and required counts directly, without constructing finitely supported maps.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Induct on the finite set and keep one term of Vandermonde’s sum at each insertion. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | `Nat.add_choose_eq`, `Finset.single_le_sum`, `Nat.choose_le_choose`. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `product of coordinatewise binomial coefficients of natural multi-indices is bounded by two to the total degree of the upper indices` | `Nat.multinomial_two_mul_le_mul_multinomial`, `Nat.choose_le_two_pow`, `Nat.choose_succ_le_two_pow`, `Nat.choose_lt_two_pow` |
| Lean Finder v4.28 | `product of binomial coefficients is at most the binomial coefficient of sums` | `Nat.choose_le_add`, `Nat.multinomial_two_mul_le_mul_multinomial`, `Nat.pow_le_choose`, `Nat.choose_le_centralBinom` |
| Loogle | `Nat.choose, _ ≤ 2 ^ _` | `Nat.choose_le_two_pow`, `Nat.choose_succ_le_two_pow` |
| LeanSearch | `product of coordinatewise binomial coefficients of natural multi-indices is bounded by two to the total degree of the upper indices` | `Nat.choose_le_pow_div`, `Nat.multinomial_two_mul_le_mul_multinomial`, `Finsupp.multinomial`, `Nat.multinomial` |
| LeanSearch | `product of binomial coefficients is at most the binomial coefficient of sums` | `Nat.choose_le_add`, `Nat.choose_le_middle`, `Nat.choose_mul`, `Nat.multinomial_two_mul_le_mul_multinomial` |
| Local source (symbol index unavailable) | `choose_le_two_pow` | `Nat.choose_le_two_pow` |
| Pinned tree `rg` | `choose_le_two_pow\|choose_mul_le_choose\|prod_choose_le\|prod.*choose.*le\|choose.*le_choose_add\|sum_le_sum_of_ne_zero \|prod_pow_eq_pow_sum \(` | `Data/Nat/Choose/Bounds.lean:96` bounds one factor. `Algebra/BigOperators/Group/Finset/Basic.lean:656` collects powers. |



Additional pinned grep found `Nat.add_choose_eq` at `Data/Nat/Choose/Vandermonde.lean:31`. Loogle `Nat.choose, _ * _ ≤ _` gave no result, and `Nat.choose, Finset.prod, _ ≤ _` found a factorization and a Mahler measure result. Pinned local lookup for `prod_choose_le_choose_sum` was empty.

**REFACTOR** · Syntax and orientation OK. Preserve the lower order on the right before relaxing the estimate. Neither index is redundant.

## Call sites · Phase 6

No same-file callers.

1 reference across 1 other file, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/CoeffNorm.lean:131](../../../Roth/CoeffNorm.lean#L131) | `Roth.hasseCoeff_le_two_pow_sum_aux` · `(hasseCoeff_le_two_pow d k).trans <\| Nat.pow_le_pow_right two_pos <\| by` |

Grep for `choose_le_two_pow` and bounds on `hasseCoeff` found no rederivation. The caller passes the estimate to `Roth/CoeffNorm.lean:145,162`.

**NOT-COMPOSABLE**. `Finset.prod_le_prod`, `Nat.choose_le_two_pow` and `Finset.prod_pow_eq_pow_sum` only reach the exponent on `d.support`. Moving to `k.degree` needs a support comparison and power monotonicity. Alternatively `Nat.add_choose_eq` and `Finset.single_le_sum` handle two blocks and require induction.

## Verdict · YES-but-generalise-first

**MODERN-IDIOM · MODERATE**. Phase 3 gives the Vandermonde argument. Phase 4 verified the following API missing in Phase 5. Place the finite-set result by `Nat.add_choose_eq` and the specialization in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`.

```lean
theorem Finset.prod_choose_le_choose_sum {ι : Type*} (s : Finset ι) (k d : ι → ℕ) :
    (∏ i ∈ s, (k i).choose (d i)) ≤ (∑ i ∈ s, k i).choose (∑ i ∈ s, d i)

theorem MvPolynomial.hasseCoeff_le_choose_degree {σ : Type*} (d k : σ →₀ ℕ) :
    MvPolynomial.hasseCoeff d k ≤ k.degree.choose d.degree
```

Apply the first theorem to `d.support`, then use `Nat.choose_le_choose` on the upper argument. This enables `Nat.choose_le_middle` or `Nat.choose_le_pow` for finer estimates. The Phase 6 caller can keep H33 via `(hasseCoeff_le_choose_degree d k).trans (Nat.choose_le_two_pow _ _)`. Run `$mathlib-quality-for-codex:generalise MvPolynomial.hasseCoeff_le_two_pow` before proposing it.
