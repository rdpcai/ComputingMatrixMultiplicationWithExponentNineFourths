import rdpc.MatrixMultiplicationExponent.Application
import rdpc.MatrixMultiplicationExponent.Application.ArrayProducts
import rdpc.MatrixMultiplicationExponent.Application.Arrays
import rdpc.MatrixMultiplicationExponent.Application.NaturalOrder
import rdpc.MatrixMultiplicationExponent.Application.OperationCounts
import rdpc.MatrixMultiplicationExponent.Application.Rectangular
import rdpc.MatrixMultiplicationExponent.ArithmeticPrograms
import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.MatrixFormats
import rdpc.MatrixMultiplicationExponent.PolynomialAlgebra
import rdpc.MatrixMultiplicationExponent.PolynomialGrowth
import rdpc.MatrixMultiplicationExponent.ProgramConstruction
import rdpc.MatrixMultiplicationExponent.ProgramConstruction.InputPadding
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.SquarePowerRates.CertificateData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.Application.CountedProducts

theorem evaluateCountedGatePolynomial (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_constantCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inputCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_registerCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_constants : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_constantCount)) (_v7_inputs :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_inputCount)) (_v8_registerValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_registerCount)) (_v9_registerPolynomials :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    _v4_inputCount) _v5_registerCount)) (_v11_registerAgreement : ((∀ (_v10_evaluatedRegister :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registerCount)), ((_v8_registerValues _v10_evaluatedRegister) =
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v10_evaluatedRegister)))) : Prop)) (_v12_gate :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate _v3_constantCount _v4_inputCount _v5_registerCount)) :
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateEval _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v5_registerCount _v6_constants _v7_inputs _v8_registerValues _v12_gate) =
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gatePolynomial _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v5_registerCount _v6_constants _v9_registerPolynomials _v12_gate))) :=
  (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.dttRec_Gate _v3_constantCount _v4_inputCount _v5_registerCount (fun
    (_v13_gateValue : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate _v3_constantCount _v4_inputCount
    _v5_registerCount)) => ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gateEval _v1_F _v2_ring _v3_constantCount
    _v4_inputCount _v5_registerCount _v6_constants _v7_inputs _v8_registerValues _v13_gateValue) =
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.gatePolynomial _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v5_registerCount _v6_constants _v9_registerPolynomials _v13_gateValue)))) (fun (_v14_selected :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_constantCount)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v4_inputCount (_v6_constants _v14_selected)))
    (fun (_v15_endpoint : _v1_F) => (@Eq _v1_F _v15_endpoint (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F
    _v2_ring _v4_inputCount _v7_inputs (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.constant _v1_F _v2_ring _v4_inputCount
    (_v6_constants _v14_selected))))) rfl (_v6_constants _v14_selected)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate_constant _v1_F _v2_ring _v4_inputCount _v7_inputs (_v6_constants
    _v14_selected)))) (fun (_v16_selected : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inputCount)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring _v4_inputCount _v16_selected)) (fun
    (_v17_endpoint : _v1_F) => (@Eq _v1_F _v17_endpoint (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F
    _v2_ring _v4_inputCount _v7_inputs (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F _v2_ring _v4_inputCount
    _v16_selected)))) rfl (_v7_inputs _v16_selected) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate_variable _v1_F
    _v2_ring _v4_inputCount _v7_inputs _v16_selected))) (fun (_v18_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v5_registerCount)) => (fun (_v19_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registerCount)) =>
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v18_leftIndex)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring
    _v4_inputCount _v7_inputs (_v9_registerPolynomials _v19_rightIndex))) (fun (_v20_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v8_registerValues _v18_leftIndex) (_v8_registerValues
    _v19_rightIndex)) _v20_endpoint)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v18_leftIndex)) (_v8_registerValues _v19_rightIndex)) (fun (_v21_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v8_registerValues _v18_leftIndex) (_v8_registerValues
    _v19_rightIndex)) _v21_endpoint)) (@Eq.ndrec _v1_F (_v8_registerValues _v18_leftIndex) (fun (_v22_endpoint : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v8_registerValues _v18_leftIndex)
    (_v8_registerValues _v19_rightIndex)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v22_endpoint
    (_v8_registerValues _v19_rightIndex)))) rfl (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring
    _v4_inputCount _v7_inputs (_v9_registerPolynomials _v18_leftIndex)) (_v11_registerAgreement _v18_leftIndex))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v18_leftIndex)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring
    _v4_inputCount _v7_inputs (_v9_registerPolynomials _v19_rightIndex))) (@Eq.ndrec _v1_F (_v8_registerValues _v19_rightIndex)
    (fun (_v23_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v18_leftIndex)) (_v8_registerValues _v19_rightIndex))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v18_leftIndex)) _v23_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate
    _v1_F _v2_ring _v4_inputCount _v7_inputs (_v9_registerPolynomials _v19_rightIndex)) (_v11_registerAgreement _v19_rightIndex)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_inputCount (_v9_registerPolynomials
    _v18_leftIndex) (_v9_registerPolynomials _v19_rightIndex))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_inputCount (_v9_registerPolynomials
    _v18_leftIndex) (_v9_registerPolynomials _v19_rightIndex))) (fun (_v24_endpoint : _v1_F) => (@Eq _v1_F _v24_endpoint
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_inputCount (_v9_registerPolynomials
    _v18_leftIndex) (_v9_registerPolynomials _v19_rightIndex))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v18_leftIndex)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring
    _v4_inputCount _v7_inputs (_v9_registerPolynomials _v19_rightIndex)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate_add _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v18_leftIndex) (_v9_registerPolynomials _v19_rightIndex)))))) (fun (_v25_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registerCount)) => (fun (_v26_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registerCount)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v25_leftIndex)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring
    _v4_inputCount _v7_inputs (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v4_inputCount
    (_v9_registerPolynomials _v26_rightIndex)))) (fun (_v27_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v8_registerValues _v25_leftIndex)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v8_registerValues _v26_rightIndex))) _v27_endpoint))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v25_leftIndex)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (_v8_registerValues _v26_rightIndex))) (fun (_v28_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v8_registerValues _v25_leftIndex)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v8_registerValues _v26_rightIndex))) _v28_endpoint))
    (@Eq.ndrec _v1_F (_v8_registerValues _v25_leftIndex) (fun (_v29_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (_v8_registerValues _v25_leftIndex)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v8_registerValues _v26_rightIndex)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v29_endpoint
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v8_registerValues _v26_rightIndex))))) rfl
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v25_leftIndex)) (_v11_registerAgreement _v25_leftIndex))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v25_leftIndex)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring
    _v4_inputCount _v7_inputs (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v4_inputCount
    (_v9_registerPolynomials _v26_rightIndex)))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (_v8_registerValues _v26_rightIndex)) (fun (_v30_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v25_leftIndex)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (_v8_registerValues _v26_rightIndex))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v25_leftIndex)) _v30_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate
    _v1_F _v2_ring _v4_inputCount _v7_inputs (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring
    _v4_inputCount (_v9_registerPolynomials _v26_rightIndex))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v26_rightIndex))) (fun (_v31_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v8_registerValues _v26_rightIndex)) _v31_endpoint))
    (@Eq.ndrec _v1_F (_v8_registerValues _v26_rightIndex) (fun (_v32_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (_v8_registerValues _v26_rightIndex))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v32_endpoint))) rfl
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v26_rightIndex)) (_v11_registerAgreement _v26_rightIndex))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v4_inputCount (_v9_registerPolynomials
    _v26_rightIndex))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring
    _v4_inputCount _v7_inputs (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v4_inputCount
    (_v9_registerPolynomials _v26_rightIndex))) (fun (_v33_endpoint : _v1_F) => (@Eq _v1_F _v33_endpoint
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v4_inputCount (_v9_registerPolynomials
    _v26_rightIndex))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v26_rightIndex))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate_neg _v1_F _v2_ring
    _v4_inputCount _v7_inputs (_v9_registerPolynomials _v26_rightIndex))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_inputCount (_v9_registerPolynomials
    _v25_leftIndex) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v4_inputCount
    (_v9_registerPolynomials _v26_rightIndex)))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate
    _v1_F _v2_ring _v4_inputCount _v7_inputs (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring
    _v4_inputCount (_v9_registerPolynomials _v25_leftIndex) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F
    _v2_ring _v4_inputCount (_v9_registerPolynomials _v26_rightIndex)))) (fun (_v34_endpoint : _v1_F) => (@Eq _v1_F _v34_endpoint
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F _v2_ring _v4_inputCount (_v9_registerPolynomials
    _v25_leftIndex) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v4_inputCount
    (_v9_registerPolynomials _v26_rightIndex)))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v25_leftIndex)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring
    _v4_inputCount _v7_inputs (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg _v1_F _v2_ring _v4_inputCount
    (_v9_registerPolynomials _v26_rightIndex)))) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate_add _v1_F _v2_ring
    _v4_inputCount _v7_inputs (_v9_registerPolynomials _v25_leftIndex) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.neg
    _v1_F _v2_ring _v4_inputCount (_v9_registerPolynomials _v26_rightIndex))))))) (fun (_v35_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registerCount)) => (fun (_v36_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registerCount)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v35_leftIndex)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring
    _v4_inputCount _v7_inputs (_v9_registerPolynomials _v36_rightIndex))) (fun (_v37_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v8_registerValues _v35_leftIndex) (_v8_registerValues
    _v36_rightIndex)) _v37_endpoint)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v35_leftIndex)) (_v8_registerValues _v36_rightIndex)) (fun (_v38_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v8_registerValues _v35_leftIndex) (_v8_registerValues
    _v36_rightIndex)) _v38_endpoint)) (@Eq.ndrec _v1_F (_v8_registerValues _v35_leftIndex) (fun (_v39_endpoint : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (_v8_registerValues _v35_leftIndex)
    (_v8_registerValues _v36_rightIndex)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v39_endpoint
    (_v8_registerValues _v36_rightIndex)))) rfl (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring
    _v4_inputCount _v7_inputs (_v9_registerPolynomials _v35_leftIndex)) (_v11_registerAgreement _v35_leftIndex))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v35_leftIndex)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring
    _v4_inputCount _v7_inputs (_v9_registerPolynomials _v36_rightIndex))) (@Eq.ndrec _v1_F (_v8_registerValues _v36_rightIndex)
    (fun (_v40_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v35_leftIndex)) (_v8_registerValues _v36_rightIndex))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v35_leftIndex)) _v40_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate
    _v1_F _v2_ring _v4_inputCount _v7_inputs (_v9_registerPolynomials _v36_rightIndex)) (_v11_registerAgreement _v36_rightIndex)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v4_inputCount (_v9_registerPolynomials
    _v35_leftIndex) (_v9_registerPolynomials _v36_rightIndex))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v4_inputCount (_v9_registerPolynomials
    _v35_leftIndex) (_v9_registerPolynomials _v36_rightIndex))) (fun (_v41_endpoint : _v1_F) => (@Eq _v1_F _v41_endpoint
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F _v2_ring _v4_inputCount (_v9_registerPolynomials
    _v35_leftIndex) (_v9_registerPolynomials _v36_rightIndex))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v35_leftIndex)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring
    _v4_inputCount _v7_inputs (_v9_registerPolynomials _v36_rightIndex)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate_mul _v1_F _v2_ring _v4_inputCount _v7_inputs
    (_v9_registerPolynomials _v35_leftIndex) (_v9_registerPolynomials _v36_rightIndex)))))) _v12_gate)

