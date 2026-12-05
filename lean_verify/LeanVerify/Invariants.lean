import LeanVerify.Transitions
namespace LeanVerify
def daniel_fahrenheit_aiCurvePrice (supply : Nat) : Nat :=
  daniel_fahrenheit_aiInitialPrice + daniel_fahrenheit_aiSlope * supply
end LeanVerify
