import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra.ProductSums
import rdpc.MatrixMultiplicationExponent.TensorCalculus
import rdpc.MatrixMultiplicationExponent.TensorData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.RankComplexity.RingBasisDescent

abbrev CoordinateFrame (_v1_F : Type) (_v2_K : Type) (_v3_sourceRing : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v4_targetRing : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v2_K)) (_v5_embedding :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.RingHom _v1_F _v2_K _v3_sourceRing _v4_targetRing)) (_v6_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (PSigma (fun (_v7_vectors : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v2_K _v6_degree)) => (PSigma (fun
    (_v9_coordinates : (∀ (_v8_coordinateInput : _v2_K), (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v6_degree)))
    => ((∀ (_v10_element : _v2_K), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.expandCoordinates _v1_F _v2_K _v3_sourceRing
    _v4_targetRing _v5_embedding _v6_degree _v7_vectors (_v9_coordinates _v10_element)) = _v10_element)) : Prop)))))

abbrev NormalizedRetraction (_v1_F : Type) (_v2_K : Type) (_v3_sourceRing :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v4_targetRing :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v2_K)) (_v5_embedding :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.RingHom _v1_F _v2_K _v3_sourceRing _v4_targetRing)) : Type _ :=
  (PSigma (fun (_v7_project : (∀ (_v6_value : _v2_K), _v1_F)) => (And ((∀ (_v8_left : _v2_K), ((∀ (_v9_right : _v2_K),
    ((_v7_project (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v2_K _v4_targetRing _v8_left _v9_right)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v3_sourceRing (_v7_project _v8_left) (_v7_project _v9_right)))) :
    Prop)) : Prop) (And ((∀ (_v10_scalar : _v1_F), ((∀ (_v11_value : _v2_K), ((_v7_project
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    _v10_scalar) _v11_value)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v3_sourceRing _v10_scalar (_v7_project
    _v11_value)))) : Prop)) : Prop) ((_v7_project (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v2_K _v4_targetRing)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v3_sourceRing))))))

theorem project_zero (_v1_F : Type) (_v2_K : Type) (_v3_sourceRing : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v4_targetRing : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v2_K)) (_v5_embedding :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.RingHom _v1_F _v2_K _v3_sourceRing _v4_targetRing)) (_v6_retraction :
    (NormalizedRetraction _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding)) : (((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v3_sourceRing)) :=
  (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_left_cancel _v1_F _v3_sourceRing ((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing)) ((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v3_sourceRing) (@Eq.ndrec _v1_F ((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing)) (fun (_v7_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v3_sourceRing ((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing)) ((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing))) _v7_endpoint)) (@Eq.ndrec _v1_F ((PSigma.fst
    _v6_retraction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing))) (fun (_v8_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v3_sourceRing ((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing)) ((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing))) _v8_endpoint)) (@Eq.ndrec _v1_F ((PSigma.fst
    _v6_retraction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing))) (fun (_v9_endpoint : _v1_F) => (@Eq _v1_F
    _v9_endpoint ((PSigma.fst _v6_retraction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v3_sourceRing ((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing)) ((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing))) ((And.left (PSigma.snd _v6_retraction))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing))) ((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing)) (@Eq.ndrec _v2_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing)) (fun (_v10_endpoint : _v2_K) => (@Eq _v1_F
    ((PSigma.fst _v6_retraction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing))) ((PSigma.fst _v6_retraction) _v10_endpoint)))
    rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_add _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v3_sourceRing ((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v3_sourceRing)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v3_sourceRing ((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v3_sourceRing)) (fun (_v11_endpoint : _v1_F) => (@Eq _v1_F
    _v11_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v3_sourceRing ((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v3_sourceRing)))) rfl ((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v3_sourceRing ((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing))))))