theorem evaluateCountedProgramRegisters (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_constantCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inputCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_registerCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_constants : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_constantCount)) (_v7_inputs :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_inputCount)) (_v8_program :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v3_constantCount _v4_inputCount _v5_registerCount))
    (_v9_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_registerCount)) :
    (((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEval _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v5_registerCount _v6_constants _v7_inputs _v8_program) _v9_index) =
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v5_registerCount _v6_constants _v8_program) _v9_index))) :=
  ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.rec _v3_constantCount _v4_inputCount (fun (_v10_count :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_currentProgram :
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v3_constantCount _v4_inputCount _v10_count)) => (∀
    (_v12_registerIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_count)),
    (((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEval _v1_F _v2_ring _v3_constantCount _v4_inputCount _v10_count
    _v6_constants _v7_inputs _v11_currentProgram) _v12_registerIndex) =
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v10_count _v6_constants _v11_currentProgram) _v12_registerIndex))))) (fun (_v13_noRegister :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEval
    _v1_F _v2_ring _v3_constantCount _v4_inputCount rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v6_constants _v7_inputs
    (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.nil _v3_constantCount _v4_inputCount)) _v13_noRegister)
    = (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constantCount _v4_inputCount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v6_constants
    (@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.nil _v3_constantCount _v4_inputCount))
    _v13_noRegister))) _v13_noRegister)) (fun (_v14_previousCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v15_previous : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram _v3_constantCount _v4_inputCount
    _v14_previousCount)) => (fun (_v16_gate : (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.Gate _v3_constantCount
    _v4_inputCount _v14_previousCount)) => (fun (_v18_registerInduction : (∀ (_v17_registerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previousCount)),
    (((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEval _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v14_previousCount _v6_constants _v7_inputs _v15_previous) _v17_registerIndex) =
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v4_inputCount _v7_inputs
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v14_previousCount _v6_constants _v15_previous) _v17_registerIndex))))) => (fun (_v19_registerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousCount)))
    => (xmlSumElim% ((fun (_v20_headChoice : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previousCount) =
    _v19_registerIndex)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previousCount) (fun (_v21_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousCount)))
    => (((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEval _v1_F _v2_ring _v3_constantCount _v4_inputCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousCount) _v6_constants _v7_inputs
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step _v3_constantCount _v4_inputCount)
    _v14_previousCount _v15_previous _v16_gate)) _v21_endpoint) = (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate
    _v1_F _v2_ring _v4_inputCount _v7_inputs ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring _v3_constantCount _v4_inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousCount)
    _v6_constants ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step _v3_constantCount _v4_inputCount)
    _v14_previousCount _v15_previous _v16_gate)) _v21_endpoint)))) (evaluateCountedGatePolynomial _v1_F _v2_ring _v3_constantCount
    _v4_inputCount _v14_previousCount _v6_constants _v7_inputs (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEval
    _v1_F _v2_ring _v3_constantCount _v4_inputCount _v14_previousCount _v6_constants _v7_inputs _v15_previous)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F _v2_ring _v3_constantCount _v4_inputCount
    _v14_previousCount _v6_constants _v15_previous) _v18_registerInduction _v16_gate) _v19_registerIndex _v20_headChoice))) ((fun
    (_v23_tailChoice : (PSigma (fun (_v22_previousChoice : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previousCount))
    => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previousCount _v22_previousChoice) = _v19_registerIndex))))
    => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previousCount (PSigma.fst _v23_tailChoice))
    (fun (_v24_endpoint : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousCount))) => (((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programEval _v1_F _v2_ring _v3_constantCount
    _v4_inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousCount) _v6_constants _v7_inputs
    ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step _v3_constantCount _v4_inputCount)
    _v14_previousCount _v15_previous _v16_gate)) _v24_endpoint) = (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate
    _v1_F _v2_ring _v4_inputCount _v7_inputs ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.programPolynomial _v1_F
    _v2_ring _v3_constantCount _v4_inputCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousCount)
    _v6_constants ((@rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.UnrolledProgram.step _v3_constantCount _v4_inputCount)
    _v14_previousCount _v15_previous _v16_gate)) _v24_endpoint)))) (_v18_registerInduction (PSigma.fst _v23_tailChoice))
    _v19_registerIndex (PSigma.snd _v23_tailChoice)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    _v14_previousCount _v19_registerIndex)))))))) _v5_registerCount _v8_program) _v9_index)

theorem matrixOutputEvaluationAgreesWithProgramPolynomial (_v1_F : Type) (_v2_field :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F)) (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_columns :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_inner) _v3_rows)) (_v7_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_columns)
    _v4_inner)) (_v8_program : (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixAlgorithm _v1_F _v3_rows _v4_inner
    _v5_columns)) (_v9_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) (_v10_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) :
    (((rdpc.MatrixMultiplicationExponent.Application.Rectangular.evaluateRectangularProgram _v1_F _v2_field _v3_rows _v4_inner
    _v5_columns _v6_left _v7_right _v8_program) _v9_row _v10_column) =
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun
    (_v11_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v12_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v12_leftPosition) (PSigma.snd _v12_leftPosition)))) ((fun (_v13_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v13_rightPosition)
    (PSigma.snd _v13_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v11_inputIndex))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationPolynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmComputation _v1_F _v3_rows _v4_inner _v5_columns _v8_program))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmOutput _v1_F _v3_rows _v4_inner _v5_columns _v8_program _v9_row
    _v10_column)))) :=
  (evaluateCountedProgramRegisters _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationConstantCount _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmComputation _v1_F _v3_rows _v4_inner _v5_columns _v8_program))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationConstants _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmComputation _v1_F _v3_rows _v4_inner _v5_columns _v8_program)) (fun
    (_v14_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v15_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v15_leftPosition) (PSigma.snd _v15_leftPosition)))) ((fun (_v16_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v16_rightPosition)
    (PSigma.snd _v16_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v14_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationProgram _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmComputation _v1_F _v3_rows _v4_inner _v5_columns _v8_program))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmOutput _v1_F _v3_rows _v4_inner _v5_columns _v8_program _v9_row
    _v10_column))

