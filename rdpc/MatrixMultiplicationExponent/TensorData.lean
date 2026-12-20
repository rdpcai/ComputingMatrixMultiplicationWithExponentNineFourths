import rdpc.MatrixMultiplicationExponent.FiniteData

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.TensorData

abbrev Tensor (_v1_F : Type) (_v2_X : Type) (_v3_Y : Type) (_v4_Z : Type) : Type _ :=
  (∀ (_v5_x : _v2_X), (∀ (_v6_y : _v3_Y), (∀ (_v7_z : _v4_Z), _v1_F)))

abbrev TensorRep (_v1_F : Type) : Type _ :=
  (PSigma (fun (_v2_xDim : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v3_yDim :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v4_zDim :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (Tensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_xDim)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_yDim) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_zDim))))))))

def fromTable (_v1_F : Type) (_v2_xDim : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_yDim :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_zDim : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_values :
    (Tensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_xDim) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_yDim) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_zDim))) : (TensorRep _v1_F) :=
  (PSigma.mk _v2_xDim (PSigma.mk _v3_yDim (PSigma.mk _v4_zDim _v5_values)))

def ofTensor (_v1_F : Type) (_v2_X : Type) (_v3_Y : Type) (_v4_Z : Type) (_v5_xEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v2_X)) (_v6_yEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v3_Y)) (_v7_zEnumeration :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v4_Z)) (_v8_tensor : (Tensor _v1_F _v2_X _v3_Y _v4_Z)) : (TensorRep
    _v1_F) :=
  (fromTable _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X _v5_xEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v6_yEnumeration)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v7_zEnumeration) (fun (_v9_x :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v5_xEnumeration))) => (fun (_v10_y : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v6_yEnumeration))) => (fun (_v11_z :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v7_zEnumeration))) => (_v8_tensor (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v5_xEnumeration _v9_x)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v6_yEnumeration _v10_y)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v7_zEnumeration _v11_z))))))

def xDim (_v1_F : Type) (_v2_tensor : (TensorRep _v1_F)) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (PSigma.fst _v2_tensor)

def yDim (_v1_F : Type) (_v2_tensor : (TensorRep _v1_F)) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (PSigma.fst (PSigma.snd _v2_tensor))

def zDim (_v1_F : Type) (_v2_tensor : (TensorRep _v1_F)) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (PSigma.fst (PSigma.snd (PSigma.snd _v2_tensor)))

def repTensor (_v1_F : Type) (_v2_tensor : (TensorRep _v1_F)) : (Tensor _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (xDim _v1_F _v2_tensor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (yDim _v1_F _v2_tensor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (zDim _v1_F _v2_tensor))) :=
  (PSigma.snd (PSigma.snd (PSigma.snd _v2_tensor)))

def repCoefficient (_v1_F : Type) (_v2_tensor : (TensorRep _v1_F)) (_v3_x : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (xDim _v1_F _v2_tensor))) (_v4_y : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (yDim _v1_F _v2_tensor))) (_v5_z :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (zDim _v1_F _v2_tensor))) : _v1_F :=
  ((repTensor _v1_F _v2_tensor) _v3_x _v4_y _v5_z)

theorem ofTensor_coefficient (_v1_F : Type) (_v2_X : Type) (_v3_Y : Type) (_v4_Z : Type) (_v5_enumerationX :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v2_X)) (_v6_enumerationY :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v3_Y)) (_v7_enumerationZ :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v4_Z)) (_v8_tensor : (Tensor _v1_F _v2_X _v3_Y _v4_Z)) (_v9_i :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v5_enumerationX))) (_v10_j : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v3_Y _v6_enumerationY))) (_v11_k :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z
    _v7_enumerationZ))) : (((repCoefficient _v1_F (ofTensor _v1_F _v2_X _v3_Y _v4_Z _v5_enumerationX _v6_enumerationY
    _v7_enumerationZ _v8_tensor)) _v9_i _v10_j _v11_k) = (_v8_tensor (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X
    _v5_enumerationX _v9_i) (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v6_enumerationY _v10_j)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v7_enumerationZ _v11_k))) :=
  rfl

