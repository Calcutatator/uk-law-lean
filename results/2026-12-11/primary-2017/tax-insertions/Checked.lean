import UKLaw.Legislation.CorporateInterest2017

open UKLaw.Legislation.CorporateInterest2017
open UKLaw.Interpretation.PrimaryCommencement

example : readTiming .parliamentAct assent .commencement .statutoryDefault =
    .dated .commencement assent := general_start

example : compare firstPeriod assent = .lt := by decide +kernel
example : lookup false 372 = lookup true 499 := move_preserves_referent _ _ (by decide)
example : lookup false 373 = lookup true 500 := move_preserves_referent _ _ (by decide)
example : lookup false 374 = lookup true 501 := move_preserves_referent _ _ (by decide)
example : lookup false 377 = lookup true 502 := move_preserves_referent _ _ (by decide)
example : lookup false 378 = lookup true 503 := move_preserves_referent _ _ (by decide)
example : lookup false 379 = lookup true 504 := move_preserves_referent _ _ (by decide)
example : lookup false 380 = lookup true 505 := move_preserves_referent _ _ (by decide)
example : lookup false 381 = lookup true 506 := move_preserves_referent _ _ (by decide)
example : lookup false 382 = lookup true 507 := move_preserves_referent _ _ (by decide)
example : (301 + 425 + 100 + 36 + 104 + 45 + 62) * 4 = 4292 + 0 := by decide +kernel
example : (1250 + 757) * 4 = 8028 + 0 := by decide +kernel
example : (2417) * 4 = 9332 + 336 := by decide +kernel
example : 9332 + 4292 + 8028 = 21652 := by decide +kernel