theorem checkedTabulationIndexAtHead (_v1_actual : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_expected :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_equalSize :
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.SameSize _v1_actual _v2_expected)) :
    (((rdpc.MatrixMultiplicationExponent.Application.Arrays.checkedIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_actual) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_expected)
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.sameSizeSuccessor _v1_actual _v2_expected _v3_equalSize))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v2_expected)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_actual)) :=
  (@rdpc.MatrixMultiplicationExponent.Application.Arrays.SameSize.rec (fun (_v4_head_a :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_head_b : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_head_h
    : (rdpc.MatrixMultiplicationExponent.Application.Arrays.SameSize _v4_head_a _v5_head_b)) =>
    (((rdpc.MatrixMultiplicationExponent.Application.Arrays.checkedIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_head_a) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_head_b)
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.sameSizeSuccessor _v4_head_a _v5_head_b _v6_head_h))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_head_b)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v4_head_a))) (fun (_v7_head_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rfl) _v1_actual _v2_expected
    _v3_equalSize)

theorem checkedTabulationIndexAtTail (_v1_actual : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_expected :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_equalSize :
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.SameSize _v1_actual _v2_expected)) (_v4_predecessor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_expected)) :
    (((rdpc.MatrixMultiplicationExponent.Application.Arrays.checkedIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_actual) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_expected)
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.sameSizeSuccessor _v1_actual _v2_expected _v3_equalSize))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v2_expected _v4_predecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_actual
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.checkedIndex _v1_actual _v2_expected _v3_equalSize) _v4_predecessor)))
    :=
  ((@rdpc.MatrixMultiplicationExponent.Application.Arrays.SameSize.rec (fun (_v5_tail_a :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_tail_b : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_tail_h
    : (rdpc.MatrixMultiplicationExponent.Application.Arrays.SameSize _v5_tail_a _v6_tail_b)) => (∀ (_v8_predecessor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_tail_b)),
    (((rdpc.MatrixMultiplicationExponent.Application.Arrays.checkedIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_tail_a) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_tail_b)
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.sameSizeSuccessor _v5_tail_a _v6_tail_b _v7_tail_h))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v6_tail_b _v8_predecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_tail_a
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.checkedIndex _v5_tail_a _v6_tail_b _v7_tail_h) _v8_predecessor)))))
    (fun (_v9_tail_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v10_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_tail_n)) => rfl)) _v1_actual _v2_expected _v3_equalSize)
    _v4_predecessor)

theorem squareCountedTabulationPreservesEntry (_v1_F : Type) (_v2_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_entries : (∀ (_v3_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_length)), _v1_F)) (_v5_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_length)) : ((_v4_entries _v5_index) =
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.get _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v2_length _v4_entries))
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.checkedIndex (rdpc.MatrixMultiplicationExponent.Application.Arrays.size
    _v1_F (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v2_length _v4_entries)) _v2_length
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulateSize _v1_F _v2_length _v4_entries)) _v5_index))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_array_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (∀ (_v8_entries : (∀ (_v7_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_array_n)), _v1_F)), (∀ (_v9_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_array_n)), ((_v8_entries _v9_index) =
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.get _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v6_array_n _v8_entries))
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.checkedIndex (rdpc.MatrixMultiplicationExponent.Application.Arrays.size
    _v1_F (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v6_array_n _v8_entries)) _v6_array_n
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulateSize _v1_F _v6_array_n _v8_entries)) _v9_index)))))) (fun
    (_v11_emptyEntries : (∀ (_v10_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), _v1_F)) => (fun (_v12_emptyIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim ((_v11_emptyEntries _v12_emptyIndex) =
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.get _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v11_emptyEntries)) ((rdpc.MatrixMultiplicationExponent.Application.Arrays.checkedIndex
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v11_emptyEntries)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulateSize _v1_F rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v11_emptyEntries)) _v12_emptyIndex))) _v12_emptyIndex))) (fun (_v13_array_j :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v17_array_ih : (∀ (_v15_entries : (∀ (_v14_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)), _v1_F)), (∀ (_v16_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)), ((_v15_entries _v16_index) =
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.get _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j _v15_entries))
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.checkedIndex (rdpc.MatrixMultiplicationExponent.Application.Arrays.size
    _v1_F (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j _v15_entries)) _v13_array_j
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulateSize _v1_F _v13_array_j _v15_entries)) _v16_index)))))) => (fun
    (_v19_entries : (∀ (_v18_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_array_j))), _v1_F)) => (fun (_v20_arrayIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_array_j))) =>
    (xmlSumElim% ((fun (_v21_headChoice : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_array_j) =
    _v20_arrayIndex)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_array_j)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v13_array_j) (fun (_v22_endpoint : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_array_j))) => ((_v19_entries _v22_endpoint) =
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.get _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_array_j) _v19_entries)) ((rdpc.MatrixMultiplicationExponent.Application.Arrays.checkedIndex
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_array_j) _v19_entries)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_array_j)
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulateSize _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_array_j) _v19_entries)) _v22_endpoint)))) (@Eq.ndrec _v1_F
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.get _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_array_j) _v19_entries)) ((rdpc.MatrixMultiplicationExponent.Application.Arrays.checkedIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v23_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v23_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_array_j)
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.sameSizeSuccessor
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v24_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v24_tailIndex))))) _v13_array_j
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulateSize _v1_F _v13_array_j (fun (_v25_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v25_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_array_j))) (fun (_v26_endpoint : _v1_F) => (@Eq _v1_F
    _v26_endpoint ((rdpc.MatrixMultiplicationExponent.Application.Arrays.get _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_array_j) _v19_entries)) ((rdpc.MatrixMultiplicationExponent.Application.Arrays.checkedIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v27_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v27_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_array_j)
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.sameSizeSuccessor
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v28_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v28_tailIndex))))) _v13_array_j
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulateSize _v1_F _v13_array_j (fun (_v29_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v29_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_array_j))))) rfl
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.get _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_array_j) _v19_entries)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v30_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v30_tailIndex))))))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v31_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v31_tailIndex)))))))
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.checkedIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v32_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v32_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_array_j)
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.sameSizeSuccessor
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v33_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v33_tailIndex))))) _v13_array_j
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulateSize _v1_F _v13_array_j (fun (_v34_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v34_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_array_j)) (fun (_v36_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v35_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v35_tailIndex)))))))) => (@Eq _v1_F
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.get _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_array_j) _v19_entries)) ((rdpc.MatrixMultiplicationExponent.Application.Arrays.checkedIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v37_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v37_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_array_j)
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.sameSizeSuccessor
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v38_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v38_tailIndex))))) _v13_array_j
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulateSize _v1_F _v13_array_j (fun (_v39_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v39_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_array_j)))
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.get _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_array_j) _v19_entries)) _v36_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v40_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v40_tailIndex)))))) (checkedTabulationIndexAtHead
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v41_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v41_tailIndex))))) _v13_array_j
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulateSize _v1_F _v13_array_j (fun (_v42_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v42_tailIndex))))))) _v20_arrayIndex _v21_headChoice)))
    ((fun (_v44_tailChoice : (PSigma (fun (_v43_previousChoice : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j))
    => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v43_previousChoice) = _v20_arrayIndex)))) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_array_j)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j (PSigma.fst _v44_tailChoice)) (fun
    (_v45_endpoint : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_array_j))) => ((_v19_entries _v45_endpoint) = ((rdpc.MatrixMultiplicationExponent.Application.Arrays.get _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_array_j) _v19_entries)) ((rdpc.MatrixMultiplicationExponent.Application.Arrays.checkedIndex
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_array_j) _v19_entries)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_array_j)
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulateSize _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_array_j) _v19_entries)) _v45_endpoint)))) (@Eq.ndrec _v1_F
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.get _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_array_j) _v19_entries)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v46_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v46_tailIndex)))))
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.checkedIndex (rdpc.MatrixMultiplicationExponent.Application.Arrays.size
    _v1_F (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v47_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v47_tailIndex))))) _v13_array_j
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulateSize _v1_F _v13_array_j (fun (_v48_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v48_tailIndex))))) (PSigma.fst _v44_tailChoice)))) (fun
    (_v49_endpoint : _v1_F) => (@Eq _v1_F (_v19_entries (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j
    (PSigma.fst _v44_tailChoice))) _v49_endpoint)) (_v17_array_ih (fun (_v50_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v50_tailIndex))) (PSigma.fst _v44_tailChoice))
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.get _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_array_j) _v19_entries)) ((rdpc.MatrixMultiplicationExponent.Application.Arrays.checkedIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v51_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v51_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_array_j)
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.sameSizeSuccessor
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v52_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v52_tailIndex))))) _v13_array_j
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulateSize _v1_F _v13_array_j (fun (_v53_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v53_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j (PSigma.fst _v44_tailChoice)))) (@Eq.ndrec _v1_F
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.get _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_array_j) _v19_entries)) ((rdpc.MatrixMultiplicationExponent.Application.Arrays.checkedIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v54_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v54_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_array_j)
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.sameSizeSuccessor
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v55_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v55_tailIndex))))) _v13_array_j
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulateSize _v1_F _v13_array_j (fun (_v56_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v56_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j (PSigma.fst _v44_tailChoice)))) (fun (_v57_endpoint :
    _v1_F) => (@Eq _v1_F _v57_endpoint ((rdpc.MatrixMultiplicationExponent.Application.Arrays.get _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_array_j) _v19_entries)) ((rdpc.MatrixMultiplicationExponent.Application.Arrays.checkedIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v58_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v58_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_array_j)
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.sameSizeSuccessor
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v59_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v59_tailIndex))))) _v13_array_j
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulateSize _v1_F _v13_array_j (fun (_v60_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v60_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j (PSigma.fst _v44_tailChoice)))))) rfl
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.get _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_array_j) _v19_entries)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v61_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v61_tailIndex)))))
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.checkedIndex (rdpc.MatrixMultiplicationExponent.Application.Arrays.size
    _v1_F (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v62_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v62_tailIndex))))) _v13_array_j
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulateSize _v1_F _v13_array_j (fun (_v63_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v63_tailIndex))))) (PSigma.fst _v44_tailChoice))))
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v64_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v64_tailIndex)))))))
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.checkedIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v65_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v65_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_array_j)
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.sameSizeSuccessor
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v66_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v66_tailIndex))))) _v13_array_j
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulateSize _v1_F _v13_array_j (fun (_v67_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v67_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j (PSigma.fst _v44_tailChoice))) (fun (_v69_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v68_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v68_tailIndex)))))))) => (@Eq _v1_F
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.get _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_array_j) _v19_entries)) ((rdpc.MatrixMultiplicationExponent.Application.Arrays.checkedIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v70_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v70_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_array_j)
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.sameSizeSuccessor
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v71_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v71_tailIndex))))) _v13_array_j
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulateSize _v1_F _v13_array_j (fun (_v72_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v72_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j (PSigma.fst _v44_tailChoice))))
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.get _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_array_j) _v19_entries)) _v69_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v73_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v73_tailIndex)))))
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.checkedIndex (rdpc.MatrixMultiplicationExponent.Application.Arrays.size
    _v1_F (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v74_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v74_tailIndex))))) _v13_array_j
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulateSize _v1_F _v13_array_j (fun (_v75_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v75_tailIndex))))) (PSigma.fst _v44_tailChoice)))
    (checkedTabulationIndexAtTail (rdpc.MatrixMultiplicationExponent.Application.Arrays.size _v1_F
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulate _v1_F _v13_array_j (fun (_v76_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v76_tailIndex))))) _v13_array_j
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.tabulateSize _v1_F _v13_array_j (fun (_v77_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_array_j)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_array_j _v77_tailIndex)))) (PSigma.fst _v44_tailChoice)))))
    _v20_arrayIndex (PSigma.snd _v44_tailChoice)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v13_array_j
    _v20_arrayIndex))))))) _v2_length) _v4_entries _v5_index)

