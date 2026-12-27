# `MvPolynomial.factorial_smul_hasseDeriv_single`

[Inventory H23](../../../PROJECT_OVERVIEW.md#h23) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:235](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L235) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

The `n`th iterate of a partial derivative is `n!` times the order-`n` Hasse derivative in that variable. The order is any natural number and coefficients form a commutative semiring. Factorial invertibility is unnecessary.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (j : σ) (n : ℕ) (P : MvPolynomial σ R), ↑n.factorial • (MvPolynomial.hasseDeriv (Finsupp.single j n)) P = (⇑(MvPolynomial.pderiv j))^[n] P
```

Inducts on the number of iterations from `hasseDeriv_zero`. Each use of `pderiv_hasseDeriv` supplies the next factor in `Nat.factorial_succ`.

## Preliminary checks · Phase 2

6 body lines. The one-line definition test does not apply.

**BIG** · Listed as a main result at line 37.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"Hasse derivatives" "partial derivatives" "factorial" multivariate characteristic` | [Joints of Varieties](https://link.springer.com/article/10.1007/s00039-022-00597-5) uses the multi-index binomial normalization over arbitrary fields. |
| General | `"Hasse derivatives" "multi-index" "factorial" ordinary derivatives divided powers` | [RH project statements](https://andrewodesky.com/rh/index.html) concern directional coefficient extraction. [Remark 2.5 on iterative derivations](https://arxiv.org/pdf/1611.01940#page=5) gives the composition law that yields the factorial by iteration. |
| Aliases | `"hyperderivatives" "factorial" "ordinary derivatives" higher derivatives characteristic p` | The hyperderivative query returned no usable primary source. |
| nLab | `site:ncatlab.org "Hasse derivatives" ordinary derivatives factorial multivariate` | No results. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "Hasse derivatives" ordinary derivatives factorial multivariate` | The [chain rule discussion](https://math.stackexchange.com/questions/4527839/the-chain-rule-in-multivariate-partial-hasse-derivatives) concerns substitution. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "Hasse derivatives" ordinary derivatives factorial multivariate` | The filtered search led to an older preprint. [Erman, Sam and Snowden, Example 2.7](https://arxiv.org/pdf/1801.09852#page=6) state the divided formula when the factorial is invertible. [Duals of multiplicity codes, p. 3 (2025)](https://arxiv.org/pdf/2505.14472#page=3) gives the factorial identity for a multi-index. Restricting it to one coordinate gives the comparison here. |
| Local | `clean.tex` | `factorial`, `iterated derivatives` at lines 305–317 describe the recurrence and the inverse conversion over ℚ. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Polynomial differentiation uses neither schemes nor categories. |

The divided formula requires invertibility. The forward identity follows by multiplying the successive factors 1 through `n` and survives in all characteristics.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ` | Index type, with no finiteness requirement. |
| `R`, `[CommSemiring R]` | Coefficients, natural casts and the structure required by `pderiv`. |
| `j` | Fixes the partial and its order vector. |
| `n` | Any iteration count, including zero. |
| `P` | Input for the pointwise rewrite. |

**MAXIMALLY GENERAL** for iterating one partial. Mixed orders would need a separate formulation of products of commuting partials. No weakening identified.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Standard semiring instance. |
| 2 Filters | Finite iteration. |
| 3 Universal property | Derivation extensionality does not apply to arbitrary powers. |
| 4 Substructures | No membership assumptions. |
| 5 Scalars | Already avoids division. |
| 6 Categories | One endomorphism is iterated. |
| 7 Index | `Finsupp.single` works for arbitrary variables. |
| 8 Witness | Zero bare operator names, one line containing `pderiv_hasseDeriv`. An abstract linear map `D` with a family `H 0 = id` and `D ∘ H n = (n+1) • H (n+1)` would give the same induction. This repackages both key polynomial identities as assumptions. |
| 9 Guard | The recurrence requires iterativity. An arbitrary Hasse derivation need not have it. At `n = 2` in characteristic two, `X j ^ 2` has second Hasse derivative 1 and second ordinary derivative 0. |

No beneficial replacement for the polynomial API.

| Strategy | Assessment |
|---|---|
| Topology | No convergence. |
| Algebra | Induction, scalar linearity, then `Nat.factorial_succ`. |
| Analysis | No limits. |
| Categories | No functorial structure. |
| Helpers | Proposed `hasseDeriv_zero` and `pderiv_hasseDeriv` handle the two cases. |

**MATHLIB-IDIOMATIC**. Definition risks N/A.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `iterating one partial derivative of a multivariate polynomial n times equals n factorial times the Hasse derivative in that coordinate` | `Polynomial.factorial_smul_hasseDeriv`, `Polynomial.aeval_iterate_derivative_of_ge`, `Polynomial.exists_iterate_derivative_eq_factorial_smul`, `Polynomial.iterate_derivative_eq_factorial_smul_sum` |
| Lean Finder v4.28 | `factorial scaling of a higher derivative recovers the corresponding iterate of the ordinary polynomial derivative` | `Polynomial.exists_iterate_derivative_eq_factorial_smul`, `Polynomial.factorial_smul_hasseDeriv`, `Polynomial.aeval_iterate_derivative_of_ge`, `Polynomial.iterate_derivative_eq_factorial_smul_sum` |
| Loogle | `Polynomial.hasseDeriv, Nat.factorial, Function.iterate` | Unavailable. See search notes. |
| LeanSearch | `iterating one partial derivative of a multivariate polynomial n times equals n factorial times the Hasse derivative in that coordinate` | `Polynomial.factorial_smul_hasseDeriv`, `MvPolynomial.pderiv`, `LaurentSeries.derivative_iterate`, `iteratedDeriv` |
| LeanSearch | `factorial scaling of a higher derivative recovers the corresponding iterate of the ordinary polynomial derivative` | `Polynomial.factorial_smul_hasseDeriv`, `Polynomial.aeval_iterate_derivative_of_ge`, `Polynomial.iterate_derivative_eq_factorial_smul_sum`, `iteratedDeriv_fun_pow_zero` |
| Local source (symbol index unavailable) | `factorial_smul_hasseDeriv` | `Polynomial.factorial_smul_hasseDeriv` |
| Pinned tree `rg` | `factorial_smul_hasseDeriv\|iterate_pderiv\|pderiv_iterate\|pderiv.*factorial\|factorial.*pderiv\|hasseDeriv.*pderiv` | Only the univariate `Polynomial.factorial_smul_hasseDeriv` at `Algebra/Polynomial/HasseDeriv.lean:133`. |



Loogle rejected `Function.iterate` as unknown. Typed retries `Polynomial.hasseDeriv, Nat.factorial, _ = _` and `MvPolynomial.pderiv, Nat.factorial, _ = _` returned the univariate theorem and no match respectively.

**SHIP-AS-STATED** · Normal form and syntax OK. The ordinary iterate sits on the right as in the univariate theorem. Pointwise application and the cast into `R` match `pderiv_hasseDeriv`. No superfluous arguments.

## Call sites · Phase 6

No same-file callers.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

Grep for factorial multiples of Hasse derivatives and iterated `pderiv` in both libraries found no independent rederivation.

**NOT-COMPOSABLE**. The univariate theorem cannot act on arbitrary multivariate input without transporting both operators. Alternatively `Function.iterate_succ_apply'` and `Derivation.map_smul` still need the missing mixed derivative formula and induction.

## Verdict · YES-add-as-is

The standard comparison in Phase 3 works over the entire Phase 4 coefficient range. The Phase 5 univariate precedent and the ability to convert vanishing conditions when factorials are units justify inclusion despite zero Phase 6 callers.

Proposed PR **feat(Algebra/MvPolynomial): relate Hasse derivatives to iterated partials** in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`, with `pderiv_hasseDeriv` and `hasseDeriv_single_one`.

- [ ] Run `$mathlib-quality-for-codex:generalise MvPolynomial.factorial_smul_hasseDeriv_single`.
- [ ] Run `$mathlib-quality-for-codex:cleanup` on theorem and file.
- [ ] Select a reviewer from recent directory commits.
