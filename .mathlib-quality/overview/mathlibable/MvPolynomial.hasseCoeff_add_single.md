# `MvPolynomial.hasseCoeff_add_single`

[Inventory H10](../../../PROJECT_OVERVIEW.md#h10) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:102](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L102) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

Increasing one exponent by one adds the binomial factor for the order reduced there by one, with no extra term if the order there is zero. Both multi-indices are arbitrary and a variable `i` is specified.

```lean
∀ {σ : Type u_1} (d k : σ →₀ ℕ) (i : σ), MvPolynomial.hasseCoeff d (k + Finsupp.single i 1) = MvPolynomial.hasseCoeff d k + if d i = 0 then 0 else MvPolynomial.hasseCoeff (d - Finsupp.single i 1) k
```

Applies `hasseCoeff_single_add` to isolate the varying coordinate. The erased orders coincide, so `Nat.choose_succ_succ'` gives the positive-order case and choosing zero gives the other case.

## Preliminary checks · Phase 2

8 body lines. The one-line definition test does not apply.

**BIG** · Pascal’s rule in one coordinate.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"multi-index" "Pascal" binomial coefficient recurrence increment coordinate` | Deformed binomial coefficients, no exact match. |
| General | `"Hasse derivative" "products of binomial coefficients" multi-index` | [IEEE paper p. 2374](https://perso.ens-lyon.fr/gilles.villard/BIBLIOGRAPHIE/PDF/ieee-2015.pdf#page=5) gives the componentwise product and zero convention. |
| Aliases | `"Vandermonde" "multi-index" binomial coefficients product identity` | Vandermonde matrices, no relevant recurrence. |
| nLab | `site:ncatlab.org "multi-index" Pascal binomial coefficient` | Multi-index notation only. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "multi-index" Pascal binomial coefficient` | [Multinomial inequality](https://math.stackexchange.com/questions/2036478/inequality-on-the-multinomial-coefficients) uses a different count. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "multi-index" Pascal binomial coefficient` | No direct hit. [Machida (2025), §4.1.1](https://arxiv.org/pdf/2507.05592#page=13) confirms the product convention. |
| Local | `clean.tex` | `Pascal`, `i_j`, `k_j`, `binomial` at 127–142 give the product without this recurrence. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Finite arithmetic, no scheme or categorical setting. |

A further search for `Recurrence` in [DLMF 26.3.5](https://dlmf.nist.gov/26.3.E5) gives the scalar rule for positive admissible lower indices. Applying it to one factor gives the multivariate rule. Zero conventions extend it outside that range.

## Generality and essentiality · Phases 4 and 5.5c

| Argument | Role and necessity |
|---|---|
| `σ` | Arbitrary variables, including finite tuples. |
| `d` | Lower orders determine the correction and boundary case. |
| `k` | Upper indices before incrementing. |
| `i` | Specifies the unique changed coordinate. |

**MAXIMALLY GENERAL** for a unit increment. Zero hypotheses to weaken. Larger increments give a convolution, a separate result.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | No premises. |
| 2 Filters | Finite product. |
| 3 Universal property | Numerical equality. |
| 4 Substructures | No closure. |
| 5 Scalars | Ring-independent. |
| 6 Categories | No morphisms. |
| 7 Index | Natural subtraction and choose intrinsic. |
| 8 Witness | Zero standalone `hasseCoeff` occurrences in the body, one `hasseCoeff_single_add` line. Reduction still uses the coefficient-specific split and scalar Pascal rule. No replaceable fixed witness. |
| 9 Guard | Dropping the conditional at `d = 0` would give one equal to two by truncated subtraction. |

No further modernization.

| Strategy | Assessment |
|---|---|
| Topology | No neighborhoods. |
| Algebra | No inclusions. |
| Analysis | No limits. |
| Categories | No construction. |
| Helpers | Use the proposed coordinate split. Equality of erased orders follows by extensionality. `Finsupp.erase_sub` requires an additive group. |

**MATHLIB-IDIOMATIC**. Risk N/A for a theorem.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `multi-index binomial coefficient Pascal rule for incrementing a single coordinate` | `Nat.succ_mul_binomial`, `Nat.binomial_succ_succ`, `Ring.multichoose_succ_succ`, `Nat.multichoose_succ_succ` |
| Lean Finder v4.28 | `binomial coefficient recurrence when adding one with zero lower index allowed` | `Nat.choose_succ_left`, `Nat.choose_succ_succ'`, `Nat.choose_succ_right`, `Nat.choose_succ_succ` |
| Loogle | `Nat.choose, _ = _ + _` | `Nat.choose_succ_succ`, `Nat.choose_symm_of_eq_add`, `Nat.choose_succ_self_right`, `Nat.choose_succ_left` |
| LeanSearch | `multi-index binomial coefficient Pascal rule for incrementing a single coordinate` | `Nat.choose_succ_succ`, `Nat.choose_succ_left`, `Nat.choose_succ_succ'`, `Nat.choose_succ_right` |
| LeanSearch | `binomial coefficient recurrence when adding one with zero lower index allowed` | `Nat.choose`, `Nat.choose_zero_right`, `Nat.choose_succ_left`, `Nat.choose_succ_succ'` |
| Local source (symbol index unavailable) | `choose_succ_succ` | `Nat.choose_succ_succ`, `Ring.choose_succ_succ`, `Nat.choose_succ_succ'` |
| Pinned tree `rg` | `hasseCoeff_add_single\|Finsupp\.choose_add_single\|(?:lemma\|theorem) (?:choose_succ_succ\|add_choose_eq\|choose_add\|choose_eq_choose_add)\b` | No multivariate recurrence. `Mathlib/Data/Nat/Choose/Basic.lean` 63–79 gives scalar Pascal and `Vandermonde.lean` 31 gives scalar convolution. |



Also tested Loogle `Finsupp.single, Finsupp.prod, Nat.choose` with no matches. The mathlib-only `exact?` probe on the expanded product in `H10.lean` found no direct proof.

**SHIP-AS-STATED** · Normal form and syntax OK. Use the increment on the left and the correction on the right. A positive-order hypothesis or a successor lower index would require a separate zero case in the product proof. No superfluous arguments.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.hasseDeriv_mul_X`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Grep in both libraries for `hasseCoeff_add_single`, `choose_succ_succ`, `Pascal` and additive coefficient formulas found no rederivation. The sole caller uses the rewrite at line 128.

**NOT-COMPOSABLE**. `Finsupp.mul_prod_erase'` and `Nat.choose_succ_succ'` leave a comparison of erased products, coordinate arithmetic and the zero branch. `Nat.add_choose_eq` with second argument one instead requires simplifying the scalar antidiagonal and restoring the remaining factors. The project’s splitting lemma is additional infrastructure.

## Verdict · YES-add-as-is

The standard product and scalar Pascal formulas in Phase 3 give this unconditional identity at the generality checked in Phase 4. Phases 5–6 show the missing coordinate recurrence. It lets `hasseDeriv_mul_X` immediately apply `Nat.cast_add` and `add_mul` to the monomial coefficient, with exactly the same condition as the operator identity.

Proposed PR **feat(Algebra/MvPolynomial): add Pascal’s rule for Hasse coefficients** in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`. Group with the coefficient and `hasseCoeff_single_add`. For the generalized split use `simp only [hasseCoeff_single_add, Finsupp.erase_same, add_zero, he]` at line 109, verified in the companion scratch module.

- [ ] Run `$mathlib-quality-for-codex:generalise MvPolynomial.hasseCoeff_add_single`.
- [ ] Run `$mathlib-quality-for-codex:cleanup` on the file and theorem.
- [ ] Select a reviewer from recent commits in that directory.
