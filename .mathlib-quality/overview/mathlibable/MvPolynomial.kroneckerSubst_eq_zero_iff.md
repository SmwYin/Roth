# `MvPolynomial.kroneckerSubst_eq_zero_iff`

[Inventory M12](../../../PROJECT_OVERVIEW.md#m12) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Substitution and bounded-family corollary](../evidence/ForMathlib/Checks.lean#L17-L66) · [One witness and zero reflection](../evidence/ForMathlib/Checks.lean#L1254-L1277)

## Baseline · Phase 0

[ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:141](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L141) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Kronecker substitution and a chain rule give a nonzero generalized Wronskian with bounded derivative orders.

## Statement · Phase 1

A polynomial in the prescribed degree range vanishes exactly when its Kronecker image vanishes. A polynomial over a commutative semiring in finitely many enumerated variables, with every partial degree strictly below the base.

```lean
∀ {σ : Type u_1} {R : Type u_2} [Fintype σ] [CommSemiring R] {k : ℕ} {P : MvPolynomial σ R}, (∀ (j : σ), MvPolynomial.degreeOf j P < k) → ((MvPolynomial.kroneckerSubst k) P = 0 ↔ P = 0)
```

A zero image forces every supported coefficient to vanish by `coeff_kroneckerSubst` and `monomial_le_degreeOf`, so the support is empty. The converse uses `map_zero`.

## Preliminary checks · Phase 2

4 body lines. The one-line definition test does not apply.

**SMALL** · A four-line reduction to coefficient recovery.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `Kronecker substitution polynomial identity testing individual degree nonzero univariate polynomial bound` | [Identity testing §3](https://www.csa.iisc.ac.in/~chandan/research/PID_CR.pdf#page=5) states this equivalence for finite fields and individual degrees below the base. |
| General | `isolating weight Kronecker substitution nonzero polynomial coefficients isolated monomial weights` | [Basis isolation, p. 8](https://eccc.weizmann.ac.il/report/2014/085/download/#page=8) uses weighted nonvanishing. [Separating weights, p. 23](https://eccc.weizmann.ac.il/report/2025/061/download/#page=23) distinguishes monomials in a chosen set. |
| Aliases | `sparse polynomial univariate projection preserves nonvanishing noncolliding term` | Sparse arithmetic and irreducible projections, no sharper iff. |
| nLab | `site:ncatlab.org Kronecker substitution nonzero polynomial sparse` | Roots and Kronecker delta, unrelated. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) Kronecker substitution nonzero polynomial sparse` | Matrix products and sparse linear systems. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 Kronecker substitution nonzero polynomial sparse` | [Reduction methods (2024)](https://arxiv.org/abs/2403.12716) studies alternative encodings for multiplication. |
| Local | `clean.tex` | `Kronecker` and `representation` at 246–271 give the restricted coefficient argument and collision counterexample. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Finite polynomial identities need neither schemes nor higher category theory. |

The standard bounded form has independent use in identity testing. [Cslib Frontier WeightSubstitution](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/Data/MvPolynomial/WeightSubstitution.html) obtains nonvanishing for a linear form by finding a uniquely weighted supported monomial. Indexed excerpt only, outside pinned mathlib.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ`, `Fintype σ`, `k` | The enumeration and base supply a weight. General weights allow infinite variable types. |
| `R`, `P` | Commutative semiring and input polynomial. No domain or nontriviality needed. |
| `hP` | Sufficient for separation. Over ℤ with base two and positions 0,1, X₁ − X₀² maps to zero. Removing all restrictions fails. |

**STRICTLY NARROWER** · A singleton support can have arbitrarily high degrees. `M12Zero.lean` passed with `Mathlib.RingTheory.MvPolynomial.Basic`, proving both the support iff and original recovery from [restricted injectivity](../evidence/ForMathlib/Checks.lean#L41). It also deduced nonvanishing from one [isolated coefficient](../evidence/ForMathlib/Checks.lean#L1236), allowing collisions elsewhere.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Drop Fintype via weights. |
| 2 Filters | No limits. |
| 3 Universal property | Keep aeval. |
| 4 Substructures | Use restrictSupport for a common exponent set. |
| 5 Scalars | CommSemiring suffices. |
| 6 Categories | No categories. |
| 7 Index | All supports are finite. |
| 8 Witness | Zero direct kroneckerSubst calls and one coeff_kroneckerSubst use. Recovery on support is the only special property. |
| 9 Guard | The support iff includes P = 0. An isolated supported term gives only the nonzero branch and cannot be required for zero. |

**MODERN-IDIOM** · The same submodule gives [linear independence](../evidence/ForMathlib/Checks.lean#L50) directly, bypassing the current caller's degree estimate.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Keep coefficient comparison for isolated terms. Use Set.InjOn.eq_iff against zero for the uniform statement. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | Submodule.zero_mem and map_zero provide the zero argument. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Kronecker substitution bounded degrees preserves nonzero polynomials` | `Polynomial.expand_ne_zero`, `MvPolynomial.expand_ne_zero`, `Polynomial.ne_zero_of_coe_le_degree`, `ChevalleyThm.MvPolynomialC.degBound_pos` |
| Lean Finder v4.28 | `a polynomial remains nonzero under evaluation at powers of X when a supported exponent is isolated by weights` | `MvPolynomial.exists_mem_support_not_dvd_of_forall_totalDegree_le`, `MvPolynomial.coeff_toPolynomialAdjoinImageCompl_ne_zero`, `MvPolynomial.combinatorial_nullstellensatz_exists_eval_nonzero`, `Finsupp.NonTorsionWeight.ne_zero` |
| Loogle | `MvPolynomial.aeval, Polynomial, Ne` | No result |
| LeanSearch | `Kronecker substitution bounded degrees preserves nonzero polynomials` | `Polynomial.expand_ne_zero`, `MonomialOrder.ne_zero_of_degree_ne_zero`, `Polynomial.ne_zero_of_natDegree_gt`, `Polynomial.map_ne_zero` |
| LeanSearch | `a polynomial remains nonzero under evaluation at powers of X when a supported exponent is isolated by weights` | `MvPowerSeries.weightedHomogeneousComponent_of_weightedOrder`, `MvPolynomial.weightedHomogeneousComponent_eq_zero_of_notMem`, `MvPowerSeries.ne_zero_iff_exists_coeff_ne_zero_and_weight`, `MvPolynomial.IsWeightedHomogeneous` |
| Local source (symbol index warming) | `aeval_ne_zero` | `Polynomial.aeval_ne_zero_of_isCoprime`, `Irreducible.aeval_ne_zero_of_natDegree_ne_one`, `Polynomial._root_.Irreducible.aeval_ne_zero_of_natDegree_ne_one`, `minpoly.aeval_ne_zero_of_dvdNotUnit_minpoly` |
| Pinned tree `rg` | `(aeval\|subst\|expand\|rename\|map\|comp).*(_eq_zero_iff\|_ne_zero\|injOn).*\|([Kk]ronecker\|[Ii]solat).*([Ss]ubst\|[Ww]eight)` | Narrowing the broad search to MvPolynomial found expand_ne_zero (Algebra/MvPolynomial/Expand.lean 105) preserving distinct variables and rename_eq_zero_iff_of_injective (Rename.lean 107) requiring injective renaming. |



Loogle `MvPolynomial.aeval, Set.InjOn` gave no result. `MvPolynomial.aeval, "eq_zero_iff"` returned two scalar tower lemmas at RingTheory/MvPolynomial/Tower.lean 59–64, comparing evaluations across algebras.

**Phase 5.5** · Normal orientation and implicit base inferred from the application. No redundant argument as stated. **RESTATE-BEFORE-SHIP** with a support hypothesis in the primary theorem.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.linearIndependent_kroneckerSubst`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/GenWronskian.lean:20](../../../Roth/GenWronskian.lean#L20) | Export · `kroneckerSubst_eq_zero_iff linearIndependent_kroneckerSubst` |

Grep for the name, zero images under substitution and `mem_support_iff.1 hd` found no second derivation. Primitive.lean 75 uses a similar support argument without substitution.

**NOT-COMPOSABLE** · `Set.InjOn.eq_iff`, `Submodule.zero_mem` and `map_zero` still require the new restricted injectivity proof. Global `map_eq_zero_iff` fails on the displayed kernel element.

## Verdict · YES-but-generalise-first

**LITERATURE-WEAKENING and MODERN-IDIOM · CHEAP** · Place the following result with weighted coefficient recovery and specialize via M10.

```lean
theorem aeval_X_pow_eq_zero_iff {σ R : Type*} [CommSemiring R]
    {w : σ → ℕ} {P : MvPolynomial σ R}
    (hw : Set.InjOn (Finsupp.weight w) (P.support : Set (σ →₀ ℕ))) :
    aeval (fun i ↦ (Polynomial.X : Polynomial R) ^ w i) P = 0 ↔ P = 0
```

Run `$mathlib-quality-for-codex:generalise MvPolynomial.kroneckerSubst_eq_zero_iff` before submission.
