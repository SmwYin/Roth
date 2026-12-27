# `MvPolynomial.kroneckerExp_injOn`

[Inventory M10](../../../PROJECT_OVERVIEW.md#m10) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Injective positions, the existing case and even positions](../evidence/ForMathlib/Checks.lean#L1176-L1229)

## Baseline · Phase 0

[ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:107](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L107) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Kronecker substitution and a chain rule give a nonzero generalized Wronskian with bounded derivative orders.

## Statement · Phase 1

Distinct exponent vectors with all digits less than the base give distinct encoded exponents. A finite enumerated variable type and two exponent vectors with each coordinate strictly below the natural base.

```lean
∀ {σ : Type u_1} [Fintype σ] {k : ℕ}, Set.InjOn ⇑(MvPolynomial.kroneckerExp k) {d | ∀ (j : σ), d j < k}
```

For bases at most one, each coordinate has at most one allowed value. Otherwise use `kroneckerExp_apply` to identify the sum with a fixed-length digit expansion and recover the digits by `Nat.ofDigits_inj_of_len_eq`.

## Preliminary checks · Phase 2

15 body lines. The one-line definition test does not apply.

**SMALL** · The reusable content is uniqueness of a weighted expansion.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `Kronecker substitution exponent encoding injective bounded degrees unique base expansion monomial powers` | [Kronecker substitution, §2.3.2](https://www.iitgoa.ac.in/~arpita/articles/PITAndLowerBoundsForSumABPs.pdf#page=37) treats separation of bounded-degree monomials. |
| General | `uniqueness positional expansion arbitrary sparse digits finite support natural index powers radix injective polynomial exponents` | [Cslib Frontier, Radix.Unique](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/Data/Nat/Radix/Unique.html) describes Nat.eq_of_sum_mul_pow_eq for arbitrary finite sets and distinct positions. |
| Aliases | `Kronecker code injectivity base B sparse interpolation digit decoder bounded monomial collisions` | [Cslib Frontier, SparseAllCharInterpolation](https://www.cslib.io/cslib-frontier/CslibFrontier/Computability/Circuit/Arithmetic/PIT/SparseAllCharInterpolation.html) gives a Fin n positional code and its digit decoder. |
| nLab | `site:ncatlab.org Kronecker substitution exponent collision-free sparse polynomials encoding base` | Only unrelated Kronecker pairings and symbols. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) Kronecker substitution exponent collision-free sparse polynomials encoding base` | Sparse matrix and tensor product discussions, no matching exponent test. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 Kronecker substitution exponent collision-free sparse polynomials encoding base` | The filtered query returned older papers. [A 2024 study](https://arxiv.org/pdf/2403.12716#page=2) treats alternative Kronecker encodings. |
| Local | `clean.tex` | `representation` and `coefficient` at 242–255 assert uniqueness of bounded positional digits. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | No geometric or higher categorical inputs to radix uniqueness. |

Cslib evidence is from indexed excerpts because direct access failed. Distinct positions are the relevant condition. Finite supports allow the same argument on infinite types.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ`, `Fintype σ` | Drop Fintype. Choose `e : σ → ℕ` injective. If positions coincide, two distinct unit vectors collide for k ≥ 2. |
| `k` | No lower bound. At zero the set is empty for nonempty σ and a singleton for empty σ. At one only the zero vector qualifies. |
| Digit restriction | Necessary in general. At positions 0 and 1 the digit k at 0 has the same value as the digit 1 at 1. |

**STRICTLY NARROWER** · `M10Positions.lean` compiled with mathlib alone. Push each vector to ℕ by `Finsupp.mapDomain`. For k > 1 fill unused positions with zero, pad both supports to the same length and apply `Nat.ofDigits_inj_of_len_eq`. The trial includes the original specialization and infinitely many even positions.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Remove Fintype in favor of an injective position map. |
| 2 Filters | Only finite sums. |
| 3 Universal property | No universal construction. |
| 4 Substructures | Set.InjOn retains the bounded digit set. |
| 5 Scalars | The weight remains a natural additive map. |
| 6 Categories | No categories. |
| 7 Index | Any natural positions work, with gaps permitted. |
| 8 Witness | One equivFin occurrence, one kroneckerExp term and one kroneckerExp_apply rewrite. The surjectivity step is replaced by zero padding. |
| 9 Guard | Keep natural positional powers. Arbitrary weights need their own separation hypothesis. |

**MODERN-IDIOM** · This supplies the `Set.InjOn` hypothesis of [weighted support recovery](../evidence/ForMathlib/Checks.lean#L28) and also covers the finite sum in mathlib's Noether normalization argument.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Reduce to fixed-length digit uniqueness on the union of supports. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | Finsupp.mapDomain_injective, Finsupp.sum_mapDomain_index_inj and Nat.ofDigits_inj_of_len_eq. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `The sum of a polynomial exponent vector times base powers indexed by a finite enumeration uniquely identifies the vector when all digits are less than the base` | `Nat.injOn_ofDigits`, `Nat.ofDigits_inj_of_len_eq`, `Nat.digits.injective`, `Nat.setInvOn_digitsAppend_ofDigits` |
| Lean Finder v4.28 | `The additive weight with powers of a natural radix at injective natural positions is injective on finitely supported functions whose digits are below the radix` | `Behrend.map_injOn`, `Nat.digits.injective`, `Nat.injOn_ofDigits`, `Nat.ofDigits_inj_of_len_eq` |
| Loogle | `Nat.ofDigits, _ = _ → _ = _` | `Nat.digits_zero_of_eq_zero`, `Nat.ofDigits_add_ofDigits_eq_ofDigits_zipWith_of_length_eq`, `Nat.ofDigits_inj_of_len_eq` |
| LeanSearch | `The sum of a polynomial exponent vector times base powers indexed by a finite enumeration uniquely identifies the vector when all digits are less than the base` | `Polynomial.eval_eq_sum_range'`, `Polynomial.aeval_eq_sum_range`, `Polynomial.as_sum_range_C_mul_X_pow'`, `Polynomial.degreeLTEquiv` |
| LeanSearch | `The additive weight with powers of a natural radix at injective natural positions is injective on finitely supported functions whose digits are below the radix` | `Behrend.map_injOn`, `Polynomial.ofFinsupp.inj`, `Finset.geomSum_injective`, `Nat.injOn_ofDigits` |
| Local source (symbol index warming) | `ofDigits_inj` | `Nat.ofDigits_inj_of_len_eq` |
| Pinned tree `rg` | `ofDigits_inj\|ofDigits_eq_sum_mapIdx\|sum_r_mul_ne\|weight.*injOn\|injOn_weight\|mapDomain_injective\|sum_mapDomain_index_inj` | Data/Nat/Digits/Defs.lean 312 gives fixed-length lists. RingTheory/NoetherNormalization.lean 90 has a private special case. Combinatorics/Additive/AP/Three/Behrend.lean 162 handles functions on Fin n. |



Additional Loogle checks for `Finsupp.weight, Set.InjOn` and `Finset.sum, HPow.hPow, Set.InjOn` returned no result.

**Phase 5.5** · Bounded-set injectivity is canonical. **RESTATE-BEFORE-SHIP** to replace the enumeration. No further redundant conditions.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.coeff_kroneckerSubst`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/GenWronskian.lean:19](../../../Roth/GenWronskian.lean#L19) | Export · `kroneckerExp kroneckerExp_apply kroneckerSubst_monomial kroneckerExp_injOn coeff_kroneckerSubst` |

Searching both trees for `kroneckerExp_injOn`, `ofDigits_inj_of_len_eq`, positional weights and `sum_r_mul_ne` found no duplicate. Line 135 excludes other exponents with the same weight.

**NOT-COMPOSABLE** · `Behrend.map_injOn` uses functions on consecutive Fin n positions. Even the original requires expanding the weight, reindexing by an equivalence and pulling equality back to Finsupp. The list theorem additionally requires the sum-to-digits identity. Neither handles sparse positions directly.

## Verdict · YES-but-generalise-first

**LITERATURE-WEAKENING and MODERN-IDIOM · MODERATE** · Use a separate arithmetic lemma with the verified signature below.

```lean
theorem Finsupp.injOn_weight_pow {σ : Type*} {e : σ → ℕ}
    (he : Function.Injective e) {k : ℕ} :
    Set.InjOn (Finsupp.weight (fun i ↦ k ^ e i) : (σ →₀ ℕ) →+ ℕ)
      {d | ∀ j, d j < k}
```

Specialize with `Fin.val_injective.comp (Fintype.equivFin σ).injective`. Run `$mathlib-quality-for-codex:generalise MvPolynomial.kroneckerExp_injOn` before submission.
