# `Polynomial.hasseWronskian_eq_zero_iff`

[Inventory P15](../../../PROJECT_OVERVIEW.md#p15) · [Action plan](../../../PROJECT_OVERVIEW.md#recommended-action-plan) · [Elimination, localization and characteristic p](../evidence/ForMathlib/Checks.lean#L285-L332)

## Baseline · Phase 0

[ForMathlib/RingTheory/Polynomial/Wronskian.lean:215](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L215) · public theorem · Roth `640de52b` · Lean and mathlib v4.34.0

`lake build ForMathlib Roth` passed. Lean resolved the declaration and its axiom check found no `sorryAx`. The determinant of the first Hasse derivatives detects dependence over characteristic-zero domains.

## Statement · Phase 1

The Hasse Wronskian vanishes exactly when the polynomials are linearly dependent over the coefficient ring. The family is indexed by a finite ordinal and the coefficient ring is an integral domain of characteristic zero.

```lean
∀ {l : ℕ} {R : Type u_1} [CommRing R] [IsDomain R] [CharZero R] {φ : Fin l → Polynomial R}, Polynomial.hasseWronskian φ = 0 ↔ ¬LinearIndependent R φ
```

Take the contrapositive of `hasseWronskian_ne_zero_of_linearIndependent` and pair it with `hasseWronskian_eq_zero_of_not_linearIndependent`.

## Preliminary checks · Phase 2

2 body lines. The one-line definition test does not apply.

**SMALL** · Both implications are local mathematical results.

## Literature · Phase 3

| Channel | Query | Assessment |
|---|---|---|
| Specific | `Wronskian criterion for polynomials zero if and only if linearly dependent characteristic zero Bostan Dumas` | [Bostan and Dumas, Theorem 2](https://specfun.inria.fr/bostan/publications/BoDu09.pdf#page=2) treat ordinary Wronskians in characteristic zero, including polynomials via formal series. |
| General | `Wronskian criterion polynomials linear independence degree less than characteristic finite field Hasse derivatives zero iff` | [Guruswami and Kopparty, Lemma 10](https://sites.math.rutgers.edu/~sk1233/subspace-designs.pdf#page=7) give the equivalence for degrees below m below the characteristic, with Hasse normalization explained. |
| Aliases | `polynomial Hasse Wronskian vanishes equivalence linearly independent modulo degree characteristic Guruswami Kopparty` | [Theorem 9.2](https://www.imsc.res.in/xmlui/bitstream/handle/123456789/408/HBNI%20Th122.pdf?isAllowed=y&sequence=1#page=92) also compares the two derivatives under a degree bound. |
| nLab | `site:ncatlab.org zero Wronskian polynomial criterion linearly dependent characteristic` | [nLab](https://ncatlab.org/nlab/show/Wronskian) concerns ordinary Wronskians. |
| MO/MSE | `(site:mathoverflow.net OR site:math.stackexchange.com) zero Wronskian polynomial criterion linearly dependent characteristic` | ODE discussions give no stronger criterion for polynomial families. |
| Recent arXiv | `site:arxiv.org after:2021-12-25 zero Wronskian polynomial criterion linearly dependent characteristic` | [Karp, revised 2023](https://arxiv.org/abs/2110.02301) uses Wronskians of real polynomial spaces. |
| Local | `clean.tex` | `Wronskian` and `linearly dependent` at 159–174 give precisely the normalized equivalence over ℚ. |
| ChatGPT | Unavailable | No `ask_chatgpt_math` connection. |
| nCatLab and Stacks | N/A | No categorical inputs or scheme theory in the finite determinant criterion. |

The common domain formulation below includes both field regimes and permits m equal to the characteristic.

## Generality and essentiality · Phases 4 and 5.5c

| Parameter | Role and necessity |
|---|---|
| `l`, `φ` | Arbitrary tuple. For the empty family the determinant is one and independence holds. |
| `R`, `CommRing`, `IsDomain` | A nonzero zero divisor as a constant singleton over ℤ × ℤ gives dependence with nonzero Wronskian even in characteristic zero. |
| `CharZero` | Only vanishing ⇒ dependence needs the restriction. In characteristic p, `1, X^p` are independent with zero Wronskian. P10 needs no degree bound. |

**STRICTLY NARROWER THAN STANDARD** · [Compiled bounded equivalence](../evidence/ForMathlib/Checks.lean#L311) transfers P14 through the fraction field and keeps P10 unchanged. In characteristic zero use one plus the supremum of all degrees and `Nat.cast_injective.injOn`.

| Modern idiom | Assessment |
|---|---|
| 1 Instances | Retain the domain, restrict cast injectivity to the needed interval. |
| 2 Filters | No limits. |
| 3 Universal property | No universal construction. |
| 4 Substructures | No subobject. |
| 5 Scalars | CharP.natCast_injOn_Iio provides the local bound. |
| 6 Categories | No category. |
| 7 Index | Fin l fixes consecutive orders. |
| 8 Witness | Zero standalone hasseWronskian occurrences and two specialized implications. Abstract packaging reduces to imp_not_comm and Iff.intro. |
| 9 Guard | Same normalized determinant and coefficient-linear dependence. Changing the scalar field to rational functions would change the test. |

**MODERN-IDIOM** · `Set.InjOn` enables the [compiled characteristic-p specialization](../evidence/ForMathlib/Checks.lean#L327).

| Strategy | Assessment |
|---|---|
| Topology | Finite algebraic operations. No convergence argument. |
| Algebra | Package complementary implications as a rewrite rule. |
| Analysis | No estimates on limits or analytic derivatives. |
| Categories | No categorical construction needed. |
| Helpers | P10, P14 and imp_not_comm. |

**MATHLIB-IDIOMATIC**. The theorem introduces no instance or definition to check for diamonds.

## Mathlib · Phase 5


| Method | Query | Top matches on this run |
|---|---|---|
| Lean Finder v4.28 | `The Hasse Wronskian of a finite family of polynomials over an integral domain of characteristic zero vanishes if and only if the polynomials are linearly dependent` | `IsCoprime.wronskian_eq_zero_iff`, `Polynomial.wronskian_self_eq_zero`, `Algebra.discr_zero_of_not_linearIndependent`, `Polynomial.wronskian_zero_right` |
| Lean Finder v4.28 | `A family of polynomials of degrees smaller than a bound on which the natural cast is injective is linearly independent over the domain if and only if its Wronskian is nonzero` | `Polynomial.Sequence.linearIndependent`, `bernsteinPolynomial.linearIndependent_aux`, `Polynomial.natDegree_wronskian_lt_add`, `bernsteinPolynomial.linearIndependent` |
| Loogle | `Polynomial.wronskian, _ = 0 ↔ _` | `IsCoprime.wronskian_eq_zero_iff` |
| LeanSearch | `The Hasse Wronskian of a finite family of polynomials over an integral domain of characteristic zero vanishes if and only if the polynomials are linearly dependent` | `Polynomial.wronskian`, `Polynomial.wronskianBilin`, `Polynomial.hasseDeriv`, `IsCoprime.wronskian_eq_zero_iff` |
| LeanSearch | `A family of polynomials of degrees smaller than a bound on which the natural cast is injective is linearly independent over the domain if and only if its Wronskian is nonzero` | `Polynomial.wronskian`, `LinearIndepOn.injOn`, `linearIndepOn_iff_image`, `IsCoprime.wronskian_eq_zero_iff` |
| Local source (symbol index warming) | `wronskian_eq_zero_iff` | `IsCoprime.wronskian_eq_zero_iff`, `Polynomial._root_.IsCoprime.wronskian_eq_zero_iff` |
| Pinned tree `rg` | `hasseWronskian\|[wW]ronskian.*iff\|iff.*[wW]ronskian\|det_eq_zero_iff_.*[lL]inearIndependent\|natCast_injOn_Iio` | RingTheory/Polynomial/Wronskian.lean 125 tests coprime pairs for vanishing derivatives. Algebra/CharP/Basic.lean 59 gives the cast hypothesis. |



Additional Loogle checks returned `Matrix.det_gram_ne_zero_iff_linearIndependent` for `Matrix.det, LinearIndependent, _ ↔ _` and nothing for `Set.InjOn, Polynomial.hasseDeriv`.

**Phase 5.5** · Canonical equality-to-zero orientation and implicit family. No superfluous arguments. **RESTATE-BEFORE-SHIP** with the local cast bound.

## Call sites · Phase 6

No same-file callers.

No callers in other files. Compatibility exports are marked separately.

| Caller | Use |
|---|---|
| None | Neither explicit references nor elaborated caller edges |

No repeated equivalence found by searching both trees for Wronskian vanishing, independence and `imp_not_comm`. The multivariate iff quantifies over row choices. Despite zero current callers, the named criterion supports rewriting either direction and its [checked generalization is used in weighted substitution](../evidence/ForMathlib/Checks.lean#L387).

**NOT-COMPOSABLE** · `Matrix.linearIndependent_cols_of_det_ne_zero` concerns polynomial-valued columns over R[X], leaving the converse for coefficient independence open. `IsCoprime.wronskian_eq_zero_iff` only handles two coprime inputs. Both ingredients of the short source proof are absent from mathlib.

## Verdict · YES-but-generalise-first

**LITERATURE-WEAKENING and MODERN-IDIOM · CHEAP** · This is the incremental cost after the moderate induction change in P14. Group them in the same submission.

```lean
theorem Polynomial.hasseWronskian_eq_zero_iff_of_bound
    {l B : ℕ} {R : Type*} [CommRing R] [IsDomain R] {φ : Fin l → R[X]}
    (hcast : Set.InjOn (Nat.cast : ℕ → R) (Set.Iio B))
    (hd : ∀ i, (φ i).natDegree < B) :
    Polynomial.hasseWronskian φ = 0 ↔ ¬ LinearIndependent R φ
```

Run `$mathlib-quality-for-codex:generalise Polynomial.hasseWronskian_eq_zero_iff` before submission.
