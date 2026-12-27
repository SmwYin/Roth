# ForMathlib cleanup and generalisation

The [overview](../../../PROJECT_OVERVIEW.md) reviewed the four implementation files at `640de52b` on branch `sam`. All 90 original declarations have a [source index](Index.md). The index follows the original IDs even where the code moved. It records the 33 generalisations, 18 results kept with their parent APIs, 10 reuse or composition recommendations, 21 prefiltered items and eight original upstream choices. All eight choices are settled.

Both libraries build, the [regression checks](Regression.lean) pass and the [performance sweep](Performance.md) has no declaration over budget. No dependency, toolchain, upstream repository or publication state changed.

## Changes by dependency

1. The [multi-index binomial coefficient](../../../ForMathlib/Data/Nat/Choose/Finsupp.lean) and nine lemmas now stand alone. They allow arbitrary residual exponents and derive the degree bound from [Vandermonde’s identity](../../../ForMathlib/Data/Nat/Choose.lean). The [Hasse derivative](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean) uses this API for coefficient calculations. It supports vanishing tests, a single surviving Leibniz summand and a two-factor product rule. [Separation](../../../Roth/Separation.lean) uses the two-factor rule directly.
2. [Taylor expansion](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean) preserves maximal coefficients, zero reflection and partial degrees over commutative semirings. The corresponding base-change tests characterize when the coefficient map reflects zero. The [monomial order results](../../../ForMathlib/RingTheory/MvPolynomial/Taylor.lean) give invariance of the leading exponent, coefficient and term. Inverse shifts and the bounded-degree equivalence use rings.
3. [Polynomial degree bounds](../../../ForMathlib/Algebra/Polynomial/Degree.lean), [alternating maps and regular determinants](../../../ForMathlib/LinearAlgebra/Determinant.lean) and [Vandermonde identities](../../../ForMathlib/LinearAlgebra/Vandermonde.lean) support the [univariate Wronskian](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean) independently. Multiplication by row factorials works without division. The unbounded characteristic-zero criterion follows from a bounded theorem with injective natural casts.
4. [Positional weights](../../../ForMathlib/Data/Finsupp/Weight.lean), [weighted substitution](../../../ForMathlib/Algebra/MvPolynomial/WeightedSubst.lean) and [Kronecker substitution](../../../ForMathlib/Algebra/MvPolynomial/Kronecker.lean) separate the choice of encoding from the polynomial map. Collisions add coefficients. An isolated weight recovers one coefficient. Injectivity on a common support set preserves independence. [Roth.diag](../../../Roth/CoeffNorm.lean) uses weight one.
5. The [derivation rule](../../../ForMathlib/Algebra/MvPolynomial/PDeriv.lean) allows a module target. The [uniform Hasse chain rule](../../../ForMathlib/Algebra/MvPolynomial/HasseChainRule.lean) over commutative semirings needs only finitely many nonconstant images. In the [generalized Wronskian](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean) transfer proof one can truncate any substitution to the variables occurring in the family. Both [Separation](../../../Roth/Separation.lean) and [Theta](../../../Roth/Theta.lean) now reuse entrywise determinant transport.

The characteristic-`p` test requires a strict degree bound. In the multivariate case the bound concerns the **substituted** polynomials, and the substitution must be injective on the span. These are sufficient hypotheses. The regression file proves that over `ZMod 2` the independent pair `1, X²` already has zero Hasse Wronskian.

## Import and API migration