theorem project_indicator (_v1_F : Type) (_v2_K : Type) (_v3_sourceRing :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v4_targetRing :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v2_K)) (_v5_embedding :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.RingHom _v1_F _v2_K _v3_sourceRing _v4_targetRing)) (_v6_retraction :
    (NormalizedRetraction _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding)) (_v7_innerMatch : Bool) (_v8_columnMatch :
    Bool) (_v9_rowMatch : Bool) : (((PSigma.fst _v6_retraction) (XMLPrimitives.ifThenElse _v7_innerMatch (XMLPrimitives.ifThenElse
    _v8_columnMatch (XMLPrimitives.ifThenElse _v9_rowMatch (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v2_K
    _v4_targetRing) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing))) = (XMLPrimitives.ifThenElse _v7_innerMatch
    (XMLPrimitives.ifThenElse _v8_columnMatch (XMLPrimitives.ifThenElse _v9_rowMatch
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v3_sourceRing)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v3_sourceRing))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v3_sourceRing))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v3_sourceRing))) :=
  (@Bool.rec (fun (_v10_test : Bool) => (((PSigma.fst _v6_retraction) (XMLPrimitives.ifThenElse _v10_test
    (XMLPrimitives.ifThenElse _v8_columnMatch (XMLPrimitives.ifThenElse _v9_rowMatch
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v2_K _v4_targetRing)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing))) = (XMLPrimitives.ifThenElse _v10_test
    (XMLPrimitives.ifThenElse _v8_columnMatch (XMLPrimitives.ifThenElse _v9_rowMatch
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v3_sourceRing)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v3_sourceRing))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v3_sourceRing))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v3_sourceRing)))) (project_zero _v1_F _v2_K _v3_sourceRing
    _v4_targetRing _v5_embedding _v6_retraction) (@Bool.rec (fun (_v11_test : Bool) => (((PSigma.fst _v6_retraction)
    (XMLPrimitives.ifThenElse _v11_test (XMLPrimitives.ifThenElse _v9_rowMatch
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v2_K _v4_targetRing)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing))) = (XMLPrimitives.ifThenElse _v11_test
    (XMLPrimitives.ifThenElse _v9_rowMatch (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v3_sourceRing)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v3_sourceRing))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v3_sourceRing)))) (project_zero _v1_F _v2_K _v3_sourceRing
    _v4_targetRing _v5_embedding _v6_retraction) (@Bool.rec (fun (_v12_test : Bool) => (((PSigma.fst _v6_retraction)
    (XMLPrimitives.ifThenElse _v12_test (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v2_K _v4_targetRing)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v2_K _v4_targetRing))) = (XMLPrimitives.ifThenElse _v12_test
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v3_sourceRing)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v3_sourceRing)))) (project_zero _v1_F _v2_K _v3_sourceRing
    _v4_targetRing _v5_embedding _v6_retraction) (And.right (And.right (PSigma.snd _v6_retraction))) _v9_rowMatch)
    _v8_columnMatch) _v7_innerMatch)

theorem project_sum (_v1_F : Type) (_v2_K : Type) (_v3_sourceRing : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v4_targetRing : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v2_K)) (_v5_embedding :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.RingHom _v1_F _v2_K _v3_sourceRing _v4_targetRing)) (_v6_retraction :
    (NormalizedRetraction _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding)) (_v7_count :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v2_K
    _v7_count)) : (((PSigma.fst _v6_retraction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K _v4_targetRing
    _v7_count _v8_values)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v3_sourceRing _v7_count (fun (_v9_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_count)) => ((PSigma.fst _v6_retraction) (_v8_values _v9_index))))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v10_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (∀ (_v11_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v2_K _v10_size)), (((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K _v4_targetRing _v10_size _v11_values)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v3_sourceRing _v10_size (fun (_v12_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_size)) => ((PSigma.fst _v6_retraction) (_v11_values _v12_index)))))))
    (fun (_v13_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v2_K
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (project_zero _v1_F _v2_K _v3_sourceRing _v4_targetRing
    _v5_embedding _v6_retraction)) (fun (_v14_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v17_induction :
    (∀ (_v15_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v2_K _v14_size)), (((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K _v4_targetRing _v14_size _v15_values)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v3_sourceRing _v14_size (fun (_v16_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_size)) => ((PSigma.fst _v6_retraction) (_v15_values _v16_index)))))))
    => (fun (_v18_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v2_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_size))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v3_sourceRing ((PSigma.fst _v6_retraction) (_v18_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_size))) ((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K _v4_targetRing _v14_size (fun (_v19_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_size)) => (_v18_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_size _v19_index)))))) (fun (_v20_endpoint : _v1_F) => (@Eq _v1_F
    ((PSigma.fst _v6_retraction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v2_K _v4_targetRing (_v18_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_size)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K
    _v4_targetRing _v14_size (fun (_v21_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_size)) => (_v18_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_size _v21_index)))))) _v20_endpoint)) ((And.left (PSigma.snd
    _v6_retraction)) (_v18_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_size))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K _v4_targetRing _v14_size (fun (_v22_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_size)) => (_v18_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_size _v22_index)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v3_sourceRing ((PSigma.fst _v6_retraction) (_v18_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_size))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v3_sourceRing _v14_size (fun (_v23_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_size)) =>
    ((PSigma.fst _v6_retraction) ((fun (_v24_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_size)) => (_v18_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_size _v24_index))) _v23_index))))) (@Eq.ndrec _v1_F ((PSigma.fst
    _v6_retraction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K _v4_targetRing _v14_size (fun (_v25_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_size)) => (_v18_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_size _v25_index))))) (fun (_v26_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v3_sourceRing ((PSigma.fst _v6_retraction) (_v18_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_size))) ((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K _v4_targetRing _v14_size (fun (_v27_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_size)) => (_v18_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_size _v27_index))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v3_sourceRing ((PSigma.fst _v6_retraction) (_v18_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_size))) _v26_endpoint))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v3_sourceRing _v14_size (fun (_v28_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_size)) => ((PSigma.fst _v6_retraction) ((fun (_v29_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_size)) => (_v18_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_size _v29_index))) _v28_index)))) (_v17_induction (fun
    (_v30_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_size)) => (_v18_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_size _v30_index))))))))) _v7_count) _v8_values)

