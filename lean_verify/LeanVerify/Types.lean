-- Grounded in ocular-cybernetic-hud (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ocular_cybernetic_hudUnitCostWei : Nat := 100000
def ocular_cybernetic_hudMaxCap : Nat := 10000
def ocular_cybernetic_hudDecimals : Nat := 18
inductive OcularCyberneticHudErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
