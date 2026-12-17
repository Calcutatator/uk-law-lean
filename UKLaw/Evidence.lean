import UKLaw.Core

namespace UKLaw

/-- The complementary finding preserves unresolved evidence. -/
def Finding.not : Finding → Finding
  | .established => .ruledOut
  | .ruledOut => .established
  | .unverified => .unverified

end UKLaw