theorem project_weighted_product (_v1_F : Type) (_v2_K : Type) (_v3_sourceRing :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v4_targetRing :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v2_K)) (_v5_embedding :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.RingHom _v1_F _v2_K _v3_sourceRing _v4_targetRing)) (_v6_retraction :
    (NormalizedRetraction _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding)) (_v7_leftScalar : _v1_F) (_v8_rightScalar :
    _v1_F) (_v9_leftVector : _v2_K) (_v10_rightVector : _v2_K) (_v11_thirdFactor : _v2_K) : (((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    _v7_leftScalar) _v9_leftVector) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    _v8_rightScalar) _v10_rightVector)) _v11_thirdFactor)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v3_sourceRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v3_sourceRing _v7_leftScalar _v8_rightScalar)
    ((PSigma.fst _v6_retraction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing _v9_leftVector _v10_rightVector)
    _v11_thirdFactor)))) :=
  (@Eq.ndrec _v1_F ((PSigma.fst _v6_retraction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v3_sourceRing _v7_leftScalar _v8_rightScalar))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing _v9_leftVector _v10_rightVector) _v11_thirdFactor))) (fun (_v12_endpoint : _v1_F) => (@Eq _v1_F
    ((PSigma.fst _v6_retraction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing
    _v5_embedding _v7_leftScalar) _v9_leftVector) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    _v8_rightScalar) _v10_rightVector)) _v11_thirdFactor)) _v12_endpoint)) (@Eq.ndrec _v2_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    _v7_leftScalar) _v9_leftVector) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    _v8_rightScalar) _v10_rightVector)) _v11_thirdFactor) (fun (_v13_endpoint : _v2_K) => (@Eq _v1_F ((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    _v7_leftScalar) _v9_leftVector) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    _v8_rightScalar) _v10_rightVector)) _v11_thirdFactor)) ((PSigma.fst _v6_retraction) _v13_endpoint))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v3_sourceRing _v7_leftScalar _v8_rightScalar))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing _v9_leftVector _v10_rightVector) _v11_thirdFactor)) (@Eq.ndrec _v2_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing
    _v5_embedding (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v3_sourceRing _v7_leftScalar _v8_rightScalar))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing _v9_leftVector _v10_rightVector)) _v11_thirdFactor)
    (fun (_v14_endpoint : _v2_K) => (@Eq _v2_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing
    _v5_embedding _v7_leftScalar) _v9_leftVector) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    _v8_rightScalar) _v10_rightVector)) _v11_thirdFactor) _v14_endpoint)) (@Eq.ndrec _v2_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    _v7_leftScalar) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing
    _v5_embedding _v8_rightScalar)) (fun (_v15_endpoint : _v2_K) => (@Eq _v2_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    _v7_leftScalar) _v9_leftVector) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    _v8_rightScalar) _v10_rightVector)) _v11_thirdFactor) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K
    _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing _v15_endpoint
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing _v9_leftVector _v10_rightVector))
    _v11_thirdFactor))) (@Eq.ndrec _v2_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    _v7_leftScalar) _v9_leftVector) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    _v8_rightScalar) _v10_rightVector)) (fun (_v16_endpoint : _v2_K) => (@Eq _v2_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    _v7_leftScalar) _v9_leftVector) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    _v8_rightScalar) _v10_rightVector)) _v11_thirdFactor) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K
    _v4_targetRing _v16_endpoint _v11_thirdFactor))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    _v7_leftScalar) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing
    _v5_embedding _v8_rightScalar)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing _v9_leftVector
    _v10_rightVector)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.ProductSums.mul_interchange _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    _v7_leftScalar) _v9_leftVector (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing
    _v4_targetRing _v5_embedding _v8_rightScalar) _v10_rightVector)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar
    _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v3_sourceRing _v7_leftScalar _v8_rightScalar)) (@Eq.ndrec _v2_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar
    _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v3_sourceRing _v7_leftScalar _v8_rightScalar)) (fun (_v17_endpoint : _v2_K) => (@Eq _v2_K _v17_endpoint
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v3_sourceRing _v7_leftScalar _v8_rightScalar)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    _v7_leftScalar) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing
    _v5_embedding _v8_rightScalar)) ((And.right (And.right (And.right (PSigma.snd _v5_embedding)))) _v7_leftScalar
    _v8_rightScalar))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v3_sourceRing _v7_leftScalar _v8_rightScalar))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing _v9_leftVector _v10_rightVector) _v11_thirdFactor))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v3_sourceRing _v7_leftScalar _v8_rightScalar))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing _v9_leftVector _v10_rightVector) _v11_thirdFactor)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v3_sourceRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v3_sourceRing _v7_leftScalar _v8_rightScalar) ((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing _v9_leftVector _v10_rightVector) _v11_thirdFactor))) ((And.left (And.right (PSigma.snd _v6_retraction)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v3_sourceRing _v7_leftScalar _v8_rightScalar)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing _v9_leftVector _v10_rightVector) _v11_thirdFactor)))

