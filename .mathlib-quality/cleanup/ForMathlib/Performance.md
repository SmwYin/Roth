# Elaboration measurements

The 1,000 ms budget applies to each declaration. This sweep includes all 164 declarations in the 15 implementation modules, the eight adapters and the eight changed declarations in the three other Roth files. Import time and the rest of Roth are excluded.

Lean v4.34.0 elaborated each file with the following options. All 21 files passed. The H01 follow-up measured the new coefficient module and refreshed the measurements for multivariate Hasse derivatives, Taylor expansion, `Roth.HasseDeriv` and `Roth.CoeffNorm`. The P02 follow-up refreshed the univariate Wronskian module and measured the Roth implication. The other timings are from the original sweep.

```sh
lake lean FILE.lean -- -DElab.async=false -Dprofiler=true -Dprofiler.threshold=100 -Dtrace.profiler=true -Dtrace.profiler.threshold=5
lake env lean -DElab.async=false -Dprofiler=true -Dprofiler.threshold=100 -Dtrace.profiler=true -Dtrace.profiler.threshold=5 ROTH_FILE.lean
```

Times are rounded wall-clock measurements from the outer `Elab.command` trace. The trace threshold is 5 ms. The table keeps the larger timing if a command appears twice. The dominant category is the longest recorded direct child. A missing child leaves the outer command as the category. These measurements include instrumentation overhead.

**FAST-BOARD**. The largest observed time was 276 ms. No measurement reached 750 ms, so no near-budget reruns or performance fixes were required. No heartbeat overrides were introduced or removed. No over-budget cases remain.

