# `linearIndependent_update_sub_smul_iff`

[Inventory P02](../../../PROJECT_OVERVIEW.md#p02) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Cancellative semirings and recovery of one subtraction](../evidence/ForMathlib/Checks.lean#L782-L820)

## Baseline · Phase 0

[ForMathlib/RingTheory/Polynomial/Wronskian.lean:42](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L42) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The determinant of the first Hasse derivatives detects dependence over characteristic-zero domains.

## Statement · Phase 1

Subtracting a scalar multiple of one vector from another preserves and reflects linear independence. The family lies in a left module over a ring. The two indices are distinct and index equality is decidable.

```lean
∀ {R : Type u_1} {V : Type u_2} {ι : Type u_3} [Ring R] [AddCommGroup V] [Module R V] [DecidableEq ι] {φ : ι → V} {i j : ι}, i ≠ j → ∀ (c : R), LinearIndependent R (Function.update φ j (φ j - c • φ i)) ↔ LinearIndependent R φ
```

Apply `linearIndependent_add_smul_iff` with the coefficient function `Pi.single j (-c)`. Its value vanishes at the source index and changes only the target vector.

## Preliminary checks · Phase 2

4 body lines. The one-line definition test does not apply.

**SMALL** · The coefficient function encodes the sole changed entry.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `subtracting a scalar multiple of one vector from another preserves linear independence module over ring elementary operation` | [Ohio State notes](https://research.math.osu.edu/tgda/courses/math-4570/LectureNotes.pdf#page=13) start with real vector spaces. |
| General | `adding multiples of a fixed vector to a family of vectors preserves linear independence elementary shear all basis vectors modules ring` | [Schenck, Appendix A](https://sites.math.washington.edu/~billey/classes/applied.algebraic.geometry/references/schenck.pdf#page=151) gives module background. No simultaneous update located. |
| Aliases | `elementary transvection change basis free module ring linear independence column operations` | [Nebraska Math 818](https://www.math.unl.edu/~jkettinger2/818toc) lists adding a multiple of a distinct row over a commutative ring. |
| nLab | `site:ncatlab.org elementary transvection column operation linear independence module ring free basis` | [Free bases](https://ncatlab.org/nlab/show/basis%2Bof%2Ba%2Bfree%2Bmodule) require spanning, unnecessary here. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) elementary transvection column operation linear independence module ring free basis` | Row operations acting on all columns preserve their relations, a different action. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 elementary transvection column operation linear independence module ring free basis` | [Alonso García et al.](https://arxiv.org/pdf/2202.06595#page=10) construct a free basis. No update criterion located. |
| Stacks | `site:stacks.math.columbia.edu elementary transvection column operation linear independence module ring free basis` | [Stacks 0EBU](https://stacks.math.columbia.edu/tag/0EBU) concerns Frobenius and ideals. |
| Local | `clean.tex` | `column operations\|leading degrees\|change of basis`, lines 174–179, 197–204. Elimination over ℚ. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab | N/A | No higher categories. |

The standard operation changes one entry. P02 already allows infinite families over noncommutative rings. Searching `semiring cancellative column operations linear independence` gave [strong independence](https://www.atlantis-press.com/article/23530.pdf#page=3) with extra assumptions. The extension below is independent of that literature.

## Generality and essentiality · Phases 4 and 5.5c

| Argument | Role and necessity |
|---|---|
| R, Ring | Coefficients, including `-c`. No field or commutativity. |
| V, AddCommGroup, Module | Vector subtraction, scalar action and linear independence. |
| ι, DecidableEq | Arbitrary labels. Equality needed only to express the update. |
| φ, i, j, c | Family, source, target and multiplier. |
| i ≠ j | Otherwise c = 1 can kill an independent singleton. |

**MAXIMALLY GENERAL** for the usual subtractive operation. **STRICTLY NARROWER** than the simultaneous addition theorem.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Native modules. |
| 2 Filters | No limits. |
| 3 Universal property | Independence is injectivity of linear combination. |
| 4 Substructures | No span witness needed. |
| 5 Scalars | Cancellative semirings suffice for addition. |
| 6 Categories | No category needed. |
| 7 Index | Arbitrary indices. |
| 8 Witness | One Pi.single construction and one Pi.single_apply in proof, zero explicit update occurrences there. |
| 9 Guard | Boolean coefficients break unrestricted addition since e₁ + (e₂ + e₁) = e₂ + e₁. |

**Modern idiom available** for a separate extension. In `trials/P02Semiring.lean`, `lake env lean` passed cleanly for the simultaneous theorem under `[Semiring R] [IsCancelAdd R] [AddCommMonoid V] [Module R V]` and its recovery of P02. Adding offsets at i leaves the coefficient functional unchanged since c i = 0. Equal images force equal offsets and cancellation finishes. This needs a new proof since a shear of ℕ² need not be onto.

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Specialize the existing equivalence and simplify the function equality. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | Function.update_eq_iff avoids the manual index split. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `Updating one entry of a linearly independent family by subtracting a scalar multiple of a different vector preserves and reflects linear independence` | `LinearIndependent.pair_add_smul_left_iff`, `linearIndependent_add_smul_iff`, `LinearIndependent.pair_add_smul_right_iff`, `LinearIndependent.option` |
| Lean Finder v4.28 | `Adding arbitrary scalar multiples of one fixed vector to all the other vectors of a family preserves and reflects linear independence over rings` | `linearIndependent_add_smul_iff`, `LinearIndependent.pair_add_smul_right_iff`, `LinearIndependent.pair_add_smul_left_iff`, `LinearIndependent.pair_add_right_iff` |
| Loogle | `LinearIndependent, Function.update, _ ↔ _` | No result |
| LeanSearch | `Updating one entry of a linearly independent family by subtracting a scalar multiple of a different vector preserves and reflects linear independence` | `Submodule.span_range_update_sub_smul`, `LinearIndependent`, `LinearIndependent.pair_smul_iff`, `Submodule.span_range_update_add_smul` |
| LeanSearch | `Adding arbitrary scalar multiples of one fixed vector to all the other vectors of a family preserves and reflects linear independence over rings` | `LinearIndependent.pair_add_smul_right_iff`, `LinearIndependent.group_smul_iff`, `LinearIndependent.pair_add_smul_left_iff`, `LinearIndependent.group_smul` |
| Local source (symbol index warming) | `linearIndependent_update` | No result |
| Pinned tree `rg` | `linearIndependent.*update\|linearIndependent_add_smul_iff\|LinearIndependent\.update\|update_eq_(sub_add\|add)_single\|single_smul\|single_sub\|update_add_apply` | `LinearIndependent/Defs.lean:751` gives the ring shear. `LinearIndependent/Lemmas.lean:544` requires extra coefficient data for a one-way update. `Span/Defs.lean:640,652` covers span. |



Loogle `LinearIndependent, Function.update` and `LinearIndependent, HSMul.hSMul, HAdd.hAdd, _ ↔ _` confirmed those independence results. Lean Finder and LeanSearch on “simultaneous addition of scalar multiples of a fixed vector preserves linear independence over a cancellative semiring” returned the ring theorem. No exact update iff or semiring extension found.

**Phase 5.5** · Normal form OK, untouched family on the right as in `linearIndependent_add_smul_iff`. Syntax OK, both callers already have an update, while the coefficient-function form needs conversion. No superfluous arguments in the chosen form. **SHIP-AS-STATED** if retained.

## Call sites · Phase 6

Direct same-file users include `Polynomial.hasseWronskian_ne_zero_of_linearIndependent_field`.

1 reference across 1 other file, including implicit dependencies. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| [Roth/Wronskian.lean:36](../../../Roth/Wronskian.lean#L36) | `Roth.linearIndependent_update_sub_smul` · `(linearIndependent_update_sub_smul_iff h c).2 hφ` |

Both use `.2`. The same-file call at lines 191–192 uses the ratio of leading coefficients. Grepping `Roth` and `ForMathlib` for the theorem, `linearIndependent_add_smul_iff` and `update.*sub_smul` found no inline copy.

**COMPOSABLE, trivial simp case** · Mathlib-only `trials/P02.lean` passed with `lake env lean`.

```lean
  convert linearIndependent_add_smul_iff (v := φ) (c := Pi.single j (-c)) (i := i)
    (by simp [h]) using 2
  simp +contextual [Function.update_eq_iff, sub_eq_add_neg]
```

## Verdict · BORDERLINE-needs-human

The standard operation in Phase 3 has the full ring generality of Phase 4. Phase 5 supplies its mathematical content, but the function equality requires the Phase 6 simplification. The existing span companion makes a named update lemma plausible. I favor a local helper and separately weakening the existing shear theorem in `Mathlib/LinearAlgebra/LinearIndependent/Defs.lean`.

1. Is matching the span update API worth a public independence lemma despite the short conversion?

If yes, propose the update iff alongside `LinearIndependent.update`. Otherwise retain the checked conversion as a shared Wronskian helper. Rerun `$mathlib-quality-for-codex:mathlibable linearIndependent_update_sub_smul_iff` with that choice.