theorem project_basis_product (_v1_F : Type) (_v2_K : Type) (_v3_sourceRing :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v4_targetRing :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v2_K)) (_v5_embedding :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.RingHom _v1_F _v2_K _v3_sourceRing _v4_targetRing)) (_v6_retraction :
    (NormalizedRetraction _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding)) (_v7_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_basis : (CoordinateFrame _v1_F _v2_K _v3_sourceRing _v4_targetRing
    _v5_embedding _v7_degree)) (_v9_left : _v2_K) (_v10_right : _v2_K) (_v11_output : _v2_K) : (((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing _v9_left _v10_right) _v11_output)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v3_sourceRing (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_degree _v7_degree) (fun (_v12_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_degree _v7_degree)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v3_sourceRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v3_sourceRing (((PSigma.fst (PSigma.snd _v8_basis)) _v9_left)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v12_index)))
    (((PSigma.fst (PSigma.snd _v8_basis)) _v10_right) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v12_index)))) ((PSigma.fst
    _v6_retraction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing ((PSigma.fst _v8_basis) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v12_index))) ((PSigma.fst _v8_basis)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v12_index))))
    _v11_output)))))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v3_sourceRing
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_degree _v7_degree) (fun (_v13_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_degree _v7_degree)))
    => ((PSigma.fst _v6_retraction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing
    _v5_embedding (((PSigma.fst (PSigma.snd _v8_basis)) _v9_left) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v13_index)))) ((PSigma.fst _v8_basis)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v13_index))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    (((PSigma.fst (PSigma.snd _v8_basis)) _v10_right) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v13_index)))) ((PSigma.fst _v8_basis)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v13_index)))))
    _v11_output)))) (fun (_v14_endpoint : _v1_F) => (@Eq _v1_F ((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing _v9_left _v10_right) _v11_output)) _v14_endpoint)) (@Eq.ndrec _v1_F ((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_degree _v7_degree) (fun (_v15_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_degree _v7_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    (((PSigma.fst (PSigma.snd _v8_basis)) _v9_left) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v15_index)))) ((PSigma.fst _v8_basis)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v15_index))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    (((PSigma.fst (PSigma.snd _v8_basis)) _v10_right) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v15_index)))) ((PSigma.fst _v8_basis)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v15_index)))))
    _v11_output)))) (fun (_v16_endpoint : _v1_F) => (@Eq _v1_F ((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing _v9_left _v10_right) _v11_output)) _v16_endpoint)) (@Eq.ndrec _v2_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing _v9_left _v10_right) _v11_output) (fun (_v17_endpoint : _v2_K) => (@Eq _v1_F ((PSigma.fst _v6_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing _v9_left _v10_right) _v11_output)) ((PSigma.fst _v6_retraction) _v17_endpoint))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_degree _v7_degree) (fun (_v18_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_degree _v7_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    (((PSigma.fst (PSigma.snd _v8_basis)) _v9_left) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v18_index)))) ((PSigma.fst _v8_basis)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v18_index))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    (((PSigma.fst (PSigma.snd _v8_basis)) _v10_right) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v18_index)))) ((PSigma.fst _v8_basis)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v18_index)))))
    _v11_output))) (@Eq.ndrec _v2_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_degree _v7_degree) (fun (_v19_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_degree _v7_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing
    _v5_embedding (((PSigma.fst (PSigma.snd _v8_basis)) _v9_left) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v19_index)))) ((PSigma.fst _v8_basis)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v19_index))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    (((PSigma.fst (PSigma.snd _v8_basis)) _v10_right) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v19_index)))) ((PSigma.fst _v8_basis)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree))
    _v19_index))))))) _v11_output) (fun (_v20_endpoint : _v2_K) => (@Eq _v2_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing _v9_left _v10_right)
    _v11_output) _v20_endpoint)) (@Eq.ndrec _v2_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K _v4_targetRing _v7_degree (fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K
    _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing
    _v5_embedding (((PSigma.fst (PSigma.snd _v8_basis)) _v9_left) _v21_index)) ((PSigma.fst _v8_basis) _v21_index))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K _v4_targetRing _v7_degree (fun (_v22_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K
    _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing
    _v5_embedding (((PSigma.fst (PSigma.snd _v8_basis)) _v10_right) _v22_index)) ((PSigma.fst _v8_basis) _v22_index))))) (fun
    (_v23_endpoint : _v2_K) => (@Eq _v2_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing _v9_left _v10_right) _v11_output)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing _v23_endpoint _v11_output))) (@Eq.ndrec _v2_K
    _v10_right (fun (_v24_endpoint : _v2_K) => (@Eq _v2_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K
    _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing _v9_left _v10_right) _v11_output)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K _v4_targetRing _v7_degree (fun (_v25_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K
    _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing
    _v5_embedding (((PSigma.fst (PSigma.snd _v8_basis)) _v9_left) _v25_index)) ((PSigma.fst _v8_basis) _v25_index))))
    _v24_endpoint) _v11_output))) (@Eq.ndrec _v2_K _v9_left (fun (_v26_endpoint : _v2_K) => (@Eq _v2_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing _v9_left _v10_right) _v11_output) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K
    _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing _v26_endpoint _v10_right)
    _v11_output))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K _v4_targetRing _v7_degree (fun (_v27_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K
    _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing
    _v5_embedding (((PSigma.fst (PSigma.snd _v8_basis)) _v9_left) _v27_index)) ((PSigma.fst _v8_basis) _v27_index)))) (@Eq.ndrec
    _v2_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K _v4_targetRing _v7_degree (fun (_v28_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K
    _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing
    _v5_embedding (((PSigma.fst (PSigma.snd _v8_basis)) _v9_left) _v28_index)) ((PSigma.fst _v8_basis) _v28_index)))) (fun
    (_v29_endpoint : _v2_K) => (@Eq _v2_K _v29_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K _v4_targetRing
    _v7_degree (fun (_v30_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_degree)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    (((PSigma.fst (PSigma.snd _v8_basis)) _v9_left) _v30_index)) ((PSigma.fst _v8_basis) _v30_index)))))) rfl _v9_left
    ((PSigma.snd (PSigma.snd _v8_basis)) _v9_left))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K _v4_targetRing
    _v7_degree (fun (_v31_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_degree)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    (((PSigma.fst (PSigma.snd _v8_basis)) _v10_right) _v31_index)) ((PSigma.fst _v8_basis) _v31_index)))) (@Eq.ndrec _v2_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K _v4_targetRing _v7_degree (fun (_v32_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K
    _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing
    _v5_embedding (((PSigma.fst (PSigma.snd _v8_basis)) _v10_right) _v32_index)) ((PSigma.fst _v8_basis) _v32_index)))) (fun
    (_v33_endpoint : _v2_K) => (@Eq _v2_K _v33_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K _v4_targetRing
    _v7_degree (fun (_v34_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_degree)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    (((PSigma.fst (PSigma.snd _v8_basis)) _v10_right) _v34_index)) ((PSigma.fst _v8_basis) _v34_index)))))) rfl _v10_right
    ((PSigma.snd (PSigma.snd _v8_basis)) _v10_right))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_degree _v7_degree) (fun (_v35_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_degree _v7_degree)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    (((PSigma.fst (PSigma.snd _v8_basis)) _v9_left) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v35_index)))) ((PSigma.fst _v8_basis)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v35_index))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    (((PSigma.fst (PSigma.snd _v8_basis)) _v10_right) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v35_index)))) ((PSigma.fst _v8_basis)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree))
    _v35_index))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.ProductSums.sum_mul_sum _v2_K _v4_targetRing _v7_degree
    _v7_degree (fun (_v36_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_degree)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    (((PSigma.fst (PSigma.snd _v8_basis)) _v9_left) _v36_index)) ((PSigma.fst _v8_basis) _v36_index))) (fun (_v37_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_degree)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K
    _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing
    _v5_embedding (((PSigma.fst (PSigma.snd _v8_basis)) _v10_right) _v37_index)) ((PSigma.fst _v8_basis) _v37_index)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_degree _v7_degree) (fun (_v38_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_degree _v7_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    (((PSigma.fst (PSigma.snd _v8_basis)) _v9_left) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v38_index)))) ((PSigma.fst _v8_basis)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v38_index))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    (((PSigma.fst (PSigma.snd _v8_basis)) _v10_right) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v38_index)))) ((PSigma.fst _v8_basis)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v38_index)))))
    _v11_output))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_degree _v7_degree) (fun (_v39_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_degree _v7_degree)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    (((PSigma.fst (PSigma.snd _v8_basis)) _v9_left) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v39_index)))) ((PSigma.fst _v8_basis)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v39_index))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    (((PSigma.fst (PSigma.snd _v8_basis)) _v10_right) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v39_index)))) ((PSigma.fst _v8_basis)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree))
    _v39_index)))))) _v11_output))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v3_sourceRing
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_degree _v7_degree) (fun (_v40_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_degree _v7_degree)))
    => ((PSigma.fst _v6_retraction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing
    _v5_embedding (((PSigma.fst (PSigma.snd _v8_basis)) _v9_left) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v40_index)))) ((PSigma.fst _v8_basis)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v40_index))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    (((PSigma.fst (PSigma.snd _v8_basis)) _v10_right) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v40_index)))) ((PSigma.fst _v8_basis)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v40_index)))))
    _v11_output)))) (project_sum _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding _v6_retraction
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_degree _v7_degree) (fun (_v41_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_degree _v7_degree)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing
    _v5_embedding (((PSigma.fst (PSigma.snd _v8_basis)) _v9_left) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v41_index)))) ((PSigma.fst _v8_basis)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v41_index))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    (((PSigma.fst (PSigma.snd _v8_basis)) _v10_right) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v41_index)))) ((PSigma.fst _v8_basis)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v41_index)))))
    _v11_output)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v3_sourceRing
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_degree _v7_degree) (fun (_v42_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_degree _v7_degree)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v3_sourceRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v3_sourceRing (((PSigma.fst (PSigma.snd _v8_basis)) _v9_left)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v42_index)))
    (((PSigma.fst (PSigma.snd _v8_basis)) _v10_right) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v42_index)))) ((PSigma.fst
    _v6_retraction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing ((PSigma.fst _v8_basis) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v42_index))) ((PSigma.fst _v8_basis)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v42_index))))
    _v11_output))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v3_sourceRing
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_degree _v7_degree) (fun (_v43_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_degree _v7_degree)))
    => ((PSigma.fst _v6_retraction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v2_K _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing
    _v5_embedding (((PSigma.fst (PSigma.snd _v8_basis)) _v9_left) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v43_index)))) ((PSigma.fst _v8_basis)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v43_index))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mapScalar _v1_F _v2_K _v3_sourceRing _v4_targetRing _v5_embedding
    (((PSigma.fst (PSigma.snd _v8_basis)) _v10_right) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v43_index)))) ((PSigma.fst _v8_basis)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v43_index)))))
    _v11_output))) (fun (_v44_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_degree _v7_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v3_sourceRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v3_sourceRing (((PSigma.fst (PSigma.snd _v8_basis)) _v9_left) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v44_index))) (((PSigma.fst (PSigma.snd
    _v8_basis)) _v10_right) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree
    _v7_degree)) _v44_index)))) ((PSigma.fst _v6_retraction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K
    _v4_targetRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v4_targetRing ((PSigma.fst _v8_basis) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v44_index))) ((PSigma.fst
    _v8_basis) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree))
    _v44_index)))) _v11_output)))) (fun (_v45_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_degree _v7_degree))) => (project_weighted_product _v1_F _v2_K
    _v3_sourceRing _v4_targetRing _v5_embedding _v6_retraction (((PSigma.fst (PSigma.snd _v8_basis)) _v9_left) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v45_index))) (((PSigma.fst
    (PSigma.snd _v8_basis)) _v10_right) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v7_degree _v7_degree)) _v45_index))) ((PSigma.fst _v8_basis) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v45_index))) ((PSigma.fst _v8_basis)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v7_degree _v7_degree)) _v45_index)))
    _v11_output))))

