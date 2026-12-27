# `Polynomial.sum_natDegree_update_lt`

[Inventory P11](../../../PROJECT_OVERVIEW.md#p11) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Single entry, sum and division-ring corollary](../evidence/ForMathlib/Checks.lean#L1071-L1118)

## Baseline · Phase 0

[ForMathlib/RingTheory/Polynomial/Wronskian.lean:153](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L153) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The determinant of the first Hasse derivatives detects dependence over characteristic-zero domains.

## Statement · Phase 1

Cancelling the leading term of one polynomial with another of the same degree strictly decreases the sum of the natural degrees if the replacement remains nonzero. A finite family with decidable index equality has coefficients in a division ring. The pivot is nonzero, the two natural degrees agree and the specified difference is nonzero.

```lean
∀ {K : Type u_1} [DivisionRing K] {ι : Type u_2} [Fintype ι] [DecidableEq ι] {φ : ι → Polynomial K} {ν ν' : ι}, φ ν ≠ 0 → φ ν' - Polynomial.C ((φ ν').leadingCoeff / (φ ν).leadingCoeff) * φ ν ≠ 0 → (φ ν).natDegree = (φ ν').natDegree → ∑ ρ, (Function.update φ ν' (φ ν' - Polynomial.C ((φ ν').leadingCoeff / (φ ν).leadingCoeff) * φ ν) ρ).natDegree < ∑ ρ, (φ ρ).natDegree
```

Scale by the quotient of leading coefficients and apply `degree_sub_lt_left` to the equal leading terms. The replacement is nonzero, so the strict decrease passes to natural degrees and then to their sum by `Finset.sum_lt_sum`.

## Preliminary checks · Phase 2

12 body lines. The one-line definition test does not apply.

**SMALL** · The sum is the induction measure for leading-term elimination.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `polynomial Wronskian elimination equal degrees subtract ratio leading coefficients strictly decreases sum of degrees` | Search surfaced [mathlib's binary Wronskian](https://leanprover-community.github.io/mathlib4_docs/Mathlib/RingTheory/Polynomial/Wronskian.html), no measure lemma. |
| General | `degree cancellation polynomials over rings difference same leading coefficient strictly smaller degree positive degree filtered bases` | [Chapman, lecture 22](https://users.math.msu.edu/users/adchapman/Lecture22.pdf#page=1) reduces leading terms in division over a field. |
| Aliases | `row reduction polynomial basis distinct degrees Gaussian elimination Wronskian pivot polynomial leading coefficients` | [Kukelova, §4](https://cmp.felk.cvut.cz/~kukelova/webthesis/docs/Kukelova-phd-2013.pdf#page=44) uses elimination in polynomial systems. |
| nLab | `site:ncatlab.org polynomial degree subtraction leading coefficient equal degree Wronskian elimination` | [Ruitenburg](https://ncatlab.org/nlab/files/Ruitenburg-Roots.pdf#page=5) distinguishes upper bounds from actual leading terms over rings. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) polynomial degree subtraction leading coefficient equal degree Wronskian elimination` | Elimination of prescribed leading terms in other problems. No matching sum criterion. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 polynomial degree subtraction leading coefficient equal degree Wronskian elimination` | [Karp, revised 2023, p. 9](https://arxiv.org/pdf/2110.02301#page=9) chooses polynomial bases with degree bounds for Wronskians. |
| Local | `clean.tex` | `eliminating equal`, lines 174–180. Work over ℚ by reducing a repeated degree. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Elementary univariate reduction. No geometric or higher categorical result needed. |

The field quotient supplies one way to cancel the top coefficient. The criterion below isolates the exact ring equation and accounts for natDegree 0 = 0.

## Generality and essentiality · Phases 4 and 5.5c

Write p = φ ν for the pivot and q = φ ν′ for the target.

| Argument | Role and necessity |
|---|---|
| K, DivisionRing | Division computes c. For an explicit c, Ring suffices. Left multiplication gives c times the leading coefficient of p in this order. |
| ι, Fintype, DecidableEq, φ, ν, ν′ | Supply the sum and updated entry. The local test uses only p and q. No distinctness needed. |
| hp | For the original quotient, p = 0 and q = 1 meet the other hypotheses but give no decrease. Positive common degree implies hp. |
| hne | Rules out cancelling constants under the other assumptions. Too strong for positive degrees, since X − X = 0 drops degree from 1 to 0. |
| hdeg | Aligns leading terms. With p = 1 and q = X, subtraction of 1 leaves the degree unchanged. |

**STRICTLY NARROWER** · `trials/P11.lean` compiled cleanly via `lake env lean`. It proves the pointwise and sum equivalences over Ring, then recovers the original theorem. In the division-ring case `div_mul_cancel₀` gives the coefficient equation. If the common degree were zero, both polynomials would be constants and hne would fail.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Ring with explicit c. |
| 2 Filters | No limits. |
| 3 Universal property | No universal object. |
| 4 Substructures | No substructure. |
| 5 Scalars | No domain or commutativity needed. |
| 6 Categories | No categories. |
| 7 Index | Any finite family, or no index type in the pointwise criterion. |
| 8 Witness | No Wronskian occurrence. One explicit ratio in the proof and one div_mul_cancel₀. The rest uses degree and finite sums. |
| 9 Guard | Two equal nonzero constants cancel but both natural degrees stay zero. Positivity is essential. |

**Modern idiom available** · Separate the polynomial criterion from the induction measure.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Use natDegree_sub_le and natDegree_C_mul_le. At the common bound, coeff_sub and coeff_C_mul test equality to zero. A tie then forces the difference to vanish. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | Finset.sum_erase_add and Function.update_of_ne cancel all unchanged summands. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Replacing one polynomial of a finite family by its difference with a multiple of another of equal degree strictly lowers the sum of the degrees when the leading terms cancel` | `Polynomial.natDegree_cancelLeads_lt_of_natDegree_le_natDegree_of_comm`, `Polynomial.exists_approx_polynomial_aux`, `Polynomial.natDegree_cancelLeads_lt_of_natDegree_le_natDegree`, `Polynomial.degree_sub_lt` |
| Lean Finder v4.28 | `For two equal-degree polynomials over a ring their difference after rescaling has strictly smaller natural degree exactly when the initial degree is positive and their leading coefficients cancel` | `Polynomial.natDegree_cancelLeads_lt_of_natDegree_le_natDegree_of_comm`, `Polynomial.natDegree_cancelLeads_lt_of_natDegree_le_natDegree`, `Polynomial.degree_sub_lt`, `MvPolynomial.degreeOf_sub_lt` |
| Loogle | `Polynomial.natDegree, HSub.hSub, LT.lt` | `Polynomial.nextCoeff_of_natDegree_pos`, `Polynomial.nextCoeff_eq_zero`, `Polynomial.natDegree_sub_eq_left_of_natDegree_lt`, `Polynomial.natDegree_sub_eq_right_of_natDegree_lt` |
| LeanSearch | `Replacing one polynomial of a finite family by its difference with a multiple of another of equal degree strictly lowers the sum of the degrees when the leading terms cancel` | `Polynomial.degree_sub_lt`, `Polynomial.IsMonicOfDegree.natDegree_sub_lt`, `Polynomial.natDegree_cancelLeads_lt_of_natDegree_le_natDegree`, `AddMonoidAlgebra.supDegree_sub_lt_of_leadingCoeff_eq` |
| LeanSearch | `For two equal-degree polynomials over a ring their difference after rescaling has strictly smaller natural degree exactly when the initial degree is positive and their leading coefficients cancel` | `Polynomial.degree_sub_lt`, `Polynomial.IsMonicOfDegree.natDegree_sub_lt`, `Polynomial.natDegree_cancelLeads_lt_of_natDegree_le_natDegree`, `Polynomial.cancelLeads` |
| Local source (symbol index warming) | `degree_sub_lt` | `Polynomial.degree_sub_lt`, `Polynomial.degree_sub_lt_left`, `Polynomial.degree_sub_lt_right`, `AddMonoidAlgebra.supDegree_sub_lt_of_leadingCoeff_eq` |
| Pinned tree `rg` | `degree_sub_lt\|natDegree_sub_lt\|natDegree.*sub.*leadingCoeff\|natDegree.*sub.*coeff\|natDegree.*_of_coeff_eq_zero\|degree_C_mul_of_mul_ne_zero\|leadingCoeff_C_mul\|sum_.*update.*lt\|sum_update` | `Algebra/Polynomial/Degree/Defs.lean:543` gives `degree_sub_lt_left` for matching actual leading terms. `CancelLeads.lean:41–54` scales both inputs and assumes commuting leading coefficients. |



Loogle `Polynomial.natDegree, Polynomial.leadingCoeff, HSub.hSub` found `Polynomial.div_wf_lemma` for monic division. Using `Polynomial.C` instead found constant subtraction. `Finset.sum, Function.update, LT.lt` returned none.

**Phase 5.5** · Normal form REFACTOR to a degree inequality iff positivity and the coefficient equation. Syntax RESTATE with explicit c, keeping the sum calculation local. Drop the index data from the pointwise lemma. Replace DivisionRing, hp and hne as above. **RESTATE-BEFORE-SHIP**.

## Call sites · Phase 6

Direct same-file users include `Polynomial.hasseWronskian_ne_zero_of_linearIndependent_field`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/Wronskian.lean:19](../../../Roth/Wronskian.lean#L19) | Export · `export Polynomial (sum_natDegree_update_lt)` |

Line 194 invokes the decrease after an independence-preserving update. The external entry only re-exports it. Grepping for `sum_natDegree_update_lt`, `degree_sub_lt_left` and `leadingCoeff /` found no independent rederivation.

**NOT-COMPOSABLE** · `Polynomial.degree_sub_lt_left`, `Polynomial.natDegree_lt_natDegree` and `Finset.sum_lt_sum` still need the rescaled degree and leading coefficient equalities and a proof for unaffected indices. `Polynomial.cancelLeads` changes both factors.

## Verdict · YES-but-generalise-first

**MODERN-IDIOM · MODERATE** · Phase 3 identifies the elimination step. Phase 4 verifies a sharper criterion than the related Phase 5 lemmas and Phase 6 separates the family bookkeeping.

```lean
theorem Polynomial.natDegree_sub_C_mul_lt_iff {R : Type*} [Ring R]
    {p q : R[X]} (c : R) (hd : p.natDegree = q.natDegree) :
    (q - C c * p).natDegree < q.natDegree ↔
      0 < q.natDegree ∧ q.leadingCoeff = c * p.leadingCoeff
```

Place this near `Polynomial.natDegree_C_mul_le`. It applies to exact leading-coefficient divisibility over ℤ and to rings with zero divisors. The checked sum version follows by erasing the updated index on both sides. Keep that application with the induction. Run `$mathlib-quality-for-codex:generalise Polynomial.sum_natDegree_update_lt` before submission.
