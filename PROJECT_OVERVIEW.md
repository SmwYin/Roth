# Project overview · Roth / ForMathlib

Reviewed 26–27 December 2026 UTC · Roth `640de52b` · Lean 4.34.0 · mathlib `5ed29652`

**All 69 individual assessments complete.**

[Inventory](#part-1--declaration-inventory) · [Dependencies](#part-2--cross-file-dependencies) · [API audit](#part-3--mathlib-api-audit) · [Duplicates](#part-4--moral-duplications) · [Generalizations](#part-5--generalization-opportunities) · [API additions](#part-6--api-improvements) · [Removals](#part-7--removable-declarations-and-unused-api) · [Verdicts](#part-8--mathlibable-assessment) · [Action plan](#recommended-action-plan)

## Executive summary

[ForMathlib](ForMathlib) develops high-order partial derivatives without dividing by factorials. Translation recovers these Hasse derivatives as coefficients. A second branch uses determinants of derivatives to detect linear independence. Kronecker substitution connects the univariate and multivariate proofs. The four modules already form a library independent of Roth’s approximation theorem.

The most useful change is to prove once that substitution is injective on the submodule of polynomials supported on a set of exponents with distinct weights. This covers the bounded box used in Roth and both preserves and reflects linear independence over a commutative semiring. The same weakening works for two translation results and the higher-order chain rule, for different reasons. All three proposals have compiling proofs. In characteristic `p`, the univariate Wronskian criterion also holds when every input degree is below `p`. The pair `1, X^p` shows why the unrestricted theorem needs a characteristic hypothesis.

For an upstream submission, start with the multivariate Hasse operator and its coefficient formula, then build the translation and product rules. The determinant and substitution results can follow separately. Eleven declarations have no direct callers, including the two final independence criteria. Of those eleven, only the finite-product wrapper H08 is a clear removal candidate.

## Statistics

| Measure | Result |
|---|---|
| Scope | 4 implementation modules, 989 lines and one import-only entry point |
| Declarations | 90 total · 86 public · 4 private |
| Kinds | 6 definitions · 1 abbreviation · 81 theorems · 2 lemmas · 0 instances |
| Dependencies | 203 direct internal edges including 25 between modules · 103 uses from 52 declarations across 8 Roth modules |
| Duplication | 4,005 pairs screened · 69 comparisons documented · 6 recommendations to share a proof or definition under UNIFY |
| Improvements | 42 groups of checked generalizations · 6 missing API items · 2 initial removal candidates |
| Validation | 90 inventory entries matched to elaborated declarations · 86 public axiom checks · 0 uses of `sorryAx` |

| Review status | Declarations |
| --- | --- |
| YES-add-as-is | 18 |
| YES-but-generalise-first | 33 |
| NO-mathlib-has-it | 3 |
| NO-composable-from-mathlib | 7 |
| BORDERLINE-needs-human | 8 |
| SKIP | 21 |

### Scope and reproducibility

The requested path `Roth/ForMathlib` corresponds to the top-level [ForMathlib](ForMathlib) library in this checkout. [ForMathlib.lean](ForMathlib.lean) re-exports the four modules. [Roth](Roth) was inspected for dependencies and compatibility exports. The [previous, repository-wide overview](PROJECT_OVERVIEW.2026-10-27.md) records the older layout.

`lake build ForMathlib Roth` passed. All three evidence files also compiled without warnings. The three linked files sit outside the library modules. Additional trials mentioned by filename in the individual assessments were temporary scratch files. The assessments include the relevant statements or changes. The checks use additional mathlib imports. To reproduce them from the repository root, build those modules before running the individual files.

- [Generalizations and proofs checked by Lean](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean)
- [Module-valued derivation and its application to polynomials](.mathlib-quality/overview/evidence/ForMathlib/Derivation.lean)
- [Coercion, definitional equality and universe checks](.mathlib-quality/overview/evidence/ForMathlib/Risks.lean)

```sh
lake build ForMathlib Roth Mathlib.Algebra.Polynomial.Derivation Mathlib.Algebra.Polynomial.Div \
  Mathlib.Algebra.Polynomial.Taylor Mathlib.Data.Nat.Choose.Vandermonde \
  Mathlib.Order.Preorder.Finite Mathlib.RingTheory.MvPolynomial.Basic
lake env lean .mathlib-quality/overview/evidence/ForMathlib/Checks.lean
lake env lean .mathlib-quality/overview/evidence/ForMathlib/Derivation.lean
lake env lean .mathlib-quality/overview/evidence/ForMathlib/Risks.lean
```

The search engines may index releases other than the pinned version. The optional ChatGPT mathematics connector was unavailable. Local name searches fell back to the sources while the symbol index was unavailable or warming up. Lean compiled the scratch files locally, including the general algebra-valued degree bound for T14. Automatic review blocked an additional language-server check involving local source for that proof. Source searches, inspection of mathlib at the pinned revision and Lean trials supplement online matches. A negative search result describes the evidence available here. It does not establish novelty or guarantee acceptance upstream.

## Part 1 · Declaration inventory

Each entry gives Lean’s elaborated type. The project dependencies combine direct constants from the statement and proof with explicit source references, including redundant arguments to tactics. “Used by” counts distinct same-file declarations. The next section covers other files. A body starts after `:=` and an optional `by` and includes internal comments and blank lines. The ranges exclude docstrings and attributes. Short names in local lists refer to the current file.

### H · [`ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean`](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean)

The multivariate Hasse derivative is defined on monomials and extended linearly. Translation recovers its coefficients.

<a id="h01"></a>
#### H01 · `def MvPolynomial.hasseCoeff`

- **Type** `{σ : Type u_1} → (σ →₀ ℕ) → (σ →₀ ℕ) → ℕ`
- **What** Counts the ways to choose `d j` of the `k j` copies of each variable, independently over the variables.
- **How** Takes a `Finsupp.prod` of `Nat.choose` over the support of `d`. Coordinates omitted from the product would contribute one.
- **Hypotheses** The two multi-indices have finite support and natural entries over any index type.
- **Uses from project** []
- **Used by** `hasseDeriv`, `hasseDeriv_monomial`, `hasseDeriv_apply`, `hasseCoeff_eq_zero_iff`, `hasseCoeff_zero_left`, `hasseCoeff_single_left`, `hasseCoeff_eq_prod`, `hasseCoeff_single_add`, `hasseCoeff_add_single`, `hasseDeriv_mul_X`, `coeff_hasseDeriv`, `hasseDeriv_zero_apply`, `hasseDeriv_C`, `hasseDeriv_map`, `hasseDeriv_rename`, `hasseCoeff_mul_hasseCoeff`, `hasseDeriv_hasseDeriv`, `hasseDeriv_hasseDeriv_of_disjoint`, `hasseDeriv_single_one`, `pderiv_hasseDeriv`, `degreeOf_hasseDeriv_le`, `hasseDeriv_eq_zero_of_degreeOf_lt`, `hasseDeriv_single_toMvPolynomial`, `uniqueAlgEquiv_hasseDeriv`, `hasseCoeff_le_two_pow`
- **Visibility** public
- **Lines** [48–48](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L48-L48) · body of 1 line
- **Notes** No flags

<a id="h02"></a>
#### H02 · `def MvPolynomial.hasseDeriv`

- **Type** `{σ : Type u_1} → {R : Type u_2} → [CommSemiring R] → (σ →₀ ℕ) → MvPolynomial σ R →ₗ[R] MvPolynomial σ R`
- **What** Defines the linear Hasse derivative of order `d`, lowering every monomial exponent by `d` and multiplying its coefficient by the corresponding binomial factor.
- **How** Uses `AddMonoidAlgebra.coeffLinearEquiv` to read a polynomial as finitely many coefficients. Then `Finsupp.lsum` adds the shifted monomials weighted by `hasseCoeff`.
- **Hypotheses** Coefficients form a commutative semiring and `d` is a finitely supported natural multi-index.
- **Uses from project** `MvPolynomial.hasseCoeff`
- **Used by** `hasseDeriv_monomial`, `hasseDeriv_apply`, `hasseDeriv_mul_X`, `coeff_hasseDeriv`, `hasseDeriv_zero_apply`, `hasseDeriv_zero`, `hasseDeriv_C`, `hasseDeriv_map`, `hasseDeriv_rename`, `hasseDeriv_hasseDeriv`, `hasseDeriv_hasseDeriv_of_disjoint`, `hasseDeriv_single_one`, `pderiv_hasseDeriv`, `factorial_smul_hasseDeriv_single`, `degreeOf_hasseDeriv_le`, `degreeOf_hasseDeriv_le_of_le`, `hasseDeriv_eq_zero_of_degreeOf_lt`, `coeff_aeval_X_add_C`, `hasseDeriv_mul`, `hasseDeriv_mul_of_hasseDeriv_eq_zero`, `hasseDeriv_mul_of_degreeOf_eq_zero`, `hasseDeriv_single_toMvPolynomial`, `uniqueAlgEquiv_hasseDeriv`
- **Visibility** public
- **Lines** [53–56](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L53-L56) · body of 3 lines
- **Notes** `noncomputable`

<a id="h03"></a>
#### H03 · `theorem MvPolynomial.hasseDeriv_monomial`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (d k : σ →₀ ℕ) (a : R), (MvPolynomial.hasseDeriv d) ((MvPolynomial.monomial k) a) = (MvPolynomial.monomial (k - d)) (↑(MvPolynomial.hasseCoeff d k) * a)`
- **What** Differentiating one monomial of exponent `k` gives the monomial of exponent `k - d` with coefficient scaled by `hasseCoeff d k`.
- **How** Unfolds `hasseDeriv` on a single coefficient so the linear sum reduces to its contribution at `k`.
- **Hypotheses** The coefficient belongs to a commutative semiring. The exponents need no ordering assumption.
- **Uses from project** `MvPolynomial.hasseCoeff`, `MvPolynomial.hasseDeriv`
- **Used by** `hasseDeriv_mul_X`, `coeff_hasseDeriv`, `hasseDeriv_C`, `hasseDeriv_rename`, `hasseDeriv_single_toMvPolynomial`
- **Visibility** public
- **Lines** [60–62](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L60-L62) · proof of 1 line
- **Notes** `@[simp]`

<a id="h04"></a>
#### H04 · `theorem MvPolynomial.hasseDeriv_apply`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (d : σ →₀ ℕ) (P : MvPolynomial σ R), (MvPolynomial.hasseDeriv d) P = ∑ k ∈ P.support, (MvPolynomial.monomial (k - d)) (↑(MvPolynomial.hasseCoeff d k) * P.coeff k)`
- **What** Expresses the derivative as a sum of shifted, rescaled monomials indexed by the support of the original polynomial.
- **How** Reads the finite sum in `hasseDeriv` directly from the definition of `Finsupp.lsum` on the coefficient function.
- **Hypotheses** The polynomial has coefficients in any commutative semiring and the order has finite support.
- **Uses from project** `MvPolynomial.hasseCoeff`, `MvPolynomial.hasseDeriv`
- **Used by** Unused in file
- **Visibility** public
- **Lines** [65–67](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L65-L67) · proof of 1 line
- **Notes** No flags

<a id="h05"></a>
#### H05 · `theorem MvPolynomial.hasseCoeff_eq_zero_iff`

- **Type** `∀ {σ : Type u_1} (d k : σ →₀ ℕ), MvPolynomial.hasseCoeff d k = 0 ↔ ¬d ≤ k`
- **What** The natural binomial factor vanishes exactly when some requested order exceeds its corresponding exponent.
- **How** Uses `Finset.prod_eq_zero_iff` to detect a vanishing factor, then `Nat.choose_eq_zero_iff` to identify a violated coordinate inequality in `Finsupp.le_iff`.
- **Hypotheses** The two multi-indices have finitely many nonzero natural entries. The product is taken in the natural numbers.
- **Uses from project** `MvPolynomial.hasseCoeff`
- **Used by** `hasseDeriv_mul_X`, `coeff_hasseDeriv`, `hasseDeriv_C`
- **Visibility** public
- **Lines** [70–72](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L70-L72) · proof of 2 lines
- **Notes** No flags

<a id="h06"></a>
#### H06 · `theorem MvPolynomial.hasseCoeff_zero_left`

- **Type** `∀ {σ : Type u_1} (k : σ →₀ ℕ), MvPolynomial.hasseCoeff 0 k = 1`
- **What** The binomial factor of the zero order equals one at every exponent.
- **How** In `hasseCoeff` the support of the zero multi-index is empty, so its product equals one.
- **Hypotheses** The exponent is any finitely supported natural multi-index.
- **Uses from project** `MvPolynomial.hasseCoeff`
- **Used by** `hasseDeriv_zero_apply`
- **Visibility** public
- **Lines** [76–77](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L76-L77) · proof of 1 line
- **Notes** `@[simp]`

<a id="h07"></a>
#### H07 · `theorem MvPolynomial.hasseCoeff_single_left`

- **Type** `∀ {σ : Type u_1} (j : σ) (n : ℕ) (k : σ →₀ ℕ), MvPolynomial.hasseCoeff (Finsupp.single j n) k = (k j).choose n`
- **What** Concentrating the order at `j` gives the ordinary binomial coefficient choosing `n` from `k j`.
- **How** Reduces the product in `hasseCoeff` to the single coordinate `j`, with the empty product agreeing with `Nat.choose_zero_right` when `n` is zero.
- **Hypotheses** The variable and the natural order are arbitrary, including order zero.
- **Uses from project** `MvPolynomial.hasseCoeff`
- **Used by** `hasseDeriv_single_one`, `pderiv_hasseDeriv`, `hasseDeriv_single_toMvPolynomial`, `uniqueAlgEquiv_hasseDeriv`
- **Visibility** public
- **Lines** [82–84](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L82-L84) · proof of 1 line
- **Notes** `@[simp]`

<a id="h08"></a>
#### H08 · `theorem MvPolynomial.hasseCoeff_eq_prod`

- **Type** `∀ {σ : Type u_1} [Fintype σ] (d k : σ →₀ ℕ), MvPolynomial.hasseCoeff d k = ∏ j, (k j).choose (d j)`
- **What** For finitely many variables the binomial factor is the product over every variable.
- **How** Extends the product to the entire index type by `Finsupp.prod_fintype` because `Nat.choose_zero_right` makes the extra factors one.
- **Hypotheses** There is a finite enumeration of the variables. Both multi-indices have natural entries.
- **Uses from project** `MvPolynomial.hasseCoeff`
- **Used by** Unused in file
- **Visibility** public
- **Lines** [87–88](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L87-L88) · proof of 1 line
- **Notes** No flags

<a id="h09"></a>
#### H09 · `theorem MvPolynomial.hasseCoeff_single_add`

- **Type** `∀ {σ : Type u_1} {i : σ} {n : ℕ} {k' : σ →₀ ℕ}, k' i = 0 → ∀ (d : σ →₀ ℕ), MvPolynomial.hasseCoeff d (Finsupp.single i n + k') = n.choose (d i) * MvPolynomial.hasseCoeff (Finsupp.erase i d) k'`
- **What** When the remaining exponent vanishes at `i`, the binomial factor splits into a single ordinary binomial coefficient and the product for the remaining coordinates.
- **How** Splits off coordinate `i` by `Finsupp.mul_prod_erase'`. On the erased support `Finsupp.single_eq_of_ne` removes the single-coordinate summand.
- **Hypotheses** The exponent is the sum of `n` concentrated at `i` and a multi-index with value zero at `i`. The derivative order is arbitrary.
- **Uses from project** `MvPolynomial.hasseCoeff`
- **Used by** `hasseCoeff_add_single`
- **Visibility** public
- **Lines** [91–99](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L91-L99) · proof of 7 lines
- **Notes** No flags

<a id="h10"></a>
#### H10 · `theorem MvPolynomial.hasseCoeff_add_single`

- **Type** `∀ {σ : Type u_1} (d k : σ →₀ ℕ) (i : σ), MvPolynomial.hasseCoeff d (k + Finsupp.single i 1) = MvPolynomial.hasseCoeff d k + if d i = 0 then 0 else MvPolynomial.hasseCoeff (d - Finsupp.single i 1) k`
- **What** Increasing one exponent by one adds the binomial factor for the order reduced there by one, with no extra term if the order there is zero.
- **How** Applies `hasseCoeff_single_add` to isolate the varying coordinate. The erased orders coincide, so `Nat.choose_succ_succ'` gives the positive-order case and choosing zero gives the other case.
- **Hypotheses** Both multi-indices are arbitrary and a variable `i` is specified.
- **Uses from project** `MvPolynomial.hasseCoeff`, `MvPolynomial.hasseCoeff_single_add`
- **Used by** `hasseDeriv_mul_X`
- **Visibility** public
- **Lines** [102–112](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L102-L112) · proof of 8 lines
- **Notes** No flags

<a id="h11"></a>
#### H11 · `theorem MvPolynomial.hasseDeriv_mul_X`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (d : σ →₀ ℕ) (P : MvPolynomial σ R) (i : σ), (MvPolynomial.hasseDeriv d) (P * MvPolynomial.X i) = (MvPolynomial.hasseDeriv d) P * MvPolynomial.X i + if d i = 0 then 0 else (MvPolynomial.hasseDeriv (d - Finsupp.single i 1)) P`
- **What** Differentiating a product with one variable gives the differentiated polynomial times that variable plus a lower-order derivative when the order there is positive.
- **How** Reduces by additivity to monomials, where `hasseCoeff_add_single` separates the two contributions. The proof uses `hasseCoeff_eq_zero_iff` when truncating exponents could change the first term, and `Finsupp.sub_add_single_one_cancel` for the second.
- **Hypotheses** The polynomial is over a commutative semiring and the order may vanish at the chosen variable.
- **Uses from project** `MvPolynomial.hasseCoeff`, `MvPolynomial.hasseDeriv`, `MvPolynomial.hasseDeriv_monomial`, `MvPolynomial.hasseCoeff_eq_zero_iff`, `MvPolynomial.hasseCoeff_add_single`
- **Used by** `coeff_aeval_X_add_C`
- **Visibility** public
- **Lines** [115–135](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L115-L135) · proof of 18 lines
- **Notes** No flags

<a id="h12"></a>
#### H12 · `theorem MvPolynomial.coeff_hasseDeriv`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (d e : σ →₀ ℕ) (P : MvPolynomial σ R), ((MvPolynomial.hasseDeriv d) P).coeff e = ↑(MvPolynomial.hasseCoeff d (e + d)) * P.coeff (e + d)`
- **What** The coefficient at `e` after differentiation is the original coefficient at `e + d` multiplied by the binomial factor for that exponent.
- **How** Reduces by additivity to `hasseDeriv_monomial`. For `d ≤ k`, `tsub_eq_iff_eq_add_of_le` detects the desired exponent, and otherwise `hasseCoeff_eq_zero_iff` kills the term.
- **Hypotheses** The polynomial has coefficients in a commutative semiring and both multi-indices are arbitrary.
- **Uses from project** `MvPolynomial.hasseCoeff`, `MvPolynomial.hasseDeriv`, `MvPolynomial.hasseDeriv_monomial`, `MvPolynomial.hasseCoeff_eq_zero_iff`
- **Used by** `hasseDeriv_zero_apply`, `hasseDeriv_map`, `hasseDeriv_hasseDeriv`, `hasseDeriv_single_one`, `degreeOf_hasseDeriv_le`, `hasseDeriv_eq_zero_of_degreeOf_lt`, `uniqueAlgEquiv_hasseDeriv`
- **Visibility** public
- **Lines** [139–150](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L139-L150) · proof of 10 lines
- **Notes** No flags

<a id="h13"></a>
#### H13 · `theorem MvPolynomial.hasseDeriv_zero_apply`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (P : MvPolynomial σ R), (MvPolynomial.hasseDeriv 0) P = P`
- **What** The Hasse derivative of order zero leaves each polynomial unchanged.
- **How** Compares coefficients using `coeff_hasseDeriv` and reduces the scalar to one by `hasseCoeff_zero_left`.
- **Hypotheses** The polynomial has coefficients in any commutative semiring.
- **Uses from project** `MvPolynomial.hasseCoeff`, `MvPolynomial.hasseDeriv`, `MvPolynomial.hasseCoeff_zero_left`, `MvPolynomial.coeff_hasseDeriv`
- **Used by** `hasseDeriv_zero`
- **Visibility** public
- **Lines** [153–155](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L153-L155) · proof of 2 lines
- **Notes** No flags

<a id="h14"></a>
#### H14 · `theorem MvPolynomial.hasseDeriv_zero`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R], MvPolynomial.hasseDeriv 0 = LinearMap.id`
- **What** The zero-order Hasse derivative is the identity linear map.
- **How** Applies `LinearMap.ext` to the pointwise identity `hasseDeriv_zero_apply`.
- **Hypotheses** The coefficient semiring is commutative and the set of variables is arbitrary.
- **Uses from project** `MvPolynomial.hasseDeriv`, `MvPolynomial.hasseDeriv_zero_apply`
- **Used by** `factorial_smul_hasseDeriv_single`, `coeff_aeval_X_add_C`, `hasseDeriv_mul_of_hasseDeriv_eq_zero`
- **Visibility** public
- **Lines** [159–160](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L159-L160) · proof of 1 line
- **Notes** `@[simp]`

<a id="h15"></a>
#### H15 · `theorem MvPolynomial.hasseDeriv_C`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] {d : σ →₀ ℕ}, d ≠ 0 → ∀ (a : R), (MvPolynomial.hasseDeriv d) (MvPolynomial.C a) = 0`
- **What** Every Hasse derivative of nonzero order annihilates constants.
- **How** Expresses a constant as an exponent-zero monomial with `C_apply`. The factor in `hasseDeriv_monomial` vanishes by `hasseCoeff_eq_zero_iff`.
- **Hypotheses** The order is nonzero and the constant belongs to a commutative semiring.
- **Uses from project** `MvPolynomial.hasseCoeff`, `MvPolynomial.hasseDeriv`, `MvPolynomial.hasseDeriv_monomial`, `MvPolynomial.hasseCoeff_eq_zero_iff`
- **Used by** `coeff_aeval_X_add_C`
- **Visibility** public
- **Lines** [163–165](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L163-L165) · proof of 2 lines
- **Notes** No flags

<a id="h16"></a>
#### H16 · `theorem MvPolynomial.hasseDeriv_map`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] {S : Type u_3} [CommSemiring S] (f : R →+* S) (d : σ →₀ ℕ) (P : MvPolynomial σ R), (MvPolynomial.hasseDeriv d) ((MvPolynomial.map f) P) = (MvPolynomial.map f) ((MvPolynomial.hasseDeriv d) P)`
- **What** Changing coefficients along a semiring homomorphism commutes with the Hasse derivative.
- **How** Uses `coeff_hasseDeriv` and `coeff_map` to compare each coefficient. A homomorphism preserves products and natural number casts.
- **Hypotheses** The coefficient map is a unital homomorphism between commutative semirings.
- **Uses from project** `MvPolynomial.hasseCoeff`, `MvPolynomial.hasseDeriv`, `MvPolynomial.coeff_hasseDeriv`
- **Used by** Unused in file
- **Visibility** public
- **Lines** [169–172](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L169-L172) · proof of 2 lines
- **Notes** `@[simp]`

<a id="h17"></a>
#### H17 · `theorem MvPolynomial.hasseDeriv_rename`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] {τ : Type u_3} {f : σ → τ}, Function.Injective f → ∀ (d : σ →₀ ℕ) (P : MvPolynomial σ R), (MvPolynomial.hasseDeriv (Finsupp.mapDomain f d)) ((MvPolynomial.rename f) P) = (MvPolynomial.rename f) ((MvPolynomial.hasseDeriv d) P)`
- **What** Renaming variables and transporting the multi-index by the same injection carries the derivative to the derivative of the renamed polynomial.
- **How** Reduces to monomials using additivity. Injectivity transports the binomial product by `Finsupp.prod_mapDomain_index_inj` and the difference of exponents by `Finsupp.mapDomain_tsub`.
- **Hypotheses** The variable map is injective and coefficients form a commutative semiring.
- **Uses from project** `MvPolynomial.hasseCoeff`, `MvPolynomial.hasseDeriv`, `MvPolynomial.hasseDeriv_monomial`
- **Used by** Unused in file
- **Visibility** public
- **Lines** [176–183](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L176-L183) · proof of 5 lines
- **Notes** No flags

<a id="h18"></a>
#### H18 · `theorem MvPolynomial.hasseCoeff_mul_hasseCoeff`

- **Type** `∀ {σ : Type u_1} (f d e : σ →₀ ℕ), MvPolynomial.hasseCoeff d (f + d) * MvPolynomial.hasseCoeff e (f + d + e) = MvPolynomial.hasseCoeff d (d + e) * MvPolynomial.hasseCoeff (d + e) (f + (d + e))`
- **What** Two successive choices with orders `e` and `d` give the same count as choosing their sum and then splitting it into the two orders.
- **How** Extends all four products to the union of the two supports by `Finsupp.prod_of_support_subset`. Combines paired factors and applies `Nat.choose_mul` and `Nat.choose_symm_add` in each coordinate.
- **Hypotheses** The residual exponent and both orders have finitely many nonzero natural entries.
- **Uses from project** `MvPolynomial.hasseCoeff`
- **Used by** `hasseDeriv_hasseDeriv`
- **Visibility** public
- **Lines** [187–202](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L187-L202) · proof of 13 lines
- **Notes** No flags

<a id="h19"></a>
#### H19 · `theorem MvPolynomial.hasseDeriv_hasseDeriv`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (d e : σ →₀ ℕ) (P : MvPolynomial σ R), (MvPolynomial.hasseDeriv d) ((MvPolynomial.hasseDeriv e) P) = ↑(MvPolynomial.hasseCoeff d (d + e)) • (MvPolynomial.hasseDeriv (d + e)) P`
- **What** Composing Hasse derivatives of orders `e` and `d` gives the derivative of their sum scaled by `hasseCoeff d (d + e)`.
- **How** Applies `coeff_hasseDeriv` to the composite and to the single derivative. The shifted coefficients coincide and `hasseCoeff_mul_hasseCoeff` combines the scalar factors before casting.
- **Hypotheses** The coefficients form a commutative semiring and both orders are arbitrary.
- **Uses from project** `MvPolynomial.hasseCoeff`, `MvPolynomial.hasseDeriv`, `MvPolynomial.coeff_hasseDeriv`, `MvPolynomial.hasseCoeff_mul_hasseCoeff`
- **Used by** `hasseDeriv_hasseDeriv_of_disjoint`, `pderiv_hasseDeriv`
- **Visibility** public
- **Lines** [207–211](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L207-L211) · proof of 3 lines
- **Notes** No flags

<a id="h20"></a>
#### H20 · `theorem MvPolynomial.hasseDeriv_hasseDeriv_of_disjoint`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] {d e : σ →₀ ℕ}, Disjoint d.support e.support → ∀ (P : MvPolynomial σ R), (MvPolynomial.hasseDeriv d) ((MvPolynomial.hasseDeriv e) P) = (MvPolynomial.hasseDeriv (d + e)) P`
- **What** Two derivatives supported on disjoint sets of variables compose to the derivative of the sum of their orders.
- **How** In `hasseDeriv_hasseDeriv`, disjointness makes each factor on the first support a binomial coefficient choosing all entries. Then `Finset.prod_eq_one` removes the scalar.
- **Hypotheses** The two orders have disjoint supports and coefficients form a commutative semiring.
- **Uses from project** `MvPolynomial.hasseCoeff`, `MvPolynomial.hasseDeriv`, `MvPolynomial.hasseDeriv_hasseDeriv`
- **Used by** Unused in file
- **Visibility** public
- **Lines** [215–219](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L215-L219) · proof of 3 lines
- **Notes** No flags

<a id="h21"></a>
#### H21 · `theorem MvPolynomial.hasseDeriv_single_one`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (j : σ) (P : MvPolynomial σ R), (MvPolynomial.hasseDeriv (Finsupp.single j 1)) P = (MvPolynomial.pderiv j) P`
- **What** The Hasse derivative of order one in a single variable agrees with ordinary partial differentiation in that variable.
- **How** Compares `coeff_hasseDeriv` with `coeff_pderiv`. By `hasseCoeff_single_left` the scalar is the shifted exponent of the chosen variable.
- **Hypotheses** A variable is chosen and the polynomial has coefficients in a commutative semiring.
- **Uses from project** `MvPolynomial.hasseCoeff`, `MvPolynomial.hasseDeriv`, `MvPolynomial.hasseCoeff_single_left`, `MvPolynomial.coeff_hasseDeriv`
- **Used by** `pderiv_hasseDeriv`
- **Visibility** public
- **Lines** [222–225](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L222-L225) · proof of 2 lines
- **Notes** No flags

<a id="h22"></a>
#### H22 · `theorem MvPolynomial.pderiv_hasseDeriv`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (j : σ) (d : σ →₀ ℕ) (P : MvPolynomial σ R), (MvPolynomial.pderiv j) ((MvPolynomial.hasseDeriv d) P) = ↑(d j + 1) • (MvPolynomial.hasseDeriv (d + Finsupp.single j 1)) P`
- **What** Taking a partial derivative after a Hasse derivative raises the order in that variable by one and scales the result by the new order there.
- **How** Rewrites the partial derivative by `hasseDeriv_single_one`, applies `hasseDeriv_hasseDeriv`, and evaluates the single-coordinate factor with `hasseCoeff_single_left`.
- **Hypotheses** A variable and a finitely supported order are chosen over a commutative coefficient semiring.
- **Uses from project** `MvPolynomial.hasseCoeff`, `MvPolynomial.hasseDeriv`, `MvPolynomial.hasseCoeff_single_left`, `MvPolynomial.hasseDeriv_hasseDeriv`, `MvPolynomial.hasseDeriv_single_one`
- **Used by** `factorial_smul_hasseDeriv_single`
- **Visibility** public
- **Lines** [228–231](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L228-L231) · proof of 2 lines
- **Notes** No flags

<a id="h23"></a>
#### H23 · `theorem MvPolynomial.factorial_smul_hasseDeriv_single`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (j : σ) (n : ℕ) (P : MvPolynomial σ R), ↑n.factorial • (MvPolynomial.hasseDeriv (Finsupp.single j n)) P = (⇑(MvPolynomial.pderiv j))^[n] P`
- **What** The `n`th iterate of a partial derivative is `n!` times the order-`n` Hasse derivative in that variable.
- **How** Inducts on the number of iterations from `hasseDeriv_zero`. Each use of `pderiv_hasseDeriv` supplies the next factor in `Nat.factorial_succ`.
- **Hypotheses** The order is any natural number and coefficients form a commutative semiring. Factorial invertibility is unnecessary.
- **Uses from project** `MvPolynomial.hasseDeriv`, `MvPolynomial.hasseDeriv_zero`, `MvPolynomial.pderiv_hasseDeriv`
- **Used by** Unused in file
- **Visibility** public
- **Lines** [235–241](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L235-L241) · proof of 6 lines
- **Notes** No flags

<a id="h24"></a>
#### H24 · `theorem MvPolynomial.degreeOf_hasseDeriv_le`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (j : σ) (d : σ →₀ ℕ) (P : MvPolynomial σ R), MvPolynomial.degreeOf j ((MvPolynomial.hasseDeriv d) P) ≤ MvPolynomial.degreeOf j P - d j`
- **What** The degree in variable `j` after differentiation is bounded by the original degree minus `d j`, with subtraction truncated at zero.
- **How** A surviving exponent `m` gives a nonzero original coefficient at `m + d` by `coeff_hasseDeriv`. Applies `monomial_le_degreeOf` there and subtracts the order.
- **Hypotheses** The polynomial is over a commutative semiring and the variable and order are arbitrary.
- **Uses from project** `MvPolynomial.hasseCoeff`, `MvPolynomial.hasseDeriv`, `MvPolynomial.coeff_hasseDeriv`
- **Used by** `degreeOf_hasseDeriv_le_of_le`
- **Visibility** public
- **Lines** [244–249](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L244-L249) · proof of 4 lines
- **Notes** No flags

<a id="h25"></a>
#### H25 · `theorem MvPolynomial.degreeOf_hasseDeriv_le_of_le`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] {j : σ} {d : σ →₀ ℕ} {P : MvPolynomial σ R} {n : ℕ}, MvPolynomial.degreeOf j P ≤ n → MvPolynomial.degreeOf j ((MvPolynomial.hasseDeriv d) P) ≤ n`
- **What** Every upper bound on a polynomial’s degree in one variable remains an upper bound after any Hasse derivative.
- **How** Composes `degreeOf_hasseDeriv_le` with `Nat.sub_le` and the given bound.
- **Hypotheses** The coefficients form a commutative semiring and the original degree in `j` is at most the given natural number.
- **Uses from project** `MvPolynomial.hasseDeriv`, `MvPolynomial.degreeOf_hasseDeriv_le`
- **Used by** Unused in file
- **Visibility** public
- **Lines** [252–254](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L252-L254) · proof of 1 line
- **Notes** No flags

<a id="h26"></a>
#### H26 · `theorem MvPolynomial.hasseDeriv_eq_zero_of_degreeOf_lt`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] {j : σ} {d : σ →₀ ℕ} {P : MvPolynomial σ R}, MvPolynomial.degreeOf j P < d j → (MvPolynomial.hasseDeriv d) P = 0`
- **What** If one coordinate of the order exceeds the corresponding degree, the entire derivative vanishes.
- **How** The shifted exponent in `coeff_hasseDeriv` lies outside the original support by `notMem_support_of_degreeOf_lt`. Thus every coefficient is zero.
- **Hypotheses** For some variable the degree of the polynomial over a commutative semiring is strictly below the order in that variable.
- **Uses from project** `MvPolynomial.hasseCoeff`, `MvPolynomial.hasseDeriv`, `MvPolynomial.coeff_hasseDeriv`
- **Used by** `hasseDeriv_mul_of_degreeOf_eq_zero`
- **Visibility** public
- **Lines** [257–261](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L257-L261) · proof of 3 lines
- **Notes** No flags

<a id="h27"></a>
#### H27 · `theorem MvPolynomial.coeff_aeval_X_add_C`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] {S : Type u_3} [CommSemiring S] [Algebra R S] (α : σ → S) (d : σ →₀ ℕ) (P : MvPolynomial σ R), ((MvPolynomial.aeval fun i ↦ MvPolynomial.X i + MvPolynomial.C (α i)) P).coeff d = (MvPolynomial.aeval α) ((MvPolynomial.hasseDeriv d) P)`
- **What** The coefficient at order `d` after translation by an algebra-valued point equals the Hasse derivative evaluated at that point.
- **How** Uses `MvPolynomial.induction_on` with variable order. Constants follow from `hasseDeriv_zero` and `hasseDeriv_C`, addition preserves the identity, and multiplication by a variable matches `coeff_mul_X'` with `hasseDeriv_mul_X`.
- **Hypotheses** The base is a commutative semiring. Each translation coordinate belongs to a commutative semiring algebra over the base.
- **Uses from project** `MvPolynomial.hasseDeriv`, `MvPolynomial.hasseDeriv_mul_X`, `MvPolynomial.hasseDeriv_zero`, `MvPolynomial.hasseDeriv_C`
- **Used by** `hasseDeriv_mul`
- **Visibility** public
- **Lines** [265–278](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L265-L278) · proof of 11 lines
- **Notes** No flags

<a id="h28"></a>
#### H28 · `theorem MvPolynomial.hasseDeriv_mul`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] [DecidableEq σ] (d : σ →₀ ℕ) (f g : MvPolynomial σ R), (MvPolynomial.hasseDeriv d) (f * g) = ∑ x ∈ Finset.antidiagonal d, (MvPolynomial.hasseDeriv x.1) f * (MvPolynomial.hasseDeriv x.2) g`
- **What** The Hasse derivative of a product sums the products of derivatives over all ordered decompositions of the order.
- **How** Specializes `coeff_aeval_X_add_C` at the generic point of variables and uses `aeval_X_left_apply`. Translation preserves multiplication, so `coeff_mul` gives the sum over the antidiagonal.
- **Hypotheses** The coefficient semiring is commutative and equality of variable indices is decidable for the finite antidiagonal.
- **Uses from project** `MvPolynomial.hasseDeriv`, `MvPolynomial.coeff_aeval_X_add_C`
- **Used by** `hasseDeriv_mul_of_hasseDeriv_eq_zero`
- **Visibility** public
- **Lines** [281–287](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L281-L287) · proof of 4 lines
- **Notes** No flags

<a id="h29"></a>
#### H29 · `theorem MvPolynomial.hasseDeriv_mul_of_hasseDeriv_eq_zero`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] {d : σ →₀ ℕ} {f g : MvPolynomial σ R}, (∀ a ≤ d, a ≠ 0 → (MvPolynomial.hasseDeriv a) f = 0) → (MvPolynomial.hasseDeriv d) (f * g) = f * (MvPolynomial.hasseDeriv d) g`
- **What** The first factor passes through differentiation when all its nonzero derivatives of orders bounded by `d` vanish.
- **How** Applies `hasseDeriv_mul`. Every summand except the split `(0, d)` has a nonzero first order bounded by `d`, so `Finset.sum_eq_single_of_mem` and `hasseDeriv_zero` give the result.
- **Hypotheses** The factors have coefficients in a commutative semiring. Every derivative of the first factor indexed by a nonzero `a ≤ d` is zero.
- **Uses from project** `MvPolynomial.hasseDeriv`, `MvPolynomial.hasseDeriv_zero`, `MvPolynomial.hasseDeriv_mul`
- **Used by** `hasseDeriv_mul_of_degreeOf_eq_zero`
- **Visibility** public
- **Lines** [290–299](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L290-L299) · proof of 7 lines
- **Notes** No flags

<a id="h30"></a>
#### H30 · `theorem MvPolynomial.hasseDeriv_mul_of_degreeOf_eq_zero`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] {d : σ →₀ ℕ} {f g : MvPolynomial σ R}, (∀ j ∈ d.support, MvPolynomial.degreeOf j f = 0) → (MvPolynomial.hasseDeriv d) (f * g) = f * (MvPolynomial.hasseDeriv d) g`
- **What** A factor independent of every variable in the order’s support can be pulled outside the Hasse derivative.
- **How** For each nonzero suborder, chooses a variable in its support and transfers membership with `Finsupp.support_mono`. The degree bound gives `hasseDeriv_eq_zero_of_degreeOf_lt`, enabling `hasseDeriv_mul_of_hasseDeriv_eq_zero`.
- **Hypotheses** The factors are over a commutative semiring and the first has degree zero in every variable in the support of `d`.
- **Uses from project** `MvPolynomial.hasseDeriv`, `MvPolynomial.hasseDeriv_eq_zero_of_degreeOf_lt`, `MvPolynomial.hasseDeriv_mul_of_hasseDeriv_eq_zero`
- **Used by** Unused in file
- **Visibility** public
- **Lines** [302–308](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L302-L308) · proof of 5 lines
- **Notes** No flags

<a id="h31"></a>
#### H31 · `theorem MvPolynomial.hasseDeriv_single_toMvPolynomial`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (j : σ) (n : ℕ) (f : Polynomial R), (MvPolynomial.hasseDeriv (Finsupp.single j n)) ((Polynomial.toMvPolynomial j) f) = (Polynomial.toMvPolynomial j) ((Polynomial.hasseDeriv n) f)`
- **What** Embedding a univariate polynomial at a chosen variable commutes with taking the Hasse derivative in that variable.
- **How** Uses `Polynomial.induction_on'` to reduce to monomials. After `X_pow_eq_monomial`, the scalar reduces by `hasseCoeff_single_left` and the shifted exponent by `Finsupp.single_tsub`.
- **Hypotheses** The coefficients form a commutative semiring. Any variable and any natural derivative order may be chosen.
- **Uses from project** `MvPolynomial.hasseCoeff`, `MvPolynomial.hasseDeriv`, `MvPolynomial.hasseDeriv_monomial`, `MvPolynomial.hasseCoeff_single_left`
- **Used by** Unused in file
- **Visibility** public
- **Lines** [312–319](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L312-L319) · proof of 5 lines
- **Notes** No flags

<a id="h32"></a>
#### H32 · `theorem MvPolynomial.uniqueAlgEquiv_hasseDeriv`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] [Unique σ] (d : σ →₀ ℕ) (P : MvPolynomial σ R), (MvPolynomial.uniqueAlgEquiv R σ) ((MvPolynomial.hasseDeriv d) P) = (Polynomial.hasseDeriv (d default)) ((MvPolynomial.uniqueAlgEquiv R σ) P)`
- **What** For one variable the canonical equivalence to univariate polynomials carries the multivariate Hasse derivative to the ordinary univariate Hasse derivative of the corresponding order.
- **How** Compares coefficients through `coeff_uniqueAlgEquiv`, `coeff_hasseDeriv` and `Polynomial.hasseDeriv_coeff`. By `Finsupp.unique_single` the order is concentrated at the unique variable.
- **Hypotheses** There is exactly one variable and the coefficients form a commutative semiring.
- **Uses from project** `MvPolynomial.hasseCoeff`, `MvPolynomial.hasseDeriv`, `MvPolynomial.hasseCoeff_single_left`, `MvPolynomial.coeff_hasseDeriv`
- **Used by** Unused in file
- **Visibility** public
- **Lines** [323–329](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L323-L329) · proof of 4 lines
- **Notes** No flags

<a id="h33"></a>
#### H33 · `theorem MvPolynomial.hasseCoeff_le_two_pow`

- **Type** `∀ {σ : Type u_1} (d k : σ →₀ ℕ), MvPolynomial.hasseCoeff d k ≤ 2 ^ Finsupp.degree k`
- **What** The natural binomial factor is bounded by two raised to the total degree of the exponent.
- **How** Bounds each term by `Nat.choose_le_two_pow` and combines powers using `Finset.prod_pow_eq_pow_sum`. The sum of exponents on the order’s support is bounded by the total degree via `Finset.sum_le_sum_of_ne_zero`.
- **Hypotheses** Both multi-indices have finite support and natural entries over an arbitrary index type.
- **Uses from project** `MvPolynomial.hasseCoeff`
- **Used by** Unused in file
- **Visibility** public
- **Lines** [332–337](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L332-L337) · proof of 5 lines
- **Notes** No flags

#### H · File summary

- **Scope** 33 declarations (2 defs, 31 theorems), 33 public, 0 private, no instances
- **At least three users in this file** `hasseCoeff` (25), `hasseDeriv` (23), `hasseDeriv_monomial` (5), `hasseCoeff_eq_zero_iff` (3), `hasseCoeff_single_left` (4), `coeff_hasseDeriv` (7), `hasseDeriv_zero` (3)
- **No user in this file** `hasseDeriv_apply`, `hasseCoeff_eq_prod`, `hasseDeriv_map`, `hasseDeriv_rename`, `hasseDeriv_hasseDeriv_of_disjoint`, `factorial_smul_hasseDeriv_single`, `degreeOf_hasseDeriv_le_of_le`, `hasseDeriv_mul_of_degreeOf_eq_zero`, `hasseDeriv_single_toMvPolynomial`, `uniqueAlgEquiv_hasseDeriv`, `hasseCoeff_le_two_pow`
- **Checks** No `sorry`, `set_option`, TODOs or proofs longer than 30 lines.

### T · [`ForMathlib/Algebra/MvPolynomial/Taylor.lean`](ForMathlib/Algebra/MvPolynomial/Taylor.lean)

Translation is an algebra map on multivariate polynomials. Hasse derivatives compute its coefficients.

<a id="t01"></a>
#### T01 · `def MvPolynomial.taylor`

- **Type** `{σ : Type u_1} → {R : Type u_2} → [CommSemiring R] → (σ → R) → MvPolynomial σ R →ₐ[R] MvPolynomial σ R`
- **What** Translation by α is the algebra endomorphism sending P to P(X + α).
- **How** The universal substitution map `aeval` sends each variable to its sum with the corresponding constant.
- **Hypotheses** An arbitrary set of variables and a commutative semiring of coefficients.
- **Uses from project** []
- **Used by** `taylor_apply`, `taylor_X`, `taylor_C`, `taylor_monomial`, `coeff_taylor`, `mem_support_taylor`, `coeff_taylor_X_map_C`, `eval_taylor`, `taylor_taylor`, `taylor_zero`, `taylor_map`, `taylor_rename`, `degreeOf_taylor_le`, `taylor_neg_taylor`, `taylor_injective`, `taylor_eq_zero_iff`, `degreeOf_taylor`, `eq_sum_support_taylor`, `eq_sum_Iic_hasseDeriv`
- **Visibility** public
- **Lines** [34–35](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L34-L35) · body of 1 line
- **Notes** noncomputable

<a id="t02"></a>
#### T02 · `theorem MvPolynomial.taylor_apply`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (α : σ → R) (P : MvPolynomial σ R), (MvPolynomial.taylor α) P = (MvPolynomial.aeval fun j ↦ MvPolynomial.X j + MvPolynomial.C (α j)) P`
- **What** Applying the translation map amounts to substituting Xⱼ + αⱼ for every Xⱼ.
- **How** Unfolding `taylor` gives the defining `aeval` substitution.
- **Hypotheses** An arbitrary set of variables and a commutative semiring of coefficients.
- **Uses from project** `MvPolynomial.taylor`
- **Used by** `coeff_taylor`
- **Visibility** public
- **Lines** [37–38](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L37-L38) · proof of 1 line
- **Notes** No flags

<a id="t03"></a>
#### T03 · `theorem MvPolynomial.taylor_X`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (α : σ → R) (j : σ), (MvPolynomial.taylor α) (MvPolynomial.X j) = MvPolynomial.X j + MvPolynomial.C (α j)`
- **What** Translation adds αⱼ to the variable Xⱼ.
- **How** The generator equation `aeval_X` picks out the assigned polynomial at j.
- **Hypotheses** An arbitrary set of variables and a commutative semiring of coefficients.
- **Uses from project** `MvPolynomial.taylor`
- **Used by** Unused in file
- **Visibility** public
- **Lines** [41–41](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L41-L41) · proof of 1 line
- **Notes** Tagged `@[simp]`

<a id="t04"></a>
#### T04 · `theorem MvPolynomial.taylor_C`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (α : σ → R) (a : R), (MvPolynomial.taylor α) (MvPolynomial.C a) = MvPolynomial.C a`
- **What** Translation fixes every constant polynomial.
- **How** The algebra homomorphism identity `algHom_C` fixes the scalar embedding.
- **Hypotheses** An arbitrary set of variables and a commutative semiring of coefficients.
- **Uses from project** `MvPolynomial.taylor`
- **Used by** Unused in file
- **Visibility** public
- **Lines** [44–44](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L44-L44) · proof of 1 line
- **Notes** Tagged `@[simp]`

<a id="t05"></a>
#### T05 · `theorem MvPolynomial.taylor_monomial`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (α : σ → R) (k : σ →₀ ℕ) (a : R), (MvPolynomial.taylor α) ((MvPolynomial.monomial k) a) = MvPolynomial.C a * k.prod fun j n ↦ (MvPolynomial.X j + MvPolynomial.C (α j)) ^ n`
- **What** A translated monomial is its coefficient times the product of the shifted variables raised to their original powers.
- **How** Apply `aeval_monomial` to the substitution Xⱼ ↦ Xⱼ + αⱼ over the finite support of the exponent vector.
- **Hypotheses** An arbitrary set of variables and a commutative semiring of coefficients.
- **Uses from project** `MvPolynomial.taylor`
- **Used by** `eq_sum_support_taylor`
- **Visibility** public
- **Lines** [46–48](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L46-L48) · proof of 1 line
- **Notes** No flags

<a id="t06"></a>
#### T06 · `theorem MvPolynomial.coeff_taylor`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (α : σ → R) (d : σ →₀ ℕ) (P : MvPolynomial σ R), ((MvPolynomial.taylor α) P).coeff d = (MvPolynomial.eval α) ((MvPolynomial.hasseDeriv d) P)`
- **What** The coefficient at d in P(X + α) is the Hasse derivative of order d evaluated at α.
- **How** Specialize `coeff_aeval_X_add_C` to the coefficient semiring and use `aeval_eq_eval` to identify ordinary evaluation.
- **Hypotheses** An arbitrary set of variables and a commutative semiring of coefficients.
- **Uses from project** `MvPolynomial.hasseDeriv`, `MvPolynomial.coeff_aeval_X_add_C`, `MvPolynomial.taylor`, `MvPolynomial.taylor_apply`
- **Used by** `mem_support_taylor`, `coeff_taylor_X_map_C`, `eq_sum_support_taylor`, `eq_sum_Iic_hasseDeriv`
- **Visibility** public
- **Lines** [51–53](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L51-L53) · proof of 1 line
- **Notes** No flags

<a id="t07"></a>
#### T07 · `theorem MvPolynomial.mem_support_taylor`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] {α : σ → R} {d : σ →₀ ℕ} {P : MvPolynomial σ R}, d ∈ ((MvPolynomial.taylor α) P).support ↔ (MvPolynomial.eval α) ((MvPolynomial.hasseDeriv d) P) ≠ 0`
- **What** An exponent d occurs in the translated polynomial exactly when the corresponding Hasse derivative is nonzero at α.
- **How** Use `mem_support_iff` to test the coefficient for nonvanishing and `coeff_taylor` to identify it.
- **Hypotheses** An arbitrary set of variables and a commutative semiring of coefficients.
- **Uses from project** `MvPolynomial.hasseDeriv`, `MvPolynomial.taylor`, `MvPolynomial.coeff_taylor`
- **Used by** `degreeOf_taylor_le`
- **Visibility** public
- **Lines** [55–57](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L55-L57) · proof of 1 line
- **Notes** No flags

<a id="t08"></a>
#### T08 · `theorem MvPolynomial.coeff_taylor_X_map_C`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (d : σ →₀ ℕ) (P : MvPolynomial σ R), ((MvPolynomial.taylor MvPolynomial.X) ((MvPolynomial.map MvPolynomial.C) P)).coeff d = (MvPolynomial.hasseDeriv d) P`
- **What** The coefficient of Yᵈ in P(X + Y), viewed as a polynomial in Y with coefficients in the X-polynomials, is the full Hasse derivative of P of order d.
- **How** Use `coeff_taylor` at the generic point X, move the derivative past coefficient extension with `hasseDeriv_map`, and evaluate the embedded polynomial by `eval₂_eta`.
- **Hypotheses** An arbitrary set of variables and a commutative semiring of coefficients.
- **Uses from project** `MvPolynomial.hasseDeriv`, `MvPolynomial.hasseDeriv_map`, `MvPolynomial.taylor`, `MvPolynomial.coeff_taylor`
- **Used by** Unused in file
- **Visibility** public
- **Lines** [60–62](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L60-L62) · proof of 1 line
- **Notes** No flags

<a id="t09"></a>
#### T09 · `theorem MvPolynomial.eval_taylor`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (α x : σ → R) (P : MvPolynomial σ R), (MvPolynomial.eval x) ((MvPolynomial.taylor α) P) = (MvPolynomial.eval (x + α)) P`
- **What** Evaluating a translated polynomial at x gives the original polynomial at x + α.
- **How** Compose the two substitutions by `eval_assoc` and compute their effect on each variable.
- **Hypotheses** An arbitrary set of variables and a commutative semiring of coefficients.
- **Uses from project** `MvPolynomial.taylor`
- **Used by** Unused in file
- **Visibility** public
- **Lines** [64–66](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L64-L66) · proof of 1 line
- **Notes** No flags

<a id="t10"></a>
#### T10 · `theorem MvPolynomial.taylor_taylor`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (α β : σ → R) (P : MvPolynomial σ R), (MvPolynomial.taylor α) ((MvPolynomial.taylor β) P) = (MvPolynomial.taylor (α + β)) P`
- **What** Successive translations by β and α give translation by α + β.
- **How** Combine the substitutions by `comp_aeval_apply` and reassociate addition on each generator.
- **Hypotheses** An arbitrary set of variables and a commutative semiring of coefficients.
- **Uses from project** `MvPolynomial.taylor`
- **Used by** `taylor_neg_taylor`
- **Visibility** public
- **Lines** [68–70](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L68-L70) · proof of 1 line
- **Notes** No flags

<a id="t11"></a>
#### T11 · `theorem MvPolynomial.taylor_zero`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (P : MvPolynomial σ R), (MvPolynomial.taylor 0) P = P`
- **What** Translation by the zero vector fixes every polynomial.
- **How** Each substituted generator equals itself, so `aeval_X_left_apply` recovers the input.
- **Hypotheses** An arbitrary set of variables and a commutative semiring of coefficients.
- **Uses from project** `MvPolynomial.taylor`
- **Used by** `taylor_neg_taylor`
- **Visibility** public
- **Lines** [73–74](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L73-L74) · proof of 1 line
- **Notes** Tagged `@[simp]`

<a id="t12"></a>
#### T12 · `theorem MvPolynomial.taylor_map`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] {S : Type u_3} [CommSemiring S] (f : R →+* S) (α : σ → R) (P : MvPolynomial σ R), (MvPolynomial.taylor (⇑f ∘ α)) ((MvPolynomial.map f) P) = (MvPolynomial.map f) ((MvPolynomial.taylor α) P)`
- **What** Changing coefficients commutes with translation when the translation vector is mapped along the same homomorphism.
- **How** Pass the coefficient map through substitution with `map_eval₂` and identify the images of the shifted variables.
- **Hypotheses** A homomorphism between commutative semirings, with any set of variables.
- **Uses from project** `MvPolynomial.taylor`
- **Used by** Unused in file
- **Visibility** public
- **Lines** [76–78](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L76-L78) · proof of 1 line
- **Notes** No flags

<a id="t13"></a>
#### T13 · `theorem MvPolynomial.taylor_rename`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] {τ : Type u_3} (f : σ → τ) (α : τ → R) (P : MvPolynomial σ R), (MvPolynomial.taylor α) ((MvPolynomial.rename f) P) = (MvPolynomial.rename f) ((MvPolynomial.taylor (α ∘ f)) P)`
- **What** Renaming variables and then translating agrees with first translating by the pulled-back vector and then renaming.
- **How** Express renaming as substitution by `rename_eq_aeval` and compute both composites on the generators using `comp_aeval_apply`.
- **Hypotheses** A commutative semiring and any map of variable sets, including maps that identify variables.
- **Uses from project** `MvPolynomial.taylor`
- **Used by** Unused in file
- **Visibility** public
- **Lines** [80–82](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L80-L82) · proof of 1 line
- **Notes** No flags

<a id="t14"></a>
#### T14 · `theorem MvPolynomial.degreeOf_taylor_le`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommSemiring R] (α : σ → R) (j : σ) (P : MvPolynomial σ R), MvPolynomial.degreeOf j ((MvPolynomial.taylor α) P) ≤ MvPolynomial.degreeOf j P`
- **What** Translation cannot increase the degree in any single variable.
- **How** An exponent above the original degree forces the Hasse derivative to vanish by `hasseDeriv_eq_zero_of_degreeOf_lt`. This contradicts `mem_support_taylor` for any exponent in the translated support.
- **Hypotheses** An arbitrary set of variables and a commutative semiring of coefficients.
- **Uses from project** `MvPolynomial.hasseDeriv`, `MvPolynomial.hasseDeriv_eq_zero_of_degreeOf_lt`, `MvPolynomial.taylor`, `MvPolynomial.mem_support_taylor`
- **Used by** `degreeOf_taylor`
- **Visibility** public
- **Lines** [84–87](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L84-L87) · proof of 2 lines
- **Notes** No flags

<a id="t15"></a>
#### T15 · `theorem MvPolynomial.taylor_neg_taylor`

- **Type** `∀ {σ : Type u_1} {A : Type u_2} [CommRing A] (α : σ → A) (P : MvPolynomial σ A), (MvPolynomial.taylor (-α)) ((MvPolynomial.taylor α) P) = P`
- **What** Translating by α and then by −α recovers the original polynomial.
- **How** Combine the shifts with `taylor_taylor` and reduce the zero shift by `taylor_zero`.
- **Hypotheses** An arbitrary set of variables and a commutative ring of coefficients.
- **Uses from project** `MvPolynomial.taylor`, `MvPolynomial.taylor_taylor`, `MvPolynomial.taylor_zero`
- **Used by** `taylor_injective`, `degreeOf_taylor`, `eq_sum_support_taylor`
- **Visibility** public
- **Lines** [95–96](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L95-L96) · proof of 1 line
- **Notes** No flags

<a id="t16"></a>
#### T16 · `theorem MvPolynomial.taylor_injective`

- **Type** `∀ {σ : Type u_1} {A : Type u_2} [CommRing A] (α : σ → A), Function.Injective ⇑(MvPolynomial.taylor α)`
- **What** Translation by a fixed vector is injective.
- **How** The reverse translation in `taylor_neg_taylor` gives a left inverse, so `Function.LeftInverse.injective` applies.
- **Hypotheses** An arbitrary set of variables and a commutative ring of coefficients.
- **Uses from project** `MvPolynomial.taylor`, `MvPolynomial.taylor_neg_taylor`
- **Used by** `taylor_eq_zero_iff`
- **Visibility** public
- **Lines** [98–99](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L98-L99) · proof of 1 line
- **Notes** No flags

<a id="t17"></a>
#### T17 · `theorem MvPolynomial.taylor_eq_zero_iff`

- **Type** `∀ {σ : Type u_1} {A : Type u_2} [CommRing A] (α : σ → A) (P : MvPolynomial σ A), (MvPolynomial.taylor α) P = 0 ↔ P = 0`
- **What** A translated polynomial is zero exactly when the original polynomial is zero.
- **How** Use `taylor_injective` to reflect equality with the image of zero, which is zero by `map_zero`.
- **Hypotheses** An arbitrary set of variables and a commutative ring of coefficients.
- **Uses from project** `MvPolynomial.taylor`, `MvPolynomial.taylor_injective`
- **Used by** Unused in file
- **Visibility** public
- **Lines** [102–103](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L102-L103) · proof of 1 line
- **Notes** Tagged `@[simp]`

<a id="t18"></a>
#### T18 · `theorem MvPolynomial.degreeOf_taylor`

- **Type** `∀ {σ : Type u_1} {A : Type u_2} [CommRing A] (α : σ → A) (j : σ) (P : MvPolynomial σ A), MvPolynomial.degreeOf j ((MvPolynomial.taylor α) P) = MvPolynomial.degreeOf j P`
- **What** Translation preserves each partial degree over a commutative ring.
- **How** Apply `degreeOf_taylor_le` in both directions, using `taylor_neg_taylor` to identify the reverse translate with the original polynomial.
- **Hypotheses** An arbitrary set of variables and a commutative ring of coefficients.
- **Uses from project** `MvPolynomial.taylor`, `MvPolynomial.degreeOf_taylor_le`, `MvPolynomial.taylor_neg_taylor`
- **Used by** `eq_sum_Iic_hasseDeriv`
- **Visibility** public
- **Lines** [106–109](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L106-L109) · proof of 2 lines
- **Notes** Tagged `@[simp]`

<a id="t19"></a>
#### T19 · `theorem MvPolynomial.eq_sum_support_taylor`

- **Type** `∀ {σ : Type u_1} {A : Type u_2} [CommRing A] (α : σ → A) (P : MvPolynomial σ A), P = ∑ d ∈ ((MvPolynomial.taylor α) P).support, MvPolynomial.C ((MvPolynomial.eval α) ((MvPolynomial.hasseDeriv d) P)) * d.prod fun j n ↦ (MvPolynomial.X j - MvPolynomial.C (α j)) ^ n`
- **What** The polynomial equals the sum of its nonzero Taylor terms at α, with coefficients given by Hasse derivatives and powers of Xⱼ − αⱼ.
- **How** Expand the translated polynomial by `as_sum` and translate back term by term using `taylor_neg_taylor`. The formulas `taylor_monomial` and `coeff_taylor` identify the factors.
- **Hypotheses** An arbitrary set of variables and a commutative ring of coefficients.
- **Uses from project** `MvPolynomial.hasseDeriv`, `MvPolynomial.taylor`, `MvPolynomial.taylor_monomial`, `MvPolynomial.coeff_taylor`, `MvPolynomial.taylor_neg_taylor`
- **Used by** `eq_sum_Iic_hasseDeriv`
- **Visibility** public
- **Lines** [112–119](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L112-L119) · proof of 5 lines
- **Notes** No flags

<a id="t20"></a>
#### T20 · `theorem MvPolynomial.eq_sum_Iic_hasseDeriv`

- **Type** `∀ {σ : Type u_1} {A : Type u_2} [CommRing A] [DecidableEq σ] (α : σ → A) (r : σ →₀ ℕ) (P : MvPolynomial σ A), (∀ (j : σ), MvPolynomial.degreeOf j P ≤ r j) → P = ∑ d ≤ r, MvPolynomial.C ((MvPolynomial.eval α) ((MvPolynomial.hasseDeriv d) P)) * d.prod fun j n ↦ (MvPolynomial.X j - MvPolynomial.C (α j)) ^ n`
- **What** Taylor expansion can sum over all nonnegative multi-indices bounded coordinatewise by r, even with infinitely many variables.
- **How** Bound the translated support with `monomial_le_degreeOf` and `degreeOf_taylor`. Extend `eq_sum_support_taylor` by `Finset.sum_subset` because every additional coefficient vanishes.
- **Hypotheses** A commutative ring, decidable equality on the variable set, and a finitely supported vector r bounding every partial degree of P.
- **Uses from project** `MvPolynomial.hasseDeriv`, `MvPolynomial.taylor`, `MvPolynomial.coeff_taylor`, `MvPolynomial.degreeOf_taylor`, `MvPolynomial.eq_sum_support_taylor`
- **Used by** `eval_eq_sum_Iic_hasseDeriv`
- **Visibility** public
- **Lines** [122–129](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L122-L129) · proof of 4 lines
- **Notes** The source explicitly includes `coeff_taylor` in the simplifier at line 129

<a id="t21"></a>
#### T21 · `theorem MvPolynomial.eval_eq_sum_Iic_hasseDeriv`

- **Type** `∀ {σ : Type u_1} {A : Type u_2} [CommRing A] [DecidableEq σ] (α x : σ → A) (r : σ →₀ ℕ) (P : MvPolynomial σ A), (∀ (j : σ), MvPolynomial.degreeOf j P ≤ r j) → (MvPolynomial.eval x) P = ∑ d ≤ r, (MvPolynomial.eval α) ((MvPolynomial.hasseDeriv d) P) * d.prod fun j n ↦ (x j - α j) ^ n`
- **What** The value P(x) is a sum over d ≤ r of the Hasse derivative of order d at α times the corresponding product of powers of xⱼ − αⱼ.
- **How** Apply evaluation at x to `eq_sum_Iic_hasseDeriv` and distribute it over the finite sum and the products over exponent supports.
- **Hypotheses** A commutative ring, decidable equality on the variable set, and a finitely supported vector r bounding every partial degree of P.
- **Uses from project** `MvPolynomial.hasseDeriv`, `MvPolynomial.eq_sum_Iic_hasseDeriv`
- **Used by** Unused in file
- **Visibility** public
- **Lines** [132–136](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L132-L136) · proof of 1 line
- **Notes** No flags

#### T · File summary

- **Scope** 21 declarations (1 def, 20 theorems), 21 public, 0 private, no instances
- **At least three users in this file** `taylor` (19), `coeff_taylor` (4), `taylor_neg_taylor` (3)
- **No user in this file** `taylor_X`, `taylor_C`, `coeff_taylor_X_map_C`, `eval_taylor`, `taylor_map`, `taylor_rename`, `taylor_eq_zero_iff`, `eval_eq_sum_Iic_hasseDeriv`
- **Checks** No `sorry`, `set_option`, TODOs or proofs longer than 30 lines.

### P · [`ForMathlib/RingTheory/Polynomial/Wronskian.lean`](ForMathlib/RingTheory/Polynomial/Wronskian.lean)

The determinant of the first Hasse derivatives detects dependence over characteristic-zero domains.

<a id="p01"></a>
#### P01 · `theorem Matrix.det_eq_zero_of_not_linearIndependent`

- **Type** `∀ {R : Type u_1} {A : Type u_2} {V : Type u_3} {ι : Type u_4} [CommSemiring R] [CommRing A] [IsDomain A] [Algebra R A] [FaithfulSMul R A] [AddCommMonoid V] [Module R V] [Fintype ι] [DecidableEq ι] (D : ι → V →ₗ[R] A) {v : ι → V}, ¬LinearIndependent R v → (Matrix.of fun i j ↦ (D i) (v j)).det = 0`
- **What** Evaluating a square family of linear maps on a dependent family of vectors gives determinant zero.
- **How** A nonzero determinant would give independent columns by `Matrix.linearIndependent_cols_of_det_ne_zero`. Restricting scalars and applying `LinearIndependent.of_comp` to the joint map `LinearMap.pi D` would make the original vectors independent.
- **Hypotheses** The vectors lie in a module over a commutative semiring and are linearly dependent. The maps take values in a commutative domain algebra with faithful scalar action, and both families use the same finite index type with decidable equality.
- **Uses from project** []
- **Used by** `hasseWronskian_eq_zero_of_not_linearIndependent`
- **Visibility** public
- **Lines** [33–39](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L33-L39) · proof of 3 lines
- **Notes** No flags

<a id="p02"></a>
#### P02 · `theorem linearIndependent_update_sub_smul_iff`

- **Type** `∀ {R : Type u_1} {V : Type u_2} {ι : Type u_3} [Ring R] [AddCommGroup V] [Module R V] [DecidableEq ι] {φ : ι → V} {i j : ι}, i ≠ j → ∀ (c : R), LinearIndependent R (Function.update φ j (φ j - c • φ i)) ↔ LinearIndependent R φ`
- **What** Subtracting a scalar multiple of one vector from another preserves and reflects linear independence.
- **How** Apply `linearIndependent_add_smul_iff` with the coefficient function `Pi.single j (-c)`. Its value vanishes at the source index and changes only the target vector.
- **Hypotheses** The family lies in a left module over a ring. The two indices are distinct and index equality is decidable.
- **Uses from project** []
- **Used by** `hasseWronskian_ne_zero_of_linearIndependent_field`
- **Visibility** public
- **Lines** [42–48](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L42-L48) · proof of 4 lines
- **Notes** No flags

<a id="p03"></a>
#### P03 · `theorem Matrix.det_choose_eq`

- **Type** `∀ {K : Type u_1} [Field K] [CharZero K] {l : ℕ} (d : Fin l → ℕ), (Matrix.of fun μ ν ↦ ↑((d ν).choose ↑μ)).det = (∏ μ, (↑(↑μ).factorial)⁻¹) * ∏ i, ∏ j > i, (↑(d j) - ↑(d i))`
- **What** The determinant of the matrix of binomial coefficients equals the Vandermonde product of the column parameters divided by the row factorials.
- **How** Use `Nat.cast_choose_eq_descPochhammer_div` to factor out inverse factorials and transpose the falling factorial evaluation matrix. Each falling factorial is monic of the required degree, so `Matrix.det_eval_matrixOfPolynomials_eq_det_vandermonde` and `Matrix.det_vandermonde` give the product.
- **Hypotheses** The entries are taken in a field of characteristic zero. The finite list of natural column parameters may have repetitions.
- **Uses from project** []
- **Used by** `hasseWronskian_ne_zero_of_natDegree_injective`
- **Visibility** public
- **Lines** [52–64](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L52-L64) · proof of 9 lines
- **Notes** No flags

<a id="p04"></a>
#### P04 · `theorem Polynomial.coeff_prod_of_natDegree_le'`

- **Type** `∀ {R : Type u_1} {ι : Type u_2} [CommSemiring R] (s : Finset ι) (f : ι → Polynomial R) (n : ι → ℕ), (∀ i ∈ s, (f i).natDegree ≤ n i) → (∏ i ∈ s, f i).coeff (∑ i ∈ s, n i) = ∏ i ∈ s, (f i).coeff (n i)`
- **What** The coefficient of a product at the sum of individual degree bounds is the product of the coefficients at those bounds.
- **How** Induct on the finite set. At each insertion, `natDegree_prod_le` bounds the remaining product and `coeff_mul_add_eq_of_natDegree_le` splits off the new factor.
- **Hypotheses** A finite set indexes polynomials over a commutative semiring. Each natural degree is bounded by the prescribed value at its index.
- **Uses from project** []
- **Used by** `coeff_hasseWronskian_sum_natDegree_sub`
- **Visibility** public
- **Lines** [71–81](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L71-L81) · proof of 8 lines
- **Notes** No flags

<a id="p05"></a>
#### P05 · `def Polynomial.hasseWronskian`

- **Type** `{l : ℕ} → {R : Type u_1} → [CommRing R] → (Fin l → Polynomial R) → Polynomial R`
- **What** The Hasse Wronskian records successive Hasse derivatives of a polynomial family in a single polynomial determinant.
- **How** Form a square matrix with entry `Polynomial.hasseDeriv μ (φ ν)` in row μ and column ν, then take `Matrix.det`.
- **Hypotheses** Any finite ordered family of polynomials over a commutative ring is allowed, including the empty family.
- **Uses from project** []
- **Used by** `hasseWronskian_fin_two`, `hasseWronskian_map`, `coeff_hasseWronskian_sum_natDegree_sub`, `hasseWronskian_update_sub_smul`, `hasseWronskian_eq_zero_of_not_linearIndependent`, `hasseWronskian_ne_zero_of_natDegree_injective`, `hasseWronskian_ne_zero_of_linearIndependent_field`, `hasseWronskian_ne_zero_of_linearIndependent`, `hasseWronskian_eq_zero_iff`
- **Visibility** public
- **Lines** [91–92](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L91-L92) · body of 1 line
- **Notes** noncomputable

<a id="p06"></a>
#### P06 · `theorem Polynomial.hasseWronskian_fin_two`

- **Type** `∀ {R : Type u_1} [CommRing R] (φ : Fin 2 → Polynomial R), Polynomial.hasseWronskian φ = (φ 0).wronskian (φ 1)`
- **What** For two polynomials the Hasse Wronskian coincides with their ordinary Wronskian.
- **How** Expand by `Matrix.det_fin_two`. The zeroth Hasse derivative is the identity and the first is ordinary differentiation, giving the defining two terms of `Polynomial.wronskian`.
- **Hypotheses** The family has exactly two polynomials over a commutative ring.
- **Uses from project** `Polynomial.hasseWronskian`
- **Used by** Unused in file
- **Visibility** public
- **Lines** [96–98](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L96-L98) · proof of 1 line
- **Notes** Tagged `@[simp]`

<a id="p07"></a>
#### P07 · `theorem Polynomial.hasseWronskian_map`

- **Type** `∀ {l : ℕ} {R : Type u_1} [CommRing R] {S : Type u_2} [CommRing S] (f : R →+* S) (φ : Fin l → Polynomial R), (Polynomial.hasseWronskian fun i ↦ Polynomial.map f (φ i)) = Polynomial.map f (Polynomial.hasseWronskian φ)`
- **What** Applying a coefficient homomorphism to every polynomial commutes with the Hasse Wronskian.
- **How** Commute each derivative with the coefficient map using `Polynomial.hasseDeriv_map`, then use `(mapRingHom f).map_det` to move that map through the determinant.
- **Hypotheses** A ring homomorphism connects two commutative rings and the input is a finite ordered family over the source.
- **Uses from project** `Polynomial.hasseWronskian`
- **Used by** `hasseWronskian_ne_zero_of_linearIndependent`
- **Visibility** public
- **Lines** [102–105](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L102-L105) · proof of 2 lines
- **Notes** Tagged `@[simp]`

<a id="p08"></a>
#### P08 · `theorem Polynomial.coeff_hasseWronskian_sum_natDegree_sub`

- **Type** `∀ {l : ℕ} {R : Type u_1} [CommRing R] (φ : Fin l → Polynomial R), (Polynomial.hasseWronskian φ).coeff (∑ ν, (φ ν).natDegree - ∑ ν, ↑ν) = (∏ ν, (φ ν).leadingCoeff) * (Matrix.of fun μ ν ↦ ↑((φ ν).natDegree.choose ↑μ)).det`
- **What** At the sum of the natural degrees minus the sum of the derivative orders, the Wronskian coefficient is the product of leading coefficients times the binomial determinant of the degrees. Subtraction is truncated at zero.
- **How** Expand by `Matrix.det_apply'`. For each permutation, `coeff_prod_of_natDegree_le'` and `hasseDeriv_coeff` give the product when all orders fit their degrees, while any excessive order kills both the derivative and its binomial factor.
- **Hypotheses** The family consists of polynomials over a commutative ring. Zero polynomials and repeated degrees are allowed.
- **Uses from project** `Polynomial.coeff_prod_of_natDegree_le'`, `Polynomial.hasseWronskian`
- **Used by** `hasseWronskian_ne_zero_of_natDegree_injective`
- **Visibility** public
- **Lines** [109–129](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L109-L129) · proof of 17 lines
- **Notes** No flags

<a id="p09"></a>
#### P09 · `theorem Polynomial.hasseWronskian_update_sub_smul`

- **Type** `∀ {l : ℕ} {R : Type u_1} [CommRing R] {φ : Fin l → Polynomial R} {ν ν' : Fin l}, ν ≠ ν' → ∀ (c : R), Polynomial.hasseWronskian (Function.update φ ν' (φ ν' - Polynomial.C c * φ ν)) = Polynomial.hasseWronskian φ`
- **What** Subtracting a constant multiple of another polynomial from one family member leaves the Hasse Wronskian unchanged.
- **How** Linearity of each Hasse derivative identifies the changed matrix with a column update. Apply `Matrix.det_updateCol_add_smul_self` with scalar `-C c`.
- **Hypotheses** The two columns are distinct and the scalar belongs to the commutative coefficient ring.
- **Uses from project** `Polynomial.hasseWronskian`
- **Used by** `hasseWronskian_ne_zero_of_linearIndependent_field`
- **Visibility** public
- **Lines** [132–138](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L132-L138) · proof of 5 lines
- **Notes** No flags

<a id="p10"></a>
#### P10 · `theorem Polynomial.hasseWronskian_eq_zero_of_not_linearIndependent`

- **Type** `∀ {l : ℕ} {R : Type u_1} [CommRing R] [IsDomain R] {φ : Fin l → Polynomial R}, ¬LinearIndependent R φ → Polynomial.hasseWronskian φ = 0`
- **What** Every linearly dependent family of polynomials has zero Hasse Wronskian.
- **How** Apply `Matrix.det_eq_zero_of_not_linearIndependent` to the linear Hasse derivative operators with values in the polynomial domain.
- **Hypotheses** The coefficient ring is an integral domain of arbitrary characteristic and the family is dependent over that ring.
- **Uses from project** `Matrix.det_eq_zero_of_not_linearIndependent`, `Polynomial.hasseWronskian`
- **Used by** `hasseWronskian_eq_zero_iff`
- **Visibility** public
- **Lines** [141–143](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L141-L143) · proof of 1 line
- **Notes** No flags

<a id="p11"></a>
#### P11 · `theorem Polynomial.sum_natDegree_update_lt`

- **Type** `∀ {K : Type u_1} [DivisionRing K] {ι : Type u_2} [Fintype ι] [DecidableEq ι] {φ : ι → Polynomial K} {ν ν' : ι}, φ ν ≠ 0 → φ ν' - Polynomial.C ((φ ν').leadingCoeff / (φ ν).leadingCoeff) * φ ν ≠ 0 → (φ ν).natDegree = (φ ν').natDegree → ∑ ρ, (Function.update φ ν' (φ ν' - Polynomial.C ((φ ν').leadingCoeff / (φ ν).leadingCoeff) * φ ν) ρ).natDegree < ∑ ρ, (φ ρ).natDegree`
- **What** Cancelling the leading term of one polynomial with another of the same degree strictly decreases the sum of the natural degrees if the replacement remains nonzero.
- **How** Scale by the quotient of leading coefficients and apply `degree_sub_lt_left` to the equal leading terms. The replacement is nonzero, so the strict decrease passes to natural degrees and then to their sum by `Finset.sum_lt_sum`.
- **Hypotheses** A finite family with decidable index equality has coefficients in a division ring. The pivot is nonzero, the two natural degrees agree and the specified difference is nonzero.
- **Uses from project** []
- **Used by** `hasseWronskian_ne_zero_of_linearIndependent_field`
- **Visibility** public
- **Lines** [153–169](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L153-L169) · proof of 12 lines
- **Notes** No flags

<a id="p12"></a>
#### P12 · `theorem Polynomial.hasseWronskian_ne_zero_of_natDegree_injective`

- **Type** `∀ {l : ℕ} {K : Type u_1} [Field K] [CharZero K] {φ : Fin l → Polynomial K}, (∀ (ν : Fin l), φ ν ≠ 0) → (Function.Injective fun ν ↦ (φ ν).natDegree) → Polynomial.hasseWronskian φ ≠ 0`
- **What** Nonzero polynomials with pairwise distinct natural degrees have nonzero Hasse Wronskian.
- **How** Substitute `Matrix.det_choose_eq` into `coeff_hasseWronskian_sum_natDegree_sub`. The leading coefficients, factorials and pairwise differences are all nonzero, so the indicated coefficient cannot vanish.
- **Hypotheses** The coefficient field has characteristic zero. Each polynomial is nonzero and distinct indices have different degrees.
- **Uses from project** `Matrix.det_choose_eq`, `Polynomial.hasseWronskian`, `Polynomial.coeff_hasseWronskian_sum_natDegree_sub`
- **Used by** `hasseWronskian_ne_zero_of_linearIndependent_field`
- **Visibility** public
- **Lines** [178–182](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L178-L182) · proof of 3 lines
- **Notes** No flags

<a id="p13"></a>
#### P13 · `theorem Polynomial.hasseWronskian_ne_zero_of_linearIndependent_field`

- **Type** `∀ {l : ℕ} {K : Type u_1} [Field K] [CharZero K] {φ : Fin l → Polynomial K}, LinearIndependent K φ → Polynomial.hasseWronskian φ ≠ 0`
- **What** A linearly independent polynomial family over a field of characteristic zero has nonzero Hasse Wronskian.
- **How** Induct strongly on the sum of natural degrees, using `hasseWronskian_ne_zero_of_natDegree_injective` for distinct degrees. For a repeated degree, a column subtraction preserves the determinant and independence, so the new polynomial stays nonzero and `sum_natDegree_update_lt` gives a smaller sum.
- **Hypotheses** The family is linearly independent over a coefficient field of characteristic zero.
- **Uses from project** `linearIndependent_update_sub_smul_iff`, `Polynomial.hasseWronskian`, `Polynomial.hasseWronskian_update_sub_smul`, `Polynomial.sum_natDegree_update_lt`, `Polynomial.hasseWronskian_ne_zero_of_natDegree_injective`
- **Used by** `hasseWronskian_ne_zero_of_linearIndependent`
- **Visibility** private
- **Lines** [184–195](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L184-L195) · proof of 10 lines
- **Notes** Private field case

<a id="p14"></a>
#### P14 · `theorem Polynomial.hasseWronskian_ne_zero_of_linearIndependent`

- **Type** `∀ {l : ℕ} {R : Type u_1} [CommRing R] [IsDomain R] [CharZero R] {φ : Fin l → Polynomial R}, LinearIndependent R φ → Polynomial.hasseWronskian φ ≠ 0`
- **What** A linearly independent family over a characteristic-zero domain has nonzero Hasse Wronskian.
- **How** Embed the coefficients in the fraction field and use injectivity and `LinearIndependent.iff_fractionRing` to preserve independence. The field case excludes vanishing there, and `hasseWronskian_map` transports any zero from the original domain.
- **Hypotheses** The coefficient ring is an integral domain of characteristic zero and the family is linearly independent over it.
- **Uses from project** `Polynomial.hasseWronskian`, `Polynomial.hasseWronskian_map`, `Polynomial.hasseWronskian_ne_zero_of_linearIndependent_field`
- **Used by** `hasseWronskian_eq_zero_iff`
- **Visibility** public
- **Lines** [203–211](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L203-L211) · proof of 7 lines
- **Notes** No flags

<a id="p15"></a>
#### P15 · `theorem Polynomial.hasseWronskian_eq_zero_iff`

- **Type** `∀ {l : ℕ} {R : Type u_1} [CommRing R] [IsDomain R] [CharZero R] {φ : Fin l → Polynomial R}, Polynomial.hasseWronskian φ = 0 ↔ ¬LinearIndependent R φ`
- **What** The Hasse Wronskian vanishes exactly when the polynomials are linearly dependent over the coefficient ring.
- **How** Take the contrapositive of `hasseWronskian_ne_zero_of_linearIndependent` and pair it with `hasseWronskian_eq_zero_of_not_linearIndependent`.
- **Hypotheses** The family is indexed by a finite ordinal and the coefficient ring is an integral domain of characteristic zero.
- **Uses from project** `Polynomial.hasseWronskian`, `Polynomial.hasseWronskian_eq_zero_of_not_linearIndependent`, `Polynomial.hasseWronskian_ne_zero_of_linearIndependent`
- **Used by** Unused in file
- **Visibility** public
- **Lines** [215–218](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L215-L218) · proof of 2 lines
- **Notes** No flags

#### P · File summary

- **Scope** 15 declarations (14 theorems, 1 def), 14 public, 1 private, no instances
- **At least three users in this file** `hasseWronskian` (9)
- **No user in this file** `hasseWronskian_fin_two`, `hasseWronskian_eq_zero_iff`
- **Checks** No `sorry`, `set_option`, TODOs or proofs longer than 30 lines.

### M · [`ForMathlib/RingTheory/MvPolynomial/Wronskian.lean`](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean)

Kronecker substitution and a chain rule give a nonzero generalized Wronskian with bounded derivative orders.

<a id="m01"></a>
#### M01 · `theorem Matrix.det_sum_rows`

- **Type** `∀ {R : Type u_1} {ι : Type u_2} {n : Type u_3} [CommRing R] [Fintype n] [DecidableEq n] (s : n → Finset ι) (c : n → ι → R) (N : n → ι → n → R), (Matrix.of fun μ ν ↦ ∑ i ∈ s μ, c μ i * N μ i ν).det = ∑ f ∈ Fintype.piFinset s, (∏ μ, c μ (f μ)) * (Matrix.of fun μ ν ↦ N μ (f μ) ν).det`
- **What** The determinant of rowwise finite linear combinations is a sum over choices of one summand per row, weighted by the products of their coefficients.
- **How** Apply `MultilinearMap.map_sum_finset` to the row determinant `detRowAlternating`, then extract the scalars with `MultilinearMap.map_smul_univ`.
- **Hypotheses** A square matrix over a commutative ring with a finite decidable row index and a finite choice set for each row.
- **Uses from project** []
- **Used by** `hasseWronskian_kroneckerSubst_eq_sum`
- **Visibility** public
- **Lines** [39–47](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L39-L47) · proof of 5 lines
- **Notes** No flags

<a id="m02"></a>
#### M02 · `def MvPolynomial.genWronskian`

- **Type** `{σ : Type u_1} → {l : ℕ} → {R : Type u_2} → [CommRing R] → (Fin l → σ →₀ ℕ) → (Fin l → MvPolynomial σ R) → MvPolynomial σ R`
- **What** The generalized Wronskian is the determinant with one prescribed Hasse derivative per row and one polynomial per column.
- **How** Form the square matrix of `MvPolynomial.hasseDeriv` values with `Matrix.of` and take `Matrix.det`.
- **Hypotheses** Two families of the same finite length, one of multi-indices and one of polynomials over a commutative ring. The variable set is arbitrary.
- **Uses from project** `MvPolynomial.hasseDeriv`
- **Used by** `map_genWronskian`, `rename_genWronskian`, `genWronskian_eq_zero_of_not_linearIndependent`, `hasseWronskian_kroneckerSubst_eq_sum`, `exists_genWronskian_ne_zero_of_finite`, `exists_genWronskian_ne_zero`, `linearIndependent_iff_exists_genWronskian_ne_zero`
- **Visibility** public
- **Lines** [56–58](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L56-L58) · body of 1 line
- **Notes** noncomputable

<a id="m03"></a>
#### M03 · `theorem MvPolynomial.map_genWronskian`

- **Type** `∀ {σ : Type u_1} {l : ℕ} {R : Type u_2} {S : Type u_3} [CommRing R] [CommRing S] (f : R →+* S) (D : Fin l → σ →₀ ℕ) (φ : Fin l → MvPolynomial σ R), (MvPolynomial.map f) (MvPolynomial.genWronskian D φ) = MvPolynomial.genWronskian D fun ν ↦ (MvPolynomial.map f) (φ ν)`
- **What** Applying a coefficient homomorphism to a generalized Wronskian gives the Wronskian of the mapped polynomials.
- **How** Move the homomorphism through the determinant with `RingHom.map_det` and through each entry with `hasseDeriv_map`.
- **Hypotheses** A homomorphism of commutative rings and a finite polynomial family with prescribed derivative rows.
- **Uses from project** `MvPolynomial.hasseDeriv`, `MvPolynomial.hasseDeriv_map`, `MvPolynomial.genWronskian`
- **Used by** Unused in file
- **Visibility** public
- **Lines** [61–64](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L61-L64) · proof of 1 line
- **Notes** The simplifier uses `MvPolynomial.hasseDeriv_map` implicitly

<a id="m04"></a>
#### M04 · `theorem MvPolynomial.rename_genWronskian`

- **Type** `∀ {σ : Type u_1} {l : ℕ} {R : Type u_2} {τ : Type u_3} [CommRing R] {f : σ → τ}, Function.Injective f → ∀ (D : Fin l → σ →₀ ℕ) (φ : Fin l → MvPolynomial σ R), (MvPolynomial.rename f) (MvPolynomial.genWronskian D φ) = MvPolynomial.genWronskian (fun μ ↦ Finsupp.mapDomain f (D μ)) fun ν ↦ (MvPolynomial.rename f) (φ ν)`
- **What** An injective renaming carries the generalized Wronskian to the Wronskian with renamed polynomials and transported multi-indices.
- **How** Use `AlgHom.map_det` to rename the entries individually and `hasseDeriv_rename` to transport each derivative.
- **Hypotheses** An injection of variable sets, a commutative coefficient ring and a finite family with prescribed derivative rows.
- **Uses from project** `MvPolynomial.hasseDeriv`, `MvPolynomial.hasseDeriv_rename`, `MvPolynomial.genWronskian`
- **Used by** `exists_genWronskian_ne_zero`
- **Visibility** public
- **Lines** [68–72](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L68-L72) · proof of 1 line
- **Notes** No flags

<a id="m05"></a>
#### M05 · `theorem MvPolynomial.genWronskian_eq_zero_of_not_linearIndependent`

- **Type** `∀ {σ : Type u_1} {l : ℕ} {R : Type u_2} [CommRing R] [IsDomain R] (D : Fin l → σ →₀ ℕ) {φ : Fin l → MvPolynomial σ R}, ¬LinearIndependent R φ → MvPolynomial.genWronskian D φ = 0`
- **What** Every generalized Wronskian of a linearly dependent family is zero.
- **How** Apply `Matrix.det_eq_zero_of_not_linearIndependent` to the row maps `hasseDeriv (D μ)` over the coefficient ring.
- **Hypotheses** A finite family dependent over its coefficient domain and any choice of derivative orders. The characteristic is unrestricted.
- **Uses from project** `MvPolynomial.hasseDeriv`, `Matrix.det_eq_zero_of_not_linearIndependent`, `MvPolynomial.genWronskian`
- **Used by** `linearIndependent_iff_exists_genWronskian_ne_zero`
- **Visibility** public
- **Lines** [75–79](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L75-L79) · proof of 2 lines
- **Notes** No flags

<a id="m06"></a>
#### M06 · `def MvPolynomial.kroneckerSubst`

- **Type** `{σ : Type u_1} → {R : Type u_2} → [Fintype σ] → [CommSemiring R] → ℕ → MvPolynomial σ R →ₐ[R] Polynomial R`
- **What** Kronecker substitution sends each variable to a power of the univariate indeterminate, with exponent equal to a successive power of the base.
- **How** Enumerate variables using `Fintype.equivFin` and extend these images by `MvPolynomial.aeval` to an algebra homomorphism.
- **Hypotheses** A finite enumerated variable type, a commutative semiring and any natural base.
- **Uses from project** []
- **Used by** `kroneckerSubst_monomial`, `coeff_kroneckerSubst`, `kroneckerSubst_eq_zero_iff`, `linearIndependent_kroneckerSubst`, `exists_hasseDeriv_kroneckerSubst_eq_sum`, `hasseWronskian_kroneckerSubst_eq_sum`, `exists_genWronskian_ne_zero_of_finite`
- **Visibility** public
- **Lines** [87–88](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L87-L88) · body of 1 line
- **Notes** noncomputable

<a id="m07"></a>
#### M07 · `abbrev MvPolynomial.kroneckerExp`

- **Type** `{σ : Type u_1} → [Fintype σ] → ℕ → (σ →₀ ℕ) →+ ℕ`
- **What** The Kronecker exponent encodes an exponent vector as a sum weighted by successive powers of the base.
- **How** Specialize `Finsupp.weight` to the weights determined by `Fintype.equivFin`, obtaining an additive map.
- **Hypotheses** A finite enumerated variable type and a natural base. No coefficient ring is needed.
- **Uses from project** []
- **Used by** `kroneckerExp_apply`, `kroneckerSubst_monomial`, `kroneckerExp_injOn`, `coeff_kroneckerSubst`, `kroneckerSubst_eq_zero_iff`
- **Visibility** public
- **Lines** [92–93](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L92-L93) · body of 1 line
- **Notes** noncomputable

<a id="m08"></a>
#### M08 · `theorem MvPolynomial.kroneckerExp_apply`

- **Type** `∀ {σ : Type u_1} [Fintype σ] (k : ℕ) (d : σ →₀ ℕ), (MvPolynomial.kroneckerExp k) d = ∑ j, d j * k ^ ↑((Fintype.equivFin σ) j)`
- **What** The encoded exponent is the sum of the digits times their positional weights over all variables.
- **How** Expand `Finsupp.weight_apply` and extend the support sum to all variables via `Finsupp.sum_fintype` since omitted digits are zero.
- **Hypotheses** A finite enumerated variable type, an exponent vector and a natural base.
- **Uses from project** `MvPolynomial.kroneckerExp`
- **Used by** `kroneckerSubst_monomial`, `kroneckerExp_injOn`
- **Visibility** public
- **Lines** [95–97](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L95-L97) · proof of 1 line
- **Notes** No flags

<a id="m09"></a>
#### M09 · `theorem MvPolynomial.kroneckerSubst_monomial`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [Fintype σ] [CommSemiring R] (k : ℕ) (d : σ →₀ ℕ) (a : R), (MvPolynomial.kroneckerSubst k) ((MvPolynomial.monomial d) a) = Polynomial.C a * Polynomial.X ^ (MvPolynomial.kroneckerExp k) d`
- **What** Kronecker substitution preserves the coefficient of a single monomial and encodes its exponent as the Kronecker exponent.
- **How** Expand `aeval_monomial` and combine the powers with `Finset.prod_pow_eq_pow_sum`. The sum of exponents is `kroneckerExp_apply`.
- **Hypotheses** A finite enumerated variable type over a commutative semiring, a monomial and a natural base.
- **Uses from project** `MvPolynomial.kroneckerSubst`, `MvPolynomial.kroneckerExp`, `MvPolynomial.kroneckerExp_apply`
- **Used by** `coeff_kroneckerSubst`
- **Visibility** public
- **Lines** [101–104](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L101-L104) · proof of 2 lines
- **Notes** Tagged `@[simp]`

<a id="m10"></a>
#### M10 · `theorem MvPolynomial.kroneckerExp_injOn`

- **Type** `∀ {σ : Type u_1} [Fintype σ] {k : ℕ}, Set.InjOn ⇑(MvPolynomial.kroneckerExp k) {d | ∀ (j : σ), d j < k}`
- **What** Distinct exponent vectors with all digits less than the base give distinct encoded exponents.
- **How** For bases at most one, each coordinate has at most one allowed value. Otherwise use `kroneckerExp_apply` to identify the sum with a fixed-length digit expansion and recover the digits by `Nat.ofDigits_inj_of_len_eq`.
- **Hypotheses** A finite enumerated variable type and two exponent vectors with each coordinate strictly below the natural base.
- **Uses from project** `MvPolynomial.kroneckerExp`, `MvPolynomial.kroneckerExp_apply`
- **Used by** `coeff_kroneckerSubst`
- **Visibility** public
- **Lines** [107–122](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L107-L122) · proof of 15 lines
- **Notes** No flags

<a id="m11"></a>
#### M11 · `theorem MvPolynomial.coeff_kroneckerSubst`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [Fintype σ] [CommSemiring R] {k : ℕ} {P : MvPolynomial σ R}, (∀ (j : σ), MvPolynomial.degreeOf j P < k) → ∀ {d : σ →₀ ℕ}, (∀ (j : σ), d j < k) → ((MvPolynomial.kroneckerSubst k) P).coeff ((MvPolynomial.kroneckerExp k) d) = P.coeff d`
- **What** At the encoded exponent, the coefficient after substitution equals the original multivariate coefficient.
- **How** Expand the polynomial over its support and apply `kroneckerSubst_monomial`. By `kroneckerExp_injOn` only the requested exponent can contribute, and its coefficient is zero if absent.
- **Hypotheses** A polynomial over a commutative semiring in finitely many enumerated variables. Every partial degree and every coordinate of the requested exponent must be strictly below the base.
- **Uses from project** `MvPolynomial.kroneckerSubst`, `MvPolynomial.kroneckerExp`, `MvPolynomial.kroneckerSubst_monomial`, `MvPolynomial.kroneckerExp_injOn`
- **Used by** `kroneckerSubst_eq_zero_iff`
- **Visibility** public
- **Lines** [126–138](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L126-L138) · proof of 10 lines
- **Notes** No flags

<a id="m12"></a>
#### M12 · `theorem MvPolynomial.kroneckerSubst_eq_zero_iff`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [Fintype σ] [CommSemiring R] {k : ℕ} {P : MvPolynomial σ R}, (∀ (j : σ), MvPolynomial.degreeOf j P < k) → ((MvPolynomial.kroneckerSubst k) P = 0 ↔ P = 0)`
- **What** A polynomial in the prescribed degree range vanishes exactly when its Kronecker image vanishes.
- **How** A zero image forces every supported coefficient to vanish by `coeff_kroneckerSubst` and `monomial_le_degreeOf`, so the support is empty. The converse uses `map_zero`.
- **Hypotheses** A polynomial over a commutative semiring in finitely many enumerated variables, with every partial degree strictly below the base.
- **Uses from project** `MvPolynomial.kroneckerSubst`, `MvPolynomial.kroneckerExp`, `MvPolynomial.coeff_kroneckerSubst`
- **Used by** `linearIndependent_kroneckerSubst`
- **Visibility** public
- **Lines** [141–146](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L141-L146) · proof of 4 lines
- **Notes** No flags

<a id="m13"></a>
#### M13 · `theorem MvPolynomial.linearIndependent_kroneckerSubst`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [Fintype σ] [CommRing R] {ι : Type u_3} {k : ℕ} {φ : ι → MvPolynomial σ R}, (∀ (ν : ι) (j : σ), MvPolynomial.degreeOf j (φ ν) < k) → LinearIndependent R φ → LinearIndependent R fun ν ↦ (MvPolynomial.kroneckerSubst k) (φ ν)`
- **What** Kronecker substitution preserves linear independence for families satisfying a common partial degree bound.
- **How** Test a finite linear relation with `linearIndependent_iff'`. The estimates `degreeOf_sum_le` and `degreeOf_C_mul_le` keep the combination within the bound, so `kroneckerSubst_eq_zero_iff` lifts the relation to the original family.
- **Hypotheses** An arbitrarily indexed linearly independent family over a commutative ring in finitely many enumerated variables. Every partial degree in the family is strictly below one common base.
- **Uses from project** `MvPolynomial.kroneckerSubst`, `MvPolynomial.kroneckerSubst_eq_zero_iff`
- **Used by** `exists_genWronskian_ne_zero_of_finite`
- **Visibility** public
- **Lines** [152–162](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L152-L162) · proof of 7 lines
- **Notes** No flags

<a id="m14"></a>
#### M14 · `theorem MvPolynomial.derivative_aeval`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [Fintype σ] [CommSemiring R] (γ : σ → Polynomial R) (P : MvPolynomial σ R), Polynomial.derivative ((MvPolynomial.aeval γ) P) = ∑ j, Polynomial.derivative (γ j) * (MvPolynomial.aeval γ) ((MvPolynomial.pderiv j) P)`
- **What** Differentiating after univariate substitution gives the sum of the evaluated partial derivatives multiplied by the derivatives of the substituted polynomials.
- **How** Use `MvPolynomial.induction_on` for constants, sums and multiplication by a single variable. In the product step, the partial derivative of that variable selects its own summand in the chain rule.
- **Hypotheses** A commutative semiring, finitely many enumerated variables and a univariate polynomial for each variable.
- **Uses from project** []
- **Used by** Unused in file
- **Visibility** public
- **Lines** [165–175](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L165-L175) · proof of 7 lines
- **Notes** No flags

<a id="m15"></a>
#### M15 · `theorem MvPolynomial.coeff_taylor_map_C`

- **Type** `∀ {R : Type u_2} [CommRing R] (p : Polynomial R) (μ : ℕ), ((Polynomial.taylor Polynomial.X) (Polynomial.map Polynomial.C p)).coeff μ = (Polynomial.hasseDeriv μ) p`
- **What** The coefficient of order μ in the Taylor expansion around the indeterminate is the univariate Hasse derivative of order μ.
- **How** Use `Polynomial.taylor_coeff`, transport the Hasse derivative along the constant embedding by `Polynomial.hasseDeriv_map`, and evaluate back at the indeterminate via `Polynomial.eval₂_C_X`.
- **Hypotheses** A univariate polynomial over a commutative ring and a natural order.
- **Uses from project** []
- **Used by** `exists_hasseDeriv_aeval_eq_sum`
- **Visibility** private
- **Lines** [179–181](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L179-L181) · proof of 1 line
- **Notes** No flags

<a id="m16"></a>
#### M16 · `theorem MvPolynomial.exists_hasseDeriv_aeval_eq_sum`

- **Type** `∀ {σ : Type u_1} {R : Type u_2} [CommRing R] [Finite σ] (γ : σ → Polynomial R) (μ : ℕ), ∃ s c, (∀ d ∈ s, Finsupp.degree d ≤ μ) ∧ ∀ (P : MvPolynomial σ R), (Polynomial.hasseDeriv μ) ((MvPolynomial.aeval γ) P) = ∑ d ∈ s, c d * (MvPolynomial.aeval γ) ((MvPolynomial.hasseDeriv d) P)`
- **What** After any univariate polynomial substitution, the Hasse derivative of order μ is a finite linear combination of substituted multivariate Hasse derivatives of total order at most μ. The coefficients are uniform in the input polynomial.
- **How** Expand around the substituted values with `coeff_aeval_X_add_C` and extract the coefficient of the auxiliary variable to order μ using `coeff_taylor_map_C`. Each increment is divisible by the auxiliary variable, so `Polynomial.X_pow_dvd_iff` eliminates products of total order above μ.
- **Hypotheses** Finitely many variables, a commutative coefficient ring, a univariate polynomial for each variable and a natural derivative order.
- **Uses from project** `MvPolynomial.hasseDeriv`, `MvPolynomial.coeff_aeval_X_add_C`, `MvPolynomial.coeff_taylor_map_C`
- **Used by** `exists_hasseDeriv_kroneckerSubst_eq_sum`
- **Visibility** public
- **Lines** [186–217](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L186-L217) · proof of 28 lines
- **Notes** No flags

<a id="m17"></a>
#### M17 · `theorem MvPolynomial.exists_hasseDeriv_kroneckerSubst_eq_sum`

- **Type** `∀ (σ : Type u_1) (R : Type u_2) [CommRing R] [Fintype σ] (k μ : ℕ), ∃ s c, (∀ d ∈ s, Finsupp.degree d ≤ μ) ∧ ∀ (P : MvPolynomial σ R), (Polynomial.hasseDeriv μ) ((MvPolynomial.kroneckerSubst k) P) = ∑ d ∈ s, c d * (MvPolynomial.kroneckerSubst k) ((MvPolynomial.hasseDeriv d) P)`
- **What** The Hasse chain rule for Kronecker substitution expresses the derivative of order μ using only multivariate derivatives of total order at most μ, with coefficients independent of the input polynomial.
- **How** Specialize `exists_hasseDeriv_aeval_eq_sum` to the monomial images of the variables defining `kroneckerSubst`.
- **Hypotheses** A finite enumerated variable type over a commutative ring, a natural base and a natural derivative order. No degree bound is needed.
- **Uses from project** `MvPolynomial.hasseDeriv`, `MvPolynomial.kroneckerSubst`, `MvPolynomial.exists_hasseDeriv_aeval_eq_sum`
- **Used by** `exists_genWronskian_ne_zero_of_finite`
- **Visibility** public
- **Lines** [225–229](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L225-L229) · proof of 1 line
- **Notes** No flags

<a id="m18"></a>
#### M18 · `lemma MvPolynomial.hasseWronskian_kroneckerSubst_eq_sum`

- **Type** `∀ {σ : Type u_1} {l : ℕ} {R : Type u_2} [CommRing R] [Fintype σ] (k : ℕ) (φ : Fin l → MvPolynomial σ R) (s : Fin l → Finset (σ →₀ ℕ)) (c : Fin l → (σ →₀ ℕ) → Polynomial R), (∀ (μ ν : Fin l), (Polynomial.hasseDeriv ↑μ) ((MvPolynomial.kroneckerSubst k) (φ ν)) = ∑ d ∈ s μ, c μ d * (MvPolynomial.kroneckerSubst k) ((MvPolynomial.hasseDeriv d) (φ ν))) → (Polynomial.hasseWronskian fun ν ↦ (MvPolynomial.kroneckerSubst k) (φ ν)) = ∑ f ∈ Fintype.piFinset s, (∏ μ, c μ (f μ)) * (MvPolynomial.kroneckerSubst k) (MvPolynomial.genWronskian f φ)`
- **What** The univariate Hasse Wronskian after substitution expands as a weighted sum of substituted generalized Wronskians, one for each choice of a derivative in each row.
- **How** Insert the supplied row expansions and apply `Matrix.det_sum_rows`. Use `AlgHom.map_det` to recognize each selected determinant as the image of a generalized Wronskian.
- **Hypotheses** Finitely many enumerated variables over a commutative ring, a natural base and a finite polynomial family. Each row must admit the stated finite chain rule expansion with coefficients shared across columns.
- **Uses from project** `MvPolynomial.hasseDeriv`, `Polynomial.hasseWronskian`, `Matrix.det_sum_rows`, `MvPolynomial.genWronskian`, `MvPolynomial.kroneckerSubst`
- **Used by** `exists_genWronskian_ne_zero_of_finite`
- **Visibility** private
- **Lines** [231–238](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L231-L238) · proof of 2 lines
- **Notes** No flags

<a id="m19"></a>
#### M19 · `lemma MvPolynomial.exists_genWronskian_ne_zero_of_finite`

- **Type** `∀ {σ : Type u_1} {l : ℕ} {R : Type u_2} [CommRing R] [IsDomain R] [CharZero R] [Finite σ] {φ : Fin l → MvPolynomial σ R}, LinearIndependent R φ → ∃ D, (∀ (μ : Fin l), Finsupp.degree (D μ) ≤ ↑μ) ∧ MvPolynomial.genWronskian D φ ≠ 0`
- **What** With finitely many variables, an independent family admits a nonzero generalized Wronskian whose row μ has derivative order at most μ.
- **How** Take a base larger than every total degree and preserve independence by `linearIndependent_kroneckerSubst`. If all allowed determinants vanished, `hasseWronskian_kroneckerSubst_eq_sum` would contradict `Polynomial.hasseWronskian_ne_zero_of_linearIndependent`.
- **Hypotheses** A finite family linearly independent over a characteristic-zero domain, in a finite set of variables.
- **Uses from project** `MvPolynomial.hasseDeriv`, `Polynomial.hasseWronskian`, `Polynomial.hasseWronskian_ne_zero_of_linearIndependent`, `MvPolynomial.genWronskian`, `MvPolynomial.kroneckerSubst`, `MvPolynomial.linearIndependent_kroneckerSubst`, `MvPolynomial.exists_hasseDeriv_kroneckerSubst_eq_sum`, `MvPolynomial.hasseWronskian_kroneckerSubst_eq_sum`
- **Used by** `exists_genWronskian_ne_zero`
- **Visibility** private
- **Lines** [244–260](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L244-L260) · proof of 14 lines
- **Notes** No flags

<a id="m20"></a>
#### M20 · `theorem MvPolynomial.exists_genWronskian_ne_zero`

- **Type** `∀ {σ : Type u_1} {l : ℕ} {R : Type u_2} [CommRing R] [IsDomain R] [CharZero R] {φ : Fin l → MvPolynomial σ R}, LinearIndependent R φ → ∃ D, (∀ (μ : Fin l), Finsupp.degree (D μ) ≤ ↑μ) ∧ MvPolynomial.genWronskian D φ ≠ 0`
- **What** An independent finite polynomial family in any variable set has a nonzero generalized Wronskian with total derivative order at most the row index in each row.
- **How** Restrict to the union of the variables occurring in the family with `exists_rename_eq_of_vars_subset_range`. Apply `exists_genWronskian_ne_zero_of_finite` there, then transport the witness back with `rename_genWronskian` and `rename_injective`.
- **Hypotheses** A finite family linearly independent over a characteristic-zero domain. The ambient variable set can be infinite.
- **Uses from project** `MvPolynomial.genWronskian`, `MvPolynomial.rename_genWronskian`, `MvPolynomial.exists_genWronskian_ne_zero_of_finite`
- **Used by** `linearIndependent_iff_exists_genWronskian_ne_zero`
- **Visibility** public
- **Lines** [264–280](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L264-L280) · proof of 14 lines
- **Notes** No flags

<a id="m21"></a>
#### M21 · `theorem MvPolynomial.linearIndependent_iff_exists_genWronskian_ne_zero`

- **Type** `∀ {σ : Type u_1} {l : ℕ} {R : Type u_2} [CommRing R] [IsDomain R] [CharZero R] {φ : Fin l → MvPolynomial σ R}, LinearIndependent R φ ↔ ∃ D, (∀ (μ : Fin l), Finsupp.degree (D μ) ≤ ↑μ) ∧ MvPolynomial.genWronskian D φ ≠ 0`
- **What** A finite polynomial family is linearly independent exactly when it admits a nonzero generalized Wronskian whose row μ uses a derivative of total order at most μ.
- **How** Use `exists_genWronskian_ne_zero` for existence and `genWronskian_eq_zero_of_not_linearIndependent` to rule out dependence in the presence of a nonzero witness.
- **Hypotheses** A finite family of polynomials over a characteristic-zero domain in an arbitrary set of variables.
- **Uses from project** `MvPolynomial.genWronskian`, `MvPolynomial.genWronskian_eq_zero_of_not_linearIndependent`, `MvPolynomial.exists_genWronskian_ne_zero`
- **Used by** Unused in file
- **Visibility** public
- **Lines** [283–288](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L283-L288) · proof of 3 lines
- **Notes** No flags

#### M · File summary

- **Scope** 21 declarations (16 theorems, 2 defs, 1 abbrev, 2 lemmas), 18 public, 3 private, no instances
- **At least three users in this file** `genWronskian` (7), `kroneckerSubst` (7), `kroneckerExp` (5)
- **No user in this file** `map_genWronskian`, `derivative_aeval`, `linearIndependent_iff_exists_genWronskian_ne_zero`
- **Checks** No `sorry`, `set_option`, TODOs or proofs longer than 30 lines.

## Part 2 · Cross-file dependencies

The four modules have no `Roth` imports. [ForMathlib.lean](ForMathlib.lean) publicly imports all four and declares nothing. The Wronskian proof uses univariate Taylor expansion and H27, so there is no edge from M to T.

| Module | Project imports | Mathlib imports, omitting the Mathlib prefix |
| --- | --- | --- |
| H | None | `Algebra.MvPolynomial.PDeriv`, `Algebra.Polynomial.HasseDeriv`, `Data.Finsupp.Weight`, `Data.Nat.Choose.Bounds` |
| T | `ForMathlib.Algebra.MvPolynomial.HasseDeriv` | `Data.Finsupp.Interval` |
| P | None | `Algebra.Polynomial.HasseDeriv`, `LinearAlgebra.Vandermonde`, `RingTheory.Polynomial.Wronskian`, `Algebra.CharP.Algebra`, `RingTheory.Localization.Module` |
| M | `ForMathlib.Algebra.MvPolynomial.HasseDeriv`, `ForMathlib.RingTheory.Polynomial.Wronskian` | `Algebra.Polynomial.Div`, `Algebra.Polynomial.Taylor`, `Data.List.Indexes`, `Data.Nat.Digits.Lemmas` |

### Direct use between the four files

| Provider | Name | Users in other modules |
| --- | --- | --- |
| [H02](#h02) | `MvPolynomial.hasseDeriv` | [T06](#t06), [T07](#t07), [T08](#t08), [T14](#t14), [T19](#t19), [T20](#t20), [T21](#t21), [M02](#m02), [M03](#m03), [M04](#m04), [M05](#m05), [M16](#m16), [M17](#m17), [M18](#m18), [M19](#m19) |
| [H16](#h16) | `MvPolynomial.hasseDeriv_map` | [T08](#t08), [M03](#m03) |
| [H17](#h17) | `MvPolynomial.hasseDeriv_rename` | [M04](#m04) |
| [H26](#h26) | `MvPolynomial.hasseDeriv_eq_zero_of_degreeOf_lt` | [T14](#t14) |
| [H27](#h27) | `MvPolynomial.coeff_aeval_X_add_C` | [T06](#t06), [M16](#m16) |
| [P01](#p01) | `Matrix.det_eq_zero_of_not_linearIndependent` | [M05](#m05) |
| [P05](#p05) | `Polynomial.hasseWronskian` | [M18](#m18), [M19](#m19) |
| [P14](#p14) | `Polynomial.hasseWronskian_ne_zero_of_linearIndependent` | [M19](#m19) |

### How Roth uses the library

[Roth/HasseDeriv.lean](Roth/HasseDeriv.lean) preserves an import path. [Roth/Taylor.lean](Roth/Taylor.lean) converts the finite box to a principal lower interval. [Roth/Wronskian.lean](Roth/Wronskian.lean) supplies aliases and the old family determinant spelling. [Roth/GenWronskian.lean](Roth/GenWronskian.lean) re-exports 13 names. An `export` preserves a name without producing a new proof. The following counts exclude such exports and compiler-generated callers, fold match helpers into their parent, and include uses of generated simp rules.

| Consumer | Distinct callers | Edges | Provider × caller count |
| --- | --- | --- | --- |
| [Roth/CoeffNorm.lean](Roth/CoeffNorm.lean) | 5 | 11 | [H01](#h01) × 3, [H02](#h02) × 4, [H04](#h04) × 1, [H12](#h12) × 1, [H25](#h25) × 1, [H33](#h33) × 1 |
| [Roth/Index.lean](Roth/Index.lean) | 16 | 37 | [H01](#h01) × 1, [H02](#h02) × 8, [H19](#h19) × 1, [H32](#h32) × 1, [T01](#t01) × 13, [T04](#t04) × 1, [T06](#t06) × 1, [T07](#t07) × 4, [T13](#t13) × 1, [T14](#t14) × 1, [T17](#t17) × 5 |
| [Roth/Main.lean](Roth/Main.lean) | 2 | 2 | [H02](#h02) × 2 |
| [Roth/MainLemma.lean](Roth/MainLemma.lean) | 13 | 19 | [H02](#h02) × 13, [H16](#h16) × 2, [H25](#h25) × 3, [H26](#h26) × 1 |
| [Roth/Separation.lean](Roth/Separation.lean) | 4 | 15 | [H02](#h02) × 4, [H16](#h16) × 1, [H17](#h17) × 2, [H20](#h20) × 1, [H30](#h30) × 1, [H31](#h31) × 1, [P05](#p05) × 1, [M02](#m02) × 2, [M04](#m04) × 1, [M20](#m20) × 1 |
| [Roth/Taylor.lean](Roth/Taylor.lean) | 2 | 4 | [H02](#h02) × 2, [T20](#t20) × 1, [T21](#t21) × 1 |
| [Roth/Theta.lean](Roth/Theta.lean) | 4 | 6 | [H02](#h02) × 4, [H16](#h16) × 2 |
| [Roth/Wronskian.lean](Roth/Wronskian.lean) | 6 | 9 | [P02](#p02) × 1, [P05](#p05) × 4, [P08](#p08) × 1, [P09](#p09) × 1, [P12](#p12) × 1, [P14](#p14) × 1 |

One way to see why the distinction matters is to search the source for `taylor_eq_zero_iff`. There is no named application outside T. The elaborated terms for `exists_weight_eq_index`, `le_index_iff`, `index_eq_weightedOrder_div`, `index_mul` and `index_prod` in [Roth/Index.lean](Roth/Index.lean#L77) refer to its generated simp rule. Removing it would put five proofs at risk.

## Part 3 · Mathlib API audit

### Where to use existing definitions

The four modules already make good use of linear maps, algebra homomorphisms and finite supports. The clearest opportunity is to make the **choice of exponents** a parameter of substitution. If `w : σ → ℕ`, mapping each variable to `X ^ w j` maps a monomial exponent `d` to `Finsupp.weight w d`. A support set on which the weight is injective gives a submodule on which substitution is injective. The coefficient proof, zero test and linear independence argument can all use that one fact. [Checked proof](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L17-L66)

| Definition | Pinned mathlib alternatives | Recommendation |
|---|---|---|
| [H01](#h01) `hasseCoeff` | `Nat.choose` inside `Finsupp.prod` gives the value. `Finsupp.multinomial` distributes one total among coordinates and takes only one vector. | Keep a name for the two-index operation. For a combinatorial API use `Finsupp.choose k d` in the argument order of `Nat.choose`. Retain finite support for both vectors so addition and erasure agree with polynomial exponents. |
| [H02](#h02) `hasseDeriv` | `Polynomial.hasseDeriv` has one natural order. `MvPolynomial.pderiv` is a first-order derivation. Neither represents general divided derivatives in several variables. | Keep the linear map. Derive the partial derivative comparison as H21. Iteration followed by division would lose positive characteristic. |
| [T01](#t01) `taylor` | `MvPolynomial.aeval` implements translation. `Polynomial.taylorAlgHom` and `taylorEquiv` model the univariate APIs. | Keep the bundled algebra homomorphism so `map_add`, `map_mul` and `map_sum` apply. Package the inverse over rings as an algebra equivalence if consumers need it. |
| [P05](#p05) `hasseWronskian` | `Polynomial.wronskian` and `wronskianBilin` take two polynomials. The pinned module explicitly requests arbitrary arity. | Keep the normalized determinant and its binary bridge. Document the factorial scaling for larger families. |
| [M02](#m02) `genWronskian` | `Matrix.det` with prescribed Hasse rows. `Matrix.detRowAlternating` supplies row multilinearity. | Allow arbitrary finite row and column labels of the same type for the determinant, map, rename and vanishing lemmas. Keep `Fin l` for the theorem using a bound by the numeric row index. |
| [M06](#m06) `kroneckerSubst` | `MvPolynomial.aeval` already bundles substitution. `MvPolynomial.expand` keeps a multivariate target and uses a common exponent. | Make the general theorem about substitution by powers. Choose the base and enumeration in the finite-variable reduction. Expose a compatibility abbreviation only if needed. |
| [M07](#m07) `kroneckerExp` | Already a reducible specialization of `Finsupp.weight`. `Finsupp.weight_eq_sum` gives the finite sum directly. | State the general coefficient result using `weight`. Reserve the positional shorthand for the base-digit injection proof. |

### Compatibility with other Lean libraries

[Cslib Frontier’s Shift module](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/Data/MvPolynomial/Shift.html) defines `MvPolynomial.shift` with the center in an algebra over the coefficient ring. Its API includes degree bounds, evaluation and base change. This is an independent library outside the pinned mathlib. Compare naming and argument order with its authors before proposing a second translation API upstream.

The [checked factorization](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L549-L583) realizes that operator as `taylor α (map (algebraMap R A) P)`. H27 gives its coefficient rule directly. Retain the endomorphism when the center and coefficients belong to the same ring. This keeps composition and inverses simple and lets callers use the algebra-valued form when needed.

[Cslib Frontier’s WeightSubstitution module](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/Data/MvPolynomial/WeightSubstitution.html) already describes `MvPolynomial.coeff_aeval_X_pow` for arbitrary natural weights over a commutative semiring. Its conclusion matches the [coefficient sum checked here](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L1163-L1166). Coordinate any upstream proposal for this formula with Cslib. The additional goal for Roth is injectivity on a support submodule and transport of linear independence.

Both Cslib comparisons use indexed excerpts from the generated documentation. Direct access to those pages was unavailable. No Cslib dependency was added.

### Proof patterns and automation

- **Preserving independence** · [M13](#m13) expands a relation, controls its degree and reflects zero. Write the span inclusion with `Submodule.span_le`, then apply `LinearIndependent.map_injOn`. The support submodule can be any `MvPolynomial.restrictSupport R s`. This even handles base zero correctly, where replacing a strict bound by `restrictDegree σ R (k - 1)` could admit constants outside the intended set.
- **Bounded digit vectors** · [M10](#m10) reindexes by `Fintype.equivFin` and applies `Nat.ofDigits_inj_of_len_eq`. Mathlib’s `Behrend.map_injOn` proves the same base-expansion principle for functions on `Fin n`. It requires transporting from finitely supported exponents. The [Behrend file](https://github.com/leanprover-community/mathlib4/blob/5ed2965256430c3649e86755f9576b54eca72435/Mathlib/Combinatorics/Additive/AP/Three/Behrend.lean#L132-L169) imports inner product spaces and convexity. Keep the light digit proof here unless the shared lemma moves to a lower-level file.
- **Base change of a determinant** · [Roth/Theta.lean, lines 481–485](Roth/Theta.lean#L481-L485) uses orders varying in both indices. The row-indexed [M03](#m03) does not subsume that calculation. [The checked entrywise form](.mathlib-quality/overview/mathlibable/MvPolynomial.map_genWronskian.md) covers both, but direct use of `RingHom.map_det` and the Hasse map rule already makes the proof short. Keep the entrywise version local if it recurs.
- **Determinant expansion** · [M01](#m01) already uses `MultilinearMap.map_sum_finset` and `map_smul_univ`. The remaining work identifies functions and rows. A [checked version](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L223-L234) accepts `ι : n → Type*` and `s : ∀ i, Finset (ι i)` with no change in the proof. Do not expand the permutations a second time in M18.
- **Coefficient bounds** · [P04](#p04) allows a different bound on each factor. The existing [constant-bound lemma](https://github.com/leanprover-community/mathlib4/blob/5ed2965256430c3649e86755f9576b54eca72435/Mathlib/Algebra/Polynomial/BigOperators.lean#L225-L235) would extract the wrong coefficient for unequal degrees. Keep the general form and derive the uniform case with constant `n`.
- **Instance and simp behavior** · No new class or coercion is needed. The checks found the usual `DFunLike.toCoeFun` for the three bundled map types. The definitions are universe-polymorphic and the five one-line bodies checked by reflexivity. The analytic `fun_prop` tests do not apply to this formal algebra. Keep coefficient and generator reductions available. Leave sums over support and antidiagonals as explicit rewrites to avoid expanding every expression. [Lean checks](.mathlib-quality/overview/evidence/ForMathlib/Risks.lean)

### Search evidence for the seven definitions

| Target | Loogle pattern | Semantic and source matches |
|---|---|---|
| H01 | `Finsupp.prod, Nat.choose` | No Loogle hit. LeanSearch and Lean Finder suggested multinomials. The two-index product is different. |
| H02 | `MvPolynomial, "hasseDeriv"` | No Loogle hit. Semantic results included `Polynomial.hasseDeriv`, `MvPolynomial.mkDerivation` and `MvPolynomial.pderiv`. |
| T01 | `MvPolynomial, "taylor"` | No Loogle hit. Semantic results led to `Polynomial.taylorAlgHom` and `Polynomial.taylorEquiv`. |
| P05 | `Polynomial, "wronskian"` | Binary determinant API, confirmed in the pinned source. |
| M02 | `MvPolynomial, Matrix.det` | Polynomial matrix determinants and minors. No derivative-row constructor found. |
| M06 | `MvPolynomial, Polynomial, "kronecker"` | No Loogle hit. Substitution, `bind₁` and expansion are related operations. |
| M07 | `Finsupp.weight, ℕ` | The additive weight map and its support and finiteness API are present. |

The search used local name queries, a source search restricted to the pinned mathlib tree, semantic queries, Loogle and online documentation. The local search also indexed historical experiments under `.mathlib-quality`. A hit there cannot establish mathlib coverage. Lean Finder uses its v4.28.0 index. The pinned source decides the result. See the [univariate Hasse API](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Polynomial/HasseDeriv.html), [Taylor API](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Polynomial/Taylor.html), [Wronskian module](https://leanprover-community.github.io/mathlib4_docs/Mathlib/RingTheory/Polynomial/Wronskian.html) and [weight API](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Data/Finsupp/Weight.html).

## Part 4 · Moral duplications

The 90 declarations give 4,005 unordered pairs, including 3,403 pairs of proofs. No two elaborated signatures are identical. Screening for the same invariant, a specialization, or a shared argument leaves 69 comparisons worth reading. The table uses the linked inventory IDs. UNIFY identifies a new shared fact, SHARE means keep a common derivation, INLINE removes a redundant step, and KEEP preserves distinct statements. There are 6 proposals to unify proofs or definitions. Some use the same new lemma.

| Decl A | Decl B | Same statement? | Same proof? | Verdict |
| --- | --- | --- | --- | --- |
| [H01](#h01) | [H08](#h08) | Same finite value | Extend by unit factors | INLINE · Use the finite-product API when a consumer actually needs all coordinates. |
| [H03](#h03) | [H04](#h04) | One summand vs all | Definition and linear extension | KEEP · Retain the monomial simp rule and the support sum used in the norm estimate. |
| [H03](#h03) | [H12](#h12) | Dual views | Monomial induction | KEEP · The map on basis vectors and its coefficient projection are different rewrite directions. |
| [H05](#h05) | [H26](#h26) | Scalar vs polynomial zero | Coordinate obstruction | KEEP · A natural binomial vanishing suffices. Positive characteristic permits additional polynomial zeros. |
| [H06](#h06) | [H07](#h07) | Order zero overlap | Singleton support | KEEP · Specializing at zero would require a variable. The zero formula also covers the empty type. |
| [H09](#h09) | [H10](#h10) | No | Coordinate splitting | KEEP · The decomposition supplies the proof of Pascal’s rule. Neither orientation alone replaces the other. |
| [H10](#h10) | [H11](#h11) | Scalar vs operator | Pascal recurrence | KEEP · Keep the discrete identity separate from the polynomial induction and truncated subtraction. |
| [H11](#h11) | [H28](#h28) | Special case | Different | KEEP · Deriving H11 from H28 here would create a cycle through H27. |
| [H12](#h12) | [H27](#h27) | No | Different inductions | KEEP · One extracts a coefficient after differentiating, the other identifies a derivative by translating. |
| [H13](#h13) | [H14](#h14) | Equivalent by extensionality | Pointwise then ext | SHARE · Use one proof. Retain the map identity as the simp rule and keep the pointwise spelling for rewriting. |
| [H15](#h15) | [H26](#h26) | Constant case | Different | KEEP · H26 could yield H15 by finding a nonzero coordinate, but the direct zero exponent proof is shorter. |
| [H16](#h16) | [H17](#h17) | No | Different | KEEP · Changing coefficients preserves exponents. Renaming needs injectivity to transport subtraction. |
| [H16](#h16) | [T12](#t12) | Different operators | Naturality | KEEP · Coefficient projection and evaluation give different proofs. Test a consistent map direction. |
| [H17](#h17) | [T13](#t13) | Different operators | Naturality | KEEP · Do not add injectivity to translation. Identifying variables can merge Hasse orders. |
| [H18](#h18) | [H19](#h19) | Scalar vs operator | Iterated choice | KEEP · Keep a reusable natural number identity independent of the polynomial coefficient ring. |
| [H19](#h19) | [H20](#h20) | Disjoint case | Scalar simplifies | SHARE · Already factored. Isolate the coefficient-one identity if the binomial API moves. |
| [H19](#h19) | [H22](#h22) | Unit-order case | Specialization | KEEP · The partial derivative form feeds the factorial induction. |
| [H21](#h21) | [H22](#h22) | Order one vs successor | Different | KEEP · The first identifies an operator and the second normalizes a composite. |
| [H22](#h22) | [H23](#h23) | One step vs iteration | Induction | KEEP · Do not divide by factorials. Both identities survive positive characteristic. |
| [H24](#h24) | [H25](#h25) | Weaker conclusion | Transitivity | SHARE · Keep the bound-passing corollary for its four external callers. |
| [H24](#h24) | [H26](#h26) | No | Support shift | KEEP · A degree bound of zero allows a nonzero polynomial independent of that variable. |
| [H27](#h27) | [T06](#t06) | Base algebra case | Specialization | SHARE · Specialize the algebra-valued coefficient lemma using aeval_eq_eval. |
| [H27](#h27) | [T08](#t08) | Generic point | Two routes | UNIFY · Name the generic coefficient identity in HasseDeriv and derive the Taylor spelling by coefficient transport. |
| [H28](#h28) | [H29](#h29) | Unique surviving split | Antidiagonal sum | KEEP · Use the unrestricted product law once, then eliminate zero summands. |
| [H29](#h29) | [H30](#h30) | Sufficient condition | Support argument | SHARE · Retain the two-step derivation. A positive-order derivative may vanish even in a variable that occurs. |
| [H31](#h31) | [H32](#h32) | Overlap for one variable | Different | KEEP · Embedding into an arbitrary variable set is distinct from projecting along a singleton equivalence. |
| [T02](#t02) | [T01](#t01) | Definitional | Reflexivity | SHARE · Retain one expansion lemma as a controlled rewrite for T06. |
| [T06](#t06) | [T07](#t07) | Nonzero reformulation | Coefficient test | SHARE · Keep the support-facing form used by four index arguments. |
| [T06](#t06) | [T08](#t08) | Generic point after base change | Specialization | KEEP · The generic value is a polynomial. Ordinary evaluation at a scalar requires no map C. |
| [T08](#t08) | [M15](#m15) | Same generic identity in different rings | Map then evaluate | SHARE · Align names and proof shape. Avoid adding a dependency from the Hasse layer on Taylor. |
| [T09](#t09) | [T10](#t10) | Evaluation vs translation | Substitution composition | KEEP · Use the existing eval and aeval composition lemmas on the two codomains. |
| [T10](#t10) | [T15](#t15) | Opposite shifts | Specialization | KEEP · Addition needs a semiring. Inversion needs an additive inverse. |
| [T11](#t11) | [T15](#t15) | Identity vs inverse | Different | KEEP · T11 is the base case used to cancel opposite shifts. |
| [T12](#t12) | [T13](#t13) | No | Parallel homomorphism laws | KEEP · Do not conflate changing coefficient rings with changing variable indices. |
| [T14](#t14) | [T18](#t18) | One inequality vs equality | Forward bound and inverse | UNIFY · Use the unchanged forward estimate and the maximal-support lemma for the reverse over semirings. |
| [T16](#t16) | [T17](#t17) | No | Injectivity implies zero reflection | KEEP · Zero reflection generalizes to semirings. Injectivity can fail there. |
| [T17](#t17) | [T18](#t18) | No | Common maximal monomial | UNIFY · Use the same coefficient lemma for both. Constants show degree equality alone cannot reflect zero. |
| [T19](#t19) | [T20](#t20) | Same series with zero padding | Support containment | SHARE · Keep one expansion proof and one extension by zero. T19 works without decidable equality. |
| [T20](#t20) | [T21](#t21) | After evaluation | Homomorphism on a sum | SHARE · Keep the evaluated interface as the source of the Roth box corollary. |
| [P01](#p01) | [P10](#p10) | Univariate instance | Direct application | SHARE · Use the regular scalar differences lemma from Part 5 for a shared general result. In the domain case, three mathlib lemmas suffice. |
| [P01](#p01) | [M05](#m05) | Multivariate instance | Direct application | SHARE · Apply the same column argument to arbitrary derivative rows. See the inline form in Part 8. |
| [P02](#p02) | [P09](#p09) | No | Column operation | KEEP · The same operation preserves different invariants. Linear independence also makes sense for modules. |
| [P03](#p03) | [P08](#p08) | No | Top determinant factor | KEEP · Separate binomial evaluation from polynomial coefficient extraction. |
| [P03](#p03) | [P12](#p12) | No | Nonvanishing of a product | SHARE · Use the cleared determinant equality to get the cast-injective degree test. |
| [P04](#p04) | [P08](#p08) | Product vs determinant | Top coefficient | KEEP · P04 is the Finset induction applied within each surviving permutation. |
| [P05](#p05) | [M02](#m02) | One variable and prescribed rows | Same determinant shape | SHARE · Use the alternating determinant in Part 5 for both. Keep each named Wronskian with its own row convention. |
| [P06](#p06) | [P05](#p05) | Two-column case | Expansion | KEEP · The binary agreement lemma connects the existing mathlib definition. |
| [P07](#p07) | [M03](#m03) | Analogues | Map entries then determinant | SHARE · Align rewrite directions after testing map and simp. The determinant transport already exists. |
| [P09](#p09) | [P11](#p11) | No | Same column replacement | KEEP · The degree decrease needs division and nonvanishing. Determinant invariance accepts any multiplier. |
| [P10](#p10) | [M05](#m05) | Same singularity principle | Same application | SHARE · Use one argument in both settings. Extract it if pursuing the broader scalar condition in Part 5. |
| [P12](#p12) | [P13](#p13) | Distinct degrees give a base case | Different | KEEP · Strong induction is needed only with repeated degrees. |
| [P13](#p13) | [P14](#p14) | Field special case | Reduction by localization | KEEP · Keep the field helper private. The public result descends along the fraction field. |
| [P14](#p14) | [P15](#p15) | One direction | Contraposition | KEEP · The forward nonvanishing form has a direct downstream application. |
| [P14](#p14) | [M20](#m20) | One variable vs arbitrary | Reduction to one variable | KEEP · The bounded multivariate statement needs a row choice and restriction to finite variables. |
| [P15](#p15) | [M21](#m21) | Related criteria | Pair two implications | KEEP · One fixes consecutive orders. The other quantifies over bounded choices. |
| [M01](#m01) | [M18](#m18) | Substituted rows | Multilinear expansion | SHARE · Use the multilinear expansion directly in M18. Even the row-dependent variant follows from the same API. |
| [M03](#m03) | [M04](#m04) | No | Transport determinant | KEEP · Injectivity is required for renaming and unnecessary for changing coefficients. |
| [M06](#m06) | [M07](#m07) | Polynomial vs exponent | Same chosen powers | UNIFY · Parameterize the monomial substitution by weights and use Finsupp.weight for its exponent. |
| [M07](#m07) | [M08](#m08) | Definition vs expansion | Weighted sum | SHARE · Use Finsupp.weight_eq_sum with nsmul_eq_mul. |
| [M09](#m09) | [M11](#m11) | Monomial vs arbitrary polynomial | Support expansion | KEEP · M09 needs no bounds. Coefficient recovery needs separation on the support plus the queried exponent. |
| [M10](#m10) | [M11](#m11) | No | Injectivity eliminates collisions | KEEP · Make injectivity an input to the generic coefficient result. |
| [M11](#m11) | [M12](#m12) | Coefficient vs zero reflection | Use on the support | UNIFY · Derive zero reflection from injectivity on restrictSupport, which is also enough for M13. |
| [M12](#m12) | [M13](#m13) | No | Kernel and relation | UNIFY · Use LinearIndependent.map_injOn on the span instead of a ring-specific relation argument. |
| [M14](#m14) | [M16](#m16) | First order with explicit weights vs existence | Different | KEEP · The existential statement loses the actual coefficients of the first-order chain rule. |
| [M15](#m15) | [M16](#m16) | Coefficient vs chain rule | Extraction at the indeterminate | KEEP · Give the private identity the semiring hypotheses supported by the univariate API. |
| [M16](#m16) | [M17](#m17) | Exact specialization | Single application | INLINE · Supply the Kronecker powers directly to the general chain rule at M19. |
| [M18](#m18) | [M19](#m19) | Expansion vs existence | Different | KEEP · Separate determinant multilinearity from the contradiction proving a witness. |
| [M19](#m19) | [M20](#m20) | Finite case | Finite support reduction | KEEP · Keep the finite case private. Only the union of variables occurring in the family is needed. |
| [M20](#m20) | [M21](#m21) | One direction | Pair with vanishing | KEEP · Expose a witness-producing form and a criterion. Roth uses the former. |

## Part 5 · Generalization opportunities

The statements below were compiled in isolation, without editing the library. The difficulty reflects the work needed to adapt callers. The broader forms are conclusions of these Lean checks. References identify the mathematical context and the assumptions common in the literature.

| Declarations | Change and reason | Difficulty | Checked evidence |
|---|---|---|---|
| H08 | Replace the all-variable product by any finite superset of the support of the lower index. Outside the support, choosing zero gives one. No `Fintype σ` is needed. | Low | [Support-superset proof](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L240-L242) |
| H09 | Remove the premise that the residual exponent vanishes at `i`. The top entry of the isolated binomial is then `n + k' i`. The caller H10 reduces this entry with `erase_same` and `add_zero`. | Low | [Coordinate split](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L263-L273) |
| H18 | Replace the upper exponent `f + d + e` by any `k`. Use `k - e` in the first coefficient. This includes all the vanishing cases by `Nat.choose_mul`. | Low | [Product identity](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L398-L413) |
| H26 | It suffices that no exponent in the support dominates the order. For `X + Y` and order `(1,1)`, no individual degree test applies, but the mixed derivative still vanishes. | Low | [Support test and existing bound](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L417-L434) |
| H29 | For a chosen split `a + b = d`, ask that all the *other products* in the Leibniz sum vanish. The original result takes `a = 0`. Keep that corollary because its hypothesis can be checked from the first factor alone. | Low | [Single surviving summand](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L436-L460) |
| H30 | Assume each factor is independent of the variables differentiated on the other side. One rewrite then handles both factors of a product. This replaces the disjointness argument and two one-sided calls in [Separation](Roth/Separation.lean#L99-L114). | Moderate | [Separated product, corollary and equivalent disjointness condition](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L462-L495) |
| H33 | Keep the derivative order in the bound. Vandermonde convolution gives `hasseCoeff d k ≤ k.degree.choose d.degree`, followed by `Nat.choose_le_two_pow`. This improves the bound when the order is small compared with the degree. | Moderate | [Finite product bound and corollary](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L497-L526) |
| T01, T06, T14, T17, T18 | Allow translation by a point in any coefficient algebra. This equals mapping the coefficients and then translating. The degree never increases. An injective coefficient map gives equality of degrees and reflection of zero over commutative semirings. | Moderate | [Algebra-valued centers](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L549-L583) |
| T17, T18 with a coefficient algebra | The coefficient map only needs to send nonzero elements to nonzero elements. This preserves support before shifting. Test constant polynomials for the converse for zero, and `C r * X j` for the converse at a fixed coordinate `j`. | Low after the endomorphism case | [Support preservation and exact criterion](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L622-L659) |
| T09 | Allow a coefficient homomorphism `φ : R →+* S` and evaluate in `S`. The new center is `x + φ ∘ α`. Algebra-valued and ordinary evaluations are special cases. | Low | [Evaluation along a ring homomorphism](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L528-L547) |
| T15 | Bundle the inverse shifts as an algebra equivalence over a ring. The cancellation and injectivity proofs become projections. This equivalence also restricts to a linear automorphism on `restrictDegree σ A n`. | Low | [Equivalence and restriction](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L585-L620) |
| T17, T18 | Drop additive inverses. Every maximal exponent in the support survives translation with unchanged coefficient. Every supported exponent lies below a maximal one, giving the reverse degree inequality. The same fact reflects zero. | Moderate | [Three semiring proofs](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L134-L156) |
| T19–T21 | Expand a second translation by an arbitrary increment on a commutative semiring. Sum over any finite superset of the translated support. Specialize to a box and use a negative center or a difference to recover the three ring statements. | Moderate | [Expansion over semirings and all three original statements](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L661-L715) |
| T21 with base change | Map the coefficients before translating. The same expansion evaluates at arbitrary centers and increments in the target semiring. The summation set need only contain the support after mapping and translating. | Low after the semiring expansion | [Evaluation after base change](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L717-L728) |
| P01 | It suffices for each difference of images of distinct scalars to be a non-zero-divisor in the target algebra. This admits the diagonal map from the integers into a product of two copies of the integers. The original domain case already follows by composition. | Moderate | [Regular differences and the domain case](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L754-L780) |
| P02 | Add multiples of a pivot to an entire family. Set the multiplier at the pivot to zero. Cancellation in the scalar semiring lets one compare coefficient vectors after adding a common offset, without an inverse operation on the target module. | Moderate | [Cancellative semirings and recovery of one subtraction](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L782-L820) |
| P03 | Multiply the determinant by the product of row factorials. Prove the identity for integers and map it into any commutative ring. This works with zero divisors and factorials that vanish. | Low | [Integral and ring identities](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L71-L89) |
| P03 with division | Only the factorials indexing actual rows need to be nonzero for division in a field. A separate evaluation determinant for polynomial columns of degree at most their indices keeps their diagonal coefficients, allowing nonmonic columns. | Low after clearing | [Inverse formula and polynomial columns](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L822-L848) |
| P04 | For polynomials in an ordered list, individual degree bounds give the coefficient at the sum of those bounds, even with noncommuting coefficients. Derive the multiset and finite-set versions over a commutative semiring. | Moderate | [List, multiset and finite-set versions](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L850-L892) |
| P05, P09, M02 | Take the determinant of a family of linear observations as an alternating map on the input vectors. Restrict scalars on the determinant, compose with the product of the observations and transpose. This gives the two Wronskians and the column operation. | Moderate | [Alternating map, both Wronskians and an update proof](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L894-L934) |
| P08 | Allow arbitrary finite labels, row orders and individual upper bounds on the column degrees. In a permutation where an order exceeds its bound, the entire product vanishes. This also handles a negative total difference truncated to zero. | Moderate | [Top coefficient and original formula](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L965-L1002) |
| P09 | For any alternating map, replacing one input by a vector in the span of the others gives zero. Adding such a vector leaves the value unchanged. The original column operation uses the multiple of one other vector. | Moderate | [Span, kernel and column operation](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L1004-L1037) |
| P10 | Over an arbitrary commutative ring, a dependent family has a determinant outside the set of non-zero-divisors. One relation with a non-zero-divisor as a coefficient forces the determinant to vanish. The domain statement by itself has a short proof from existing results. | Moderate | [Two statements over general rings](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L1039-L1069) |
| P11 | For equal natural degrees over any ring, subtracting `C c * p` from `q` strictly reduces the sum of degrees exactly when the degree of `q` is positive and `q.leadingCoeff = c * p.leadingCoeff`. This allows a zero remainder. | Moderate | [Single entry, sum and division-ring corollary](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L1071-L1118) |
| P12 | Replace the characteristic-zero field by a domain in which the **cast degrees of this family** are pairwise distinct. A nonzero Vandermonde product forces the binomial determinant to be nonzero. | Low once P03 is in place | [Nonvanishing proof](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L91-L104) |
| P13–P15 | Assume that natural numbers below a strict degree bound cast injectively into the domain. Column elimination preserves the bound and passage to the fraction field preserves cast injectivity. This covers characteristic `p` with all degrees below `p`. | Moderate | [Elimination, localization and characteristic p](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L285-L332) |
| M01 | Let each row have its own type of summation indices. The existing multilinear argument takes a dependent family of finite sets. | Low | [Same proof with dependent indices](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L223-L234) |
| M02–M05 | Replace `Fin l` by any finite type with decidable equality for the determinant and its three structural lemmas. Only the existence result needs a numeric bound. | Low for statements, moderate for API migration | [General row indices](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L107-L126) |
| M05 | The general-ring results for P10 carry over to arbitrary finite labels and arbitrary partial derivative orders. Demand a non-zero-divisor among the coefficients of one relation for exact vanishing. | Moderate | [Regularity for multivariate Wronskians](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L1120-L1151) |
| M06, M09, M11–M13 | Choose arbitrary weights and a set of exponents on which the weight is injective. This removes the finite-variable restriction in the core and generalizes linear independence from a ring to a semiring. The original bounded family is a specialization. | Moderate | [Substitution and bounded-family corollary](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L17-L66) |
| M06, M09, M11 and Roth.diag | Without any injectivity assumption a coefficient is the sum of all coefficients of equal weight. Specializing to weight one gives the expansion in [Roth/CoeffNorm.lean](Roth/CoeffNorm.lean#L167-L175). Distinct weights recover individual coefficients. | Low after M09 | [All fibers and the diagonal substitution](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L1153-L1174) |
| M10 | Use any injection from the variables to natural positions. The union of two finite supports determines a common digit length. For bases zero and one there is at most one admissible vector. This allows countably many variables and gaps between positions. | Moderate | [Injective positions, the existing case and even positions](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L1176-L1229) |
| M11 | For a single coefficient, only rule out other supported exponents with the queried weight. Two unrelated exponents may have the same weight. The bound on every coordinate is then a corollary. | Low after the fiber formula | [One isolated exponent](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L1231-L1252) |
| M12 | One isolated supported exponent keeps a nonzero polynomial nonzero. For the zero equivalence, use weight injectivity on the actual support. Its inclusion in the bounded box recovers M12. | Low after M11 | [One witness and zero reflection](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L1254-L1277) |
| M13 | Use `LinearMap.linearIndependent_iff_of_injOn` on the span of a family whose supports lie in a common set separated by the weight. The equivalence works over a commutative semiring. Testing each support separately would permit two distinct monomials of the same weight. | Low after restricted injectivity | [Equivalence and original implication](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L1279-L1301) |
| M14 | Allow a derivation of a commutative algebra into a module. Sum over any finite set containing the variables of the input polynomial. Induction on the generated subalgebra removes the assumption of finitely many variables. Recover the original formula with `Polynomial.derivative'`. | Low | [Derivation and specialization](.mathlib-quality/overview/evidence/ForMathlib/Derivation.lean) |
| M15–M17 | Work over a commutative semiring. Write the translated polynomial `q` as `X * q.divX + C (q.coeff 0)`. The first summand supplies the increment and the factor of `X` without subtraction. | Moderate | [Chain rule and specialization](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L159-L217) |
| M16 with infinitely many variables | Only finitely many images of the variables need to be nonconstant. Construct a finite box of orders supported on those variables and zero elsewhere. The coefficients and box still work for every input polynomial at the fixed order. | Moderate | [Finite set of nonconstant images](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L1303-L1373) |
| M18–M20 | Transfer nonvanishing from any polynomial substitution whose univariate Hasse Wronskian is nonzero. Restrict to the variables used by the family. The determinant expansion works over any commutative ring. | Moderate | [Finite and unrestricted variables](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L334-L371) |
| M20, M21 | Separate the support by a weight and assume injective casts below a strict bound on the substituted degrees. This gives a sufficient condition for the same criterion over domains in positive characteristic. The existing characteristic-zero corollary needs no bound as input. | Moderate after P15 and transfer | [Combined criterion](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L373-L392) |
| M13, M20 | Choose a single weight preserving independence for any finite family over a commutative semiring. Apply the bounded criterion to independent images of a polynomial substitution. Over a characteristic-zero domain this proves the original existence statement. | Moderate | [Choice of weights and recovery of M20](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L1375-L1419) |
| M21 | It suffices for one polynomial substitution to be injective on the span of the input family and for the substituted degrees to lie in an initial segment where casts are injective. The weight criterion is a special case. | Low after M20 | [Equivalence for an injective restriction to the span](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L1421-L1450) |

### Literature and boundaries

- **Hasse derivatives.** The familiar field formulation uses tuples and the binomial composition law. Finitely supported orders and multiplication by the factorial already avoid characteristic restrictions in the current library. See [Dvir, Kopparty, Saraf and Sudan, §2.2, Proposition 4](https://arxiv.org/pdf/0901.2529#page=7) and the [local derivative conventions](.mathlib-quality/references/clean.tex#L122-L154).
- **Translation.** The univariate library already separates zero reflection over a semiring from injectivity over a ring. This distinction matters in several variables too. In an idempotent semiring with `1 + 1 = 1` and `1 ≠ 0`, translation by one identifies `X` and `X + 1`. T16 cannot be weakened to all commutative semirings. The negative shift in T15 and the differences in the original T19–T21 use inverses. The two-shift version keeps the increment explicit. [Univariate Taylor results](https://github.com/leanprover-community/mathlib4/blob/5ed2965256430c3649e86755f9576b54eca72435/Mathlib/Algebra/Polynomial/Taylor.lean#L87-L136)
- **Wronskians.** The bounded-row criterion also appears for formal power series over a characteristic-zero field. Ordinary and Hasse rows there differ by nonzero factorial scalars. Replacing polynomials with power series requires a new argument, since no finite bound on all partial degrees is available. Characteristic zero cannot simply be dropped from P15 or M21. Over a field of characteristic p the independent pair `1, X^p` has zero first derivative in both columns, and repeating the order-zero row also gives determinant zero. [Bostan and Dumas, Theorems 2–3](https://specfun.inria.fr/bostan/publications/BoDu09.pdf#page=4)
- **Bounded degrees.** For comparison, [Guruswami and Kopparty, Lemma 10](https://sites.math.rutgers.edu/~sk1233/subspace-designs.pdf#page=7) state a field criterion for the ordinary Wronskian with degrees below `m` and `m` below the characteristic. The checked Hasse version allows degrees up to `p - 1` and works over domains. Distinct degrees of the original family are unnecessary since the bound survives each leading-term cancellation.
- **Limits of the transfer proof.** The bounded substitution criterion is sufficient. Over the field with two elements, the family `1, X, Y` has determinant one with row orders zero and the first partial derivatives in `X` and `Y`. A linear injection of its span into the univariate polynomials of degree below two would send a three-dimensional space into a two-dimensional one. This example explains why M21 can have a valid witness even when the bounded substitution proof does not apply.
- **Substitution.** Classical Kronecker substitution uses powers of a base. Other exponent choices can identify monomials. Separating all supported exponents suffices to recover all their coefficients simultaneously. For a single queried exponent outside the support, injectivity on the support alone is insufficient. Exclude collisions with the queried exponent too. [Arnold and Roche, §1](https://arxiv.org/pdf/1401.6694#page=1)
- **Chain rules.** The substitution-map formalism for higher derivations explains why evaluating a derivative after a change of variables produces weighted sums. In M16 the coefficients must work for every input polynomial. For an infinite variable set, send every variable to `X` and take order one over the integers. A fixed finite set of orders omits some unit vector. Evaluating the claimed formula on that variable would give `1 = c₀ X`, which is impossible. Finiteness of the set of nonconstant images suffices. Without a condition on the substitution, the set of orders must be allowed to depend on the input. [Narváez Macarro, §§1.3–1.4](https://arxiv.org/pdf/1810.08075#page=11)

These checks do not establish that a proposed API should be published in that form. The contribution table also weighs whether the statement is already available, whether it is a wrapper, and whether a broader result would require coordinated changes.

## Part 6 · API improvements

1. **Maximal coefficients under translation.** Add a semiring lemma for the coefficient at a maximal exponent in the coordinatewise order on the support. Use it in T17 and T18. This also yields a leading-coefficient result for any monomial order compatible with exponent addition. The latter formulation needs a separate check against the monomial-order API.
2. **A reusable generic point.** The local `h` at [HasseDeriv.lean, lines 284–286](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L284-L286) is a useful unbundled coefficient identity. Name it before H28, then use `eval₂_map` to obtain T08. This keeps the product rule independent of the Taylor module. [Checked bridge](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L244-L251)
3. **Weight separation on a support submodule.** State injectivity on `restrictSupport R s`. Specialize to the box for M11–M13. Use `LinearIndependent.map_injOn` for the forward direction or `LinearMap.linearIndependent_iff_of_injOn` for both directions. At base two the monomials `X₁` and `X₀²` have singleton supports but the same image. The weight must separate the common support set for this proof.
4. **Taylor equivalence.** Over a ring, use `taylor α` and `taylor (-α)` as the two algebra maps of an equivalence, with both inverse proofs from T10 and T11. Keep the semiring operator as the primary definition. Model the coercion and inverse simplifications on `Polynomial.taylorEquiv`.
5. **Wronskian normalization.** State a bridge from the ordinary determinant of iterated derivatives to the product of row factorials times the Hasse determinant. This multiplication direction avoids division and applies even when a factorial vanishes. Add the empty and singleton evaluations alongside P06. Keep the binary result reducing to `Polynomial.wronskian` for compatibility. [All three additions compile](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L730-L752)
6. **A common simp result for mapped pairs.** On a pair of mapped polynomials, [P06](#p06) reduces first. Rewriting by [P07](#p07) first leaves the coefficient map outside the ordinary Wronskian. Add `@[simp] Polynomial.wronskian_map` with `wronskian (a.map f) (b.map f) = (wronskian a b).map f`. Both paths then give the same result. [Checked before and after with a local simp attribute](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L936-L963)

**No new typeclass instances are needed.** The maps already have the required coercions and extensionality principles. Use an explicit alternating map for the two determinant families. The [checked construction](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L894) also derives the column update from the alternating-map API. Keep the direct determinant formula as the computation lemma.

## Part 7 · Removable declarations and unused API

The two early removal recommendations concern the extracted library. Part 8 identifies further places to inline short proofs or group them with a larger API. Existing compatibility paths under `Roth` may have consumers outside this checkout. No source was deleted.

| Action | Item | Evidence and migration |
|---|---|---|
| REMOVE or replace | [H08](#h08) | No direct caller. For a one-off use apply `d.prod_fintype _ fun _ ↦ Nat.choose_zero_right _`. If adding a reusable result, use the support-superset form in Part 5. |
| REMOVE from the general layer | [M17](#m17) | The sole internal caller is [M19, line 253](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L253). Supply the powers directly to M16. Retain a small adapter in [Roth/GenWronskian.lean](Roth/GenWronskian.lean#L18-L21) for the old export if needed. |
| Keep with the definition | [H06](#h06), [H07](#h07) | Both have short proofs from mathlib. Their simp rules remove implementation details from five other declarations. A scratch module also compiled without the two rules after adding `hasseCoeff` to the five affected simp calls. Avoid a standalone contribution for these wrappers. |
| Keep as public results | [H23](#h23), [P15](#p15), [M21](#m21) | The factorial identity and the two dependence criteria are natural end points of the development. |
| Consider with the parent API | [T03](#t03), [T08](#t08), [T09](#t09), [T12](#t12), [P06](#p06), [M03](#m03) | Generator, coefficient, evaluation, map and binary compatibility results can be useful even if unused in this proof. M03 also has an explicit compatibility export. |
| Move to a broader setting | [M14](#m14) | The higher-order argument uses M16. Keep the separate first derivative calculation as a corollary of the more general derivation rule. |

**No direct declaration caller** was found for H08, H23, T03, T08, T09, T12, P06, P15, M03, M14 or M21. All four private helpers have callers. A short proof, a missing caller and an existing mathlib specialization are different signals. Part 8 addresses the separate question of a standalone upstream contribution.

## Part 8 · Mathlibable assessment

Every eligible row links to the statement, sources, searches, proof dependencies, composition tests and recommended next step. The effort estimate concerns the proposed change of generality. It excludes upstream review and integration. A positive assessment presupposes that the needed definitions and preceding results land together or in dependency order.

Four private proofs and two removal candidates were excluded. Fifteen more names already occur **without the namespace** in the pinned mathlib. This mechanical exclusion includes such central declarations as `MvPolynomial.hasseDeriv` and `MvPolynomial.taylor`. A matching short name supplies no evidence that the multivariate statement is present. See Parts 3–5 for their substantive evaluation.

| Module | All | Skipped | As stated | Generalize | Exists | Composition | Open |
| --- | --- | --- | --- | --- | --- | --- | --- |
| H · Hasse derivatives | 33 | 8 | 15 | 6 | 1 | 2 | 1 |
| T · Taylor expansion | 21 | 8 | 2 | 7 | 0 | 0 | 4 |
| P · Univariate Wronskians | 15 | 1 | 1 | 8 | 0 | 2 | 3 |
| M · Multivariate Wronskians | 21 | 4 | 0 | 12 | 2 | 3 | 0 |
| Total | 90 | 21 | 18 | 33 | 3 | 7 | 8 |

| # | Declaration | File and line | Verdict | Cost | Detail and rationale |
| --- | --- | --- | --- | --- | --- |
| 1 · [H01](#h01) | `MvPolynomial.hasseCoeff` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:48](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L48) | BORDERLINE-needs-human | n/a | [H01](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseCoeff.md) · Two mathlib calls compute the coefficient, but its independent combinatorial meaning and substantial rewrite API justify deciding where the name belongs. |
| 2 · [H02](#h02) | `MvPolynomial.hasseDeriv` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:53](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L53) | SKIP | — | SKIP-collides-with-mathlib · `hasseDeriv` in `Algebra/Polynomial/HasseDeriv.lean:59`. |
| 3 · [H03](#h03) | `MvPolynomial.hasseDeriv_monomial` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:60](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L60) | SKIP | — | SKIP-collides-with-mathlib · `hasseDeriv_monomial` in `Algebra/Polynomial/HasseDeriv.lean:104`. |
| 4 · [H04](#h04) | `MvPolynomial.hasseDeriv_apply` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:65](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L65) | SKIP | — | SKIP-collides-with-mathlib · `hasseDeriv_apply` in `Algebra/Polynomial/HasseDeriv.lean:62`. |
| 5 · [H05](#h05) | `MvPolynomial.hasseCoeff_eq_zero_iff` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:70](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L70) | YES-add-as-is | n/a | [H05](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseCoeff_eq_zero_iff.md) · The zero test gives the proposed multi-index binomial coefficient the analogue of `Nat.choose_eq_zero_iff` used in three Hasse proofs. |
| 6 · [H06](#h06) | `MvPolynomial.hasseCoeff_zero_left` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:76](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L76) | NO-mathlib-has-it | n/a | [H06](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseCoeff_zero_left.md) · `Finsupp.prod_zero_index` proves the exact statement directly for every coefficient function. |
| 7 · [H07](#h07) | `MvPolynomial.hasseCoeff_single_left` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:82](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L82) | NO-composable-from-mathlib | n/a | [H07](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseCoeff_single_left.md) · `Finsupp.prod_single_index` and `Nat.choose_zero_right` give this specialization in two calls. |
| 8 · [H08](#h08) | `MvPolynomial.hasseCoeff_eq_prod` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:87](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L87) | SKIP | — | One unused instance of `Finsupp.prod_fintype` with `Nat.choose_zero_right`. Inline on demand or offer a support-superset version. |
| 9 · [H09](#h09) | `MvPolynomial.hasseCoeff_single_add` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:91](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L91) | YES-but-generalise-first | CHEAP | [H09](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseCoeff_single_add.md) · The coefficient factors even when the residual exponent is nonzero at i, with the full upper entry n + k' i. |
| 10 · [H10](#h10) | `MvPolynomial.hasseCoeff_add_single` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:102](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L102) | YES-add-as-is | n/a | [H10](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseCoeff_add_single.md) · The coordinatewise Pascal rule lifts scalar choose to arbitrary multi-indices and includes the zero-order branch required by the product rule. |
| 11 · [H11](#h11) | `MvPolynomial.hasseDeriv_mul_X` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:115](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L115) | YES-add-as-is | n/a | [H11](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseDeriv_mul_X.md) · The two-term rule matches the `mul_X` induction step and proves translation before the full multivariate Leibniz formula becomes available. |
| 12 · [H12](#h12) | `MvPolynomial.coeff_hasseDeriv` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:139](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L139) | YES-add-as-is | n/a | [H12](.mathlib-quality/overview/mathlibable/MvPolynomial.coeff_hasseDeriv.md) · This shifted coefficient formula extends both univariate Hasse differentiation and multivariate first partial differentiation to arbitrary multi-indices. |
| 13 · [H13](#h13) | `MvPolynomial.hasseDeriv_zero_apply` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:153](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L153) | NO-composable-from-mathlib | n/a | [H13](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseDeriv_zero_apply.md) · After unfolding, standard simplification reconstructs the polynomial, and the only caller immediately packages the pointwise result as a linear-map identity. |
| 14 · [H14](#h14) | `MvPolynomial.hasseDeriv_zero` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:159](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L159) | SKIP | — | SKIP-collides-with-mathlib · `hasseDeriv_zero` in `Algebra/Polynomial/HasseDeriv.lean:86`. |
| 15 · [H15](#h15) | `MvPolynomial.hasseDeriv_C` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:163](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L163) | SKIP | — | SKIP-collides-with-mathlib · `hasseDeriv_C` in `Algebra/Polynomial/HasseDeriv.lean:116`. |
| 16 · [H16](#h16) | `MvPolynomial.hasseDeriv_map` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:169](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L169) | SKIP | — | SKIP-collides-with-mathlib · `hasseDeriv_map` in `Algebra/Polynomial/HasseDeriv.lean:128`. |
| 17 · [H17](#h17) | `MvPolynomial.hasseDeriv_rename` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:176](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L176) | YES-add-as-is | n/a | [H17](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseDeriv_rename.md) · This extends `pderiv_rename` to arbitrary Hasse orders, including positive characteristic, and supports three independent rewrites. |
| 18 · [H18](#h18) | `MvPolynomial.hasseCoeff_mul_hasseCoeff` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:187](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L187) | YES-but-generalise-first | CHEAP | [H18](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseCoeff_mul_hasseCoeff.md) · Replacing the preset top exponent f + d + e by an arbitrary k gives the unrestricted multi-index form of `Nat.choose_mul`, including impossible selections. |
| 19 · [H19](#h19) | `MvPolynomial.hasseDeriv_hasseDeriv` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:207](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L207) | YES-add-as-is | n/a | [H19](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseDeriv_hasseDeriv.md) · The multivariate iteration law is standard, works over commutative semirings, and rewrites nested derivatives in the index and partial derivative proofs. |
| 20 · [H20](#h20) | `MvPolynomial.hasseDeriv_hasseDeriv_of_disjoint` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:215](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L215) | YES-add-as-is | n/a | [H20](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseDeriv_hasseDeriv_of_disjoint.md) · The disjoint-support specialization gives a reversible rewrite that separates variables without a scalar or a characteristic assumption. |
| 21 · [H21](#h21) | `MvPolynomial.hasseDeriv_single_one` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:222](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L222) | YES-add-as-is | n/a | [H21](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseDeriv_single_one.md) · The order-one equality connects multivariate Hasse differentiation to the existing partial derivative without imposing a characteristic restriction. |
| 22 · [H22](#h22) | `MvPolynomial.pderiv_hasseDeriv` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:228](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L228) | YES-add-as-is | n/a | [H22](.mathlib-quality/overview/mathlibable/MvPolynomial.pderiv_hasseDeriv.md) · The mixed derivative recurrence supplies the exact scalar needed to iterate ordinary partial derivatives over any commutative semiring. |
| 23 · [H23](#h23) | `MvPolynomial.factorial_smul_hasseDeriv_single` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:235](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L235) | YES-add-as-is | n/a | [H23](.mathlib-quality/overview/mathlibable/MvPolynomial.factorial_smul_hasseDeriv_single.md) · This is the multivariate counterpart of `Polynomial.factorial_smul_hasseDeriv` and works even when the factorial vanishes. |
| 24 · [H24](#h24) | `MvPolynomial.degreeOf_hasseDeriv_le` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:244](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L244) | YES-add-as-is | n/a | [H24](.mathlib-quality/overview/mathlibable/MvPolynomial.degreeOf_hasseDeriv_le.md) · This gives the sharp coordinatewise analogue of `Polynomial.natDegree_hasseDeriv_le` over arbitrary commutative semirings. |
| 25 · [H25](#h25) | `MvPolynomial.degreeOf_hasseDeriv_le_of_le` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:252](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L252) | YES-add-as-is | n/a | [H25](.mathlib-quality/overview/mathlibable/MvPolynomial.degreeOf_hasseDeriv_le_of_le.md) · Five callers reuse the same coordinate bound after differentiation, with the derivative order inferred from the goal. |
| 26 · [H26](#h26) | `MvPolynomial.hasseDeriv_eq_zero_of_degreeOf_lt` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:257](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L257) | YES-but-generalise-first | CHEAP | [H26](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseDeriv_eq_zero_of_degreeOf_lt.md) · It suffices that no supported exponent dominates the order, even when different terms fail in different coordinates. |
| 27 · [H27](#h27) | `MvPolynomial.coeff_aeval_X_add_C` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:265](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L265) | YES-add-as-is | n/a | [H27](.mathlib-quality/overview/mathlibable/MvPolynomial.coeff_aeval_X_add_C.md) · One algebra-valued Taylor coefficient identity covers ordinary points, polynomial substitutions and the generic point used for the product rule. |
| 28 · [H28](#h28) | `MvPolynomial.hasseDeriv_mul` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:281](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L281) | SKIP | — | SKIP-collides-with-mathlib · `hasseDeriv_mul` in `Algebra/Polynomial/HasseDeriv.lean:211`. |
| 29 · [H29](#h29) | `MvPolynomial.hasseDeriv_mul_of_hasseDeriv_eq_zero` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:290](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L290) | YES-but-generalise-first | CHEAP | [H29](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseDeriv_mul_of_hasseDeriv_eq_zero.md) · The Leibniz proof works for any chosen split if the other products vanish, even when some positive derivatives of the first factor survive. |
| 30 · [H30](#h30) | `MvPolynomial.hasseDeriv_mul_of_degreeOf_eq_zero` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:302](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L302) | YES-but-generalise-first | MODERATE | [H30](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseDeriv_mul_of_degreeOf_eq_zero.md) · Two complementary degree conditions give a product of derivatives at arbitrary split orders and recover the original by setting the first order to zero. |
| 31 · [H31](#h31) | `MvPolynomial.hasseDeriv_single_toMvPolynomial` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:312](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L312) | YES-add-as-is | n/a | [H31](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseDeriv_single_toMvPolynomial.md) · The single-coordinate rewrite turns a multivariate derivative of an embedded polynomial into the existing univariate operator in every characteristic. |
| 32 · [H32](#h32) | `MvPolynomial.uniqueAlgEquiv_hasseDeriv` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:323](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L323) | YES-add-as-is | n/a | [H32](.mathlib-quality/overview/mathlibable/MvPolynomial.uniqueAlgEquiv_hasseDeriv.md) · The canonical equivalence transports every order over a singleton variable type, letting Taylor and root multiplicity proofs use the univariate API directly. |
| 33 · [H33](#h33) | `MvPolynomial.hasseCoeff_le_two_pow` | [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:332](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L332) | YES-but-generalise-first | MODERATE | [H33](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseCoeff_le_two_pow.md) · A finite-product Vandermonde bound retains the derivative order and recovers the power-of-two estimate by `Nat.choose_le_two_pow`. |
| 34 · [T01](#t01) | `MvPolynomial.taylor` | [ForMathlib/Algebra/MvPolynomial/Taylor.lean:34](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L34) | SKIP | — | SKIP-collides-with-mathlib · `taylor` in `Algebra/Polynomial/Splits.lean:152`. |
| 35 · [T02](#t02) | `MvPolynomial.taylor_apply` | [ForMathlib/Algebra/MvPolynomial/Taylor.lean:37](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L37) | SKIP | — | SKIP-collides-with-mathlib · `taylor_apply` in `Algebra/Polynomial/Taylor.lean:43`. |
| 36 · [T03](#t03) | `MvPolynomial.taylor_X` | [ForMathlib/Algebra/MvPolynomial/Taylor.lean:41](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L41) | SKIP | — | SKIP-collides-with-mathlib · `taylor_X` in `Algebra/Polynomial/Taylor.lean:47`. |
| 37 · [T04](#t04) | `MvPolynomial.taylor_C` | [ForMathlib/Algebra/MvPolynomial/Taylor.lean:44](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L44) | SKIP | — | SKIP-collides-with-mathlib · `taylor_C` in `Algebra/Polynomial/Taylor.lean:53`. |
| 38 · [T05](#t05) | `MvPolynomial.taylor_monomial` | [ForMathlib/Algebra/MvPolynomial/Taylor.lean:46](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L46) | SKIP | — | SKIP-collides-with-mathlib · `taylor_monomial` in `Algebra/Polynomial/Taylor.lean:64`. |
| 39 · [T06](#t06) | `MvPolynomial.coeff_taylor` | [ForMathlib/Algebra/MvPolynomial/Taylor.lean:51](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L51) | YES-add-as-is | n/a | [T06](.mathlib-quality/overview/mathlibable/MvPolynomial.coeff_taylor.md) · The direct Taylor coefficient rewrite matches the univariate API and is used in both directions for support, expansion and weighted order. |
| 40 · [T07](#t07) | `MvPolynomial.mem_support_taylor` | [ForMathlib/Algebra/MvPolynomial/Taylor.lean:55](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L55) | YES-add-as-is | n/a | [T07](.mathlib-quality/overview/mathlibable/MvPolynomial.mem_support_taylor.md) · Five uses convert between support membership and nonvanishing Hasse evaluations in both directions, with all parameters inferred. |
| 41 · [T08](#t08) | `MvPolynomial.coeff_taylor_X_map_C` | [ForMathlib/Algebra/MvPolynomial/Taylor.lean:60](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L60) | BORDERLINE-needs-human | n/a | [T08](.mathlib-quality/overview/mathlibable/MvPolynomial.coeff_taylor_X_map_C.md) · The generic-point identity is standard, but the product proof already uses the equivalent `aeval` expression and no caller uses this Taylor spelling. |
| 42 · [T09](#t09) | `MvPolynomial.eval_taylor` | [ForMathlib/Algebra/MvPolynomial/Taylor.lean:64](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L64) | BORDERLINE-needs-human | n/a | [T09](.mathlib-quality/overview/mathlibable/MvPolynomial.eval_taylor.md) · After unfolding translation, one mathlib substitution law and two pointwise definitions close both forms by simp, with no current callers. |
| 43 · [T10](#t10) | `MvPolynomial.taylor_taylor` | [ForMathlib/Algebra/MvPolynomial/Taylor.lean:68](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L68) | SKIP | — | SKIP-collides-with-mathlib · `taylor_taylor` in `Algebra/Polynomial/Taylor.lean:157`. |
| 44 · [T11](#t11) | `MvPolynomial.taylor_zero` | [ForMathlib/Algebra/MvPolynomial/Taylor.lean:73](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L73) | SKIP | — | SKIP-collides-with-mathlib · `taylor_zero` in `Algebra/Polynomial/Taylor.lean:55`. |
| 45 · [T12](#t12) | `MvPolynomial.taylor_map` | [ForMathlib/Algebra/MvPolynomial/Taylor.lean:76](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L76) | BORDERLINE-needs-human | n/a | [T12](.mathlib-quality/overview/mathlibable/MvPolynomial.taylor_map.md) · Unfolding translation gives a two-ingredient simplification with no callers, but both the univariate API and an independent multivariate library name the reverse rewrite. |
| 46 · [T13](#t13) | `MvPolynomial.taylor_rename` | [ForMathlib/Algebra/MvPolynomial/Taylor.lean:80](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L80) | BORDERLINE-needs-human | n/a | [T13](.mathlib-quality/overview/mathlibable/MvPolynomial.taylor_rename.md) · Two mathlib lemmas simplify the expanded statement, but the named rewrite preserves rename for support calculations and works even when variables coincide. |
| 47 · [T14](#t14) | `MvPolynomial.degreeOf_taylor_le` | [ForMathlib/Algebra/MvPolynomial/Taylor.lean:84](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L84) | YES-but-generalise-first | CHEAP | [T14](.mathlib-quality/overview/mathlibable/MvPolynomial.degreeOf_taylor_le.md) · The same support argument bounds degree after shifting by any algebra-valued point, including when changing coefficients kills a leading term. |
| 48 · [T15](#t15) | `MvPolynomial.taylor_neg_taylor` | [ForMathlib/Algebra/MvPolynomial/Taylor.lean:95](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L95) | YES-but-generalise-first | CHEAP | [T15](.mathlib-quality/overview/mathlibable/MvPolynomial.taylor_neg_taylor.md) · Bundling both directions as an algebra equivalence recovers cancellation and injectivity and lets translation restrict to polynomials of bounded coordinate degree. |
| 49 · [T16](#t16) | `MvPolynomial.taylor_injective` | [ForMathlib/Algebra/MvPolynomial/Taylor.lean:98](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L98) | SKIP | — | SKIP-collides-with-mathlib · `taylor_injective` in `Algebra/Polynomial/Taylor.lean:130`. |
| 50 · [T17](#t17) | `MvPolynomial.taylor_eq_zero_iff` | [ForMathlib/Algebra/MvPolynomial/Taylor.lean:102](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L102) | YES-but-generalise-first | MODERATE | [T17](.mathlib-quality/overview/mathlibable/MvPolynomial.taylor_eq_zero_iff.md) · Maximal coefficients survive translation over every commutative semiring, so all five simp callers can keep the same rewrite without requiring additive inverses. |
| 51 · [T18](#t18) | `MvPolynomial.degreeOf_taylor` | [ForMathlib/Algebra/MvPolynomial/Taylor.lean:106](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L106) | YES-but-generalise-first | MODERATE | [T18](.mathlib-quality/overview/mathlibable/MvPolynomial.degreeOf_taylor.md) · Translation preserves maximal coefficients over commutative semirings, and algebra-valued shifts preserve each coordinate degree for all inputs exactly when the coefficient map reflects zero. |
| 52 · [T19](#t19) | `MvPolynomial.eq_sum_support_taylor` | [ForMathlib/Algebra/MvPolynomial/Taylor.lean:112](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L112) | YES-but-generalise-first | CHEAP | [T19](.mathlib-quality/overview/mathlibable/MvPolynomial.eq_sum_support_taylor.md) · Expanding at one center and translating by a second vector gives Taylor’s formula over any commutative semiring, recovering the original ring formula by negating the center. |
| 53 · [T20](#t20) | `MvPolynomial.eq_sum_Iic_hasseDeriv` | [ForMathlib/Algebra/MvPolynomial/Taylor.lean:122](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L122) | YES-but-generalise-first | CHEAP | [T20](.mathlib-quality/overview/mathlibable/MvPolynomial.eq_sum_Iic_hasseDeriv.md) · The sum only needs a finite set containing the translated support, and a second additive shift permits semiring coefficients without decidable equality on variables. |
| 54 · [T21](#t21) | `MvPolynomial.eval_eq_sum_Iic_hasseDeriv` | [ForMathlib/Algebra/MvPolynomial/Taylor.lean:132](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L132) | YES-but-generalise-first | CHEAP | [T21](.mathlib-quality/overview/mathlibable/MvPolynomial.eval_eq_sum_Iic_hasseDeriv.md) · Evaluating at x + α gives the formula over a commutative semiring on any finite superset of the translated support, including after a change of coefficients. |
| 55 · [P01](#p01) | `Matrix.det_eq_zero_of_not_linearIndependent` | [ForMathlib/RingTheory/Polynomial/Wronskian.lean:33](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L33) | NO-composable-from-mathlib | n/a | [P01](.mathlib-quality/overview/mathlibable/Matrix.det_eq_zero_of_not_linearIndependent.md) · Three existing theorems prove the domain statement at both callers, while a separate regularity hypothesis genuinely extends exact vanishing to algebras with zero divisors. |
| 56 · [P02](#p02) | `linearIndependent_update_sub_smul_iff` | [ForMathlib/RingTheory/Polynomial/Wronskian.lean:42](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L42) | BORDERLINE-needs-human | n/a | [P02](.mathlib-quality/overview/mathlibable/linearIndependent_update_sub_smul_iff.md) · The existing simultaneous shear theorem needs only a short simp conversion, but two callers and the parallel span API support naming the update form. |
| 57 · [P03](#p03) | `Matrix.det_choose_eq` | [ForMathlib/RingTheory/Polynomial/Wronskian.lean:52](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L52) | YES-but-generalise-first | MODERATE | [P03](.mathlib-quality/overview/mathlibable/Matrix.det_choose_eq.md) · Clearing row factorials gives the identity over every commutative ring, including positive characteristic, while mathlib exposes only a related divisibility result. |
| 58 · [P04](#p04) | `Polynomial.coeff_prod_of_natDegree_le'` | [ForMathlib/RingTheory/Polynomial/Wronskian.lean:71](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L71) | YES-but-generalise-first | MODERATE | [P04](.mathlib-quality/overview/mathlibable/Polynomial.coeff_prod_of_natDegree_le'.md) · Mathlib's three product lemmas use one common bound, and a checked ordered list proof allows varying bounds over any semiring. |
| 59 · [P05](#p05) | `Polynomial.hasseWronskian` | [ForMathlib/RingTheory/Polynomial/Wronskian.lean:91](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L91) | YES-add-as-is | n/a | [P05](.mathlib-quality/overview/mathlibable/Polynomial.hasseWronskian.md) · The named determinant supplies a standard Hasse normalization for arbitrary arity, with a direct bridge to mathlib's pair and a separate factorial relation to ordinary derivatives. |
| 60 · [P06](#p06) | `Polynomial.hasseWronskian_fin_two` | [ForMathlib/RingTheory/Polynomial/Wronskian.lean:96](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L96) | BORDERLINE-needs-human | n/a | [P06](.mathlib-quality/overview/mathlibable/Polynomial.hasseWronskian_fin_two.md) · A short simp proves the expanded statement and no current callers use it, but the rule links the proposed family API to mathlib's existing binary Wronskian. |
| 61 · [P07](#p07) | `Polynomial.hasseWronskian_map` | [ForMathlib/RingTheory/Polynomial/Wronskian.lean:102](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L102) | BORDERLINE-needs-human | n/a | [P07](.mathlib-quality/overview/mathlibable/Polynomial.hasseWronskian_map.md) · A coefficient rewrite and `RingHom.map_det` suffice, but the fraction-field proof uses this rule and it gives the family definition a consistent mapping API. |
| 62 · [P08](#p08) | `Polynomial.coeff_hasseWronskian_sum_natDegree_sub` | [ForMathlib/RingTheory/Polynomial/Wronskian.lean:109](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L109) | YES-but-generalise-first | MODERATE | [P08](.mathlib-quality/overview/mathlibable/Polynomial.coeff_hasseWronskian_sum_natDegree_sub.md) · The proof works for arbitrary derivative orders, individual degree bounds and any finite index type, preserving repeated degrees and truncated subtraction. |
| 63 · [P09](#p09) | `Polynomial.hasseWronskian_update_sub_smul` | [ForMathlib/RingTheory/Polynomial/Wronskian.lean:132](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L132) | YES-but-generalise-first | MODERATE | [P09](.mathlib-quality/overview/mathlibable/Polynomial.hasseWronskian_update_sub_smul.md) · Any alternating map over a semiring is unchanged on adding to one input a vector in the span of the others, and this recovers the Hasse Wronskian update. |
| 64 · [P10](#p10) | `Polynomial.hasseWronskian_eq_zero_of_not_linearIndependent` | [ForMathlib/RingTheory/Polynomial/Wronskian.lean:141](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L141) | NO-composable-from-mathlib | n/a | [P10](.mathlib-quality/overview/mathlibable/Polynomial.hasseWronskian_eq_zero_of_not_linearIndependent.md) · The three existing column dependence and scalar restriction lemmas give the exact result directly, without the project determinant wrapper. |
| 65 · [P11](#p11) | `Polynomial.sum_natDegree_update_lt` | [ForMathlib/RingTheory/Polynomial/Wronskian.lean:153](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L153) | YES-but-generalise-first | MODERATE | [P11](.mathlib-quality/overview/mathlibable/Polynomial.sum_natDegree_update_lt.md) · At equal degrees the sum drops exactly when the common natural degree is positive and the leading coefficients cancel, over any ring and even if the replacement is zero. |
| 66 · [P12](#p12) | `Polynomial.hasseWronskian_ne_zero_of_natDegree_injective` | [ForMathlib/RingTheory/Polynomial/Wronskian.lean:178](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L178) | YES-but-generalise-first | MODERATE | [P12](.mathlib-quality/overview/mathlibable/Polynomial.hasseWronskian_ne_zero_of_natDegree_injective.md) · Pairwise distinct degree casts suffice over a domain, covering the finite-characteristic criterion without a degree bound. |
| 67 · [P13](#p13) | `Polynomial.hasseWronskian_ne_zero_of_linearIndependent_field` | [ForMathlib/RingTheory/Polynomial/Wronskian.lean:184](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L184) | SKIP | — | Private proof helper. |
| 68 · [P14](#p14) | `Polynomial.hasseWronskian_ne_zero_of_linearIndependent` | [ForMathlib/RingTheory/Polynomial/Wronskian.lean:203](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L203) | YES-but-generalise-first | MODERATE | [P14](.mathlib-quality/overview/mathlibable/Polynomial.hasseWronskian_ne_zero_of_linearIndependent.md) · Injectivity of natural casts below a common degree bound covers characteristic-zero domains and low-degree polynomials in positive characteristic. |
| 69 · [P15](#p15) | `Polynomial.hasseWronskian_eq_zero_iff` | [ForMathlib/RingTheory/Polynomial/Wronskian.lean:215](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L215) | YES-but-generalise-first | CHEAP | [P15](.mathlib-quality/overview/mathlibable/Polynomial.hasseWronskian_eq_zero_iff.md) · The named equivalence is the standard criterion, and the verified degree bound extends it to positive characteristic. |
| 70 · [M01](#m01) | `Matrix.det_sum_rows` | [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:39](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L39) | NO-composable-from-mathlib | n/a | [M01](.mathlib-quality/overview/mathlibable/Matrix.det_sum_rows.md) · Three existing lemmas expand even rows with different summation index types, and the sole caller compiles with that expansion inlined. |
| 71 · [M02](#m02) | `MvPolynomial.genWronskian` | [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:56](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L56) | YES-but-generalise-first | CHEAP | [M02](.mathlib-quality/overview/mathlibable/MvPolynomial.genWronskian.md) · The generalized Wronskian merits a stable name, and its determinant works for any finite label type without ordering the rows. |
| 72 · [M03](#m03) | `MvPolynomial.map_genWronskian` | [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:61](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L61) | YES-but-generalise-first | CHEAP | [M03](.mathlib-quality/overview/mathlibable/MvPolynomial.map_genWronskian.md) · Coefficient mapping works for any finite label type, and a checked entrywise version also handles the mixed orders used in Theta. |
| 73 · [M04](#m04) | `MvPolynomial.rename_genWronskian` | [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:68](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L68) | YES-but-generalise-first | CHEAP | [M04](.mathlib-quality/overview/mathlibable/MvPolynomial.rename_genWronskian.md) · Finite labels suffice, while merging two variables breaks the proposed identity already for a singleton over a nontrivial ring. |
| 74 · [M05](#m05) | `MvPolynomial.genWronskian_eq_zero_of_not_linearIndependent` | [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:75](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L75) | NO-composable-from-mathlib | n/a | [M05](.mathlib-quality/overview/mathlibable/MvPolynomial.genWronskian_eq_zero_of_not_linearIndependent.md) · After unfolding the determinant, three existing lemmas convert independence of its columns into independence of the input family. |
| 75 · [M06](#m06) | `MvPolynomial.kroneckerSubst` | [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:87](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L87) | YES-but-generalise-first | CHEAP | [M06](.mathlib-quality/overview/mathlibable/MvPolynomial.kroneckerSubst.md) · Explicit natural weights remove the arbitrary enumeration and support both positional encoding and diagonal substitution. |
| 76 · [M07](#m07) | `MvPolynomial.kroneckerExp` | [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:92](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L92) | NO-mathlib-has-it | n/a | [M07](.mathlib-quality/overview/mathlibable/MvPolynomial.kroneckerExp.md) · This reducible abbreviation specializes `Finsupp.weight` exactly, and a scratch copy of the whole module compiled after inlining. |
| 77 · [M08](#m08) | `MvPolynomial.kroneckerExp_apply` | [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:95](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L95) | NO-mathlib-has-it | n/a | [M08](.mathlib-quality/overview/mathlibable/MvPolynomial.kroneckerExp_apply.md) · `Finsupp.weight_eq_sum` specializes directly to this formula, and both callers compiled after removing the wrapper. |
| 78 · [M09](#m09) | `MvPolynomial.kroneckerSubst_monomial` | [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:101](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L101) | NO-composable-from-mathlib | n/a | [M09](.mathlib-quality/overview/mathlibable/MvPolynomial.kroneckerSubst_monomial.md) · Three lemmas prove the monomial formula even for arbitrary weights and any element of a commutative algebra. |
| 79 · [M10](#m10) | `MvPolynomial.kroneckerExp_injOn` | [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:107](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L107) | YES-but-generalise-first | MODERATE | [M10](.mathlib-quality/overview/mathlibable/MvPolynomial.kroneckerExp_injOn.md) · Any injective assignment of natural digit positions works, even for infinitely many variables and for bases zero and one. |
| 80 · [M11](#m11) | `MvPolynomial.coeff_kroneckerSubst` | [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:126](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L126) | YES-but-generalise-first | CHEAP | [M11](.mathlib-quality/overview/mathlibable/MvPolynomial.coeff_kroneckerSubst.md) · Recovering one coefficient only requires excluding other supported exponents of the queried weight, even if collisions occur elsewhere. |
| 81 · [M12](#m12) | `MvPolynomial.kroneckerSubst_eq_zero_iff` | [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:141](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L141) | YES-but-generalise-first | CHEAP | [M12](.mathlib-quality/overview/mathlibable/MvPolynomial.kroneckerSubst_eq_zero_iff.md) · Injectivity of the weight on the actual support suffices for zero reflection, and one isolated supported exponent already certifies nonvanishing. |
| 82 · [M13](#m13) | `MvPolynomial.linearIndependent_kroneckerSubst` | [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:152](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L152) | YES-but-generalise-first | CHEAP | [M13](.mathlib-quality/overview/mathlibable/MvPolynomial.linearIndependent_kroneckerSubst.md) · Separating all exponents across the family gives an equivalence over commutative semirings by injectivity on the span. |
| 83 · [M14](#m14) | `MvPolynomial.derivative_aeval` | [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:165](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L165) | YES-but-generalise-first | MODERATE | [M14](.mathlib-quality/overview/mathlibable/MvPolynomial.derivative_aeval.md) · The chain rule holds for module-valued derivations over commutative semirings, with only the variables of the polynomial needed in the sum. |
| 84 · [M15](#m15) | `MvPolynomial.coeff_taylor_map_C` | [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:179](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L179) | SKIP | — | Private proof helper. |
| 85 · [M16](#m16) | `MvPolynomial.exists_hasseDeriv_aeval_eq_sum` | [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:186](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L186) | YES-but-generalise-first | MODERATE | [M16](.mathlib-quality/overview/mathlibable/MvPolynomial.exists_hasseDeriv_aeval_eq_sum.md) · The uniform expansion holds over commutative semirings for any variable type with only finitely many nonconstant images. |
| 86 · [M17](#m17) | `MvPolynomial.exists_hasseDeriv_kroneckerSubst_eq_sum` | [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:225](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L225) | SKIP | — | Only M19 consumes this specialization. Instantiate M16 there and keep the old exported spelling in the Roth adapter if needed. |
| 87 · [M18](#m18) | `MvPolynomial.hasseWronskian_kroneckerSubst_eq_sum` | [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:231](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L231) | SKIP | — | Private proof helper. |
| 88 · [M19](#m19) | `MvPolynomial.exists_genWronskian_ne_zero_of_finite` | [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:244](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L244) | SKIP | — | Private proof helper. |
| 89 · [M20](#m20) | `MvPolynomial.exists_genWronskian_ne_zero` | [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:264](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L264) | YES-but-generalise-first | MODERATE | [M20](.mathlib-quality/overview/mathlibable/MvPolynomial.exists_genWronskian_ne_zero.md) · A nonzero univariate Wronskian after one substitution suffices over any commutative ring, and characteristic-zero independence supplies such a substitution. |
| 90 · [M21](#m21) | `MvPolynomial.linearIndependent_iff_exists_genWronskian_ne_zero` | [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:283](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L283) | YES-but-generalise-first | CHEAP | [M21](.mathlib-quality/overview/mathlibable/MvPolynomial.linearIndependent_iff_exists_genWronskian_ne_zero.md) · The same equivalence holds under a substitution injective on the family span with image degrees below a bound on which natural casts are injective. |

## Recommended action plan

### Priority 1 · Quick wins

- Make the two simp paths for mapped pairs agree with a `wronskian_map` lemma. The proof is `by simp [wronskian]`. See [the before and after check](.mathlib-quality/overview/evidence/ForMathlib/Checks.lean#L936).
- Remove the unused full-product specialization [H08](#h08) or replace it with the finite-superset theorem. Use `Finsupp.prod_eq_zero_iff` in [H05](#h05).
- Remove the premise from [H09](#h09) by keeping the residual exponent in the binomial. In [H10](#h10) simplify `erase_same` and `add_zero`.
- State [H18](#h18) with arbitrary top exponent `k`. The only caller recovers the existing case using `add_tsub_cancel_right`.
- Use the three existing linear independence lemmas from [P01](#p01) directly in the two dependence criteria. This also subsumes the dedicated wrapper [P10](#p10). Treat the broader regularity theorem as a separate proposal.
- Inline the specialization [M17](#m17) into [M19](#m19) only after preserving the existing export in the Roth adapter.

### Priority 2 · API improvements

- Use the single surviving Leibniz summand from [H29](#h29) to prove the two-sided product formula [H30](#h30). Apply it once in [Roth/Separation.lean](Roth/Separation.lean#L99-L114).
- Name the generic-point coefficient identity used inside [H28](#h28). Reuse it for [T08](#t08) without importing the Taylor file into the derivative file.
- Prove that translation preserves each maximal support coefficient. Deduce both [T17](#t17) and [T18](#t18) over semirings. Reserve the inverse equivalence for rings.
- Give the Hasse Wronskian empty and singleton evaluations and a normalization by row factorials. Start from the binary bridge [P06](#p06).

### Priority 3 · Generalizations

- **Low effort** · Inline [M01](#m01) at the sole call site using `map_sum_finset`, which already allows row-dependent index sets. Use arbitrary finite labels in [M02](#m02) through [M05](#m05).
- **Moderate effort** · Use two additive shifts over a semiring for [T19](#t19)–[T21](#t21). The translated support can be enlarged to any finite covering set before specializing to a box.
- **Moderate effort** · Bound a product of binomials by one binomial of sums and deduce [H33](#h33) in two steps. This can be proposed independently of the Hasse derivative operator.
- **Moderate effort** · Clear factorials before taking the determinant in [P03](#p03). In [P12](#p12) require distinct degrees after casting into the coefficient domain. Use a bound throughout elimination in [P14](#p14) and [P15](#p15) to cover degrees below the characteristic. Keep the unbounded characteristic-zero results as corollaries.
- **Moderate effort** · Use the constant term and `X * divX q` decomposition in [M16](#m16) to avoid subtraction. Restrict orders to the finitely many variables with nonconstant images. State [M14](#m14) for module-valued derivations and sums over the variables used in the input polynomial.

### Priority 4 · Structural changes

- Check Cslib Frontier’s translation and weighted-substitution APIs before naming the proposed upstream lemmas. The [API audit](#compatibility-with-other-lean-libraries) identifies the overlap.
- Separate the weight function, the polynomial substitution and the proof of weight injectivity on a box. Use `MvPolynomial.restrictSupport` and `LinearIndependent.map_injOn` for [M13](#m13). Keep the powers of a base as the application.
- Isolate transfer along a substitution with nonzero univariate determinant as a lemma over commutative rings. Apply it both to characteristic zero and to families whose substituted degrees stay below the characteristic.
- Stage contributions by dependency. Develop multivariate Hasse derivatives before Taylor expansion. Develop the univariate Wronskian independently. The multivariate criterion uses both the Hasse and univariate Wronskian APIs.
- Check the public exports and rebuild both libraries after changing names, statements or simp lemmas.

### Priority 5 · Mathlib contributions

Each ID links to the evidence for the recommendation. A short standalone composition can still be a useful simp theorem if the underlying definition is accepted. For proposed generalizations, rerun `$mathlib-quality-for-codex:generalise` on the named statement before cleanup and submission.

#### Contribution candidates · YES-add-as-is (18)

- [H05](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseCoeff_eq_zero_iff.md) `MvPolynomial.hasseCoeff_eq_zero_iff` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:70](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L70)<br>
  Include this equivalence with the coefficient definition and simplify its proof via `Finsupp.prod_eq_zero_iff`.
- [H10](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseCoeff_add_single.md) `MvPolynomial.hasseCoeff_add_single` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:102](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L102)<br>
  Include the recurrence alongside the coefficient and its coordinate factorization in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`.
- [H11](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseDeriv_mul_X.md) `MvPolynomial.hasseDeriv_mul_X` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:115](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L115)<br>
  Include this rule before `coeff_aeval_X_add_C` in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean` with the Pascal and vanishing lemmas.
- [H12](.mathlib-quality/overview/mathlibable/MvPolynomial.coeff_hasseDeriv.md) `MvPolynomial.coeff_hasseDeriv` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:139](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L139)<br>
  Include it with `hasseDeriv_monomial` and the coefficient vanishing criterion in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`.
- [H17](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseDeriv_rename.md) `MvPolynomial.hasseDeriv_rename` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:176](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L176)<br>
  Include it with `hasseDeriv_monomial` and `hasseDeriv_map` in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`.
- [H19](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseDeriv_hasseDeriv.md) `MvPolynomial.hasseDeriv_hasseDeriv` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:207](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L207)<br>
  Include the pointwise composition identity after `coeff_hasseDeriv` and the multi-index binomial product identity in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`.
- [H20](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseDeriv_hasseDeriv_of_disjoint.md) `MvPolynomial.hasseDeriv_hasseDeriv_of_disjoint` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:215](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L215)<br>
  Group with `hasseDeriv_hasseDeriv` in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean` and retain the explicit support hypothesis.
- [H21](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseDeriv_single_one.md) `MvPolynomial.hasseDeriv_single_one` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:222](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L222)<br>
  Include this equality before `pderiv_hasseDeriv` in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`.
- [H22](.mathlib-quality/overview/mathlibable/MvPolynomial.pderiv_hasseDeriv.md) `MvPolynomial.pderiv_hasseDeriv` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:228](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L228)<br>
  Place this rewrite immediately after the composition and first-order lemmas in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`.
- [H23](.mathlib-quality/overview/mathlibable/MvPolynomial.factorial_smul_hasseDeriv_single.md) `MvPolynomial.factorial_smul_hasseDeriv_single` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:235](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L235)<br>
  Include it after `pderiv_hasseDeriv` in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`.
- [H24](.mathlib-quality/overview/mathlibable/MvPolynomial.degreeOf_hasseDeriv_le.md) `MvPolynomial.degreeOf_hasseDeriv_le` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:244](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L244)<br>
  Place the bound after `coeff_hasseDeriv` in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean` alongside the vanishing criterion.
- [H25](.mathlib-quality/overview/mathlibable/MvPolynomial.degreeOf_hasseDeriv_le_of_le.md) `MvPolynomial.degreeOf_hasseDeriv_le_of_le` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:252](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L252)<br>
  Bundle this convenience theorem directly after `degreeOf_hasseDeriv_le` in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`.
- [H27](.mathlib-quality/overview/mathlibable/MvPolynomial.coeff_aeval_X_add_C.md) `MvPolynomial.coeff_aeval_X_add_C` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:265](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L265)<br>
  Place the theorem before `hasseDeriv_mul` in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean` and expose its generic-point specialization for reuse.
- [H31](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseDeriv_single_toMvPolynomial.md) `MvPolynomial.hasseDeriv_single_toMvPolynomial` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:312](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L312)<br>
  Include this compatibility lemma alongside `uniqueAlgEquiv_hasseDeriv` in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`.
- [H32](.mathlib-quality/overview/mathlibable/MvPolynomial.uniqueAlgEquiv_hasseDeriv.md) `MvPolynomial.uniqueAlgEquiv_hasseDeriv` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:323](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L323)<br>
  Group this rewrite with `hasseDeriv_single_toMvPolynomial` in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean`.
- [T06](.mathlib-quality/overview/mathlibable/MvPolynomial.coeff_taylor.md) `MvPolynomial.coeff_taylor` · [ForMathlib/Algebra/MvPolynomial/Taylor.lean:51](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L51)<br>
  Put `coeff_taylor` immediately after the translation definition and basic computations in `Mathlib/Algebra/MvPolynomial/Taylor.lean`.
- [T07](.mathlib-quality/overview/mathlibable/MvPolynomial.mem_support_taylor.md) `MvPolynomial.mem_support_taylor` · [ForMathlib/Algebra/MvPolynomial/Taylor.lean:55](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L55)<br>
  Keep the equivalence directly after `coeff_taylor` in `Mathlib/Algebra/MvPolynomial/Taylor.lean`.
- [P05](.mathlib-quality/overview/mathlibable/Polynomial.hasseWronskian.md) `Polynomial.hasseWronskian` · [ForMathlib/RingTheory/Polynomial/Wronskian.lean:91](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L91)<br>
  Add the family definition alongside the pair API in `Mathlib/RingTheory/Polynomial/Wronskian.lean` with sizes zero to two, coefficient mapping and the row-factorial identity.

#### Generalize before proposing · YES-but-generalise-first (33)

- [H09](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseCoeff_single_add.md) `MvPolynomial.hasseCoeff_single_add` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:91](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L91)<br>
  Drop hi at line 91, use (n + k' i).choose (d i) and simplify `erase_same` and `add_zero` at line 109.
- [H18](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseCoeff_mul_hasseCoeff.md) `MvPolynomial.hasseCoeff_mul_hasseCoeff` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:187](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L187)<br>
  Generalize line 187 to k with residual k - e and specialize the single caller at line 211 using `add_tsub_cancel_right`.
- [H26](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseDeriv_eq_zero_of_degreeOf_lt.md) `MvPolynomial.hasseDeriv_eq_zero_of_degreeOf_lt` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:257](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L257)<br>
  Add `hasseDeriv_eq_zero_of_forall_not_le` after `coeff_hasseDeriv` in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean` and keep the degree criterion as its corollary.
- [H29](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseDeriv_mul_of_hasseDeriv_eq_zero.md) `MvPolynomial.hasseDeriv_mul_of_hasseDeriv_eq_zero` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:290](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L290)<br>
  Add `hasseDeriv_mul_of_single_split` after `hasseDeriv_mul` in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean` and retain the first-factor version as a corollary.
- [H30](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseDeriv_mul_of_degreeOf_eq_zero.md) `MvPolynomial.hasseDeriv_mul_of_degreeOf_eq_zero` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:302](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L302)<br>
  Add `hasseDeriv_add_mul_of_degreeOf_eq_zero` after the single-split Leibniz lemma in `Mathlib/Algebra/MvPolynomial/HasseDeriv.lean` and keep the one-sided corollary.
- [H33](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseCoeff_le_two_pow.md) `MvPolynomial.hasseCoeff_le_two_pow` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:332](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L332)<br>
  Prove `Finset.prod_choose_le_choose_sum` with Vandermonde, specialize to `hasseCoeff_le_choose_degree`, then keep H33 as a corollary.
- [T14](.mathlib-quality/overview/mathlibable/MvPolynomial.degreeOf_taylor_le.md) `MvPolynomial.degreeOf_taylor_le` · [ForMathlib/Algebra/MvPolynomial/Taylor.lean:84](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L84)<br>
  Prove `degreeOf_aeval_X_add_C_le` beside `coeff_aeval_X_add_C`, keep T14 by specialization and use maximal coefficients for same-semiring equality.
- [T15](.mathlib-quality/overview/mathlibable/MvPolynomial.taylor_neg_taylor.md) `MvPolynomial.taylor_neg_taylor` · [ForMathlib/Algebra/MvPolynomial/Taylor.lean:95](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L95)<br>
  Define `MvPolynomial.taylorEquiv` in `Algebra/MvPolynomial/Taylor.lean` and retain `taylor_neg_taylor` as its `symm_apply_apply` corollary.
- [T17](.mathlib-quality/overview/mathlibable/MvPolynomial.taylor_eq_zero_iff.md) `MvPolynomial.taylor_eq_zero_iff` · [ForMathlib/Algebra/MvPolynomial/Taylor.lean:102](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L102)<br>
  Move the simp theorem to the semiring section of `Algebra/MvPolynomial/Taylor.lean` after `coeff_taylor_max` and use coefficientwise zero reflection for algebra-valued centers.
- [T18](.mathlib-quality/overview/mathlibable/MvPolynomial.degreeOf_taylor.md) `MvPolynomial.degreeOf_taylor` · [ForMathlib/Algebra/MvPolynomial/Taylor.lean:106](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L106)<br>
  Move `degreeOf_taylor` to the semiring section after `coeff_taylor_max`, then deduce the coefficient-algebra version by support preservation under map.
- [T19](.mathlib-quality/overview/mathlibable/MvPolynomial.eq_sum_support_taylor.md) `MvPolynomial.eq_sum_support_taylor` · [ForMathlib/Algebra/MvPolynomial/Taylor.lean:112](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L112)<br>
  Add `taylor_add_sum` in `Algebra/MvPolynomial/Taylor.lean` before the ring section and retain `eq_sum_support_taylor` as the specialization at β = −α.
- [T20](.mathlib-quality/overview/mathlibable/MvPolynomial.eq_sum_Iic_hasseDeriv.md) `MvPolynomial.eq_sum_Iic_hasseDeriv` · [ForMathlib/Algebra/MvPolynomial/Taylor.lean:122](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L122)<br>
  Prove `taylor_add_sum_of_subset` in `Algebra/MvPolynomial/Taylor.lean`, then specialize with `support_taylor_subset` to keep the bounded ring formula for both callers.
- [T21](.mathlib-quality/overview/mathlibable/MvPolynomial.eval_eq_sum_Iic_hasseDeriv.md) `MvPolynomial.eval_eq_sum_Iic_hasseDeriv` · [ForMathlib/Algebra/MvPolynomial/Taylor.lean:132](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L132)<br>
  Add `eval_add_sum_of_subset` in `Algebra/MvPolynomial/Taylor.lean` and retain the interval theorem by substituting x − α for the increment.
- [P03](.mathlib-quality/overview/mathlibable/Matrix.det_choose_eq.md) `Matrix.det_choose_eq` · [ForMathlib/RingTheory/Polynomial/Wronskian.lean:52](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L52)<br>
  Add `Matrix.factorial_mul_det_choose` to `Mathlib/LinearAlgebra/Vandermonde.lean` and recover the field formula by cancelling nonzero factorials.
- [P04](.mathlib-quality/overview/mathlibable/Polynomial.coeff_prod_of_natDegree_le'.md) `Polynomial.coeff_prod_of_natDegree_le'` · [ForMathlib/RingTheory/Polynomial/Wronskian.lean:71](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L71)<br>
  Prove the indexed List version in `Mathlib/Algebra/Polynomial/BigOperators.lean`, then derive Multiset and P04's Finset statement while retaining the uniform lemmas.
- [P08](.mathlib-quality/overview/mathlibable/Polynomial.coeff_hasseWronskian_sum_natDegree_sub.md) `Polynomial.coeff_hasseWronskian_sum_natDegree_sub` · [ForMathlib/RingTheory/Polynomial/Wronskian.lean:109](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L109)<br>
  Add `Polynomial.coeff_det_hasseDeriv_of_natDegree_le` in `Mathlib/RingTheory/Polynomial/Wronskian.lean` after the indexed product lemma and derive P08 by specialization.
- [P09](.mathlib-quality/overview/mathlibable/Polynomial.hasseWronskian_update_sub_smul.md) `Polynomial.hasseWronskian_update_sub_smul` · [ForMathlib/RingTheory/Polynomial/Wronskian.lean:132](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L132)<br>
  Add the span lemma next to `AlternatingMap.map_update_self` in `Mathlib/LinearAlgebra/Alternating/Basic.lean` and specialize through the alternating Wronskian.
- [P11](.mathlib-quality/overview/mathlibable/Polynomial.sum_natDegree_update_lt.md) `Polynomial.sum_natDegree_update_lt` · [ForMathlib/RingTheory/Polynomial/Wronskian.lean:153](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L153)<br>
  Prove `Polynomial.natDegree_sub_C_mul_lt_iff` in `Mathlib/Algebra/Polynomial/Degree/Lemmas.lean` and treat the family sum as an application at the Wronskian induction step.
- [P12](.mathlib-quality/overview/mathlibable/Polynomial.hasseWronskian_ne_zero_of_natDegree_injective.md) `Polynomial.hasseWronskian_ne_zero_of_natDegree_injective` · [ForMathlib/RingTheory/Polynomial/Wronskian.lean:178](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L178)<br>
  In `Polynomial/Wronskian`, use the factorial-cleared determinant from P03 and P08 to prove the cast version and recover the original by `Nat.cast_injective.comp`.
- [P14](.mathlib-quality/overview/mathlibable/Polynomial.hasseWronskian_ne_zero_of_linearIndependent.md) `Polynomial.hasseWronskian_ne_zero_of_linearIndependent` · [ForMathlib/RingTheory/Polynomial/Wronskian.lean:203](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L203)<br>
  In `Polynomial/Wronskian`, carry the bound through the field induction and fraction-field map, then retain the unbounded characteristic-zero entry point.
- [P15](.mathlib-quality/overview/mathlibable/Polynomial.hasseWronskian_eq_zero_iff.md) `Polynomial.hasseWronskian_eq_zero_iff` · [ForMathlib/RingTheory/Polynomial/Wronskian.lean:215](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L215)<br>
  Pair the bounded P14 implication with unrestricted P10 in `Polynomial/Wronskian` and retain the characteristic-zero rewrite rule.
- [M02](.mathlib-quality/overview/mathlibable/MvPolynomial.genWronskian.md) `MvPolynomial.genWronskian` · [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:56](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L56)<br>
  Generalize the definition and its three basic lemmas to finite labels in `RingTheory/MvPolynomial/Wronskian`, retaining Fin l for order bounds.
- [M03](.mathlib-quality/overview/mathlibable/MvPolynomial.map_genWronskian.md) `MvPolynomial.map_genWronskian` · [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:61](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L61)<br>
  Ship the finite-label rule alongside the definition in `RingTheory/MvPolynomial/Wronskian` and keep the entrywise variant available for mixed-order calculations.
- [M04](.mathlib-quality/overview/mathlibable/MvPolynomial.rename_genWronskian.md) `MvPolynomial.rename_genWronskian` · [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:68](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L68)<br>
  Generalize the labels with M02 in `RingTheory/MvPolynomial/Wronskian` and retain `Function.Injective` for the variable map.
- [M06](.mathlib-quality/overview/mathlibable/MvPolynomial.kroneckerSubst.md) `MvPolynomial.kroneckerSubst` · [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:87](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L87)<br>
  Build the monomial and support lemmas around `weightedSubst` in `Algebra/MvPolynomial`, keeping the base-power choice as a specialization.
- [M10](.mathlib-quality/overview/mathlibable/MvPolynomial.kroneckerExp_injOn.md) `MvPolynomial.kroneckerExp_injOn` · [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:107](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L107)<br>
  State `Finsupp.injOn_weight_pow` in a module importing weights and digits, then recover Kronecker encoding with `Fin.val` composed with the enumeration.
- [M11](.mathlib-quality/overview/mathlibable/MvPolynomial.coeff_kroneckerSubst.md) `MvPolynomial.coeff_kroneckerSubst` · [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:126](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L126)<br>
  Prove the weighted coefficient sum alongside M06, derive recovery for an isolated query, and specialize with the radix injectivity lemma.
- [M12](.mathlib-quality/overview/mathlibable/MvPolynomial.kroneckerSubst_eq_zero_iff.md) `MvPolynomial.kroneckerSubst_eq_zero_iff` · [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:141](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L141)<br>
  Derive the weighted iff from injectivity on `restrictSupport` beside M11, keeping the radix form as a corollary.
- [M13](.mathlib-quality/overview/mathlibable/MvPolynomial.linearIndependent_kroneckerSubst.md) `MvPolynomial.linearIndependent_kroneckerSubst` · [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:152](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L152)<br>
  State the weighted iff on `restrictSupport` alongside M11 and M12, then recover the radix implication with M10.
- [M14](.mathlib-quality/overview/mathlibable/MvPolynomial.derivative_aeval.md) `MvPolynomial.derivative_aeval` · [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:165](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L165)<br>
  Add the finite-sum rule to `Algebra/MvPolynomial/PDeriv.lean` and derive the original using `Polynomial.derivative'` and `Finset.univ`.
- [M16](.mathlib-quality/overview/mathlibable/MvPolynomial.exists_hasseDeriv_aeval_eq_sum.md) `MvPolynomial.exists_hasseDeriv_aeval_eq_sum` · [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:186](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L186)<br>
  Use `X_mul_divX_add` for the Taylor increments and restrict orders to the variables with nonconstant images, deriving the finite case by `Set.toFinite`.
- [M20](.mathlib-quality/overview/mathlibable/MvPolynomial.exists_genWronskian_ne_zero.md) `MvPolynomial.exists_genWronskian_ne_zero` · [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:264](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L264)<br>
  Extract the substitution transfer theorem in the same module and keep M20 as its characteristic-zero corollary.
- [M21](.mathlib-quality/overview/mathlibable/MvPolynomial.linearIndependent_iff_exists_genWronskian_ne_zero.md) `MvPolynomial.linearIndependent_iff_exists_genWronskian_ne_zero` · [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:283](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L283)<br>
  Derive the bounded criterion from M20 and M05, keeping the unconditional characteristic-zero iff as the primary user-facing theorem.

#### Reuse an existing result · NO-mathlib-has-it (3)

- [H06](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseCoeff_zero_left.md) `MvPolynomial.hasseCoeff_zero_left` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:76](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L76)<br>
  In `hasseDeriv_zero_apply` at line 155 use simp [`coeff_hasseDeriv`, `hasseCoeff`] and remove the separate rule unless retaining it with a public coefficient API.
- [M07](.mathlib-quality/overview/mathlibable/MvPolynomial.kroneckerExp.md) `MvPolynomial.kroneckerExp` · [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:92](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L92)<br>
  Use `Finsupp.weight` w for the weighted API, keep a short local name if needed and remove the public abbreviation from the upstream proposal.
- [M08](.mathlib-quality/overview/mathlibable/MvPolynomial.kroneckerExp_apply.md) `MvPolynomial.kroneckerExp_apply` · [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:95](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L95)<br>
  Use `Finsupp.weight_eq_sum` at `Wronskian.lean` 103 and 114, then remove `kroneckerExp_apply` from the export at `Roth/GenWronskian.lean` 19.

#### Inline a composition · NO-composable-from-mathlib (7)

- [H07](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseCoeff_single_left.md) `MvPolynomial.hasseCoeff_single_left` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:82](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L82)<br>
  Add `hasseCoeff` to the four simp calls at lines 225, 231, 318 and 329 if omitting the coefficient API’s standalone rule.
- [H13](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseDeriv_zero_apply.md) `MvPolynomial.hasseDeriv_zero_apply` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:153](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L153)<br>
  Inline the pointwise proof into `hasseDeriv_zero` at line 160 and keep the map identity as the public simp rule.
- [P01](.mathlib-quality/overview/mathlibable/Matrix.det_eq_zero_of_not_linearIndependent.md) `Matrix.det_eq_zero_of_not_linearIndependent` · [ForMathlib/RingTheory/Polynomial/Wronskian.lean:33](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L33)<br>
  Inline the checked column argument at `Polynomial/Wronskian.lean:143` and `MvPolynomial/Wronskian.lean:78`, then remove the domain wrapper at `Polynomial/Wronskian.lean:33`.
- [P10](.mathlib-quality/overview/mathlibable/Polynomial.hasseWronskian_eq_zero_of_not_linearIndependent.md) `Polynomial.hasseWronskian_eq_zero_of_not_linearIndependent` · [ForMathlib/RingTheory/Polynomial/Wronskian.lean:141](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L141)<br>
  Inline the checked proof in the reverse direction of `Polynomial.hasseWronskian_eq_zero_iff` at line 218 and consider the regular-coefficient extension separately.
- [M01](.mathlib-quality/overview/mathlibable/Matrix.det_sum_rows.md) `Matrix.det_sum_rows` · [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:39](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L39)<br>
  Inline `map_sum_finset` on `detRowAlternating` in `MvPolynomial/Wronskian.lean` lines 237–238 and remove `Matrix.det_sum_rows`.
- [M05](.mathlib-quality/overview/mathlibable/MvPolynomial.genWronskian_eq_zero_of_not_linearIndependent.md) `MvPolynomial.genWronskian_eq_zero_of_not_linearIndependent` · [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:75](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L75)<br>
  Inline the column argument at `MvPolynomial/Wronskian.lean` 288 and consider a separate result about regular determinants over rings with zero divisors.
- [M09](.mathlib-quality/overview/mathlibable/MvPolynomial.kroneckerSubst_monomial.md) `MvPolynomial.kroneckerSubst_monomial` · [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:101](ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L101)<br>
  Drop the positional wrapper and use the weighted simp rule with M06, or inline the verified calculation at `Wronskian.lean` 131.

#### Open questions · BORDERLINE-needs-human (8)

- [H01](.mathlib-quality/overview/mathlibable/MvPolynomial.hasseCoeff.md) `MvPolynomial.hasseCoeff` · [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean:48](ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L48)<br>
  Keep `MvPolynomial.hasseCoeff d k` with the first Hasse submission. Its argument order matches the derivative. Consider a separate `Finsupp.choose k d` only if a second application needs it.
- [T08](.mathlib-quality/overview/mathlibable/MvPolynomial.coeff_taylor_X_map_C.md) `MvPolynomial.coeff_taylor_X_map_C` · [ForMathlib/Algebra/MvPolynomial/Taylor.lean:60](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L60)<br>
  Expose the `aeval` specialization beside `coeff_aeval_X_add_C`. Defer the second spelling via `taylor` and `map C` until a caller needs it.
- [T09](.mathlib-quality/overview/mathlibable/MvPolynomial.eval_taylor.md) `MvPolynomial.eval_taylor` · [ForMathlib/Algebra/MvPolynomial/Taylor.lean:64](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L64)<br>
  Defer the standalone lemma. If univariate API parity takes priority, start with the checked `eval₂_taylor` and specialize.
- [T12](.mathlib-quality/overview/mathlibable/MvPolynomial.taylor_map.md) `MvPolynomial.taylor_map` · [ForMathlib/Algebra/MvPolynomial/Taylor.lean:76](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L76)<br>
  Use the reverse direction `map_taylor` if this compatibility lemma is included. It matches `Polynomial.map_taylor` and can start from any mapped translation.
- [T13](.mathlib-quality/overview/mathlibable/MvPolynomial.taylor_rename.md) `MvPolynomial.taylor_rename` · [ForMathlib/Algebra/MvPolynomial/Taylor.lean:80](ForMathlib/Algebra/MvPolynomial/Taylor.lean#L80)<br>
  Keep `taylor_rename` with the Taylor API. Its output exposes the renaming needed at [Roth/Index.lean:202](Roth/Index.lean#L202).
- [P02](.mathlib-quality/overview/mathlibable/linearIndependent_update_sub_smul_iff.md) `linearIndependent_update_sub_smul_iff` · [ForMathlib/RingTheory/Polynomial/Wronskian.lean:42](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L42)<br>
  Keep the single-column conversion local to the two Wronskian arguments. Consider the cancellative-semiring extension independently of the update notation.
- [P06](.mathlib-quality/overview/mathlibable/Polynomial.hasseWronskian_fin_two.md) `Polynomial.hasseWronskian_fin_two` · [ForMathlib/RingTheory/Polynomial/Wronskian.lean:96](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L96)<br>
  Include the pair simplification with P05. Add `wronskian_map` at the same time so the simplifications of mapped pairs agree.
- [P07](.mathlib-quality/overview/mathlibable/Polynomial.hasseWronskian_map.md) `Polynomial.hasseWronskian_map` · [ForMathlib/RingTheory/Polynomial/Wronskian.lean:102](ForMathlib/RingTheory/Polynomial/Wronskian.lean#L102)<br>
  Keep the family mapping rule with P05 and the binary rule from P06. The fraction-field proof then uses one rewrite.