theorem matrixPackingPreservesEntry (_v1_F : Type) (_v2_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_columns :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_entries : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_columns) _v2_rows)) (_v5_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_rows)) (_v6_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_columns)) : ((_v4_entries _v5_row _v6_column) = ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F
    _v2_rows _v3_columns (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F _v2_rows _v3_columns
    _v4_entries)) _v5_row _v6_column)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v7_matrix_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v10_matrixEntries : (∀ (_v8_rowInput :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_matrix_n)), (∀ (_v9_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_columns)), _v1_F))), (∀ (_v11_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_matrix_n)), (∀ (_v12_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_columns)), ((_v10_matrixEntries _v11_row _v12_column) =
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F _v7_matrix_n _v3_columns
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F _v7_matrix_n _v3_columns _v10_matrixEntries))
    _v11_row _v12_column)))))) (fun (_v15_emptyMatrix : (∀ (_v13_rowInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), (∀ (_v14_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_columns)), _v1_F))) => (fun (_v16_emptyRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v17_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_columns)) => (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim
    ((_v15_emptyMatrix _v16_emptyRow _v17_column) = ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_columns
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_columns _v15_emptyMatrix)) _v16_emptyRow _v17_column))
    _v16_emptyRow)))) (fun (_v18_matrix_j : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v24_matrix_ih : (∀
    (_v21_matrixEntries : (∀ (_v19_rowInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_matrix_j)), (∀ (_v20_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_columns)), _v1_F))), (∀ (_v22_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_matrix_j)), (∀ (_v23_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_columns)), ((_v21_matrixEntries _v22_row _v23_column) =
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F _v18_matrix_j _v3_columns
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F _v18_matrix_j _v3_columns _v21_matrixEntries))
    _v22_row _v23_column)))))) => (fun (_v27_matrixEntries : (∀ (_v25_rowInput : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_matrix_j))), (∀ (_v26_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_columns)), _v1_F))) => (fun (_v28_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_matrix_j))) =>
    (fun (_v29_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_columns)) => (xmlSumElim% ((fun (_v30_headChoice :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_matrix_j) = _v28_row)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_matrix_j))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_matrix_j) (fun (_v31_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_matrix_j))) =>
    ((_v27_matrixEntries _v31_endpoint _v29_column) = ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_matrix_j) _v3_columns
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_matrix_j) _v3_columns _v27_matrixEntries)) _v31_endpoint
    _v29_column))) (squareCountedTabulationPreservesEntry _v1_F _v3_columns (_v27_matrixEntries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v18_matrix_j)) _v29_column) _v28_row _v30_headChoice))) ((fun
    (_v33_tailChoice : (PSigma (fun (_v32_previousChoice : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_matrix_j)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_matrix_j _v32_previousChoice) = _v28_row)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_matrix_j))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_matrix_j (PSigma.fst _v33_tailChoice)) (fun (_v34_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_matrix_j))) =>
    ((_v27_matrixEntries _v34_endpoint _v29_column) = ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_matrix_j) _v3_columns
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_matrix_j) _v3_columns _v27_matrixEntries)) _v34_endpoint
    _v29_column))) (_v24_matrix_ih (fun (_v35_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v18_matrix_j)) =>
    (_v27_matrixEntries (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v18_matrix_j _v35_tailRow))) (PSigma.fst
    _v33_tailChoice) _v29_column) _v28_row (PSigma.snd _v33_tailChoice))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v18_matrix_j _v28_row)))))))) _v2_rows) _v4_entries _v5_row
    _v6_column)

