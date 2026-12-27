# `MvPolynomial.hasseDeriv_rename`

[Inventory H17](../../../PROJECT_OVERVIEW.md#h17) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan)

## Baseline · Phase 0

[ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:176](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L176) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

## Statement · Phase 1

Renaming variables and transporting the multi-index by the same injection carries the derivative to the derivative of the renamed polynomial. The variable map is injective and coefficients form a commutative semiring.

```lean
∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] {τ : Type u_3} {f : σ → τ}, Function.Injective f → ∀ (d : σ →₀ ℕ) (P : MvPolynomial σ R), (MvPolynomial.hasseDeriv (Finsupp.mapDomain f d)) ((MvPolynomial.rename f) P) = (MvPolynomial.rename f) ((MvPolynomial.hasseDeriv d) P)
```

Reduces to monomials using additivity. Injectivity transports the binomial product by `Finsupp.prod_mapDomain_index_inj` and the difference of exponents by `Finsupp.mapDomain_tsub`.

## Preliminary checks · Phase 2

5 body lines. The one-line definition test does not apply.

**SMALL** · Compatibility with injective variable renaming.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `"Hasse derivatives" "permutation" variables multivariate change of variables` | [CCC 2026 §5.1](https://drops.dagstuhl.de/storage/00lipics/lipics-vol383-ccc2026/html/LIPIcs.CCC.2026.16/LIPIcs.CCC.2026.16.html) defines Hasse derivatives, no explicit injection formula. |
| General | `"Hasse derivatives" multivariate "linear transformation" change of coordinates affine derivative` | [Multipoint evaluation §E.3](https://pmc.ncbi.nlm.nih.gov/articles/PMC6534155/) uses multivariate derivative orders. |
| Aliases | `"Hasse Schmidt" derivatives "substitution maps" several variables` | [Narváez Macarro p. 9](https://personal.us.es/narvaez/course_HS_2018.pdf#page=9) treats more general substitution maps. |
| nLab | `site:ncatlab.org "Hasse derivatives" multivariate change of variables` | No results. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) "Hasse derivatives" multivariate change of variables` | [Chain-rule question](https://math.stackexchange.com/questions/4527839/the-chain-rule-in-multivariate-partial-hasse-derivatives) concerns general substitutions. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 "Hasse derivatives" multivariate change of variables` | Web and full-text `"Hasse derivatives" "change of variables" affine linear maps multivariate derivatives directions` returned older work. [Definition 2.1 (2025)](https://arxiv.org/pdf/2505.14472#page=3) gives the independent translation variables. |
| Local | `clean.tex` | `renam`, `reindex`, `Hasse` give the monomial rule at 122–154 and a renaming application at 632. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Injective relabeling here requires neither schemes nor categorical structures. |

The formula follows from simultaneous relabeling of variables and translation increments. Injectivity preserves distinct monomials. General substitutions may combine contributions from several orders.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ`, `τ` | Independent source and target variable sets, no finiteness needed. |
| `R`, `[CommSemiring R]` | Coefficients and algebra maps for the polynomial API. |
| `f` | Relabels variables and orders. |
| `hf` | Required for a uniform law. If `f a = f b` for distinct indices, take `P = X b`, order `single a 1` over ℕ. The left side is one, the right zero. |
| `d`, `P` | Arbitrary derivative order and polynomial. |

**MAXIMALLY GENERAL** for this uniform identity. Zero weakenings. Surjectivity would exclude the actual inclusion into `Option τ`.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Injectivity is a local premise on the supplied function. |
| 2 Filters | Finite support. |
| 3 Universal property | Concrete derivative compatibility. |
| 4 Substructures | No closure. |
| 5 Scalars | Already commutative semirings. |
| 6 Categories | No higher structure needed. |
| 7 Index | Arbitrary variables, natural orders. |
| 8 Witness | Zero bare `rename` or `hasseDeriv` occurrences. One `rename_monomial` line and three `mapDomain` lemmas across two lines tie the argument to this map. |
| 9 Guard | Collisions invalidate the formula, as above. |

No further modernization.

| Strategy | Assessment |
|---|---|
| Topology | No neighborhoods. |
| Algebra | Monomial induction transports coefficients and exponents together. |
| Analysis | No limits. |
| Categories | No universal construction. |
| Helpers | Existing transport lemmas suffice after the proposed monomial formula. |

**MATHLIB-IDIOMATIC**. Risk N/A for a theorem.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `multivariate Hasse derivatives commute with renaming variables by an injective function` | `MvPolynomial.pderiv_rename`, `MvPolynomial.rename_comp_expand`, `MvPolynomial.rename_expand`, `MvPolynomial.coeff_rename_mapDomain` |
| Lean Finder v4.28 | `multivariate partial derivative after renaming variables and transporting the multi-index by mapDomain` | `MvPolynomial.pderiv_rename`, `MvPolynomial.pderiv_sumToIter`, `MvPolynomial.coeff_rename_mapDomain`, `Polynomial.Bivariate.pderiv_one_equivMvPolynomial` |
| Loogle | `MvPolynomial.rename, MvPolynomial.pderiv, _ = _` | `MvPolynomial.pderiv_rename` |
| LeanSearch | `multivariate Hasse derivatives commute with renaming variables by an injective function` | `MvPolynomial.pderiv_rename`, `MvPolynomial.rename_bind₁`, `MvPolynomial.rename`, `MvPolynomial.IsHomogeneous.rename_isHomogeneous_iff` |
| LeanSearch | `multivariate partial derivative after renaming variables and transporting the multi-index by mapDomain` | `MvPolynomial.pderiv_rename`, `MvPolynomial.pderiv`, `Polynomial.Bivariate.pderiv_one_equivMvPolynomial`, `MvPolynomial.pderiv_map` |
| Local source (symbol index unavailable) | `pderiv_rename` | `MvPolynomial.pderiv_rename` |
| Pinned tree `rg` | `hasseDeriv_rename\|rename_hasseDeriv\|(?:lemma\|theorem) (?:pderiv_rename\|rename_pderiv\|rename_monomial\|mapDomain_tsub\|prod_mapDomain_index_inj)\b` | `Algebra/MvPolynomial/PDeriv.lean` 143 has first-order renaming. `Data/Finsupp/Basic.lean` 430 and `Data/Finsupp/Order.lean` 295 transport products and subtraction. |



Loogle `MvPolynomial.rename, Finsupp.mapDomain, _ = _` also finds `MvPolynomial.coeff_rename_mapDomain` and `MvPolynomial.rename_monomial` in `Rename.lean` 334 and 94.

**SHIP-AS-STATED** · Normal form OK, derivative moved through renaming as for `pderiv_rename`. Syntax OK. Prefer the supplied function and proof to bundling an embedding and converting `embDomain` to `mapDomain`. No superfluous arguments.

## Call sites · Phase 6

No same-file callers.

3 references across 2 other files, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:72](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L72) | `MvPolynomial.rename_genWronskian` · `simp [genWronskian, AlgHom.map_det, Matrix.map, hasseDeriv_rename hf]` |
| [Roth/Separation.lean:114](../../../Roth/Separation.lean#L114) | `Roth.hasseDeriv_rename_mul_toMvPolynomial` · `hasseDeriv_rename (Option.some_injective τ), mul_comm]` |
| [Roth/Separation.lean:294](../../../Roth/Separation.lean#L294) | `Roth.det_hasseDeriv_separated` · `← hasseDeriv_rename (Option.some_injective τ), mul_comm]` |

Grep of both libraries for both orders of `rename` and `hasseDeriv`, `prod_mapDomain_index_inj` and `mapDomain_tsub` found no separate derivation.

**NOT-COMPOSABLE**. Iterating `MvPolynomial.pderiv_rename` gives factorial multiples, losing information in positive characteristic. `MvPolynomial.rename_monomial` plus `Finsupp.prod_mapDomain_index_inj` still needs coordinate evaluation, transported subtraction, the new monomial formula and additivity.

## Verdict · YES-add-as-is

The translation interpretation in Phase 3 gives the precise injective law checked in Phase 4. Phases 5–6 leave arbitrary Hasse orders uncovered. The result lets `AlgHom.map_det` transport Wronskians entrywise and works in both directions under `Option.some` for the separation proofs.

Proposed PR **feat(Algebra/MvPolynomial): commute Hasse derivatives with variable renaming** in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`. Group with `hasseDeriv_monomial` and `hasseDeriv_map`.

- [ ] Run `$mathlib-quality-for-codex:generalise MvPolynomial.hasseDeriv_rename`.
- [ ] Run `$mathlib-quality-for-codex:cleanup` on the file and theorem.
- [ ] Select a reviewer from recent directory commits.
