/-
Copyright (c) 2026 Ramin Takloo-Bighash, Samuel Yin. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ramin Takloo-Bighash, Samuel Yin
-/

import ForMathlib.RingTheory.MvPolynomial.Wronskian
import Roth.Wronskian

/-!
# Generalized Wronskians

Re-export the multivariate results under their original names for use in the separation lemma.
-/

namespace Roth

export MvPolynomial (genWronskian map_genWronskian rename_genWronskian kroneckerSubst
  kroneckerExp kroneckerExp_apply kroneckerSubst_monomial kroneckerExp_injOn coeff_kroneckerSubst
  kroneckerSubst_eq_zero_iff linearIndependent_kroneckerSubst
  exists_hasseDeriv_kroneckerSubst_eq_sum exists_genWronskian_ne_zero)

end Roth