theorem matrixPolynomialEvaluationGivesDotProduct (_v1_F : Type) (_v2_field :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F)) (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_inner : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_columns :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_inner) _v3_rows)) (_v7_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_columns)
    _v4_inner)) (_v8_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) (_v9_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) :
    ((rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v10_inputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v11_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => (_v6_left (PSigma.fst _v11_leftPosition) (PSigma.snd _v11_leftPosition)))) ((fun (_v12_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v12_rightPosition)
    (PSigma.snd _v12_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v10_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v4_inner _v5_columns _v8_row
    _v9_column)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v4_inner (fun (_v13_inner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F _v3_rows _v4_inner
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F _v3_rows _v4_inner _v6_left)) _v8_row _v13_inner)
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F _v4_inner _v5_columns
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F _v4_inner _v5_columns _v7_right)) _v13_inner
    _v9_column))))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v4_inner (fun (_v14_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v15_inputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v16_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => (_v6_left (PSigma.fst _v16_leftPosition) (PSigma.snd _v16_leftPosition)))) ((fun (_v17_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v17_rightPosition)
    (PSigma.snd _v17_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v15_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v14_index))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v14_index _v9_column)))))) (fun
    (_v18_value : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v19_inputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v20_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => (_v6_left (PSigma.fst _v20_leftPosition) (PSigma.snd _v20_leftPosition)))) ((fun (_v21_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v21_rightPosition)
    (PSigma.snd _v21_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v19_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v4_inner _v5_columns _v8_row
    _v9_column)) _v18_value)) ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v22_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((∀ (_v23_polynomials :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)) _v22_length)),
    ((rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v24_inputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v25_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => (_v6_left (PSigma.fst _v25_leftPosition) (PSigma.snd _v25_leftPosition)))) ((fun (_v26_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v26_rightPosition)
    (PSigma.snd _v26_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v24_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v22_length _v23_polynomials)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v22_length (fun (_v27_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v22_length)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun
    (_v28_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v29_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v29_leftPosition) (PSigma.snd _v29_leftPosition)))) ((fun (_v30_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v30_rightPosition)
    (PSigma.snd _v30_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v28_inputIndex))))
    (_v23_polynomials _v27_index)))))) : Prop)) (fun (_v31_polynomials : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate_constant _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v32_inputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v33_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => (_v6_left (PSigma.fst _v33_leftPosition) (PSigma.snd _v33_leftPosition)))) ((fun (_v34_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v34_rightPosition)
    (PSigma.snd _v34_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v32_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field)))) (fun (_v35_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v44_induction : ((∀
    (_v36_polynomials : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)) _v35_previous)),
    ((rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v37_inputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v38_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => (_v6_left (PSigma.fst _v38_leftPosition) (PSigma.snd _v38_leftPosition)))) ((fun (_v39_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v39_rightPosition)
    (PSigma.snd _v39_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v37_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v35_previous _v36_polynomials)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v35_previous (fun (_v40_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v35_previous)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun
    (_v41_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v42_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v42_leftPosition) (PSigma.snd _v42_leftPosition)))) ((fun (_v43_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v43_rightPosition)
    (PSigma.snd _v43_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v41_inputIndex))))
    (_v36_polynomials _v40_index)))))) : Prop)) => (fun (_v45_polynomials : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v35_previous))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v46_inputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v47_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => (_v6_left (PSigma.fst _v47_leftPosition) (PSigma.snd _v47_leftPosition)))) ((fun (_v48_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v48_rightPosition)
    (PSigma.snd _v48_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v46_inputIndex))))
    (_v45_polynomials (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v35_previous)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun
    (_v49_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v50_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v50_leftPosition) (PSigma.snd _v50_leftPosition)))) ((fun (_v51_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v51_rightPosition)
    (PSigma.snd _v51_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v49_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v35_previous (fun (_v52_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v35_previous)) => (_v45_polynomials
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v35_previous _v52_index)))))) (fun (_v53_value : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun
    (_v54_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v55_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v55_leftPosition) (PSigma.snd _v55_leftPosition)))) ((fun (_v56_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v56_rightPosition)
    (PSigma.snd _v56_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v54_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.add _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (_v45_polynomials
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v35_previous))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v35_previous (fun (_v57_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v35_previous)) => (_v45_polynomials
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v35_previous _v57_index)))))) _v53_value))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate_add _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v58_inputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v59_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => (_v6_left (PSigma.fst _v59_leftPosition) (PSigma.snd _v59_leftPosition)))) ((fun (_v60_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v60_rightPosition)
    (PSigma.snd _v60_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v58_inputIndex))))
    (_v45_polynomials (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v35_previous))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v35_previous (fun (_v61_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v35_previous)) => (_v45_polynomials
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v35_previous _v61_index)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v62_inputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v63_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => (_v6_left (PSigma.fst _v63_leftPosition) (PSigma.snd _v63_leftPosition)))) ((fun (_v64_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v64_rightPosition)
    (PSigma.snd _v64_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v62_inputIndex))))
    (_v45_polynomials (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v35_previous)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v35_previous (fun (_v65_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v35_previous)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun
    (_v66_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v67_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v67_leftPosition) (PSigma.snd _v67_leftPosition)))) ((fun (_v68_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v68_rightPosition)
    (PSigma.snd _v68_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v66_inputIndex)))) ((fun
    (_v69_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v35_previous)) => (_v45_polynomials
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v35_previous _v69_index))) _v65_index))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun
    (_v70_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v71_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v71_leftPosition) (PSigma.snd _v71_leftPosition)))) ((fun (_v72_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v72_rightPosition)
    (PSigma.snd _v72_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v70_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v35_previous (fun (_v73_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v35_previous)) => (_v45_polynomials
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v35_previous _v73_index))))) (fun (_v74_value : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v75_inputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v76_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => (_v6_left (PSigma.fst _v76_leftPosition) (PSigma.snd _v76_leftPosition)))) ((fun (_v77_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v77_rightPosition)
    (PSigma.snd _v77_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v75_inputIndex))))
    (_v45_polynomials (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v35_previous)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun
    (_v78_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v79_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v79_leftPosition) (PSigma.snd _v79_leftPosition)))) ((fun (_v80_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v80_rightPosition)
    (PSigma.snd _v80_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v78_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.polynomialSum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) _v35_previous (fun (_v81_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v35_previous)) => (_v45_polynomials
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v35_previous _v81_index))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v82_inputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v83_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => (_v6_left (PSigma.fst _v83_leftPosition) (PSigma.snd _v83_leftPosition)))) ((fun (_v84_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v84_rightPosition)
    (PSigma.snd _v84_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v82_inputIndex))))
    (_v45_polynomials (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v35_previous))) _v74_value))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v35_previous (fun (_v85_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v35_previous)) =>
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun
    (_v86_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v87_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v87_leftPosition) (PSigma.snd _v87_leftPosition)))) ((fun (_v88_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v88_rightPosition)
    (PSigma.snd _v88_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v86_inputIndex)))) ((fun
    (_v89_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v35_previous)) => (_v45_polynomials
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v35_previous _v89_index))) _v85_index)))) (_v44_induction (fun
    (_v90_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v35_previous)) => (_v45_polynomials
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v35_previous _v90_index))))))))) _v4_inner) (fun (_v91_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v91_index))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v91_index _v9_column)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v4_inner (fun (_v92_inner : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F _v3_rows _v4_inner
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F _v3_rows _v4_inner _v6_left)) _v8_row _v92_inner)
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F _v4_inner _v5_columns
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F _v4_inner _v5_columns _v7_right)) _v92_inner
    _v9_column)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v4_inner (fun (_v93_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v94_inputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v95_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => (_v6_left (PSigma.fst _v95_leftPosition) (PSigma.snd _v95_leftPosition)))) ((fun (_v96_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v96_rightPosition)
    (PSigma.snd _v96_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v94_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v93_index))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v93_index _v9_column))))) (fun
    (_v97_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F _v3_rows _v4_inner
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F _v3_rows _v4_inner _v6_left)) _v8_row _v97_index)
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F _v4_inner _v5_columns
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F _v4_inner _v5_columns _v7_right)) _v97_index
    _v9_column))) (fun (_v98_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v6_left _v8_row _v98_index) (_v7_right _v98_index _v9_column)) (fun (_v99_value : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun
    (_v100_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v101_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v101_leftPosition) (PSigma.snd _v101_leftPosition)))) ((fun (_v102_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v102_rightPosition)
    (PSigma.snd _v102_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v100_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v98_index))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v98_index _v9_column))))
    _v99_value)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun
    (_v103_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v104_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v104_leftPosition) (PSigma.snd _v104_leftPosition)))) ((fun (_v105_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v105_rightPosition)
    (PSigma.snd _v105_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v103_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v98_index)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun
    (_v106_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v107_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v107_leftPosition) (PSigma.snd _v107_leftPosition)))) ((fun (_v108_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v108_rightPosition)
    (PSigma.snd _v108_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v106_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v98_index _v9_column)))) (fun
    (_v109_value : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v110_inputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v111_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => (_v6_left (PSigma.fst _v111_leftPosition) (PSigma.snd _v111_leftPosition)))) ((fun
    (_v112_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst
    _v112_rightPosition) (PSigma.snd _v112_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v110_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v98_index))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v98_index _v9_column))))
    _v109_value)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate_mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v113_inputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v114_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => (_v6_left (PSigma.fst _v114_leftPosition) (PSigma.snd _v114_leftPosition)))) ((fun
    (_v115_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst
    _v115_rightPosition) (PSigma.snd _v115_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v113_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v98_index))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v98_index _v9_column)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v6_left _v8_row _v98_index) (_v7_right _v98_index _v9_column)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v6_left _v8_row _v98_index) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v116_inputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v117_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => (_v6_left (PSigma.fst _v117_leftPosition) (PSigma.snd _v117_leftPosition)))) ((fun
    (_v118_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst
    _v118_rightPosition) (PSigma.snd _v118_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v116_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v98_index _v9_column)))) (fun
    (_v119_value : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun
    (_v120_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v121_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v121_leftPosition) (PSigma.snd _v121_leftPosition)))) ((fun (_v122_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v122_rightPosition)
    (PSigma.snd _v122_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v120_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v98_index)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun
    (_v123_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v124_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v124_leftPosition) (PSigma.snd _v124_leftPosition)))) ((fun (_v125_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v125_rightPosition)
    (PSigma.snd _v125_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v123_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v98_index _v9_column))))
    _v119_value)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v126_inputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v127_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => (_v6_left (PSigma.fst _v127_leftPosition) (PSigma.snd _v127_leftPosition)))) ((fun
    (_v128_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst
    _v128_rightPosition) (PSigma.snd _v128_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v126_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v98_index))) (fun
    (_v129_value : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun
    (_v130_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v131_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v131_leftPosition) (PSigma.snd _v131_leftPosition)))) ((fun (_v132_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v132_rightPosition)
    (PSigma.snd _v132_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v130_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v98_index)))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun
    (_v133_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v134_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v134_leftPosition) (PSigma.snd _v134_leftPosition)))) ((fun (_v135_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v135_rightPosition)
    (PSigma.snd _v135_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v133_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v98_index _v9_column))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) _v129_value (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v136_inputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v137_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => (_v6_left (PSigma.fst _v137_leftPosition) (PSigma.snd _v137_leftPosition)))) ((fun
    (_v138_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst
    _v138_rightPosition) (PSigma.snd _v138_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v136_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v98_index _v9_column)))))) rfl
    (_v6_left _v8_row _v98_index) (@Eq.ndrec _v1_F ((fun (_v139_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v140_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v140_leftPosition) (PSigma.snd _v140_leftPosition)))) ((fun (_v141_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v141_rightPosition)
    (PSigma.snd _v141_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v139_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v98_index)) (fun
    (_v142_value : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v143_inputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v144_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => (_v6_left (PSigma.fst _v144_leftPosition) (PSigma.snd _v144_leftPosition)))) ((fun
    (_v145_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst
    _v145_rightPosition) (PSigma.snd _v145_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v143_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v98_index))) _v142_value))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate_variable _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v146_inputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v147_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => (_v6_left (PSigma.fst _v147_leftPosition) (PSigma.snd _v147_leftPosition)))) ((fun
    (_v148_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst
    _v148_rightPosition) (PSigma.snd _v148_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v146_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.leftIndex _v3_rows _v4_inner _v5_columns _v8_row _v98_index)) (_v6_left
    _v8_row _v98_index) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns)) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns))) (xmlSumInl%
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) ((PSigma.mk _v8_row _v98_index))))) (fun
    (_v149_position : (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)) => (@Eq _v1_F
    (xmlSumElim% ((fun (_v150_position : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left
    (PSigma.fst _v150_position) (PSigma.snd _v150_position)))) ((fun (_v151_position :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v151_position)
    (PSigma.snd _v151_position)))) (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows
    _v4_inner _v5_columns)) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows
    _v4_inner _v5_columns))) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) ((PSigma.mk _v8_row _v98_index)))))))
    (xmlSumElim% ((fun (_v152_position : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left
    (PSigma.fst _v152_position) (PSigma.snd _v152_position)))) ((fun (_v153_position :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v153_position)
    (PSigma.snd _v153_position)))) (_v149_position)))) rfl (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) ((PSigma.mk _v8_row
    _v98_index))) ((And.right (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows
    _v4_inner _v5_columns)))) (xmlSumInl% ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) ((PSigma.mk _v8_row _v98_index)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v6_left _v8_row _v98_index) (_v7_right _v98_index _v9_column)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun
    (_v154_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v155_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v155_leftPosition) (PSigma.snd _v155_leftPosition)))) ((fun (_v156_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v156_rightPosition)
    (PSigma.snd _v156_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v154_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v98_index _v9_column))) (fun
    (_v157_value : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v6_left _v8_row _v98_index)
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun
    (_v158_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v159_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v159_leftPosition) (PSigma.snd _v159_leftPosition)))) ((fun (_v160_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v160_rightPosition)
    (PSigma.snd _v160_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v158_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v98_index _v9_column))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v6_left _v8_row _v98_index) _v157_value))) rfl (_v7_right _v98_index _v9_column) (@Eq.ndrec _v1_F ((fun
    (_v161_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v162_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v162_leftPosition) (PSigma.snd _v162_leftPosition)))) ((fun (_v163_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v163_rightPosition)
    (PSigma.snd _v163_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v161_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v98_index _v9_column)) (fun
    (_v164_value : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v165_inputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v166_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => (_v6_left (PSigma.fst _v166_leftPosition) (PSigma.snd _v166_leftPosition)))) ((fun
    (_v167_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst
    _v167_rightPosition) (PSigma.snd _v167_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v165_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.variable _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v98_index _v9_column)))
    _v164_value)) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate_variable _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v168_inputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v169_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => (_v6_left (PSigma.fst _v169_leftPosition) (PSigma.snd _v169_leftPosition)))) ((fun
    (_v170_rightPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst
    _v170_rightPosition) (PSigma.snd _v170_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v168_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.rightIndex _v3_rows _v4_inner _v5_columns _v98_index _v9_column)) (_v7_right
    _v98_index _v9_column) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns)) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns))) (xmlSumInr%
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) ((PSigma.mk _v98_index _v9_column))))) (fun
    (_v171_position : (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)) => (@Eq _v1_F
    (xmlSumElim% ((fun (_v172_position : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left
    (PSigma.fst _v172_position) (PSigma.snd _v172_position)))) ((fun (_v173_position :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v173_position)
    (PSigma.snd _v173_position)))) (((PSigma.fst (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows
    _v4_inner _v5_columns)) ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows
    _v4_inner _v5_columns))) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) ((PSigma.mk _v98_index _v9_column)))))))
    (xmlSumElim% ((fun (_v174_position : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left
    (PSigma.fst _v174_position) (PSigma.snd _v174_position)))) ((fun (_v175_position :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v175_position)
    (PSigma.snd _v175_position)))) (_v171_position)))) rfl (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) ((PSigma.mk _v98_index
    _v9_column))) ((And.right (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows
    _v4_inner _v5_columns)))) (xmlSumInr% ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner))
    ((rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) ((PSigma.mk _v98_index _v9_column)))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F _v3_rows _v4_inner
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F _v3_rows _v4_inner _v6_left)) _v8_row _v98_index)
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F _v4_inner _v5_columns
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F _v4_inner _v5_columns _v7_right)) _v98_index
    _v9_column)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F _v3_rows _v4_inner
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F _v3_rows _v4_inner _v6_left)) _v8_row _v98_index)
    (_v7_right _v98_index _v9_column)) (fun (_v176_value : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (_v6_left _v8_row _v98_index) (_v7_right _v98_index _v9_column)) _v176_value)) (@Eq.ndrec _v1_F (_v6_left _v8_row
    _v98_index) (fun (_v177_value : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) (_v6_left _v8_row _v98_index) (_v7_right
    _v98_index _v9_column)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v177_value (_v7_right _v98_index _v9_column))))
    rfl ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F _v3_rows _v4_inner
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F _v3_rows _v4_inner _v6_left)) _v8_row _v98_index)
    (matrixPackingPreservesEntry _v1_F _v3_rows _v4_inner _v6_left _v8_row _v98_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F _v3_rows _v4_inner
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F _v3_rows _v4_inner _v6_left)) _v8_row _v98_index)
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F _v4_inner _v5_columns
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F _v4_inner _v5_columns _v7_right)) _v98_index
    _v9_column)) (@Eq.ndrec _v1_F (_v7_right _v98_index _v9_column) (fun (_v178_value : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F _v3_rows _v4_inner
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F _v3_rows _v4_inner _v6_left)) _v8_row _v98_index)
    (_v7_right _v98_index _v9_column)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F _v3_rows _v4_inner
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F _v3_rows _v4_inner _v6_left)) _v8_row _v98_index)
    _v178_value))) rfl ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F _v4_inner _v5_columns
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F _v4_inner _v5_columns _v7_right)) _v98_index
    _v9_column) (matrixPackingPreservesEntry _v1_F _v4_inner _v5_columns _v7_right _v98_index _v9_column)))))))

