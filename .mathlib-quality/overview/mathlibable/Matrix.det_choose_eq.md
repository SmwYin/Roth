# `Matrix.det_choose_eq`

[Inventory P03](../../../PROJECT_OVERVIEW.md#p03) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Integral and ring identities](../evidence/ForMathlib/Checks.lean#L71-L89) · [Inverse formula and polynomial columns](../evidence/ForMathlib/Checks.lean#L822-L848)

## Baseline · Phase 0

[ForMathlib/RingTheory/Polynomial/Wronskian.lean:52](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L52) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The determinant of the first Hasse derivatives detects dependence over characteristic-zero domains.

## Statement · Phase 1

The determinant of the matrix of binomial coefficients equals the Vandermonde product of the column parameters divided by the row factorials. The entries are taken in a field of characteristic zero. The finite list of natural column parameters may have repetitions.

```lean
∀ {K : Type u_1} [Field K] [CharZero K] {l : ℕ} (d : Fin l → ℕ), (Matrix.of fun μ ν ↦ ↑((d ν).choose ↑μ)).det = (∏ μ, (↑(↑μ).factorial)⁻¹) * ∏ i, ∏ j > i, (↑(d j) - ↑(d i))
```

Use `Nat.cast_choose_eq_descPochhammer_div` to factor out inverse factorials and transpose the falling factorial evaluation matrix. Each falling factorial is monic of the required degree, so `Matrix.det_eval_matrixOfPolynomials_eq_det_vandermonde` and `Matrix.det_vandermonde` give the product.

## Preliminary checks · Phase 2

9 body lines. The one-line definition test does not apply.

**SMALL** · μ is the order, ν selects the node d ν and l may be zero.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `Vandermonde determinant binomial coefficients choose product factorial formula binomial matrix arbitrary nonnegative integers` | Integer divisibility by the product of factorials is a consequence of the formula. |
| General | `Vandermonde determinant of falling factorial polynomials monic polynomials binomial coefficients integer identity commutative rings` | [Lototsky](https://dornsife.usc.edu/sergey-lototsky/wp-content/uploads/sites/211/2023/06/Vandermonde.pdf#page=1) discusses Vandermonde identities. The determinant needs the polynomial version below. |
| Aliases | `binomial determinant Pascal minors consecutive rows Krattenthaler Vandermonde determinant factorial denominators` | [Krattenthaler, Prop. 1](https://www.mat.univie.ac.at/~kratt/akkomb/detsurv.pdf#page=5) evaluates arbitrary polynomial columns of successive degrees by their leading coefficients. |
| nLab | `site:ncatlab.org binomial determinant Vandermonde factorial product matrix polynomial` | [Vandermonde determinant](https://ncatlab.org/nlab/show/Vandermonde%2Bdeterminant) uses the same sign for differences. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) binomial determinant Vandermonde factorial product matrix polynomial` | [Consecutive nodes](https://math.stackexchange.com/questions/2230544/determinant-of-matrix-defined-by-binomial-coefficient) with orders starting at 1 differ from P03. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 binomial determinant Vandermonde factorial product matrix polynomial` | The date filter surfaced older [Matala-aho and Seppälä, pp. 26–27](https://arxiv.org/pdf/1805.00750#page=26), reducing binomial determinants by falling factorials. A [2025 hit](https://arxiv.org/pdf/2508.07463#page=13) concerns convolution. |
| Local | `clean.tex` | `Vandermonde`, `Wronskian`, lines 182–194. The degree nodes give the formula over ℚ. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Elementary determinant identity with no geometric or categorical input. |

Using monic falling factorials in Proposition 1 gives the cleared identity over ℤ. Transport by the integer cast gives the ring form.

## Generality and essentiality · Phases 4 and 5.5c

| Argument | Role and necessity |
|---|---|
| K, Field | Determinant and differences need a commutative ring. Only division uses the field. |
| CharZero | Ensures the finitely many row factorials are nonzero. Drop after clearing. |
| l, d | Arbitrary finite size and natural nodes for Nat.choose. No injectivity or ordering needed. |

**STRICTLY NARROWER** · [Checks.lean 71–89](../evidence/ForMathlib/Checks.lean#L71) verifies the ring form. With only the Vandermonde import, `trials/P03.lean` also verified the field corollary under `∀ i : Fin l, ((i : ℕ).factorial : K) ≠ 0` and recovered P03, all clean under `lake env lean`. The same trial checks the polynomial variant for degrees ≤ j, with diagonal coefficient product.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | CommRing suffices. |
| 2 Filters | No limits. |
| 3 Universal property | Transport via Int.castRingHom. |
| 4 Substructures | No subspace needed. |
| 5 Scalars | Replace inverses by multiplication. |
| 6 Categories | No categorical layer. |
| 7 Index | Fin l tracks degrees and sign. |
| 8 Witness | One auxiliary matrix equality, three Matrix.of occurrences in the proof, no existential witness. |
| 9 Guard | In characteristic 2 with nodes 0,1,2 the determinant is 1 but the inverse formula gives 0. |

**Modern idiom available** · Clear the denominators before transporting the integer identity.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Evaluate falling factorials over ℤ, scale rows, transpose and map the determinant. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | Use RingHom.map_det. This avoids requiring NoZeroDivisors for monic_descPochhammer on the target. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Determinant of the matrix of binomial coefficients in consecutive orders equals the Vandermonde determinant divided by the product of factorials` | `Matrix.det_vandermonde_id_eq_superFactorial`, `Matrix.superFactorial_dvd_vandermonde_det`, `Matrix.det_projVandermonde`, `Matrix.det_vandermonde` |
| Lean Finder v4.28 | `Over a commutative ring multiplying the determinant of a matrix of binomial coefficients by the product of the factorials of the indices gives the Vandermonde product of differences` | `Matrix.det_vandermonde`, `Matrix.det_projVandermonde`, `Matrix.det_vandermonde_id_eq_superFactorial`, `Matrix.superFactorial_dvd_vandermonde_det` |
| Loogle | `Matrix.det, Nat.choose` | No result |
| LeanSearch | `Determinant of the matrix of binomial coefficients in consecutive orders equals the Vandermonde determinant divided by the product of factorials` | `Matrix.det_vandermonde`, `Matrix.vandermonde`, `Matrix.det_vandermonde_id_eq_superFactorial`, `Matrix.det_projVandermonde` |
| LeanSearch | `Over a commutative ring multiplying the determinant of a matrix of binomial coefficients by the product of the factorials of the indices gives the Vandermonde product of differences` | `Matrix.det_vandermonde`, `Matrix.det_projVandermonde`, `Matrix.det_mul_column`, `Matrix.superFactorial_dvd_vandermonde_det` |
| Local source (symbol index warming) | `det_choose` | `Nat.descFactorial_eq_factorial_mul_choose` |
| Pinned tree `rg` | `det_choose\|choose.*det_vandermonde\|det_vandermonde.*choose\|factorial.*det.*choose\|det_eval_matrixOfPolynomials\|det_descPochhammer\|det_binom\|cast_choose_eq_descPochhammer_div\|descFactorial_eq_factorial_mul_choose` | `LinearAlgebra/Vandermonde.lean:280,301–322` has monic evaluation, a private ℤ bridge and `superFactorial_dvd_vandermonde_det`. No public binomial equality. |



Additional Loogle checks on `Matrix.det` with `descPochhammer` or `Nat.factorial` gave no such identity. After a parser error and rate limit, `Matrix.det, Polynomial.eval, "Polynomial.coeff"` gave none and `Matrix.det, Polynomial.eval` found the monic result. Divisibility forgets the quotient.

**Phase 5.5** · Normal form OK, differences on the right as in `Matrix.det_vandermonde`. Syntax RESTATE, factorial product times determinant keeps the original row orientation and covers l = 0 without the successor convention of superFactorial. Replace Field by CommRing and drop CharZero. **RESTATE-BEFORE-SHIP**.

## Call sites · Phase 6

Direct same-file users include `Polynomial.hasseWronskian_ne_zero_of_natDegree_injective`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/Wronskian.lean:18](../../../Roth/Wronskian.lean#L18) | Export · `export Matrix (det_choose_eq)` |

Line 181 rewrites the leading coefficient to show nonvanishing. Grepping both trees for `det_choose`, `det_vandermonde` and determinants containing `choose` found only that use, the export and the unevaluated determinant.

**NOT-COMPOSABLE** · `Matrix.det_mul_column`, `Matrix.det_transpose` and `Matrix.det_eval_matrixOfPolynomials_eq_det_vandermonde` still need the entrywise falling factorial identity, degree and monicity proofs, and `Matrix.det_vandermonde`. The private integer lemma cannot be invoked externally.

## Verdict · YES-but-generalise-first

**MODERN-IDIOM · MODERATE** · The Phase 3 polynomial evaluation yields the Phase 4 integral formula. Phases 5–6 show the missing public equality. Prove it at `Mathlib/LinearAlgebra/Vandermonde.lean:301` by reusing the private calculation and transporting from ℤ.

```lean
theorem Matrix.factorial_mul_det_choose {R : Type*} [CommRing R] {l : ℕ} (d : Fin l → ℕ) :
    (∏ μ : Fin l, ((μ : ℕ).factorial : R)) *
      (Matrix.of fun μ ν : Fin l ↦ ((d ν).choose μ : R)).det =
    ∏ i : Fin l, ∏ j ∈ Finset.Ioi i, ((d j : R) - d i)
```

Use the equality as the explicit quotient after shifting nodes in `Matrix.superFactorial_dvd_vandermonde_det`. It combines with `Matrix.det_vandermonde_ne_zero_iff` for distinct cast degrees over domains in [Checks.lean 91–103](../evidence/ForMathlib/Checks.lean#L91). Keep P03 as the cancellation corollary. Run `$mathlib-quality-for-codex:generalise Matrix.det_choose_eq` before submission.
