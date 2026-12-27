# `MvPolynomial.eval_taylor`

[Inventory T09](../../../PROJECT_OVERVIEW.md#t09) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Evaluation along a ring homomorphism](../evidence/ForMathlib/Checks.lean#L528-L547)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/Taylor.lean:64](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L64) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Translation is an algebra map on multivariate polynomials. Hasse derivatives compute its coefficients.

## Statement · Phase 1

Evaluating a translated polynomial at x gives the original polynomial at x + α. An arbitrary set of variables and a commutative semiring of coefficients.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (α x : σ → R) (P : MvPolynomial σ R), (MvPolynomial.eval x) ((MvPolynomial.taylor α) P) = (MvPolynomial.eval (x + α)) P
```

Compose the two substitutions by `eval_assoc` and compute their effect on each variable.

## Preliminary checks · Phase 2

1 body line. The one-line definition test does not apply.

**SMALL** · Evaluation under translation.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"Taylor shift" multivariate polynomial evaluation shifted points f(x+a)` | [Temperville, §3](https://www.csd.uwo.ca/~mmorenom/Publications/internship_Alexandre_Temperville.pdf#page=11) treats Taylor shift by substitution. |
| General | `polynomial translation evaluation at shifted point arbitrary commutative algebra substitution ring homomorphism` | [Cslib Frontier](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/Data/MvPolynomial/Shift.html) has a separate same-ring `eval_shift` and `map_shift_ringHom` for changing coefficients. Direct page access failed, but a targeted search for `MvPolynomial.eval_shift` returned both signatures. |
| Aliases | `"multivariate polynomial" additive shift operator evaluation taylor expansion field` | Analytic approximation results are incidental. |
| nLab | `site:ncatlab.org "Taylor shift" multivariate polynomial translation evaluation` | No results. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "Taylor shift" multivariate polynomial translation evaluation` | [MO question](https://mathoverflow.net/questions/439127/can-the-taylor-shift-of-a-hypergeometric-function-always-be-expressed-as-a-nontr) asks about hypergeometric functions. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "Taylor shift" multivariate polynomial translation evaluation` | No direct results. Supplementary [2025 Definition 2.1](https://arxiv.org/pdf/2505.14472#page=3) uses the polynomial expansion at a translated point. |
| Local | `clean.tex` | `Taylor`, `P_\alpha` at 501–506 and 547–548 identify the pointwise expansion and formal shift. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Substitution of polynomial variables needs neither schemes nor categorical data. |

The usual same-ring shift commutes with change of coefficients. Combining these observations lets the evaluation point lie in the target semiring.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ` | Arbitrary variables. |
| `R`, `[CommSemiring R]` | Coefficients and original center for the translation endomorphism. |
| `α` | Translation vector transported by the coefficient map. |
| `x` | Can take values in any commutative semiring `S` equipped with `φ : R →+* S`. |
| `P` | Arbitrary source polynomial. |

**STRICTLY NARROWER THAN STANDARD** · One verified extension. `trials/T09.lean` passed `lake env lean` cleanly for arbitrary `φ`, for `algebraMap R S` and for `RingHom.id R`. LSP diagnostics rejected the external scratch path.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Use existing semiring instances. |
| 2 Filters | No limits. |
| 3 Universal property | `eval₂` separates the coefficient map from variable substitution. |
| 4 Substructures | No closure conditions. |
| 5 Scalars | An explicit ring homomorphism permits different evaluation and coefficient semirings. |
| 6 Categories | No categorical assumptions. |
| 7 Index | All variable types allowed. |
| 8 Witness | One `taylor` unfolding and zero later occurrences. Abstract substitution uses `eval₂_assoc`. |
| 9 Guard | The center must move by `φ`, since evaluating `X i + C (α i)` gives `x i + φ (α i)`. |

**Modern idiom available** · `eval₂` gives both the ordinary and algebra-valued APIs via standard coefficient maps.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Compose substitutions and simplify on generators. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | Replace `eval_assoc` by `eval₂_assoc`. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `evaluating the Taylor shift of a multivariate polynomial at x equals evaluating the original polynomial at x plus the center` | `Polynomial.taylor_eval`, `Polynomial.taylor_eval_sub`, `Polynomial.taylor_apply`, `Polynomial.taylor_taylor` |
| Lean Finder v4.28 | `composition of polynomial substitution and evaluation along a ring homomorphism into a larger algebra` | `Polynomial.eval₂_comp'`, `Polynomial.aeval_comp`, `MvPolynomial.comp_aeval`, `MvPolynomial.comp_aeval_apply` |
| Loogle | `Polynomial.taylor, Polynomial.eval, _ = _` | `Polynomial.taylor_coeff_zero`, `Polynomial.taylor_eval`, `Polynomial.taylor_coeff`, `Polynomial.taylor_coeff_one` |
| LeanSearch | `evaluating the Taylor shift of a multivariate polynomial at x equals evaluating the original polynomial at x plus the center` | `Polynomial.taylor_eval`, `Polynomial.taylor_eval_sub`, `Polynomial.taylor_apply`, `Polynomial.algEquivAevalXAddC_apply` |
| LeanSearch | `composition of polynomial substitution and evaluation along a ring homomorphism into a larger algebra` | `MvPolynomial.hom_bind₁`, `Polynomial.hom_eval₂`, `Polynomial.aeval_algHom`, `Polynomial.comp_eq_aeval` |
| Local source (symbol index unavailable) | `eval_taylor` | No result |
| Pinned tree `rg` | `eval_taylor\b\|aeval_taylor\b\|eval₂_taylor\b\|taylor_eval\b\|(?:theorem\|lemma) (?:eval_assoc\|comp_aeval_apply\|eval₂_comp_right)\b` | `Algebra/Polynomial/Taylor.lean:160` is univariate. `Algebra/MvPolynomial/Eval.lean:244,303,612` gives general substitution rules. |



Loogle `MvPolynomial.eval₂, MvPolynomial.C, _ = _` returned `eval₂_assoc`. A placeholder in function position was rejected. Retry `MvPolynomial.aeval, _ = MvPolynomial.aeval _ _` found `comp_aeval_apply`. Pinned grep and local lookup found neither `eval₂_taylor` nor `aeval_taylor`.

**REFACTOR** · Normal form and syntax OK. Collapse two evaluations to a single application at the shifted point. No original argument is superfluous.

## Call sites · Phase 6

No same-file callers.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Grep for evaluation of Taylor shifts and shifted-point evaluation in both libraries found no independent proof. The neighboring `taylor_taylor` composes two polynomial substitutions.

**COMPOSABLE after unfolding · borderline under Phase 6b**. With only `Mathlib.Algebra.MvPolynomial.Eval` imported, `trials/T09Math.lean` passed `lake env lean` cleanly for both expanded statements and for the corresponding `aeval` goals using `change`. These are trivial `simp` compositions. Each supplies three explicit ingredients, one substitution law and two pointwise definitions. Standard simplification evaluates the generators.

```lean
-- Base semiring
change eval x (eval₂ C (fun j ↦ X j + C (α j)) P) = _
simp [← eval_assoc, Function.comp_def, Pi.add_def]

-- Arbitrary coefficient map
change eval₂ φ x (eval₂ C (fun j ↦ X j + C (α j)) P) = _
simp [← eval₂_assoc, Function.comp_def, Pi.add_def]
```

## Verdict · BORDERLINE-needs-human

Phase 3 and the univariate Phase 5 precedent support a convenient named rule. Phase 6 shows that both forms already simplify directly and there are zero callers to migrate. Prefer deferring the lemma in the initial PR.

1. Does parity with `Polynomial.taylor_eval` justify a named evaluation rewrite despite the short proofs and zero local uses?

If yes, the verified Phase 4 extension is **CHEAP** and handles mapped translations directly after `MvPolynomial.eval_map`, including integer polynomials at real points. Use this form in `Mathlib/Algebra/MvPolynomial/Taylor.lean`.

```lean
variable {σ R S : Type*} [CommSemiring R] [CommSemiring S]

theorem eval₂_taylor (φ : R →+* S) (α : σ → R) (x : σ → S) (P : MvPolynomial σ R) :
    eval₂ φ x (taylor α P) = eval₂ φ (x + φ ∘ α) P := by
  simp [taylor, aeval_def, ← eval₂_assoc, Function.comp_def, Pi.add_def]
```

Recover T09 by `eval₂_taylor (RingHom.id R) α x P`. Re-run `$mathlib-quality-for-codex:mathlibable MvPolynomial.eval_taylor` after settling the public API.