theorem polynomialEvaluationRespectsCoefficients (_v1_F : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_arity :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inputs : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v3_arity)) (_v5_polynomialLeft : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_arity))
    (_v6_polynomialRight : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Polynomial _v1_F _v3_arity)) (_v7_agrees :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.PolynomialEq _v1_F _v2_ring _v3_arity _v5_polynomialLeft
    _v6_polynomialRight)) : ((rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v3_arity _v4_inputs
    _v5_polynomialLeft) = (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F _v2_ring _v3_arity _v4_inputs
    _v6_polynomialRight)) :=
  (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.coefficientWeight_congr _v1_F _v2_ring _v3_arity _v5_polynomialLeft
    _v6_polynomialRight _v7_agrees (fun (_v8_weightKey : (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Monomial _v3_arity))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_arity (fun (_v9_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_arity)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_inputs _v9_index) (_v8_weightKey _v9_index))))) (fun (_v10_leftKey :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Monomial _v3_arity)) => (fun (_v11_rightKey :
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.Monomial _v3_arity)) => (fun (_v13_agree : ((∀ (_v12_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_arity)), ((_v10_leftKey _v12_index) = (_v11_rightKey _v12_index))) :
    Prop)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_congr _v1_F _v2_ring _v3_arity (fun (_v14_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_arity)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_inputs _v14_index) (_v10_leftKey _v14_index))) (fun (_v15_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_arity)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_inputs _v15_index) (_v11_rightKey _v15_index))) (fun (_v16_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_arity)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (_v10_leftKey _v16_index) (fun (_v17_power : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_inputs _v16_index) (_v10_leftKey _v16_index)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_inputs _v16_index) _v17_power))) rfl (_v11_rightKey
    _v16_index) (_v13_agree _v16_index))))))))

