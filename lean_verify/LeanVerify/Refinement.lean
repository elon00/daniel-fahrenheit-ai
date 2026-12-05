import LeanVerify.Correctness
namespace LeanVerify
def daniel_fahrenheit_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (daniel_fahrenheit_aiDisburse daniel_fahrenheit_aiInitReserve 7 200).isSome = true := by decide
example : daniel_fahrenheit_aiDisburse daniel_fahrenheit_aiInitReserve 9 200 = none := by decide
example : daniel_fahrenheit_aiDisburse daniel_fahrenheit_aiInitReserve 7 600 = none := by decide
end LeanVerify