abbrev TensorEq (_v1_F : Type) (_v2_X : Type) (_v3_Y : Type) (_v4_Z : Type) (_v5_left : (Tensor _v1_F _v2_X _v3_Y _v4_Z)) (_v6_right : (Tensor _v1_F _v2_X _v3_Y _v4_Z)) : Prop :=
  ((∀ (_v7_x : _v2_X), ((∀ (_v8_y : _v3_Y), ((∀ (_v9_z : _v4_Z), ((_v5_left _v7_x _v8_y _v9_z) = (_v6_right _v7_x _v8_y _v9_z))) : Prop)) : Prop)) : Prop)

def tensorFromCoordinates (_v1_F : Type) (_v2_X : Type) (_v3_Y : Type) (_v4_Z : Type) (_v5_enumerationX :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v2_X)) (_v6_enumerationY :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v3_Y)) (_v7_enumerationZ :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v4_Z)) (_v8_coordinates : (Tensor _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v2_X
    _v5_enumerationX)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize
    _v3_Y _v6_enumerationY)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumSize _v4_Z _v7_enumerationZ)))) : (Tensor _v1_F _v2_X _v3_Y _v4_Z) :=
  (fun (_v9_x : _v2_X) => (fun (_v10_y : _v3_Y) => (fun (_v11_z : _v4_Z) => (_v8_coordinates
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v5_enumerationX _v9_x)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v6_enumerationY _v10_y)
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v7_enumerationZ _v11_z)))))

theorem tensorFromCoordinates_ofTensor (_v1_F : Type) (_v2_X : Type) (_v3_Y : Type) (_v4_Z : Type) (_v5_enumerationX :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v2_X)) (_v6_enumerationY :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v3_Y)) (_v7_enumerationZ :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Enumeration _v4_Z)) (_v8_tensor : (Tensor _v1_F _v2_X _v3_Y _v4_Z)) : (TensorEq
    _v1_F _v2_X _v3_Y _v4_Z (tensorFromCoordinates _v1_F _v2_X _v3_Y _v4_Z _v5_enumerationX _v6_enumerationY _v7_enumerationZ
    (repCoefficient _v1_F (ofTensor _v1_F _v2_X _v3_Y _v4_Z _v5_enumerationX _v6_enumerationY _v7_enumerationZ _v8_tensor)))
    _v8_tensor) :=
  (fun (_v9_x : _v2_X) => (fun (_v10_y : _v3_Y) => (fun (_v11_z : _v4_Z) => (@Eq.ndrec _v2_X
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v5_enumerationX
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v5_enumerationX _v9_x)) (fun (_v12_transported : _v2_X) =>
    ((_v8_tensor (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v5_enumerationX
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v5_enumerationX _v9_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v6_enumerationY
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v6_enumerationY _v10_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v7_enumerationZ
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v7_enumerationZ _v11_z))) = (_v8_tensor _v12_transported _v10_y
    _v11_z))) (@Eq.ndrec _v3_Y (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v6_enumerationY
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v6_enumerationY _v10_y)) (fun (_v13_transported : _v3_Y) =>
    ((_v8_tensor (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v5_enumerationX
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v5_enumerationX _v9_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v6_enumerationY
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v6_enumerationY _v10_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v7_enumerationZ
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v7_enumerationZ _v11_z))) = (_v8_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v5_enumerationX
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v5_enumerationX _v9_x)) _v13_transported _v11_z))) (@Eq.ndrec
    _v4_Z (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v7_enumerationZ
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v7_enumerationZ _v11_z)) (fun (_v14_transported : _v4_Z) =>
    ((_v8_tensor (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v5_enumerationX
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v5_enumerationX _v9_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v6_enumerationY
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v6_enumerationY _v10_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v4_Z _v7_enumerationZ
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v4_Z _v7_enumerationZ _v11_z))) = (_v8_tensor
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v2_X _v5_enumerationX
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v2_X _v5_enumerationX _v9_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt _v3_Y _v6_enumerationY
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumIndex _v3_Y _v6_enumerationY _v10_y)) _v14_transported))) rfl _v11_z
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt_enumIndex _v4_Z _v7_enumerationZ _v11_z)) _v10_y
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt_enumIndex _v3_Y _v6_enumerationY _v10_y)) _v9_x
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumAt_enumIndex _v2_X _v5_enumerationX _v9_x)))))

end rdpc.MatrixMultiplicationExponent.TensorData

end