theorem sum_product_rows (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_rows :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_values
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_columns)
    _v3_rows)) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rows (fun (_v6_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v4_columns (fun (_v7_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (_v5_values
    _v6_index _v7_index))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_columns) (fun (_v8_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_columns))) =>
    (_v5_values (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns))
    _v8_index)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns))
    _v8_index)))))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_columns) (fun (_v9_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_columns))) =>
    (_v5_values (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns))
    _v9_index)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns))
    _v9_index))))) (fun (_v10_endpoint : _v1_F) => (@Eq _v1_F _v10_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_columns) (fun (_v11_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_rows _v4_columns))) =>
    (_v5_values (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns))
    _v11_index)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_rows _v4_columns))
    _v11_index))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v3_rows (fun (_v12_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring _v4_columns (fun (_v13_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_columns)) => (_v5_values
    _v12_index _v13_index))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.ProductSums.sum_flat_product_rows _v1_F _v2_ring
    _v3_rows _v4_columns _v5_values))

def tensor_basis_descent (_v1_F : Type) (_v2_K : Type) (_v3_X : Type) (_v4_Y : Type) (_v5_Z : Type) (_v6_sourceRing :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v7_extensionRing :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v2_K)) (_v8_embedding :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.RingHom _v1_F _v2_K _v6_sourceRing _v7_extensionRing)) (_v9_retraction :
    (NormalizedRetraction _v1_F _v2_K _v6_sourceRing _v7_extensionRing _v8_embedding)) (_v10_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_basis : (CoordinateFrame _v1_F _v2_K _v6_sourceRing _v7_extensionRing
    _v8_embedding _v10_degree)) (_v12_ground : (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v1_F _v3_X _v4_Y _v5_Z))
    (_v13_extension : (rdpc.MatrixMultiplicationExponent.TensorData.Tensor _v2_K _v3_X _v4_Y _v5_Z)) (_v17_projectedCoefficient :
    ((∀ (_v14_left : _v3_X), ((∀ (_v15_right : _v4_Y), ((∀ (_v16_output : _v5_Z), (((PSigma.fst _v9_retraction) (_v13_extension
    _v14_left _v15_right _v16_output)) = (_v12_ground _v14_left _v15_right _v16_output))) : Prop)) : Prop)) : Prop)) (_v18_rank :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v19_witness :
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition _v2_K _v3_X _v4_Y _v5_Z _v7_extensionRing _v13_extension
    _v18_rank)) : (rdpc.MatrixMultiplicationExponent.TensorCalculus.RankDecomposition _v1_F _v3_X _v4_Y _v5_Z _v6_sourceRing
    _v12_ground (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v18_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v10_degree _v10_degree))) :=
  (PSigma.mk (fun (_v20_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v18_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_degree _v10_degree)))) => (fun (_v21_position : _v3_X) =>
    (((PSigma.fst (PSigma.snd _v11_basis)) ((PSigma.fst _v19_witness) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v18_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v10_degree _v10_degree))) _v20_term)) _v21_position)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v10_degree _v10_degree)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v18_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v10_degree _v10_degree))) _v20_term))))))) (PSigma.mk (fun (_v22_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v18_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_degree
    _v10_degree)))) => (fun (_v23_position : _v4_Y) => (((PSigma.fst (PSigma.snd _v11_basis)) ((PSigma.fst (PSigma.snd
    _v19_witness)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v18_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_degree _v10_degree))) _v22_term)) _v23_position)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v10_degree _v10_degree)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v18_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v10_degree _v10_degree))) _v22_term))))))) (PSigma.mk (fun (_v24_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v18_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_degree
    _v10_degree)))) => (fun (_v25_position : _v5_Z) => ((PSigma.fst _v9_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v7_extensionRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v7_extensionRing ((PSigma.fst _v11_basis) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v10_degree _v10_degree)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v18_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v10_degree _v10_degree))) _v24_term))))) ((PSigma.fst _v11_basis) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v10_degree _v10_degree)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v18_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v10_degree _v10_degree))) _v24_term)))))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_witness))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v18_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v10_degree _v10_degree))) _v24_term)) _v25_position))))) (fun (_v26_left : _v3_X) => (fun (_v27_right : _v4_Y) => (fun
    (_v28_output : _v5_Z) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v6_sourceRing _v18_rank
    (fun (_v29_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v6_sourceRing (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v10_degree _v10_degree) (fun (_v30_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_degree _v10_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v6_sourceRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v6_sourceRing (((PSigma.fst (PSigma.snd _v11_basis)) ((PSigma.fst _v19_witness) _v29_index _v26_left)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v10_degree _v10_degree)) _v30_index)))
    (((PSigma.fst (PSigma.snd _v11_basis)) ((PSigma.fst (PSigma.snd _v19_witness)) _v29_index _v27_right)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v10_degree _v10_degree)) _v30_index))))
    ((PSigma.fst _v9_retraction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v7_extensionRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v7_extensionRing ((PSigma.fst _v11_basis) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v10_degree _v10_degree)) _v30_index))) ((PSigma.fst _v11_basis)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v10_degree _v10_degree))
    _v30_index)))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_witness))) _v29_index _v28_output)))))))) (fun (_v31_endpoint :
    _v1_F) => (@Eq _v1_F (_v12_ground _v26_left _v27_right _v28_output) _v31_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v6_sourceRing _v18_rank (fun (_v32_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_rank)) => ((PSigma.fst _v9_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v7_extensionRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v7_extensionRing ((PSigma.fst _v19_witness) _v32_index _v26_left)
    ((PSigma.fst (PSigma.snd _v19_witness)) _v32_index _v27_right)) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_witness)))
    _v32_index _v28_output))))) (fun (_v33_endpoint : _v1_F) => (@Eq _v1_F (_v12_ground _v26_left _v27_right _v28_output)
    _v33_endpoint)) (@Eq.ndrec _v1_F ((PSigma.fst _v9_retraction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K
    _v7_extensionRing _v18_rank (fun (_v34_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v7_extensionRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v7_extensionRing ((PSigma.fst _v19_witness) _v34_index _v26_left)
    ((PSigma.fst (PSigma.snd _v19_witness)) _v34_index _v27_right)) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_witness)))
    _v34_index _v28_output))))) (fun (_v35_endpoint : _v1_F) => (@Eq _v1_F (_v12_ground _v26_left _v27_right _v28_output)
    _v35_endpoint)) (@Eq.ndrec _v1_F ((PSigma.fst _v9_retraction) (_v13_extension _v26_left _v27_right _v28_output)) (fun
    (_v36_endpoint : _v1_F) => (@Eq _v1_F (_v12_ground _v26_left _v27_right _v28_output) _v36_endpoint)) (@Eq.ndrec _v1_F
    ((PSigma.fst _v9_retraction) (_v13_extension _v26_left _v27_right _v28_output)) (fun (_v37_endpoint : _v1_F) => (@Eq _v1_F
    _v37_endpoint ((PSigma.fst _v9_retraction) (_v13_extension _v26_left _v27_right _v28_output)))) rfl (_v12_ground _v26_left
    _v27_right _v28_output) (_v17_projectedCoefficient _v26_left _v27_right _v28_output)) ((PSigma.fst _v9_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K _v7_extensionRing _v18_rank (fun (_v38_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_rank)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K
    _v7_extensionRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v7_extensionRing ((PSigma.fst _v19_witness)
    _v38_index _v26_left) ((PSigma.fst (PSigma.snd _v19_witness)) _v38_index _v27_right)) ((PSigma.fst (PSigma.snd (PSigma.snd
    _v19_witness))) _v38_index _v28_output))))) (@Eq.ndrec _v2_K (_v13_extension _v26_left _v27_right _v28_output) (fun
    (_v39_endpoint : _v2_K) => (@Eq _v1_F ((PSigma.fst _v9_retraction) (_v13_extension _v26_left _v27_right _v28_output))
    ((PSigma.fst _v9_retraction) _v39_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v2_K _v7_extensionRing
    _v18_rank (fun (_v40_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v7_extensionRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v7_extensionRing ((PSigma.fst _v19_witness) _v40_index _v26_left)
    ((PSigma.fst (PSigma.snd _v19_witness)) _v40_index _v27_right)) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_witness)))
    _v40_index _v28_output)))) ((PSigma.snd (PSigma.snd (PSigma.snd _v19_witness))) _v26_left _v27_right _v28_output)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v6_sourceRing _v18_rank (fun (_v41_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_rank)) => ((PSigma.fst _v9_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v7_extensionRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v7_extensionRing ((PSigma.fst _v19_witness) _v41_index _v26_left)
    ((PSigma.fst (PSigma.snd _v19_witness)) _v41_index _v27_right)) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_witness)))
    _v41_index _v28_output))))) (project_sum _v1_F _v2_K _v6_sourceRing _v7_extensionRing _v8_embedding _v9_retraction _v18_rank
    (fun (_v42_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v7_extensionRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v7_extensionRing ((PSigma.fst _v19_witness) _v42_index _v26_left)
    ((PSigma.fst (PSigma.snd _v19_witness)) _v42_index _v27_right)) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_witness)))
    _v42_index _v28_output))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v6_sourceRing _v18_rank (fun
    (_v43_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v6_sourceRing (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v10_degree _v10_degree) (fun (_v44_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_degree _v10_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v6_sourceRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v6_sourceRing (((PSigma.fst (PSigma.snd _v11_basis)) ((PSigma.fst _v19_witness) _v43_index _v26_left)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v10_degree _v10_degree)) _v44_index)))
    (((PSigma.fst (PSigma.snd _v11_basis)) ((PSigma.fst (PSigma.snd _v19_witness)) _v43_index _v27_right)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v10_degree _v10_degree)) _v44_index))))
    ((PSigma.fst _v9_retraction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v7_extensionRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v7_extensionRing ((PSigma.fst _v11_basis) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v10_degree _v10_degree)) _v44_index))) ((PSigma.fst _v11_basis)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v10_degree _v10_degree))
    _v44_index)))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_witness))) _v43_index _v28_output))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v6_sourceRing _v18_rank (fun (_v45_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_rank)) => ((PSigma.fst _v9_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v7_extensionRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v7_extensionRing ((PSigma.fst _v19_witness) _v45_index _v26_left)
    ((PSigma.fst (PSigma.snd _v19_witness)) _v45_index _v27_right)) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_witness)))
    _v45_index _v28_output)))) (fun (_v46_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_rank)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v6_sourceRing (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v10_degree _v10_degree) (fun (_v47_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_degree _v10_degree))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v6_sourceRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v6_sourceRing (((PSigma.fst (PSigma.snd _v11_basis)) ((PSigma.fst _v19_witness) _v46_index _v26_left)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v10_degree _v10_degree)) _v47_index)))
    (((PSigma.fst (PSigma.snd _v11_basis)) ((PSigma.fst (PSigma.snd _v19_witness)) _v46_index _v27_right)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v10_degree _v10_degree)) _v47_index))))
    ((PSigma.fst _v9_retraction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v7_extensionRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v7_extensionRing ((PSigma.fst _v11_basis) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v10_degree _v10_degree)) _v47_index))) ((PSigma.fst _v11_basis)
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v10_degree _v10_degree))
    _v47_index)))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_witness))) _v46_index _v28_output))))))) (fun (_v48_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_rank)) => (project_basis_product _v1_F _v2_K _v6_sourceRing
    _v7_extensionRing _v8_embedding _v9_retraction _v10_degree _v11_basis ((PSigma.fst _v19_witness) _v48_index _v26_left)
    ((PSigma.fst (PSigma.snd _v19_witness)) _v48_index _v27_right) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_witness))) _v48_index
    _v28_output))))) ((rdpc.MatrixMultiplicationExponent.TensorCalculus.sumRankOne _v1_F _v3_X _v4_Y _v5_Z _v6_sourceRing
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v18_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_degree
    _v10_degree)) (fun (_v49_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v18_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_degree
    _v10_degree)))) => (fun (_v50_position : _v3_X) => (((PSigma.fst (PSigma.snd _v11_basis)) ((PSigma.fst _v19_witness)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v18_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_degree _v10_degree))) _v49_term)) _v50_position)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v10_degree _v10_degree)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v18_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v10_degree _v10_degree))) _v49_term))))))) (fun (_v51_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v18_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_degree
    _v10_degree)))) => (fun (_v52_position : _v4_Y) => (((PSigma.fst (PSigma.snd _v11_basis)) ((PSigma.fst (PSigma.snd
    _v19_witness)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v18_rank
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_degree _v10_degree))) _v51_term)) _v52_position)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v10_degree _v10_degree)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v18_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v10_degree _v10_degree))) _v51_term))))))) (fun (_v53_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v18_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_degree
    _v10_degree)))) => (fun (_v54_position : _v5_Z) => ((PSigma.fst _v9_retraction)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v7_extensionRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v7_extensionRing ((PSigma.fst _v11_basis) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v10_degree _v10_degree)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v18_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v10_degree _v10_degree))) _v53_term))))) ((PSigma.fst _v11_basis) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v10_degree _v10_degree)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v18_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v10_degree _v10_degree))) _v53_term)))))) ((PSigma.fst (PSigma.snd (PSigma.snd _v19_witness))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v18_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v10_degree _v10_degree))) _v53_term)) _v54_position)))))) _v26_left _v27_right _v28_output) (sum_product_rows _v1_F
    _v6_sourceRing _v18_rank (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_degree _v10_degree) (fun (_v55_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_rank)) => (fun (_v56_basisPair :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_degree _v10_degree)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v6_sourceRing
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v6_sourceRing (((PSigma.fst (PSigma.snd _v11_basis)) ((PSigma.fst
    _v19_witness) _v55_term _v26_left)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v10_degree _v10_degree)) _v56_basisPair))) (((PSigma.fst (PSigma.snd _v11_basis)) ((PSigma.fst (PSigma.snd _v19_witness))
    _v55_term _v27_right)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v10_degree
    _v10_degree)) _v56_basisPair)))) ((PSigma.fst _v9_retraction) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K
    _v7_extensionRing (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v2_K _v7_extensionRing ((PSigma.fst _v11_basis)
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v10_degree _v10_degree))
    _v56_basisPair))) ((PSigma.fst _v11_basis) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v10_degree _v10_degree)) _v56_basisPair)))) ((PSigma.fst
    (PSigma.snd (PSigma.snd _v19_witness))) _v55_term _v28_output))))))))))))))

end rdpc.MatrixMultiplicationExponent.RankComplexity.RingBasisDescent

end