| File | In scope | Slowest declaration | ms | Longest stage |
|---|---:|---|---:|---|
| [ForMathlib/Algebra/MvPolynomial/HasseChainRule.lean](../../../ForMathlib/Algebra/MvPolynomial/HasseChainRule.lean) | 5 | [`exists_hasseDeriv_aeval_eq_sum_of_finite_nonconstant`](../../../ForMathlib/Algebra/MvPolynomial/HasseChainRule.lean#L80) | 276 | `Elab.definition.value` |
| [ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean) | 28 | [`coeff_aeval_X_add_C`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L199) | 223 | `Elab.definition.value` |
| [ForMathlib/Algebra/MvPolynomial/Kronecker.lean](../../../ForMathlib/Algebra/MvPolynomial/Kronecker.lean) | 7 | [`exists_linearIndependent_weightedSubst`](../../../ForMathlib/Algebra/MvPolynomial/Kronecker.lean#L26) | 16 | `Elab.definition.value` |
| [ForMathlib/Algebra/MvPolynomial/PDeriv.lean](../../../ForMathlib/Algebra/MvPolynomial/PDeriv.lean) | 2 | [`derivation_aeval_of_vars_subset`](../../../ForMathlib/Algebra/MvPolynomial/PDeriv.lean#L23) | 193 | `Elab.definition.value` |
| [ForMathlib/Algebra/MvPolynomial/Taylor.lean](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean) | 36 | [`eval_add_sum_of_subset`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L189) | 83 | `Elab.definition.value` |
| [ForMathlib/Algebra/MvPolynomial/WeightedSubst.lean](../../../ForMathlib/Algebra/MvPolynomial/WeightedSubst.lean) | 9 | [`weightedSubst_monomial`](../../../ForMathlib/Algebra/MvPolynomial/WeightedSubst.lean#L32) | 118 | `Elab.definition.value` |
| [ForMathlib/Algebra/Polynomial/Degree.lean](../../../ForMathlib/Algebra/Polynomial/Degree.lean) | 6 | [`coeff_list_prod_of_natDegree_le'`](../../../ForMathlib/Algebra/Polynomial/Degree.lean#L26) | 23 | `Elab.definition.value` |
| [ForMathlib/Data/Finsupp/Weight.lean](../../../ForMathlib/Data/Finsupp/Weight.lean) | 3 | [`exists_injOn_weight`](../../../ForMathlib/Data/Finsupp/Weight.lean#L62) | 72 | `Elab.definition.value` |
| [ForMathlib/Data/Nat/Choose.lean](../../../ForMathlib/Data/Nat/Choose.lean) | 1 | [`prod_choose_le_choose_sum`](../../../ForMathlib/Data/Nat/Choose.lean#L20) | 21 | `Elab.definition.value` |
| [ForMathlib/Data/Nat/Choose/Finsupp.lean](../../../ForMathlib/Data/Nat/Choose/Finsupp.lean) | 10 | [`choose_add_single_left`](../../../ForMathlib/Data/Nat/Choose/Finsupp.lean#L61) | 90 | `Elab.definition.value` |
| [ForMathlib/LinearAlgebra/Determinant.lean](../../../ForMathlib/LinearAlgebra/Determinant.lean) | 8 | [`det_eq_zero_of_regular_scalar_differences`](../../../ForMathlib/LinearAlgebra/Determinant.lean#L92) | 50 | `Elab.definition.value` |
| [ForMathlib/LinearAlgebra/Vandermonde.lean](../../../ForMathlib/LinearAlgebra/Vandermonde.lean) | 4 | [`factorial_mul_det_choose`](../../../ForMathlib/LinearAlgebra/Vandermonde.lean#L36) | 55 | `Elab.definition.value` |
| [ForMathlib/RingTheory/MvPolynomial/Taylor.lean](../../../ForMathlib/RingTheory/MvPolynomial/Taylor.lean) | 4 | [`degree_taylor`](../../../ForMathlib/RingTheory/MvPolynomial/Taylor.lean#L36) | 48 | `Elab.definition.value` |
| [ForMathlib/RingTheory/MvPolynomial/Wronskian.lean](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean) | 17 | [`hasseWronskian_aeval_eq_sum`](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L99) | 83 | `Elab.definition.value` |
| [ForMathlib/RingTheory/Polynomial/Wronskian.lean](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean) | 24 | [`coeff_det_hasseDeriv_of_natDegree_le`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L110) | 168 | `Elab.definition.value` |
| [Roth/GenWronskian.lean](../../../Roth/GenWronskian.lean) | 3 | [`exists_hasseDeriv_kroneckerSubst_eq_sum`](../../../Roth/GenWronskian.lean#L31) | 24 | `Elab.command` |
| [Roth/HasseDeriv.lean](../../../Roth/HasseDeriv.lean) | 4 | [`hasseCoeff_mul_hasseCoeff`](../../../Roth/HasseDeriv.lean#L26) | 12 | `Elab.definition.value` |
| [Roth/Separation.lean](../../../Roth/Separation.lean) | 2 | [`hasseDeriv_rename_mul_toMvPolynomial`](../../../Roth/Separation.lean#L95) | 145 | `Elab.definition.value` |
| [Roth/Theta.lean](../../../Roth/Theta.lean) | 2 | [`mapped_det_ne_zero_aux`](../../../Roth/Theta.lean#L474) | 105 | `Elab.command` |
| [Roth/CoeffNorm.lean](../../../Roth/CoeffNorm.lean) | 4 | [`abs_coeff_hasseDeriv_le`](../../../Roth/CoeffNorm.lean#L139) | 85 | `Elab.definition.value` |
| [Roth/Wronskian.lean](../../../Roth/Wronskian.lean) | 1 | [`linearIndependent_update_sub_smul`](../../../Roth/Wronskian.lean#L33) | 44 | `Elab.definition.value` |

## Per declaration

Entries marked &lt;5 have no outer command reaching the trace threshold.

| Declaration | ms | Longest stage |
|---|---:|---|
| [`MvPolynomial.exists_hasseDeriv_aeval_eq_sum_of_finite_nonconstant`](../../../ForMathlib/Algebra/MvPolynomial/HasseChainRule.lean#L80) | 276 | `Elab.definition.value` |
| [`MvPolynomial.coeff_aeval_X_add_C`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L199) | 223 | `Elab.definition.value` |
| [`MvPolynomial.derivation_aeval_of_vars_subset`](../../../ForMathlib/Algebra/MvPolynomial/PDeriv.lean#L23) | 193 | `Elab.definition.value` |
| [`MvPolynomial.hasseDeriv_mul_X`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L63) | 188 | `Elab.definition.value` |
| [`Polynomial.coeff_det_hasseDeriv_of_natDegree_le`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L110) | 168 | `Elab.definition.value` |
| [`Roth.hasseDeriv_rename_mul_toMvPolynomial`](../../../Roth/Separation.lean#L95) | 145 | `Elab.definition.value` |
| [`Polynomial.hasseWronskian_ne_zero_of_linearIndependent_of_natDegree_lt`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L218) | 143 | `Elab.definition.value` |
| [`MvPolynomial.weightedSubst_monomial`](../../../ForMathlib/Algebra/MvPolynomial/WeightedSubst.lean#L32) | 118 | `Elab.definition.value` |
| [`Roth.exists_rat_factors_det_hasseDeriv_aux`](../../../Roth/Separation.lean#L335) | 114 | `Elab.command` |
| [`Roth.mapped_det_ne_zero_aux`](../../../Roth/Theta.lean#L474) | 105 | `Elab.command` |
| [`MvPolynomial.coeff_hasseDeriv`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L87) | 101 | `Elab.definition.value` |
| [`MvPolynomial.exists_coeff_aeval_eq_sum`](../../../ForMathlib/Algebra/MvPolynomial/HasseChainRule.lean#L53) | 99 | `Elab.definition.value` |
| [`Roth.exists_index_le_two_mul_ΘSplit_add_sqrt`](../../../Roth/Theta.lean#L501) | 98 | `Elab.definition.value` |
| [`Finsupp.choose_add_single_left`](../../../ForMathlib/Data/Nat/Choose/Finsupp.lean#L61) | 90 | `Elab.definition.value` |
| [`MvPolynomial.hasseDeriv_rename`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L128) | 88 | `Elab.definition.value` |
| [`Roth.abs_coeff_hasseDeriv_le`](../../../Roth/CoeffNorm.lean#L139) | 85 | `Elab.definition.value` |
| [`MvPolynomial.eval_add_sum_of_subset`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L189) | 83 | `Elab.definition.value` |
| [`MvPolynomial.hasseWronskian_aeval_eq_sum`](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L99) | 83 | `Elab.definition.value` |
| [`MvPolynomial.eq_sum_support_taylor`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L246) | 82 | `Elab.definition.value` |
| [`MvPolynomial.eq_sum_Iic_hasseDeriv`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L252) | 78 | `Elab.definition.value` |
| [`MvPolynomial.hasseDeriv_single_toMvPolynomial`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L280) | 78 | `Elab.definition.value` |
| [`MvPolynomial.exists_genWronskian_ne_zero_of_hasseWronskian_aeval_ne_zero`](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L113) | 73 | `Elab.definition.value` |
| [`Finsupp.exists_injOn_weight`](../../../ForMathlib/Data/Finsupp/Weight.lean#L62) | 72 | `Elab.definition.value` |
| [`MvPolynomial.aeval_X_add_C_reflects_zero_iff`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L155) | 66 | `Elab.definition.value` |
| [`MvPolynomial.degreeOf_aeval_X_add_C_eq_iff`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L161) | 66 | `Elab.definition.value` |
| [`MvPolynomial.hasseDeriv_monomial`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L53) | 66 | `Elab.definition.value` |
| [`Finsupp.injOn_weight_nat_pow`](../../../ForMathlib/Data/Finsupp/Weight.lean#L25) | 65 | `Elab.definition.value` |
| [`MvPolynomial.hasseDeriv_add_mul_of_degreeOf_eq_zero`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L256) | 61 | `Elab.definition.value` |
| [`Finsupp.choose_eq_zero_iff`](../../../ForMathlib/Data/Nat/Choose/Finsupp.lean#L30) | 60 | `Elab.definition.value` |
| [`Polynomial.hasseWronskian_ne_zero_of_linearIndependent_field`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L194) | 59 | `Elab.definition.value` |
| [`Matrix.factorial_mul_det_choose`](../../../ForMathlib/LinearAlgebra/Vandermonde.lean#L36) | 55 | `Elab.definition.value` |
| [`MvPolynomial.map_det_hasseDeriv`](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L57) | 52 | `Elab.definition.value` |
| [`Finsupp.choose_tsub_mul_choose`](../../../ForMathlib/Data/Nat/Choose/Finsupp.lean#L75) | 51 | `Elab.definition.value` |
| [`Matrix.det_eq_zero_of_regular_scalar_differences`](../../../ForMathlib/LinearAlgebra/Determinant.lean#L92) | 50 | `Elab.definition.value` |
| [`MvPolynomial.aeval_X_add_C_eq_zero_iff_of_reflects_zero`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L138) | 50 | `Elab.definition.value` |
| [`MvPolynomial.coeff_taylor_of_maximal`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L100) | 50 | `Elab.definition.value` |
| [`MvPolynomial.taylor_add_sum`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L174) | 50 | `Elab.definition.value` |
| [`Matrix.det_eq_zero_of_linear_relation`](../../../ForMathlib/LinearAlgebra/Determinant.lean#L81) | 48 | `Elab.definition.value` |
| [`MonomialOrder.degree_taylor`](../../../ForMathlib/RingTheory/MvPolynomial/Taylor.lean#L36) | 48 | `Elab.definition.value` |
| [`MvPolynomial.rename_genWronskian`](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L71) | 47 | `Elab.definition.value` |
| [`MvPolynomial.hasseDeriv_map`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L121) | 46 | `Elab.definition.value` |
| [`Polynomial.det_iterate_derivative`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L69) | 46 | `Elab.definition.value` |
| [`linearIndependent_update_sub_smul_iff`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L38) | 46 | `Elab.definition.value` |
| [`MvPolynomial.genWronskian_eq_zero_of_not_linearIndependent`](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L91) | 44 | `Elab.definition.value` |
| [`Roth.linearIndependent_update_sub_smul`](../../../Roth/Wronskian.lean#L33) | 44 | `Elab.definition.value` |
| [`MvPolynomial.hasseDeriv_single_one`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L157) | 42 | `Elab.definition.value` |
| [`MvPolynomial.uniqueAlgEquiv_hasseDeriv`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L291) | 42 | `Elab.definition.value` |
| [`MvPolynomial.weightedSubst_as_sum`](../../../ForMathlib/Algebra/MvPolynomial/WeightedSubst.lean#L37) | 41 | `Elab.definition.value` |
| [`MvPolynomial.taylor_rename`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L91) | 39 | `Elab.definition.value` |
| [`MvPolynomial.bounds_of_coeff_prod_ne_zero`](../../../ForMathlib/Algebra/MvPolynomial/HasseChainRule.lean#L36) | 38 | `Elab.definition.value` |
| [`MvPolynomial.taylorEquiv`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L215) | 38 | `Elab.definition.value` |
| [`MvPolynomial.coeff_aeval_X_add_C_X`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L223) | 36 | `Elab.definition.header` |
| [`MvPolynomial.factorial_smul_hasseDeriv_single`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L170) | 36 | `Elab.definition.value` |
| [`MvPolynomial.hasseDeriv_hasseDeriv`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L140) | 36 | `Elab.definition.value` |
| [`MvPolynomial.hasseDeriv_mul_of_single_split`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L234) | 35 | `Elab.definition.value` |
| [`MvPolynomial.genWronskian_eq_zero_of_regular_relation`](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L84) | 34 | `Elab.definition.value` |
| [`MvPolynomial.pderiv_hasseDeriv`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L163) | 34 | `Elab.definition.value` |
| [`MvPolynomial.weightedSubst_eq_zero_iff`](../../../ForMathlib/Algebra/MvPolynomial/WeightedSubst.lean#L80) | 34 | `Elab.definition.value` |
| [`Polynomial.hasseWronskian_eq_zero_of_not_linearIndependent`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L164) | 34 | `Elab.definition.value` |
| [`MvPolynomial.coeff_weightedSubst`](../../../ForMathlib/Algebra/MvPolynomial/WeightedSubst.lean#L43) | 33 | `Elab.definition.value` |
| [`MvPolynomial.derivative_aeval`](../../../ForMathlib/Algebra/MvPolynomial/PDeriv.lean#L40) | 33 | `Elab.definition.value` |
| [`MvPolynomial.map_taylor`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L86) | 33 | `Elab.definition.value` |
| [`MvPolynomial.taylorRestrictDegreeEquiv`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L236) | 32 | `Elab.definition.value` |
| [`Matrix.det_choose_of_factorial_ne_zero`](../../../ForMathlib/LinearAlgebra/Vandermonde.lean#L53) | 31 | `Elab.definition.header` |
| [`MvPolynomial.exists_hasseDeriv_aeval_eq_sum`](../../../ForMathlib/Algebra/MvPolynomial/HasseChainRule.lean#L113) | 31 | `Elab.definition.header` |
| [`Finsupp.injOn_weight_pow`](../../../ForMathlib/Data/Finsupp/Weight.lean#L44) | 29 | `Elab.definition.value` |
| [`MvPolynomial.genWronskian_notMem_nonZeroDivisors`](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L78) | 29 | `Elab.definition.value` |
| [`MvPolynomial.hasseDeriv_mul_of_degreeOf_eq_zero`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L274) | 29 | `Elab.definition.value` |
| [`Finsupp.choose_single_add_left`](../../../ForMathlib/Data/Nat/Choose/Finsupp.lean#L50) | 28 | `Elab.definition.value` |
| [`MonomialOrder.coeff_taylor_degree`](../../../ForMathlib/RingTheory/MvPolynomial/Taylor.lean#L26) | 28 | `Elab.definition.value` |
| [`MvPolynomial.hasseDeriv`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L46) | 28 | `Elab.definition.value` |
| [`MvPolynomial.linearIndependent_iff_exists_genWronskian_ne_zero_of_aeval_injOn`](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L158) | 28 | `Elab.definition.header` |
| [`MvPolynomial.taylor_taylor`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L77) | 28 | `Elab.definition.value` |
| [`Polynomial.hasseWronskian_eq_zero_of_regular_relation`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L157) | 27 | `Elab.definition.value` |
| [`Roth.normOne_hasseDeriv_le`](../../../Roth/CoeffNorm.lean#L155) | 27 | `Elab.definition.value` |
| [`MvPolynomial.genWronskianAlternating_apply`](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L52) | 26 | `Elab.definition.value` |
| [`Polynomial.hasseWronskian_notMem_nonZeroDivisors`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L151) | 26 | `Elab.definition.value` |
| [`MvPolynomial.degreeOf_aeval_X_add_C_of_reflects_zero`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L145) | 25 | `Elab.definition.value` |
| [`MvPolynomial.hasseDeriv_mul`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L228) | 25 | `Elab.definition.value` |
| [`MvPolynomial.weightedSubst_injOn_restrictSupport`](../../../ForMathlib/Algebra/MvPolynomial/WeightedSubst.lean#L67) | 25 | `Elab.definition.value` |
| [`Matrix.detAlternating`](../../../ForMathlib/LinearAlgebra/Determinant.lean#L62) | 24 | `Elab.definition.value` |
| [`MvPolynomial.exists_hasseDeriv_kroneckerSubst_eq_sum`](../../../Roth/GenWronskian.lean#L31) | 24 | `Elab.command` |
| [`MvPolynomial.linearIndependent_weightedSubst_iff`](../../../ForMathlib/Algebra/MvPolynomial/WeightedSubst.lean#L88) | 24 | `Elab.definition.value` |
| [`MvPolynomial.hasseDeriv_C`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L115) | 23 | `Elab.definition.value` |
| [`MvPolynomial.taylor_add_sum_of_subset`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L182) | 23 | `Elab.definition.header` |
| [`Polynomial.coeff_list_prod_of_natDegree_le'`](../../../ForMathlib/Algebra/Polynomial/Degree.lean#L26) | 23 | `Elab.definition.value` |
| [`Roth.diag_eq_sum`](../../../Roth/CoeffNorm.lean#L172) | 23 | `Elab.definition.value` |
| [`Matrix.det_notMem_nonZeroDivisors_of_not_linearIndependent`](../../../ForMathlib/LinearAlgebra/Determinant.lean#L73) | 22 | `Elab.definition.value` |
| [`MvPolynomial.hasseDeriv_mul_of_hasseDeriv_eq_zero`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L246) | 22 | `Elab.definition.header` |
| [`Polynomial.hasseWronskian_ne_zero_of_natDegree_cast_injective`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L172) | 22 | `Elab.definition.value` |
| [`Polynomial.natDegree_sub_C_mul_lt_iff`](../../../ForMathlib/Algebra/Polynomial/Degree.lean#L62) | 22 | `Elab.definition.value` |
| [`Polynomial.sum_natDegree_update_lt`](../../../ForMathlib/Algebra/Polynomial/Degree.lean#L99) | 22 | `Elab.definition.value` |
| [`Finset.prod_choose_le_choose_sum`](../../../ForMathlib/Data/Nat/Choose.lean#L20) | 21 | `Elab.definition.value` |
| [`MvPolynomial.degreeOf_aeval_X_add_C_le`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L215) | 21 | `Elab.definition.value` |
| [`MvPolynomial.hasseDeriv_hasseDeriv_of_disjoint`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L150) | 21 | `Elab.definition.value` |
| [`AlternatingMap.map_update_eq_zero_of_mem_span`](../../../ForMathlib/LinearAlgebra/Determinant.lean#L30) | 20 | `Elab.definition.header` |
| [`MvPolynomial.aeval_X_add_C_eq_taylor_map`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L133) | 20 | `Elab.definition.header` |
| [`Polynomial.wronskian_map`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L87) | 20 | `Elab.definition.value` |
| [`MvPolynomial.linearIndependent_iff_exists_genWronskian_ne_zero_of_weight`](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L170) | 19 | `Elab.definition.header` |
| [`Polynomial.hasseWronskian_update_sub_smul`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L144) | 19 | `Elab.definition.value` |
| [`Matrix.det_eval_of_natDegree_le`](../../../ForMathlib/LinearAlgebra/Vandermonde.lean#L26) | 18 | `Elab.definition.header` |
| [`MvPolynomial.coeff_weightedSubst_of_isolated`](../../../ForMathlib/Algebra/MvPolynomial/WeightedSubst.lean#L49) | 18 | `Elab.definition.header` |
| [`MvPolynomial.hasseDeriv_apply`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L58) | 18 | `Elab.definition.header` |
| [`Polynomial.sum_natDegree_update_lt_iff`](../../../ForMathlib/Algebra/Polynomial/Degree.lean#L80) | 18 | `Elab.definition.value` |
| [`MvPolynomial.eval_eq_sum_Iic_hasseDeriv`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L260) | 17 | `Elab.definition.header` |
| [`MvPolynomial.eval₂_add_sum_of_subset`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L202) | 17 | `Elab.definition.header` |
| [`MvPolynomial.hasseDeriv_eq_zero_of_forall_not_le`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L101) | 17 | `Elab.definition.value` |
| [`MvPolynomial.taylor_monomial`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L54) | 17 | `Elab.definition.header` |
| [`Polynomial.coeff_hasseWronskian_sum_natDegree_sub`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L136) | 17 | `Elab.definition.header` |
| [`Polynomial.hasseWronskian_fin_two`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L93) | 17 | `Elab.definition.value` |
| [`Matrix.det_choose_eq`](../../../ForMathlib/LinearAlgebra/Vandermonde.lean#L63) | 16 | `Elab.definition.header` |
| [`MvPolynomial.exists_genWronskian_ne_zero_of_aeval`](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L142) | 16 | `Elab.definition.header` |
| [`MvPolynomial.exists_linearIndependent_weightedSubst`](../../../ForMathlib/Algebra/MvPolynomial/Kronecker.lean#L26) | 16 | `Elab.definition.value` |
| [`MvPolynomial.kroneckerSubst_monomial`](../../../Roth/GenWronskian.lean#L25) | 16 | `Elab.definition.header` |
| [`algebraMap_mem_nonZeroDivisors_of_isTorsionFree`](../../../ForMathlib/LinearAlgebra/Determinant.lean#L49) | 16 | `Elab.definition.value` |
| [`MvPolynomial.coeff_kroneckerSubst`](../../../ForMathlib/Algebra/MvPolynomial/Kronecker.lean#L53) | 15 | `Elab.definition.header` |
| [`MvPolynomial.hasseDeriv_zero`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L109) | 15 | `Elab.definition.value` |
| [`MvPolynomial.taylor_eq_zero_iff`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L125) | 15 | `Elab.definition.value` |
| [`Polynomial.hasseWronskian_map`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L99) | 15 | `Elab.definition.value` |
| [`MvPolynomial.genWronskianAlternating`](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L48) | 14 | `Elab.definition.value` |
| [`Polynomial.hasseWronskianAlternating`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L60) | 14 | `Elab.definition.value` |
| [`AlternatingMap.map_update_add_of_mem_span`](../../../ForMathlib/LinearAlgebra/Determinant.lean#L41) | 13 | `Elab.definition.value` |
| [`MvPolynomial.eval₂_taylor`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L68) | 13 | `Elab.definition.value` |
| [`Polynomial.coeff_multiset_prod_of_natDegree_le'`](../../../ForMathlib/Algebra/Polynomial/Degree.lean#L42) | 13 | `Elab.definition.value` |
| [`Matrix.detAlternating_apply`](../../../ForMathlib/LinearAlgebra/Determinant.lean#L68) | 12 | `Elab.definition.value` |
| [`MvPolynomial.exists_genWronskian_ne_zero`](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L185) | 12 | `Elab.definition.header` |
| [`MvPolynomial.hasseCoeff_mul_hasseCoeff`](../../../Roth/HasseDeriv.lean#L26) | 12 | `Elab.definition.value` |
| [`MvPolynomial.map_genWronskian`](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L64) | 12 | `Elab.definition.header` |
| [`MvPolynomial.weightedSubst`](../../../ForMathlib/Algebra/MvPolynomial/WeightedSubst.lean#L28) | 12 | `Elab.def.processPreDef` |
| [`MvPolynomial.weightedSubst_ne_zero_of_isolated`](../../../ForMathlib/Algebra/MvPolynomial/WeightedSubst.lean#L59) | 12 | `Elab.definition.header` |
| [`Polynomial.hasseWronskianAlternating_apply`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L64) | 12 | `Elab.definition.value` |
| [`MvPolynomial.coeff_taylor_map_C`](../../../ForMathlib/Algebra/MvPolynomial/HasseChainRule.lean#L28) | 11 | `Elab.definition.header` |
| [`MvPolynomial.kroneckerExp_injOn`](../../../ForMathlib/Algebra/MvPolynomial/Kronecker.lean#L48) | 11 | `Elab.definition.header` |
| [`MvPolynomial.taylor_neg_taylor`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L229) | 11 | `Elab.definition.value` |
| [`MvPolynomial.coeff_taylor`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L59) | 10 | `Elab.command` |
| [`MvPolynomial.degreeOf_hasseDeriv_le`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L179) | 10 | `Elab.command` |
| [`MvPolynomial.linearIndependent_kroneckerSubst`](../../../ForMathlib/Algebra/MvPolynomial/Kronecker.lean#L65) | 10 | `Elab.command` |
| [`MvPolynomial.support_taylor_subset`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L195) | 10 | `Elab.command` |
| [`Finsupp.choose_le_choose_degree`](../../../ForMathlib/Data/Nat/Choose/Finsupp.lean#L89) | 9 | `Elab.command` |
| [`MvPolynomial.kroneckerSubst_eq_zero_iff`](../../../ForMathlib/Algebra/MvPolynomial/Kronecker.lean#L59) | 9 | `Elab.command` |
| [`MvPolynomial.linearIndependent_iff_exists_genWronskian_ne_zero`](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L193) | 9 | `Elab.definition.header` |
| [`MvPolynomial.linearIndependent_of_genWronskian_ne_zero`](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L150) | 9 | `Elab.definition.header` |
| [`MvPolynomial.taylor_C`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L52) | 9 | `Elab.command` |
| [`MvPolynomial.taylor_apply`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L45) | 9 | `Elab.definition.header` |
| [`MvPolynomial.degreeOf_taylor`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L115) | 8 | `Elab.command` |
| [`MvPolynomial.eval_taylor`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L73) | 8 | `Elab.definition.value` |
| [`MvPolynomial.mem_support_taylor`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L63) | 8 | `Elab.command` |
| [`Roth.choose_le_two_pow_sum_aux`](../../../Roth/CoeffNorm.lean#L130) | 8 | `Elab.command` |
| [`MvPolynomial.genWronskian`](../../../ForMathlib/RingTheory/MvPolynomial/Wronskian.lean#L44) | 7 | `Elab.command` |
| [`MvPolynomial.taylor`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L42) | 7 | `Elab.command` |
| [`MvPolynomial.taylor_zero`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L82) | 7 | `Elab.command` |
| [`Polynomial.coeff_prod_of_natDegree_le'`](../../../ForMathlib/Algebra/Polynomial/Degree.lean#L51) | 7 | `Elab.definition.header` |
| [`Polynomial.hasseWronskian_ne_zero_of_linearIndependent`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L250) | 7 | `Elab.command` |
| [`MonomialOrder.leadingTerm_taylor`](../../../ForMathlib/RingTheory/MvPolynomial/Taylor.lean#L56) | 6 | `Elab.command` |
| [`MvPolynomial.hasseDeriv_eq_zero_of_degreeOf_lt`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L192) | 6 | `Elab.command` |
| [`MvPolynomial.kroneckerExp`](../../../Roth/GenWronskian.lean#L21) | 6 | `Elab.command` |
| [`MvPolynomial.taylorEquiv_symm`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L226) | 6 | `Elab.command` |
| [`MvPolynomial.taylor_X`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L49) | 6 | `Elab.command` |
| [`Polynomial.hasseWronskian`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L56) | 6 | `Elab.command` |
| [`Polynomial.hasseWronskian_eq_zero_iff_of_charP`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L242) | 6 | `Elab.command` |
| [`Polynomial.hasseWronskian_fin_one`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L83) | 6 | `Elab.command` |
| [`Finsupp.choose`](../../../ForMathlib/Data/Nat/Choose/Finsupp.lean#L27) | 5 | `Elab.command` |
| [`Finsupp.choose_eq_prod_of_support_subset`](../../../ForMathlib/Data/Nat/Choose/Finsupp.lean#L45) | 5 | `Elab.command` |
| [`MonomialOrder.leadingCoeff_taylor`](../../../ForMathlib/RingTheory/MvPolynomial/Taylor.lean#L51) | 5 | `Elab.command` |
| [`Polynomial.hasseWronskian_eq_zero_iff_of_natDegree_lt`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L235) | 5 | `Elab.command` |
| [`Finsupp.choose_le_two_pow`](../../../ForMathlib/Data/Nat/Choose/Finsupp.lean#L96) | &lt;5 | `below trace threshold` |
| [`Finsupp.choose_single_right`](../../../ForMathlib/Data/Nat/Choose/Finsupp.lean#L40) | &lt;5 | `below trace threshold` |
| [`Finsupp.choose_zero_right`](../../../ForMathlib/Data/Nat/Choose/Finsupp.lean#L35) | &lt;5 | `below trace threshold` |
| [`MvPolynomial.degreeOf_hasseDeriv_le_of_le`](../../../ForMathlib/Algebra/MvPolynomial/HasseDeriv.lean#L187) | &lt;5 | `below trace threshold` |
| [`MvPolynomial.degreeOf_taylor_le`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L95) | &lt;5 | `below trace threshold` |
| [`MvPolynomial.hasseCoeff_eq_prod`](../../../Roth/HasseDeriv.lean#L19) | &lt;5 | `below trace threshold` |
| [`MvPolynomial.hasseCoeff_single_add`](../../../Roth/HasseDeriv.lean#L22) | &lt;5 | `below trace threshold` |
| [`MvPolynomial.hasseDeriv_zero_apply`](../../../Roth/HasseDeriv.lean#L32) | &lt;5 | `below trace threshold` |
| [`MvPolynomial.kroneckerSubst`](../../../ForMathlib/Algebra/MvPolynomial/Kronecker.lean#L44) | &lt;5 | `below trace threshold` |
| [`MvPolynomial.kroneckerWeights`](../../../ForMathlib/Algebra/MvPolynomial/Kronecker.lean#L39) | &lt;5 | `below trace threshold` |
| [`MvPolynomial.taylorEquiv_apply`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L222) | &lt;5 | `below trace threshold` |
| [`MvPolynomial.taylor_injective`](../../../ForMathlib/Algebra/MvPolynomial/Taylor.lean#L232) | &lt;5 | `below trace threshold` |
| [`Polynomial.hasseWronskian_eq_zero_iff`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L258) | &lt;5 | `below trace threshold` |
| [`Polynomial.hasseWronskian_fin_zero`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L79) | &lt;5 | `below trace threshold` |
| [`Polynomial.hasseWronskian_ne_zero_of_natDegree_injective`](../../../ForMathlib/RingTheory/Polynomial/Wronskian.lean#L189) | &lt;5 | `below trace threshold` |
