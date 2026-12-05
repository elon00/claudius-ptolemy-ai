import LeanVerify.Correctness
namespace LeanVerify
def claudius_ptolemy_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (claudius_ptolemy_aiDisburse claudius_ptolemy_aiInitReserve 7 200).isSome = true := by decide
example : claudius_ptolemy_aiDisburse claudius_ptolemy_aiInitReserve 9 200 = none := by decide
example : claudius_ptolemy_aiDisburse claudius_ptolemy_aiInitReserve 7 600 = none := by decide
end LeanVerify