| Former name or call | Current use |
|---|---|
| `linearIndependent_update_sub_smul_iff` | Private to the univariate Wronskian proof. Use mathlib’s `linearIndependent_add_smul_iff` with `Pi.single j (-c)` or [`Roth.linearIndependent_update_sub_smul`](../../../Roth/Wronskian.lean#L33) for preservation. |
| `Matrix.det_eq_zero_of_not_linearIndependent` | Use `Matrix.det_notMem_nonZeroDivisors_of_not_linearIndependent` and simplify in a domain, or use the regular scalar differences theorem. The old wrapper is removed. |
| `Matrix.det_sum_rows` | Apply `Matrix.detRowAlternating.toMultilinearMap.map_sum_finset`. This also permits row-dependent index types. |
| `MvPolynomial.kroneckerExp_apply` and its `Roth` export | Expand `Finsupp.weight (kroneckerWeights σ k)` with `Finsupp.weight_eq_sum`. The expansion wrapper is removed. |
| `MvPolynomial.hasseCoeff d k` | Use [`Finsupp.choose k d`](../../../ForMathlib/Data/Nat/Choose/Finsupp.lean#L27) or `k.choose d`. The upper index comes first. The [index](Index.md#hasse-derivatives) maps all nine lemma names. |
| `hasseCoeff_eq_prod`, `hasseCoeff_single_add`, `hasseCoeff_mul_hasseCoeff`, `hasseDeriv_zero_apply` | Import [Roth.HasseDeriv](../../../Roth/HasseDeriv.lean) for these specializations in the original namespace. |
| `kroneckerExp`, `kroneckerSubst_monomial`, `exists_hasseDeriv_kroneckerSubst_eq_sum` | Import [Roth.GenWronskian](../../../Roth/GenWronskian.lean). These spellings and their Roth exports remain available there. |
| `genWronskian (l := l)` and the map, rename and dependence rules | Let Lean infer the label type or specify `(ι := Fin l)`. The generalized definition has a third universe and uses `[Fintype ι] [DecidableEq ι]`. Check fully explicit applications. |
| `MvPolynomial.coeff_taylor_X_map_C` | Use `coeff_aeval_X_add_C_X` with `eval₂_map`. The Taylor spelling is now a [regression example](Regression.lean#L25). |
| `MvPolynomial.taylor_map` | Use `← map_taylor` for the old rewrite. The forward simp rule now agrees with `Polynomial.map_taylor`. |
| Named Taylor parameters | `degreeOf_taylor` and `taylor_eq_zero_iff` still accept `(A := …)`. Both now work over semirings. |

Of the original 86 public names, 67 remain available through `import ForMathlib` and seven more through Roth. Six original names moved to the `Finsupp.choose` API, four were removed, one became private and one was renamed with the equality reversed. Probes using `#check @…` verified all 67 and all 74 respectively, plus the 14 explicit exports in the two Wronskian adapters. Name availability does not guarantee unchanged explicit argument order or instance arguments for external code.

## Cleanup scope and gates

**Baseline and audit, phases 0–2.** Lean v4.34.0, mathlib `5ed2965256`. The initial `lake build` passed all 2,621 jobs. Lean LSP returned no diagnostics on the four original files. The initial seven definitions, 90 declarations, public exports, dependency graph and callers were taken from the completed overview. The cleanup used four single-declaration Mode A passes. The rest of the implementation followed the statement-level recommendations and a cross-file simplification pass. These counts distinguish the focused proof reviews from the broader API work.

**File work, phase 3.** The [umbrella](../../../ForMathlib.lean) exports the 15 implementation modules. The polynomial degree, binomial, determinant, weight and chain rule results can be imported independently of Roth. Module documentation records the hypotheses and intended use. No profiling or heartbeat options occur in production sources.

**Per-declaration cleanup, phase 4.** Each linked review records one proof, its audit, tested alternatives, local diff and gates. Line numbers, file sizes and blob IDs there refer to the individual handoff before later moves. The [index](Index.md) links to the final locations.

| Unit | Proof change | Proof lines | Final elapsed | Checklist |
|---|---|---:|---:|---|
| [H05](H05.md) | Detect a zero product with the Finsupp API | 2 → 1 | 67 ms | ✓ |
| [T17](T17.md) | Choose a maximal support exponent directly | 4 → 3 | 17 ms | ✓ |
| [P09](P09.md) | Apply the alternating span lemma at the negative scalar | 4 → 3 | 20 ms | ✓ |
| [M18](M18.md) | Apply multilinearity and simplify in one step | 7 → 4 | 83 ms | ✓ |

Additional generalisation records cover [P03](P03.md), [P04](P04.md), [M10](M10.md) and [M16](M16.md). The original [per-declaration reviews](../../overview/mathlibable/) and [compiled probes](../../overview/evidence/ForMathlib/) provide the statement analysis for the other entries. The optional external mathematics assistant was unavailable. Local Lean verification is independent of that service.

**Refactoring, phase 5a.** The four focused passes preserved their mathematical statements. Subsequent changes restored the original Taylor parameter name, moved the polynomial product and degree lemmas, and reused the determinant identity at three downstream sites. H06 and H07 stay as simp lemmas per Part 7 of the overview. P10 and M05 now follow from shared regularity arguments and cover `NoZeroDivisors`. This retains the existing callable forms while eliminating the two duplicate dependence arguments.

**Renames, phase 5b.** The deduplicated cleanup queue was empty. No pending entries were added to `renames.jsonl`. The migration table documents the separate overview-driven changes.

**Verification, phase 6.** All final checks below passed. The initial Roth axiom probe overlapped a rebuild of `Roth.Main`. The successful results come from a fresh run after the build finished.

| Gate | Final evidence |
|---|---|
| Module and project builds | `lake build ForMathlib Roth` and `lake build` each completed 2,634 jobs, exit 0. |
| Lean diagnostics | The original 20 files had no diagnostics. All six files touched by H01, including the new module, returned complete LSP responses with no messages. The two Wronskian files and standalone semiring candidate also passed without diagnostics. |
| Definition and theorem protection | The focused edits were proof-only apart from comments, whitespace and the restored parameter name. The [index](Index.md) records the intentional generalisations and replacements separately. |
| Caller compatibility | Both libraries, the updated overview checks and all 23 regression examples compiled. The tests check unequal multi-indices in both orders, a monomial derivative, the absence of the former public P02 name and the retained Roth implication. |
| Axiom audit | `#print axioms` for 155 public ForMathlib declarations, eight adapters, `Roth.roth`, `Roth.roth_rat` and `Roth.roth_of_isIntegral` reported only `propext`, `Classical.choice` and `Quot.sound`. |
| Source hygiene | No new axioms, placeholders, unsafe declarations, native decision procedures or debugging options in the touched libraries. Scoped whitespace checks passed. |

**Simplify, phase 6.5 — ISSUES-FOUND-AND-FIXED.** Independent review identified repeated computations. The final code shares a torsion-free algebra lemma for regular coefficients, reuses the weight independence equivalence and degree preservation, and applies determinant transport in both downstream files. The small-base weight case and the two-factor product proof use direct extensionality and arithmetic. No outstanding decomposition or simplification flags.

**Buzz, phase 6.6 — FAST-BOARD.** The [measurements](Performance.md) cover 180 declarations. The maximum was 276 ms against a 1,000 ms budget. No heartbeat raises or performance deferrals.

**Line totals.** Focused proof bodies went from 17 to 11 lines. The library including its umbrella went from 1,006 to 1,939 lines as the generalized results were added. H01 brought the total to 1,957 lines. The new file adds 99 lines and the umbrella adds one, while the derivative file shrinks by 82. Across the six changed Roth files the total went from 1,648 to 1,679 lines, including two lines added to preserve the original Wronskian interface. The separate candidate is outside both libraries.

## Human decisions

**Settled for submission.** T08 keeps just the generic-point lemma in the library. T09 provides `eval₂_taylor` with `eval_taylor` as its specialization, used by `eval_add_sum_of_subset`. T12 adopts `@[simp] map_taylor`. T13 keeps `taylor_rename` for [Roth.Index](../../../Roth/Index.lean#L202). P06 and P07 keep the binary, mapped binary and mapped family simp lemmas together. No upstream submission or maintainer contact was made.

**H01 settled.** [`Finsupp.choose`](../../../ForMathlib/Data/Nat/Choose/Finsupp.lean#L27) is the sole public definition. The [equivalence test](../../overview/evidence/MvPolynomial.hasseCoeff/restate_finsupp_choose.lean) verifies the parameter swap by reflexivity. The [divided power calculation](H01.lean) now imports the coefficient module directly and uses the same operation without importing Hasse derivatives.

**P02 settled.** The [original elimination argument](../../references/clean.tex#L174) uses invertible column operations. The [private equivalence](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L38) supplies the preservation step in [elimination](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L203). The [Roth implication](../../../Roth/Wronskian.lean#L33) specializes [linearIndependent_add_smul_iff](https://leanprover-community.github.io/mathlib4_docs/Mathlib/LinearAlgebra/LinearIndependent/Defs.html#linearIndependent_add_smul_iff) directly. The [independent mathlib PR candidate](../../candidates/linearIndependent_add_smul_iff/README.md) includes the semiring generalisation, a two-coordinate necessity proof and a patch against the pinned revision.

## Reproduce

The original overview Markdown remains a baseline snapshot. Its evidence files `Checks.lean` and `Risks.lean` were adjusted to use the new API, including the moved adapter, scratch declaration names, simp behavior and generalized universes. `Checks.lean` retains the original line numbering. Run the following from the project root.

```sh
lake build ForMathlib Roth
lake build
lake env lean .mathlib-quality/cleanup/ForMathlib/Regression.lean
git -C .lake/packages/mathlib apply --check "$PWD/.mathlib-quality/candidates/linearIndependent_add_smul_iff/mathlib.patch"
lake build Mathlib.Algebra.MvPolynomial.Monad Mathlib.RingTheory.DividedPowerAlgebra.Init
lake env lean .mathlib-quality/cleanup/ForMathlib/H01.lean
lake env lean .mathlib-quality/overview/evidence/MvPolynomial.hasseCoeff/restate_finsupp_choose.lean
lake env lean .mathlib-quality/overview/evidence/MvPolynomial.taylor_map/variants.lean
lake env lean .mathlib-quality/overview/evidence/ForMathlib/Checks.lean
lake env lean .mathlib-quality/overview/evidence/ForMathlib/Derivation.lean
lake env lean .mathlib-quality/overview/evidence/ForMathlib/Risks.lean
git diff --check -- ForMathlib.lean ForMathlib Roth
```