theorem formalMatrixProgramEvaluationSound (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field
    _v1_F)) (_v3_rows : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_inner :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_inner)
    _v3_rows)) (_v7_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v5_columns) _v4_inner)) (_v8_program :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixAlgorithm _v1_F _v3_rows _v4_inner _v5_columns)) (_v9_formal :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.FormalCorrect _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v4_inner _v5_columns _v8_program)) :
    (rdpc.MatrixMultiplicationExponent.Application.ArrayProducts.IsProduct _v1_F _v2_field _v3_rows _v4_inner _v5_columns
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F _v3_rows _v4_inner _v6_left)
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F _v4_inner _v5_columns _v7_right)
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F _v3_rows _v5_columns
    (rdpc.MatrixMultiplicationExponent.Application.Rectangular.evaluateRectangularProgram _v1_F _v2_field _v3_rows _v4_inner
    _v5_columns _v6_left _v7_right _v8_program))) :=
  (Exists.intro (rdpc.MatrixMultiplicationExponent.Application.Rectangular.evaluateRectangularProgram _v1_F _v2_field _v3_rows
    _v4_inner _v5_columns _v6_left _v7_right _v8_program) (And.intro rfl (fun (_v10_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_rows)) => (fun (_v11_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_columns)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun
    (_v12_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v13_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v13_leftPosition) (PSigma.snd _v13_leftPosition)))) ((fun (_v14_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v14_rightPosition)
    (PSigma.snd _v14_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v12_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v4_inner _v5_columns _v10_row
    _v11_column)) (fun (_v15_value : _v1_F) => (@Eq _v1_F
    ((rdpc.MatrixMultiplicationExponent.Application.Rectangular.evaluateRectangularProgram _v1_F _v2_field _v3_rows _v4_inner
    _v5_columns _v6_left _v7_right _v8_program) _v10_row _v11_column) _v15_value)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing
    _v1_F _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun
    (_v16_inputIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns))) => (xmlSumElim% ((fun
    (_v17_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v3_rows _v4_inner)) => (_v6_left (PSigma.fst
    _v17_leftPosition) (PSigma.snd _v17_leftPosition)))) ((fun (_v18_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v18_rightPosition)
    (PSigma.snd _v18_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v16_inputIndex))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationPolynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmComputation _v1_F _v3_rows _v4_inner _v5_columns _v8_program))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmOutput _v1_F _v3_rows _v4_inner _v5_columns _v8_program _v10_row
    _v11_column))) (fun (_v19_value : _v1_F) => (@Eq _v1_F
    ((rdpc.MatrixMultiplicationExponent.Application.Rectangular.evaluateRectangularProgram _v1_F _v2_field _v3_rows _v4_inner
    _v5_columns _v6_left _v7_right _v8_program) _v10_row _v11_column) _v19_value))
    (matrixOutputEvaluationAgreesWithProgramPolynomial _v1_F _v2_field _v3_rows _v4_inner _v5_columns _v6_left _v7_right
    _v8_program _v10_row _v11_column) (rdpc.MatrixMultiplicationExponent.PolynomialAlgebra.evaluate _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v20_inputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v21_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => (_v6_left (PSigma.fst _v21_leftPosition) (PSigma.snd _v21_leftPosition)))) ((fun (_v22_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v22_rightPosition)
    (PSigma.snd _v22_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v20_inputIndex))))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v4_inner _v5_columns _v10_row
    _v11_column)) (polynomialEvaluationRespectsCoefficients _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F
    _v2_field) (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns) (fun (_v23_inputIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns))) => (xmlSumElim% ((fun (_v24_leftPosition : (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos
    _v3_rows _v4_inner)) => (_v6_left (PSigma.fst _v24_leftPosition) (PSigma.snd _v24_leftPosition)))) ((fun (_v25_rightPosition :
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.Pos _v4_inner _v5_columns)) => (_v7_right (PSigma.fst _v25_rightPosition)
    (PSigma.snd _v25_rightPosition)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows
    _v4_inner _v5_columns)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.MatrixInput _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputEquivalence _v3_rows _v4_inner _v5_columns) _v23_inputIndex))))
    ((rdpc.MatrixMultiplicationExponent.ArithmeticPrograms.computationPolynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.inputCount _v3_rows _v4_inner _v5_columns)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmRegisters _v1_F _v3_rows _v4_inner _v5_columns _v8_program)
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmComputation _v1_F _v3_rows _v4_inner _v5_columns _v8_program))
    (rdpc.MatrixMultiplicationExponent.MatrixFormats.algorithmOutput _v1_F _v3_rows _v4_inner _v5_columns _v8_program _v10_row
    _v11_column)) (rdpc.MatrixMultiplicationExponent.MatrixFormats.matrixPolynomial _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v3_rows _v4_inner _v5_columns _v10_row
    _v11_column) (_v9_formal _v10_row _v11_column))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field) _v4_inner (fun (_v26_inner :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_inner)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.fieldRing _v1_F _v2_field)
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F _v3_rows _v4_inner
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F _v3_rows _v4_inner _v6_left)) _v10_row _v26_inner)
    ((rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixView _v1_F _v4_inner _v5_columns
    (rdpc.MatrixMultiplicationExponent.Application.Arrays.matrixFromView _v1_F _v4_inner _v5_columns _v7_right)) _v26_inner
    _v11_column)))) (matrixPolynomialEvaluationGivesDotProduct _v1_F _v2_field _v3_rows _v4_inner _v5_columns _v6_left _v7_right
    _v10_row _v11_column))))))

def squareOperationMultiplier (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision)) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.squareIntegerBudgetConstant
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.Application.squareCompiledRankCertificate _v1_F _v2_field _v3_precision
    _v4_positivePrecision)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v3_precision)) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.Application.squareCompiledRankCertificate _v1_F _v2_field _v3_precision
    _v4_positivePrecision))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_precision) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v3_precision)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))

def rectangularOperationMultiplier (_v1_F : Type) (_v2_field : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.Field _v1_F))
    (_v3_precision : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_positivePrecision :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_precision)) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (squareOperationMultiplier _v1_F _v2_field _v3_precision _v4_positivePrecision)

end rdpc.MatrixMultiplicationExponent.Application.CountedProducts

end

namespace rdpc.MatrixMultiplicationExponent.Application.CountedProducts

public def _root_.Application.squareExponentMultiplier {F : Type}
    (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p) : Nat :=
  (@squareOperationMultiplier F
    (_root_.Application.toBookField field) p (NaturalOrder.toBookLE _ _ hp)) ^ (4 * p)

public def _root_.Application.rectangularExponentMultiplier {F : Type}
    (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p) : Nat :=
  (@rectangularOperationMultiplier F
    (_root_.Application.toBookField field) p (NaturalOrder.toBookLE _ _ hp)) ^ (4 * p)

private theorem joint {F : Type} (field : _root_.Application.Field F)
    (p : Nat) (hp : 1 ≤ p) (m k n : Nat) (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n) :
    let c := ArrayProducts.programOperationCounts (_root_.Application.compileRectangular field hm hk hn p hp)
    (c.1 + c.2) ^ (4*p) ≤ _root_.Application.squareExponentMultiplier field p hp *
      max m (max k n) ^ (9*p+1) :=
  ArrayProducts.compiledPriceBound field p hp m k n hm hk hn

private theorem splitCounts {a b e limit : Nat} (h : (a+b)^e ≤ limit) :
    a^e ≤ limit ∧ b^e ≤ limit :=
  ⟨Nat.le_trans (Nat.pow_le_pow_left (Nat.le_add_right _ _) _) h,
   Nat.le_trans (Nat.pow_le_pow_left (Nat.le_add_left _ _) _) h⟩

