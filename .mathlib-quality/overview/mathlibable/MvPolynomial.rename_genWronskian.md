# `MvPolynomial.rename_genWronskian`

[Inventory M04](../../../PROJECT_OVERVIEW.md#m04) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [General row indices](../evidence/ForMathlib/Checks.lean#L107-L126)

## Baseline · Phase 0

[ForMathlib/RingTheory/MvPolynomial/Wronskian.lean:68](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L68) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. Kronecker substitution and a chain rule give a nonzero generalized Wronskian with bounded derivative orders.

## Statement · Phase 1

An injective renaming carries the generalized Wronskian to the Wronskian with renamed polynomials and transported multi-indices. An injection of variable sets, a commutative coefficient ring and a finite family with prescribed derivative rows.

```lean
∀ {σ : Type u_1} {l : ℕ} {R : Type u_2} {τ : Type u_3} [CommRing R] {f : σ → τ}, Function.Injective f → ∀ (D : Fin l → σ →₀ ℕ) (φ : Fin l → MvPolynomial σ R), (MvPolynomial.rename f) (MvPolynomial.genWronskian D φ) = MvPolynomial.genWronskian (fun μ ↦ Finsupp.mapDomain f (D μ)) fun ν ↦ (MvPolynomial.rename f) (φ ν)
```

Use `AlgHom.map_det` to rename the entries individually and `hasseDeriv_rename` to transport each derivative.

## Preliminary checks · Phase 2

1 body line. The one-line definition test does not apply.

**SMALL** · The entrywise calculation uses the project's higher derivative renaming theorem.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `generalized Wronskian multivariate polynomials change of variables relabelling partial derivatives multi-indices` | [Definition 2.23](https://pure.mpg.de/rest/items/item_3634762_1/component/file_3634763/content#page=11) indexes Wronskian rows by multi-indices. |
| General | `Hasse derivatives multivariate polynomial linear change of variables substitution chain rule multi-indices` | [Salame, §2.2](https://www.math.tau.ac.il/~amnon/Students/roie.salame.pdf#page=10) gives the multivariate Taylor coefficient convention. |
| Aliases | `Wronskian determinant reindex permutation variables coordinate embedding generalized partial derivatives` | [IMPA notes](https://library.impa.br/cbm/25CBM/25CBM_10.pdf#page=25) discuss higher Wronskians, without this renaming rule. |
| nLab | `site:ncatlab.org generalized Wronskians multivariate polynomial changes of coordinates` | [nLab](https://ncatlab.org/nlab/show/Wronskian) treats ordinary derivatives. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) generalized Wronskians multivariate polynomial changes of coordinates` | The multivariate reference request concerns independence, with no matching transport statement found. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 generalized Wronskians multivariate polynomial changes of coordinates` | [Some Remarks on Hessians and Wronskians (2026)](https://arxiv.org/abs/2607.12162) studies complex bivariate forms. |
| Local | `clean.tex` | `variables` and `Wronskian` at 206–210, 396–408 use derivative rows on the first variables inside a larger ring. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | Variable injections use polynomial algebra alone without schemes or higher categories. |

Under a coordinate injection the Taylor monomial identifying each derivative remains distinct. A collision can combine coefficients.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `σ`, `τ`, `f` | Arbitrary variable sets and renaming. The target may add unused variables. |
| `hf` | Necessary for the unrestricted family identity over nontrivial rings. If distinct x,y map to one variable, take the singleton Xᵧ and order one at x. The left side is zero and the right side one. Verified in `M04Injective.lean`. |
| `R`, `D`, `φ` | The signed determinant needs a commutative ring. Each prescribed order moves with the polynomial variables. |
| `l` | Only finite common matrix labels are needed. |

**STRICTLY NARROWER** · [Compiled finite-label version](../evidence/ForMathlib/Checks.lean#L118) keeps the same proof and specializes to `Fin l`.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Fintype and DecidableEq match Matrix.det. |
| 2 Filters | No limits. |
| 3 Universal property | No universal construction. |
| 4 Substructures | Subtype inclusion uses the same injection rule. |
| 5 Scalars | The coefficient ring is fixed, so AlgHom suffices. |
| 6 Categories | No categorical input. |
| 7 Index | Generalize labels independently of variable sets. |
| 8 Witness | One genWronskian unfolding. AlgHom.map_det covers arbitrary matrices. Entry transport uses hasseDeriv_rename hf once. |
| 9 Guard | Injectivity concerns variable names, unrelated to reindexing rows. Merging names can change the selected Taylor coefficient. |

**MODERN-IDIOM** · Arbitrary finite labels let users apply `AlgHom.map_det` and the named rule without choosing an enumeration.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Move rename through the determinant and transport each derivative. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | AlgHom.map_det and the multivariate hasseDeriv_rename. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Injectively renaming polynomial variables transports the generalized Wronskian by renaming the polynomials and pushing forward the derivative multi-indices` | `MvPolynomial.pderiv_rename`, `wittStructureInt_rename`, `MvPolynomial.killCompl_rename_app`, `Polynomial.wronskianBilin_apply` |
| Lean Finder v4.28 | `An algebra homomorphism on multivariable polynomials that commutes with the chosen higher partial derivatives transports the determinant on any finite label type` | `Algebra.SubmersivePresentation.map_jacobianOfHasCoeffs`, `Algebra.PreSubmersivePresentation.jacobian`, `Algebra.PreSubmersivePresentation.jacobian_eq_det_aevalDifferential`, `Algebra.Norm.Transitivity.eval_zero_comp_det` |
| Loogle | `Matrix.det, MvPolynomial.rename` | No result |
| LeanSearch | `Injectively renaming polynomial variables transports the generalized Wronskian by renaming the polynomials and pushing forward the derivative multi-indices` | `Polynomial.wronskian`, `MvPolynomial.rename_hsymm`, `MvPolynomial.pderiv_rename`, `MvPolynomial.rename` |
| LeanSearch | `An algebra homomorphism on multivariable polynomials that commutes with the chosen higher partial derivatives transports the determinant on any finite label type` | `RingHom.map_det`, `AlgHom.map_det`, `MvPolynomial.pderiv_map`, `MvPolynomial.mkDerivation` |
| Local source (symbol index warming) | `pderiv_rename` | `MvPolynomial.pderiv_rename` |
| Pinned tree `rg` | `rename_genWronskian\|wronskian_rename\|AlgHom.map_det\|hasseDeriv_rename\|pderiv_rename\|rename_pderiv\|rename_monomial\|mapDomain_apply_of_injective` | LinearAlgebra/Matrix/Determinant/Basic.lean 326 transports determinants. Algebra/MvPolynomial/PDeriv.lean 143 handles only first order. |



Loogle confirmed `AlgHom.map_det` for `Matrix.det, AlgHom.mapMatrix` and `MvPolynomial.pderiv_rename` for `MvPolynomial.rename, MvPolynomial.pderiv`.

**Phase 5.5** · Canonical rewrite from a renamed determinant to transported rows. No redundant arguments. **RESTATE-BEFORE-SHIP** for labels.

## Call sites · Phase 6

Direct same-file users include `MvPolynomial.exists_genWronskian_ne_zero`.

1 reference across 1 other file, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/GenWronskian.lean:18](../../../Roth/GenWronskian.lean#L18) | Export · `export MvPolynomial (genWronskian map_genWronskian rename_genWronskian kroneckerSubst` |
| [Roth/Separation.lean:286](../../../Roth/Separation.lean#L286) | `Roth.det_hasseDeriv_separated` · `rw [rename_genWronskian (Option.some_injective τ), genWronskian, wronskian,` |

Line 279 lifts from a subtype of finitely many variables. Separation.lean 286 uses `Option.some`. Searching both trees for renamed Wronskians, `AlgHom.map_det` and `hasseDeriv_rename` found no repeated proof.

**NOT-COMPOSABLE** · `AlgHom.map_det` and `Matrix.map` leave the entry identity. Neither `MvPolynomial.pderiv_rename` for a single partial derivative nor `MvPolynomial.rename_monomial` covers all Hasse orders. The local theorem at HasseDeriv.lean 176 supplies the key step.

## Verdict · YES-but-generalise-first

**MODERN-IDIOM · CHEAP** · Bundle with M02 and M03. Within `MvPolynomial` use

```lean
theorem rename_genWronskian {σ τ ι R : Type*} [CommRing R]
    [Fintype ι] [DecidableEq ι] {f : σ → τ} (hf : Function.Injective f)
    (D : ι → σ →₀ ℕ) (φ : ι → MvPolynomial σ R) :
    rename f (genWronskian D φ) =
      genWronskian (fun i ↦ (D i).mapDomain f) fun j ↦ rename f (φ j)
```

Run `$mathlib-quality-for-codex:generalise MvPolynomial.rename_genWronskian` before submission.
