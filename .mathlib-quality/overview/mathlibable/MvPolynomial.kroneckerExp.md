# `MvPolynomial.kroneckerExp`

[Inventory M07](../../../PROJECT_OVERVIEW.md#m07) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Definition checks](../evidence/ForMathlib/Risks.lean)

## Baseline · Phase 0

[ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:92](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L92) · public abbrev · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Kronecker substitution and a chain rule give a nonzero generalized Wronskian with bounded derivative orders.

## Statement · Phase 1

The Kronecker exponent encodes an exponent vector as a sum weighted by successive powers of the base. A finite enumerated variable type and a natural base. No coefficient ring is needed.

```lean
{σ : Type u_1} → [Fintype σ] → ℕ → (σ →₀ ℕ) →+ ℕ
```

Specialize `Finsupp.weight` to the weights determined by `Fintype.equivFin`, obtaining an additive map.

## Preliminary checks · Phase 2

The definition has a one-line body. The table below examines the three exemptions.

**SMALL · ONE-LINER WITH-EXEMPTION** · A local readability benefit remains.

| Exemption | Applies | Evidence |
|---|---|---|
| Avoid defeq abuse | No | An abbrev unfolds under reducible transparency. |
| Avoid diamonds | No | The existing additive map supplies the structure. |
| Semantic name | Yes | The monomial and coefficient statements name the same exponent without repeating the chosen enumeration. |

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `Kronecker substitution monomial exponent integer code sum exponent vector powers base polynomial` | [Kronecker substitution, §2.3.2](https://www.iitgoa.ac.in/~arpita/articles/PITAndLowerBoundsForSumABPs.pdf#page=37) discusses separating monomials. |
| General | `weighted degree linear map finitely supported exponents additive weights monomial substitution` | [Mathlib weight](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Data/Finsupp/Weight.html) gives the general additive construction, confirmed in the pinned source. |
| Aliases | `Kronecker code polynomial mixed radix encoding exponent vector digit sum base B` | [Cslib Frontier](https://www.cslib.io/cslib-frontier/CslibFrontier/Computability/Circuit/Arithmetic/PIT/SparseAllCharInterpolation.html) uses a base-B code with natural Fin n positions in the indexed excerpt. Direct page access failed. |
| nLab | `site:ncatlab.org Kronecker substitution exponent encoding monomial integer sparse interpolation` | Kronecker symbols and pairings only. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) Kronecker substitution exponent encoding monomial integer sparse interpolation` | Tensor powers and representation theory, no matching exponent map. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 Kronecker substitution exponent encoding monomial integer sparse interpolation` | [Fast interpolation (2023)](https://arxiv.org/abs/2312.17664) gives related sparse polynomial context. |
| Local | `clean.tex` | `coefficient` and `representation` at 228–255 use the positional sum to separate bounded exponents. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Elementary arithmetic of exponents has no scheme or higher categorical component. |

The positional choice matters for digit recovery. Additivity holds for arbitrary weights.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ`, `Fintype σ` | Enumerate digit positions. Finsupp.weight itself needs no finiteness. |
| `k` | Determines the powers, with no lower bound required to form the homomorphism. |
| `d` | Finitely supported natural exponents form the domain of the bundled map. |

**STRICTLY NARROWER** · The specialization is [definitionally equal by rfl](../evidence/ForMathlib/Risks.lean#L12). Arbitrary natural weights already occur in the [checked substitution lemmas](../evidence/ForMathlib/Checks.lean#L23).

| Modern idiom | Assessment |
|---|---|
| 1 Instances | General weight needs no enumeration. |
| 2 Filters | Finite support only. |
| 3 Universal property | Finsupp.linearCombination already supplies the extension. |
| 4 Substructures | Bounded sets enter injectivity separately. |
| 5 Scalars | The existing weight supports module-valued sums. |
| 6 Categories | No category. |
| 7 Index | Choose any weights on σ. |
| 8 Witness | One Finsupp.weight and one equivFin occurrence. The entire function is a specialization. |
| 9 Guard | Keep the same enumeration for a literal replacement. Changing the digit order can change the code. |

**MODERN-IDIOM** · Pass `w` to both substitution and `Finsupp.weight` for a shared encoding.

## Definition risks · Phase 4.5

| Risk | Level | [Probe evidence](../evidence/ForMathlib/Risks.lean#L12) |
|---|---|---|
| Diamond | None | This is an existing AddMonoidHom with ordinary natural scalars. |
| Reducibility | Low | The abbrev immediately exposes weight and its argument. |
| Noncanonical unfolding | Low | The chosen equivFin permutation is unspecified even for Fin n. |
| Priority | None | No new instance is declared. |
| Universes | None | Levels 0, 1 and arbitrary u all elaborate. |
| Coercion | None | DFunLike.toCoeFun supplies ordinary function application. |

**LOW** overall. No high risks.

## Strategy · Phase 4.6

| Check | Assessment |
|---|---|
| Topology, analysis, categories | No limits or categorical construction. |
| Algebra | The bundled additive map already exists. |
| Helpers | Finsupp.weight_eq_sum supplies the finite formula. |

**MATHLIB-IDIOMATIC** · No extra mathematical construction is needed.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `The exponent of a monomial under Kronecker substitution is the additive map on finite exponent vectors with weights successive powers of a base` | `MvPolynomial.expand_monomial`, `Polynomial.expand_monomial`, `MvPolynomial.monomial_pow`, `MvPolynomial.monomial_add_single` |
| Lean Finder v4.28 | `The additive homomorphism sending a finitely supported function to the sum of its values acting on specified module elements is Finsupp weight` | `Finsupp.weight`, `Finsupp.weight_apply`, `Finsupp.weight_single`, `Finsupp.weight_single_index` |
| Loogle | `Finsupp.weight, Finset.sum` | `Finsupp.weight_eq_sum`, `MvPolynomial.weightedHomogeneousComponent_apply` |
| LeanSearch | `The exponent of a monomial under Kronecker substitution is the additive map on finite exponent vectors with weights successive powers of a base` | `MvPowerSeries.subst_monomial`, `MvPowerSeries.substAlgHom_monomial`, `MvPolynomial.monomial`, `MvPolynomial.monomialOneHom` |
| LeanSearch | `The additive homomorphism sending a finitely supported function to the sum of its values acting on specified module elements is Finsupp weight` | `Finsupp.weight`, `Finsupp.weight_apply`, `Finsupp.finite_of_nat_weight_le`, `DFinsupp.sumAddHom` |
| Local source (symbol index warming) | `weight_eq_sum` | `Finsupp.weight_eq_sum`, `Finset.weightedVSubOfPoint_eq_of_sum_eq_zero`, `Finset.weightedVSubOfPoint_vadd_eq_of_sum_eq_one`, `Finset.weightedVSub_eq_weightedVSubOfPoint_of_sum_eq_zero` |
| Pinned tree `rg` | `(def\|abbrev\|lemma\|theorem) (kroneckerExp\|kroneckerCode\|weight\|weight_eq_sum\|weight_apply\|equivFin)\b\|sum_r_mul_ne\|Nat.ofDigits_eq_sum_mapIdx` | Mathlib/Data/Finsupp/Weight.lean 82 defines Finsupp.weight and line 100 gives weight_eq_sum. Mathlib/Data/Fintype/EquivFin.lean 80 supplies the chosen positions. |



Additional Loogle searches found `Finsupp.weight_single` for `Finsupp.weight, Finsupp.single` and no dedicated `Finsupp.weight, Fintype.equivFin` declaration.

**Phase 5.5** · Canonical additive map, no unused arguments in this specialization. **RESTATE-BEFORE-SHIP** using the existing general form.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.kroneckerExp_apply`, `MvPolynomial.kroneckerSubst_monomial`, `MvPolynomial.kroneckerExp_injOn`, `MvPolynomial.coeff_kroneckerSubst`, `MvPolynomial.kroneckerSubst_eq_zero_iff`.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/GenWronskian.lean:19](../../../Roth/GenWronskian.lean#L19) | Export · `kroneckerExp kroneckerExp_apply kroneckerSubst_monomial kroneckerExp_injOn coeff_kroneckerSubst` |

Searching both trees for `kroneckerExp`, `Finsupp.weight` and digit injectivity found no duplicate positional map. Roth/Index.lean 124 uses different weights.

**COMPOSABLE** · The existing definition specializes in one line.

```lean
example (k : ℕ) : (σ →₀ ℕ) →+ ℕ := Finsupp.weight fun j ↦ k ^ (Fintype.equivFin σ j : ℕ)
```

## Verdict · NO-mathlib-has-it

Use `Finsupp.weight` directly. In `M07Inline.lean` the full module and adjusted export block compiled with five code substitutions at lines 96, 102, 108, 113 and 128. Update the comment at 99 and remove the name from Roth/GenWronskian.lean 19 if retiring it locally. The fifth elaborated caller at 141 needs no source edit.

Four expanded code lines exceed 100 characters. Retaining a short local abbreviation or compatibility alias avoids that cost. With explicit weights the repeated expression is simply `Finsupp.weight w`.