public theorem _root_.Application.compileRectangularCountsWithinExponent {F : Type}
    (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p) :
    let multiplier := _root_.Application.rectangularExponentMultiplier field p hp
    0 < multiplier ∧
      ∀ (m k n : Nat) (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n),
        let counts := ArrayProducts.programOperationCounts
          (_root_.Application.compileRectangular field hm hk hn p hp)
        let size := max m (max k n)
        counts.1 ^ (4 * p) ≤ multiplier * size ^ (9 * p + 1) ∧
        counts.2 ^ (4 * p) ≤ multiplier * size ^ (9 * p + 1) := by
  exact ⟨Nat.pow_pos (Nat.succ_pos _), fun m k n hm hk hn =>
    splitCounts (joint field p hp m k n hm hk hn)⟩

public theorem _root_.Application.rectangularOperationCountsMeetExponent {F : Type}
    {Matrix : Nat → Nat → Type}
    (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (entries : ∀ {m n}, Matrix m n → Vector (Vector F n) m) :
    let multiplier := _root_.Application.rectangularExponentMultiplier field p hp
    let ring := (_root_.Application.toBookField field).1
    let add := fun x y => (ScalarAlgebra.add F ring x y, (1, 0))
    let mul := fun x y => (ScalarAlgebra.mul F ring x y, (0, 1))
    0 < multiplier ∧
      ∀ (m k n : Nat) (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n)
          (A : Matrix m k) (B : Matrix k n),
        let program := _root_.Application.compileRectangular field hm hk hn p hp
        let expected := ArrayProducts.programOperationCounts program
        let actual :=
          (ArrayProducts.programEvalMatrixWithFieldCalls field program add mul (entries A) (entries B)).2
        let size := max m (max k n)
        actual.1 = expected.1 ∧
        actual.2 = expected.2 ∧
        actual.1 ^ (4 * p) ≤ multiplier * size ^ (9 * p + 1) ∧
        actual.2 ^ (4 * p) ≤ multiplier * size ^ (9 * p + 1) := by
  intro multiplier ring add mul
  obtain ⟨positive, bound⟩ := _root_.Application.compileRectangularCountsWithinExponent field p hp
  refine ⟨positive, ?_⟩
  intro m k n hm hk hn A B
  let program := _root_.Application.compileRectangular field hm hk hn p hp
  have counts := ArrayProducts.programFieldCallCountsExactly field program add mul
    (fun _ _ => rfl) (fun _ _ => rfl) (entries A) (entries B)
  have forecast := bound m k n hm hk hn
  exact ⟨counts.1, counts.2, counts.1.symm ▸ forecast.1, counts.2.symm ▸ forecast.2⟩

public theorem _root_.Application.rectangularTotalArithmeticWithinComputedBound {F : Type}
    {Matrix : Nat → Nat → Type}
    (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (entries : ∀ {m n}, Matrix m n → Vector (Vector F n) m) :
    let multiplier := _root_.Application.rectangularExponentMultiplier field p hp
    let ring := (_root_.Application.toBookField field).1
    let add := fun x y => (ScalarAlgebra.add F ring x y, (1, 0))
    let mul := fun x y => (ScalarAlgebra.mul F ring x y, (0, 1))
    0 < multiplier ∧
      ∀ (m k n : Nat) (hm : 1 ≤ m) (hk : 1 ≤ k) (hn : 1 ≤ n)
          (A : Matrix m k) (B : Matrix k n),
        let program := _root_.Application.compileRectangular field hm hk hn p hp
        let counts :=
          (ArrayProducts.programEvalMatrixWithFieldCalls field program add mul (entries A) (entries B)).2
        (counts.1 + counts.2) ^ (4 * p) ≤ multiplier * max m (max k n) ^ (9 * p + 1) := by
  intro multiplier ring add mul
  refine ⟨(_root_.Application.compileRectangularCountsWithinExponent field p hp).1, ?_⟩
  intro m k n hm hk hn A B
  let program := _root_.Application.compileRectangular field hm hk hn p hp
  have calls := ArrayProducts.programFieldCallCountsExactly field program add mul
    (fun _ _ => rfl) (fun _ _ => rfl) (entries A) (entries B)
  dsimp only
  rw [calls.1, calls.2]
  exact joint field p hp m k n hm hk hn

public theorem _root_.Application.squareOperationCountsMeetExponent {F : Type}
    {Matrix : Nat → Nat → Type}
    (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (entries : ∀ {m n}, Matrix m n → Vector (Vector F n) m) :
    let multiplier := _root_.Application.squareExponentMultiplier field p hp
    let ring := (_root_.Application.toBookField field).1
    let add := fun x y => (ScalarAlgebra.add F ring x y, (1, 0))
    let mul := fun x y => (ScalarAlgebra.mul F ring x y, (0, 1))
    0 < multiplier ∧
      ∀ (n : Nat) (hn : 1 ≤ n) (A B : Matrix n n),
        let program := _root_.Application.compileSquare F field p hp n hn
        let expected := ArrayProducts.programOperationCounts program
        let actual :=
          (ArrayProducts.programEvalMatrixWithFieldCalls field program add mul (entries A) (entries B)).2
        actual.1 = expected.1 ∧
        actual.2 = expected.2 ∧
        actual.1 ^ (4 * p) ≤ multiplier * n ^ (9 * p + 1) ∧
        actual.2 ^ (4 * p) ≤ multiplier * n ^ (9 * p + 1) := by
  obtain ⟨positive, bound⟩ := _root_.Application.rectangularOperationCountsMeetExponent field p hp entries
  refine ⟨positive, ?_⟩
  intro n hn A B
  have atSquare := bound n n n hn hn hn A B
  simp only [Nat.max_self] at atSquare
  exact atSquare

public theorem _root_.Application.squareTotalArithmeticWithinComputedBound {F : Type}
    {Matrix : Nat → Nat → Type}
    (field : _root_.Application.Field F) (p : Nat) (hp : 1 ≤ p)
    (entries : ∀ {m n}, Matrix m n → Vector (Vector F n) m) :
    let multiplier := _root_.Application.squareExponentMultiplier field p hp
    let ring := (_root_.Application.toBookField field).1
    let add := fun x y => (ScalarAlgebra.add F ring x y, (1, 0))
    let mul := fun x y => (ScalarAlgebra.mul F ring x y, (0, 1))
    0 < multiplier ∧
      ∀ (n : Nat) (hn : 1 ≤ n) (A B : Matrix n n),
        let program := _root_.Application.compileSquare F field p hp n hn
        let counts :=
          (ArrayProducts.programEvalMatrixWithFieldCalls field program add mul (entries A) (entries B)).2
        (counts.1 + counts.2) ^ (4 * p) ≤ multiplier * n ^ (9 * p + 1) := by
  obtain ⟨positive, bound⟩ := _root_.Application.rectangularTotalArithmeticWithinComputedBound field p hp entries
  refine ⟨positive, ?_⟩
  intro n hn A B
  have atSquare := bound n n n hn hn hn A B
  simp only [Nat.max_self] at atSquare
  exact atSquare

public theorem _root_.Application.programEvalMatrixIsMultiplication {F : Type} {m k n : Nat}
    (field : _root_.Application.Field F)
    (program : ArrayProducts.MatrixMultiplicationProgram field m k n)
    (A : Vector (Vector F k) m) (B : Vector (Vector F n) k) :
    ∀ (i : _root_.Fin m) (j : _root_.Fin n),
      ((ArrayProducts.programEvalMatrix field program A B).get i).get j =
        (List.ofFn (fun l : _root_.Fin k =>
          ScalarAlgebra.mul F (_root_.Application.toBookField field).1 ((A.get i).get l) ((B.get l).get j))).foldl
            (ScalarAlgebra.add F (_root_.Application.toBookField field).1) (ScalarAlgebra.zero F (_root_.Application.toBookField field).1) := by
  apply ArrayProducts.programEvalMatrixEntries
  intro m k n algorithm formal left right row column
  let evaluated := @Rectangular.evaluateRectangularProgram F (_root_.Application.toBookField field)
    m k n left right algorithm
  obtain ⟨entries, packed, entriesCorrect⟩ :=
    @formalMatrixProgramEvaluationSound F (_root_.Application.toBookField field)
      m k n left right algorithm formal
  calc
    evaluated row column =
        @Arrays.matrixView F m n (@Arrays.matrixFromView F m n evaluated) row column :=
      @matrixPackingPreservesEntry F m n evaluated row column
    _ = entries row column :=
      (congrArg (fun matrix => @Arrays.matrixView F m n matrix row column) packed).trans
        (@matrixPackingPreservesEntry F m n entries row column).symm
    _ = _ := by
      simpa only [ScalarAlgebra.fieldRing, ← matrixPackingPreservesEntry] using entriesCorrect row column

end rdpc.MatrixMultiplicationExponent.Application.CountedProducts
