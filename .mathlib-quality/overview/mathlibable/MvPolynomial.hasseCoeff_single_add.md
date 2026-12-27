# `MvPolynomial.hasseCoeff_single_add`

[Inventory H09](../../../PROJECT_OVERVIEW.md#h09) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Coordinate split](../evidence/ForMathlib/Checks.lean#L263-L273)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:91](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L91) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

When the remaining exponent vanishes at `i`, the binomial factor splits into a single ordinary binomial coefficient and the product for the remaining coordinates. The exponent is the sum of `n` concentrated at `i` and a multi-index with value zero at `i`. The derivative order is arbitrary.

```lean
∀ {σ : Type u_1} {i : σ} {n : ℕ} {k' : σ →₀ ℕ}, k' i = 0 → ∀ (d : σ →₀ ℕ), MvPolynomial.hasseCoeff d (Finsupp.single i n + k') = n.choose (d i) * MvPolynomial.hasseCoeff (Finsupp.erase i d) k'
```

Splits off coordinate `i` by `Finsupp.mul_prod_erase'`. On the erased support `Finsupp.single_eq_of_ne` removes the single-coordinate summand.

## Preliminary checks · Phase 2

7 body lines. The one-line definition test does not apply.

**SMALL** · Supporting coordinate identity.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"multi-index" binomial coefficients one coordinate factor Hasse derivative` | [Carbery–Iliopoulou appendix](https://kar.kent.ac.uk/85214/1/Joints%20formed%20by%20lines%20and%20a%20k-plane%2C%20and%20a%20discrete%20estimate%20of%20Kakeya%20type.pdf#page=35) uses coordinate vectors, no explicit split found. |
| General | `"Hasse derivative" "products of binomial coefficients" multi-index` | [IEEE paper p. 2374](https://perso.ens-lyon.fr/gilles.villard/BIBLIOGRAPHIE/PDF/ieee-2015.pdf#page=5) gives unrestricted coordinate products. |
| Aliases | `"higher derivations" multi-index product binomial coefficients partial derivatives` | [Takasaki p. 144](https://www2.yukawa.kyoto-u.ac.jp/~kanehisa.takasaki/res/theta87.pdf#page=2) uses the same product and entrywise addition. |
| nLab | `site:ncatlab.org "multi-index" product binomial coefficients Hasse` | Field theory and cohomology, no match. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "multi-index" product binomial coefficients Hasse` | [Bounds question](https://math.stackexchange.com/questions/1338372/boundedness-of-binomial-coefficient-multi-index-hold-on) concerns estimates. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "multi-index" product binomial coefficients Hasse` | No exact hit. [Machida (2025), §4.1.1](https://arxiv.org/pdf/2507.05592#page=13) confirms arbitrary exponent products. |
| Local | `clean.tex` | `i_j`, `k_j`, `split` at 127–142 give the unrestricted product. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Finite numerical product, no schemes or categorical construction. |

The standard product uses the entire upper entry. Splitting at one coordinate directly implies the unrestricted formula below. The sources do not separately name this rewrite.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ`, `i` | Arbitrary variables and the distinguished coordinate. Both needed. |
| `n` | Increment to the upper index. |
| `k'` | Residual exponent, also contributes at `i`. |
| `hi` | Needed to write only `n.choose (d i)`. Drop with the corrected upper entry. |
| `d` | Arbitrary derivative order, supplies lower index and support. |

**STRICTLY NARROWER THAN STANDARD** · One verified weakening. The scratch copy `H09.lean` passed `lake env lean` including the Pascal caller, exit 0 without diagnostics.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Local equality, no class. |
| 2 Filters | Finite. |
| 3 Universal property | Numerical equality. |
| 4 Substructures | No closure. |
| 5 Scalars | Ring-independent. |
| 6 Categories | No morphisms. |
| 7 Index | Variables arbitrary, multiplicities natural. |
| 8 Witness | Two `hasseCoeff` occurrences on one line, zero after expansion. Abstract extraction already exists as `Finsupp.mul_prod_erase'`. The residual equality also needs the singleton off its coordinate. |
| 9 Guard | Setting `k' i = 0` recovers the original. Simply deleting `hi` fails at `n = 0`, `k' = d = single i 1`, giving one versus zero. |

No further modernization required.

| Strategy | Assessment |
|---|---|
| Topology | No neighborhoods. |
| Algebra | No inclusions. |
| Analysis | No limits. |
| Categories | No construction. |
| Helpers | Extraction and product congruence available. |

**MATHLIB-IDIOMATIC**. Risk N/A for a theorem.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `multi-index Hasse coefficient of one exponent plus a disjoint multi-index factors into choose and residual product` | `HahnSeries.coeff_toOrderTopSubOnePos_pow`, `Nat.succ_mul_binomial`, `Polynomial.hasseDeriv_coeff`, `MvPowerSeries.coeff_mul_prod_one_sub_of_lt_weightedOrder` |
| Lean Finder v4.28 | `split one coordinate from a finitely supported product when adding a single arbitrary exponent` | `Finsupp.split`, `Finsupp.split_apply`, `Finsupp.mul_prod_erase'`, `Finsupp.single_of_single_apply` |
| Loogle | `Finsupp.erase, Finsupp.prod, _ * _ = _` | `Finsupp.mul_prod_erase`, `Finsupp.mul_prod_erase'` |
| LeanSearch | `multi-index Hasse coefficient of one exponent plus a disjoint multi-index factors into choose and residual product` | `Finsupp.multinomial_update`, `Multiset.multinomial_filter_ne`, `Polynomial.hasseDeriv_comp`, `LaurentSeries.hasseDeriv_comp_coeff` |
| LeanSearch | `split one coordinate from a finitely supported product when adding a single arbitrary exponent` | `Finsupp.mul_prod_erase'`, `Finsupp.split`, `Finsupp.fst_sumFinsuppAddEquivProdFinsupp`, `Finsupp.fst_sumFinsuppEquivProdFinsupp` |
| Local source (symbol index unavailable) | `mul_prod_erase` | `Finset.mul_prod_erase`, `Finsupp.mul_prod_erase`, `Finsupp.mul_prod_erase'`, `List.CommMonoid.mul_prod_eraseIdx` |
| Pinned tree `rg` | `hasseCoeff_single_add\|Finsupp\.choose_single_add\|(?:lemma\|theorem) (mul_prod_erase\|prod_congr\|prod_add_index)\b` | No coefficient theorem. `Mathlib/Algebra/BigOperators/Finsupp/Basic.lean` 170 and 183 provide extraction and congruence. |



**RESTATE-BEFORE-SHIP** · Normal form OK. Keep the scalar times the erased product on the right. Prefer direct rewriting of `single i n + k'` to first decomposing `k'` as a singleton plus its erasure. Drop one premise with the corrected factor.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.hasseCoeff_add_single`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Grep of both libraries for `hasseCoeff_single_add`, `mul_prod_erase` and `Finsupp.prod_congr` found no independent derivation.

**NOT-COMPOSABLE**. Mathlib-only `exact?` on the expanded generalized product failed in `H09Search.lean`. `Finsupp.mul_prod_erase'` leaves the singleton in the residual product. `Finsupp.prod_congr` requires proving equality off the erased coordinate via `Finsupp.support_erase` and `Finsupp.single_eq_of_ne`. Alternatively `Finsupp.prod_add_index` requires multiplicativity under addition, which binomial factors lack.

## Verdict · YES-but-generalise-first · CHEAP

**LITERATURE-WEAKENING** · Phase 3 supplies the unrestricted product. Phase 4 verified the following change. Phases 5–6 identify the missing step of removing an arbitrary increment from the remaining factors.

```lean
theorem hasseCoeff_single_add {σ : Type*} {i : σ} {n : ℕ} {k' : σ →₀ ℕ} (d : σ →₀ ℕ) :
    hasseCoeff d (Finsupp.single i n + k') =
      (n + k' i).choose (d i) * hasseCoeff (d.erase i) k' := by
  classical
  rw [hasseCoeff, ← Finsupp.mul_prod_erase' d i _ (by simp), hasseCoeff]
  congr 1
  · simp
  · refine Finsupp.prod_congr fun j hj ↦ ?_
    rw [Finsupp.support_erase] at hj
    simp [Finsupp.single_eq_of_ne (Finset.ne_of_mem_erase hj)]
```

Run `$mathlib-quality-for-codex:generalise MvPolynomial.hasseCoeff_single_add` before submission with the coefficient API. Update the docstring and use the verified `simp only [hasseCoeff_single_add, Finsupp.erase_same, add_zero, he]` at line 109.
