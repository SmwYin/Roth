# `Polynomial.hasseWronskian_update_sub_smul`

[Inventory P09](../../../PROJECT_OVERVIEW.md#p09) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Alternating map, both Wronskians and an update proof](../evidence/ForMathlib/Checks.lean#L894-L934) · [Span, kernel and column operation](../evidence/ForMathlib/Checks.lean#L1004-L1037)

## Baseline · Phase 0

[ForMathlib/RingTheory/Polynomial/Wronskian.lean:132](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L132) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The determinant of the first Hasse derivatives detects dependence over characteristic-zero domains.

## Statement · Phase 1

Subtracting a constant multiple of another polynomial from one family member leaves the Hasse Wronskian unchanged. The two columns are distinct and the scalar belongs to the commutative coefficient ring.

```lean
∀ {l : ℕ} {R : Type u_1} [CommRing R] {φ : Fin l → Polynomial R} {ν ν' : Fin l}, ν ≠ ν' → ∀ (c : R), Polynomial.hasseWronskian (Function.update φ ν' (φ ν' - Polynomial.C c * φ ν)) = Polynomial.hasseWronskian φ
```

Linearity of each Hasse derivative identifies the changed matrix with a column update. Apply `Matrix.det_updateCol_add_smul_self` with scalar `-C c`.

## Preliminary checks · Phase 2

5 body lines. The one-line definition test does not apply.

**SMALL** · Elementary column operation.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `Wronskian polynomials unchanged by subtracting constant multiple of another polynomial column operation` | [Alotaibi §5](https://www.calstatela.edu/sites/default/files/alotaibi_calstatela_0962n_11645.pdf#page=33) gives the binary determinant. |
| General | `alternating multilinear map invariant adding linear combination of other inputs elementary operation over ring determinant` | [Penn §6.2](https://www.seas.upenn.edu/~cis5150/linalg-I.pdf#page=196) treats alternating maps and discusses extension to modules. |
| Aliases | `Hasse Wronskian change of basis matrix linear transformation determinant elementary column shears polynomials` | [Gordon](https://www.math.harvard.edu/media/gordon.pdf#page=15) changes a polynomial basis in a Wronskian. |
| nLab | `site:ncatlab.org Wronskian unchanged column operation determinant alternating multilinear change basis` | [de Boor, property vii](https://ncatlab.org/nlab/files/deBoor-LinearAlgebra.pdf#page=242) gives the invariant column operation. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) Wronskian unchanged column operation determinant alternating multilinear change basis` | Basis independence and row reduction discussions. A general basis change can rescale the determinant. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 Wronskian unchanged column operation determinant alternating multilinear change basis` | [Karp, revised 2023, p. 9](https://arxiv.org/pdf/2110.02301#page=9) takes Wronskians up to scale for subspaces. |
| Local | `clean.tex` | `column operations`, `change of basis`, lines 174–180, 201. Eliminate repeated leading degrees by invertible operations. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | No higher categories or geometric machinery required for this algebraic identity. |

Alternation kills a duplicated input. Linearity in that slot then kills its entire span of replacements from the other slots. Adding any such replacement preserves the value.

## Generality and essentiality · Phases 4 and 5.5c

| Argument | Role and necessity |
|---|---|
| R, CommRing | Needed for the polynomial determinant. The abstract additive operation works over semirings. |
| l, φ | Finite polynomial family. The alternating rule allows any index type and module. |
| ν, ν′, h | Exclude the updated slot from the span. Otherwise subtracting itself kills a nonzero singleton. |
| c | Constant coefficient. Replace its multiple by a vector in the span of the other inputs. |

**STRICTLY NARROWER** · [Checks.lean 894–934](../evidence/ForMathlib/Checks.lean#L894) bundles a family of linear maps into an alternating determinant and checks the scalar-action version. `trials/P09Alt.lean` verified the span extension with only Alternating.Basic. `trials/P09.lean` also recovered P09 exactly. Both passed `lake env lean` cleanly.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Standard module instances. |
| 2 Filters | No limits. |
| 3 Universal property | Partial evaluation is a linear map. |
| 4 Substructures | Use the span of the remaining inputs. |
| 5 Scalars | Semiring for addition. |
| 6 Categories | No categories. |
| 7 Index | Arbitrary indices, decidable equality for update. |
| 8 Witness | Zero explicit hasseWronskian occurrences and one hasseDeriv in the body. Only linearity and alternation matter. |
| 9 Guard | The span is over R. Allowing polynomial multiples would change W(1,X) = 1 to W(1,0) = 0 by subtracting X times the first entry. |

**Modern idiom available** · The bundled alternating map handles arbitrary linear observations beyond consecutive derivatives.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | The kernel of the slot's linear map contains the remaining inputs by map_update_self. Apply Submodule.span_le, then map_update_add. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | Use the checked alternating determinant for the corollary. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Replacing one polynomial in a Wronskian by itself minus a constant multiple of another polynomial leaves the Wronskian unchanged` | `Polynomial.wronskian_eq_of_sum_zero`, `Polynomial.isAlt_wronskianBilin`, `Polynomial.wronskian_add_left`, `Polynomial.wronskian_add_right` |
| Lean Finder v4.28 | `An alternating map is unchanged if one input is replaced by itself plus a vector in the span of all the other inputs` | `AlternatingMap.map_update_self`, `AlternatingMap.map_update_add`, `AlternatingMap.map_update_update`, `AlternatingMap.map_update_sum` |
| Loogle | `Matrix.det, Matrix.updateCol, HSMul.hSMul` | `Matrix.det_updateCol_add_smul_self`, `Matrix.det_updateCol_smul`, `Matrix.det_updateCol_sum`, `Matrix.det_updateCol_smul_left` |
| LeanSearch | `Replacing one polynomial in a Wronskian by itself minus a constant multiple of another polynomial leaves the Wronskian unchanged` | `Polynomial.wronskian`, `Polynomial.wronskian_neg_left`, `Polynomial.wronskian_add_right`, `Polynomial.wronskian_neg_eq` |
| LeanSearch | `An alternating map is unchanged if one input is replaced by itself plus a vector in the span of all the other inputs` | `ModuleCat.AlternatingMap`, `AlternatingMap.map_update_self`, `AlternatingMap.map_update_smul`, `AlternatingMap.map_add_swap` |
| Local source (symbol index warming) | `map_update_self` | `AlternatingMap.map_update_self` |
| Pinned tree `rg` | `map_update_.*smul\|map_update_.*span\|det_updateCol_.*smul\|wronskian_add\|wronskian_update\|hasseWronskian\|map_eq_zero.*span\|map_update_self` | `LinearAlgebra/Matrix/Determinant/Basic.lean:478` changes one column. `LinearAlgebra/Alternating/Basic.lean:158–175,649` covers linearity and repeated inputs. |



Loogle `AlternatingMap, Submodule.span` found basis and exterior power formulas. Adding `Function.update` found none. `AlternatingMap, Function.update, HSMul.hSMul` returned `map_update_smul`.

**Phase 5.5** · Normal form OK, original family on the right. Syntax RESTATE with span membership, keeping a scalar-action corollary for independence proofs. The local `C c * φ ν` matches degree reduction via `smul_eq_C_mul`. No dead arguments. **RESTATE-BEFORE-SHIP**.

## Call sites · Phase 6

Direct same-file users include `Polynomial.hasseWronskian_ne_zero_of_linearIndependent_field`.

1 reference across 1 other file, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/Wronskian.lean:25](../../../Roth/Wronskian.lean#L25) | `Roth.wronskian_update_sub_smul` · `alias wronskian_update_sub_smul := Polynomial.hasseWronskian_update_sub_smul` |

Line 190 eliminates equal leading degrees. The external reference is an alias. Grep for `wronskian_update`, `Wronskian_update`, `det_updateCol_add_smul_self` and `map_update_self` found no inline copy.

**NOT-COMPOSABLE** · `Matrix.det_updateCol_add_smul_self` at −C c still requires matrix extensionality, commuting derivatives with updates, subtraction and scalar multiplication. `AlternatingMap.map_update_sub`, `map_update_smul` and `map_update_self` require a bundled map absent from mathlib.

## Verdict · YES-but-generalise-first

**MODERN-IDIOM · MODERATE** · Phase 3 gives the alternating interpretation, Phase 4 verifies it and Phases 5–6 identify the missing span rule.

```lean
theorem AlternatingMap.map_update_add_of_mem_span
    {R M N ι : Type*} [Semiring R] [AddCommMonoid M] [Module R M]
    [AddCommMonoid N] [Module R N] [DecidableEq ι]
    (F : M [⋀^ι]→ₗ[R] N) (v : ι → M)
    {j : ι} {x : M} (hx : x ∈ Submodule.span R (v '' {j}ᶜ)) :
    F (Function.update v j (v j + x)) = F v
```

Prove the vanishing lemma first in Alternating.Basic. This lets `Matrix.detRowAlternating` absorb arbitrary combinations of other rows, even over rings with zero divisors. Apply to the alternating Hasse determinant with x = (−c) • φ ν. Run `$mathlib-quality-for-codex:generalise Polynomial.hasseWronskian_update_sub_smul` before submission.
