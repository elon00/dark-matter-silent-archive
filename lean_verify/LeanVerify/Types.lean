-- Grounded in dark-matter-silent-archive (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dark_matter_silent_archiveUnitCostWei : Nat := 100000
def dark_matter_silent_archiveMaxCap : Nat := 10000
def dark_matter_silent_archiveDecimals : Nat := 18
inductive DarkMatterSilentArchiveErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
