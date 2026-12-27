# `MvPolynomial.taylor_rename`

[Inventory T13](../../../PROJECT_OVERVIEW.md#t13) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/Taylor.lean:80](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L80) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Translation is an algebra map on multivariate polynomials. Hasse derivatives compute its coefficients.

## Statement · Phase 1

Renaming variables and then translating agrees with first translating by the pulled-back vector and then renaming. A commutative semiring and any map of variable sets, including maps that identify variables.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] {τ : Type u_3} (f : σ → τ) (α : τ → R) (P : MvPolynomial σ R), (MvPolynomial.taylor α) ((MvPolynomial.rename f) P) = (MvPolynomial.rename f) ((MvPolynomial.taylor (α ∘ f)) P)
```

Express renaming as substitution by `rename_eq_aeval` and compute both composites on the generators using `comp_aeval_apply`.

## Preliminary checks · Phase 2

1 body line. The one-line definition test does not apply.

**SMALL**. A single simplification compares the substitutions.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"Taylor shift" "renaming" variables multivariate polynomial translation commutes identifying variables` | Circuit shifts and expression manipulation, no commutation law found. |
| General | `multivariate polynomial substitution commutes with renaming variables universal property algebra polynomial evaluation` | [Clemson, multivariable substitution](https://www.math.clemson.edu/~macaule/classes/f22_math8510/slides/math8510_slides_chapter7_h.pdf#page=150) gives uniqueness of evaluation for arbitrary variable sets. |
| Aliases | `"MvPolynomial" "shift" rename variables identifying substitution shifts naturality translation` | [Cslib Frontier](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/Data/MvPolynomial/Shift.html) uses the same shift on generators, including algebra-valued centers. No explicit renaming law in the results. |
| nLab | `site:ncatlab.org multivariate polynomial shift substitution identification of variables translation` | General substitution and bijective proofs, no matching polynomial identity. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) multivariate polynomial shift substitution identification of variables translation` | GAP evaluation and complexity of substitution, no matching identity. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 multivariate polynomial shift substitution identification of variables translation` | [2022 hit](https://arxiv.org/pdf/2201.12711#page=4) treats a one-variable translation operator. No renaming result. |
| Local | `clean.tex` | `Taylor`, `renam`, `index.*variable` at 547–548, 621–624 and 631–633 cover translation and invariance of the index under embedding variables. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Substitution in a free commutative algebra uses neither schemes nor higher categorical machinery. |

By uniqueness, both composites agree because each sends `X i` to `X (f i) + C (α (f i))`. This argument works for arbitrary functions, including a map that identifies two variables.

## Generality and essentiality · Phases 4 and 5.5c

| Input | Role and necessity |
|---|---|
| `σ, τ, f` | Source and target need no finiteness or decidable equality. Any function determines renaming. |
| `R` | The commutative semiring supplies both polynomial algebras and the translation. |
| `α, P` | Arbitrary target center and source polynomial. The source center is determined on every variable by `α ∘ f`. |

**MAXIMALLY GENERAL** for this translation operator. Allowing centers in another algebra changes the operator itself.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Standard semiring instance. |
| 2 Filters | No limits. |
| 3 Universal property | `aeval` realizes the universal property. |
| 4 Substructures | No support restriction. |
| 5 Scalars | Same coefficients on both sides. |
| 6 Categories | No extra categorical structure needed. |
| 7 Index | General index map, no embedding required. |
| 8 Witness | One textual use of `taylor` in the proof, zero after unfolding. Both maps become substitutions. |
| 9 Guard | Taking `P = X i` forces the source center at `i` to be `α (f i)`. Even for constant `f`, all shifts on that fiber agree. |
No beneficial modernization within this signature.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Express renaming by substitution and compose algebra maps on generators. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | `rename_eq_aeval` and `comp_aeval_apply` suffice after unfolding. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Translating a multivariate polynomial after renaming variables by any function equals renaming after translating by the pulled back vector` | `MvPolynomial.rename_comp_toMvPolynomial`, `MvPolynomial.rename_eval₂`, `MvPolynomial.rename_toMvPolynomial`, `MvPolynomial.bind₁_rename` |
| Lean Finder v4.28 | `evaluating a multivariate polynomial after renaming variables is evaluation at the composite function` | `MvPolynomial.eval_rename`, `MvPolynomial.eval₂_rename`, `MvPolynomial.eval₂Hom_rename`, `MvPolynomial.aeval_rename` |
| Loogle | `MvPolynomial.rename, MvPolynomial.aeval, _ = _` | `MvPolynomial.rename_eq`, `MvPolynomial.rename_eq_aeval`, `MvPolynomial.aeval_comp_rename`, `MvPolynomial.aeval_rename` |
| LeanSearch | `Translating a multivariate polynomial after renaming variables by any function equals renaming after translating by the pulled back vector` | `MvPolynomial.bind₁`, `MvPolynomial.rename`, `MvPolynomial.map_comp_rename`, `MvPolynomial.eval₂_cast_comp` |
| LeanSearch | `evaluating a multivariate polynomial after renaming variables is evaluation at the composite function` | `MvPolynomial.eval₂_cast_comp`, `MvPolynomial.eval_rename`, `MvPolynomial.rename_eval₂`, `MvPolynomial.aeval_rename` |
| Local source (symbol index unavailable) | `taylor_rename` | No result |
| Pinned tree `rg` | `taylor_rename\b\|rename_taylor\b\|shift_rename\b\|rename_shift\b\|(?:theorem\|lemma) (?:comp_aeval_apply\|aeval_rename\|rename_eq_aeval\|rename_aeval)\b` | Algebra/MvPolynomial/Rename.lean:98,250 has `rename_eq_aeval` and `aeval_rename`. Eval.lean:612 supplies `comp_aeval_apply`. No Taylor or shift version. |



**SHAPE MATCH**. Like `aeval_rename`, this consumes a renamed input and precomposes the assignment. The output retains an outer `rename` because translation lands in polynomials. The reverse direction would need a center already expressed as a composite. No redundant parameters.

## Call sites · Phase 6

No same-file callers.

1 reference across 1 other file, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/Index.lean:202](../../../Roth/Index.lean#L202) | `Roth.index_rename` · `simp [index, taylor_rename, support_rename_of_injective hf, Set.image_image, weight_mapDomain]` |

Grep for both name orders, nested renaming and translation, `rename_eq_aeval` and `comp_aeval_apply` found no inline rederivation. In `index_rename`, injectivity is used separately by `support_rename_of_injective`. When variables coincide, terms can cancel, as with `X i - X j` over the integers.

**COMPOSABLE after unfolding, trivial simp composition under Phase 6b**. The expanded goal in `T13Math.lean` passed `lake env lean` with only `Mathlib.Algebra.MvPolynomial.Rename` imported and `simp [rename_eq_aeval, comp_aeval_apply]`. Expanding `rename` throughout the caller would remove the expression matched by the support lemma.

## Verdict · BORDERLINE-needs-human

The standard substitution argument needs no restriction on variables. Pinned mathlib supplies a short simplification. The useful part for the one caller is the direction of the rewrite and the preservation of `rename` for the next step.

1. Does this use in support calculations warrant a public rewrite alongside `MvPolynomial.taylor`?

Prefer keeping the current signature with the Taylor API. Otherwise prove the equality locally with `simp [taylor, rename_eq_aeval, comp_aeval_apply]` and use that equality in the existing simplification at Roth/Index.lean:202. Re-run `$mathlib-quality-for-codex:mathlibable MvPolynomial.taylor_rename` after deciding.
