import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.ProvisionLifecycle

private def checkDay : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩

-- ukpga/2010/4 · 4292 pairs
example : readStart checkDay .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart checkDay .insidePublishedExtent [⟨2017, 11, 16, by decide +kernel⟩] [] = .wholeStarted ⟨2017, 11, 16, by decide +kernel⟩ ∧
    readOrdinary checkDay (.wholeStarted ⟨2017, 11, 16, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/8 · 8028 pairs
example : readStart checkDay .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart checkDay .insidePublishedExtent [⟨2017, 11, 16, by decide +kernel⟩] [] = .wholeStarted ⟨2017, 11, 16, by decide +kernel⟩ ∧
    readOrdinary checkDay (.wholeStarted ⟨2017, 11, 16, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2015/15 · 40 pairs
example : readStart checkDay .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart checkDay .insidePublishedExtent [] [⟨2015, 10, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2015, 10, 1, by decide +kernel⟩ ∧
    readOrdinary checkDay (.fullyStartedBy ⟨2015, 10, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2015/15 · 83 pairs
example : readStart checkDay .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart checkDay .insidePublishedExtent [] [⟨2015, 5, 27, by decide +kernel⟩] = .fullyStartedBy ⟨2015, 5, 27, by decide +kernel⟩ ∧
    readOrdinary checkDay (.fullyStartedBy ⟨2015, 5, 27, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2015/15 · 2196 pairs
example : readStart checkDay .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart checkDay .insidePublishedExtent [] [⟨2015, 10, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2015, 10, 1, by decide +kernel⟩ ∧
    readOrdinary checkDay (.fullyStartedBy ⟨2015, 10, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2015/15 · 83 pairs
example : readStart checkDay .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart checkDay .insidePublishedExtent [] [⟨2015, 11, 23, by decide +kernel⟩] = .fullyStartedBy ⟨2015, 11, 23, by decide +kernel⟩ ∧
    readOrdinary checkDay (.fullyStartedBy ⟨2015, 11, 23, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2015/15 · 524 pairs
example : readStart checkDay .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart checkDay .insidePublishedExtent [] [⟨2016, 10, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2016, 10, 1, by decide +kernel⟩ ∧
    readOrdinary checkDay (.fullyStartedBy ⟨2016, 10, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2015/15 · 161 pairs
example : readStart checkDay .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart checkDay .outsidePublishedExtent [] [] = .outsidePublishedExtent ∧
    readOrdinary checkDay (.outsidePublishedExtent) none true = .outsidePublishedExtent := by decide +kernel
-- ukpga/2015/15 · 230 pairs
example : readStart checkDay .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart checkDay .insidePublishedExtent [⟨2015, 3, 26, by decide +kernel⟩] [] = .wholeStarted ⟨2015, 3, 26, by decide +kernel⟩ ∧
    readOrdinary checkDay (.wholeStarted ⟨2015, 3, 26, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2015/15 · 6 pairs
example : readStart checkDay .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart checkDay .insidePublishedExtent [⟨2015, 9, 1, by decide +kernel⟩] [] = .wholeStarted ⟨2015, 9, 1, by decide +kernel⟩ ∧
    readOrdinary checkDay (.wholeStarted ⟨2015, 9, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2015/15 · 4283 pairs
example : readStart checkDay .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart checkDay .insidePublishedExtent [⟨2015, 10, 1, by decide +kernel⟩] [] = .wholeStarted ⟨2015, 10, 1, by decide +kernel⟩ ∧
    readOrdinary checkDay (.wholeStarted ⟨2015, 10, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2017/32 · 9332 pairs
example : readStart checkDay .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart checkDay .insidePublishedExtent [⟨2017, 11, 16, by decide +kernel⟩] [] = .wholeStarted ⟨2017, 11, 16, by decide +kernel⟩ ∧
    readOrdinary checkDay (.wholeStarted ⟨2017, 11, 16, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2020/7 · 4472 pairs
example : readStart checkDay .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart checkDay .outsidePublishedExtent [] [] = .outsidePublishedExtent ∧
    readOrdinary checkDay (.outsidePublishedExtent) none true = .outsidePublishedExtent := by decide +kernel
-- ukpga/2020/7 · 7166 pairs
example : readStart checkDay .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart checkDay .insidePublishedExtent [⟨2020, 3, 25, by decide +kernel⟩] [] = .wholeStarted ⟨2020, 3, 25, by decide +kernel⟩ ∧
    readOrdinary checkDay (.wholeStarted ⟨2020, 3, 25, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2020/7 · 184 pairs
example : readStart checkDay .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart checkDay .insidePublishedExtent [⟨2020, 3, 26, by decide +kernel⟩] [] = .wholeStarted ⟨2020, 3, 26, by decide +kernel⟩ ∧
    readOrdinary checkDay (.wholeStarted ⟨2020, 3, 26, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2020/7 · 26 pairs
example : readStart checkDay .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart checkDay .insidePublishedExtent [⟨2020, 3, 27, by decide +kernel⟩] [] = .wholeStarted ⟨2020, 3, 27, by decide +kernel⟩ ∧
    readOrdinary checkDay (.wholeStarted ⟨2020, 3, 27, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2020/7 · 54 pairs
example : readStart checkDay .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart checkDay .insidePublishedExtent [⟨2020, 3, 31, by decide +kernel⟩] [] = .wholeStarted ⟨2020, 3, 31, by decide +kernel⟩ ∧
    readOrdinary checkDay (.wholeStarted ⟨2020, 3, 31, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2020/7 · 50 pairs
example : readStart checkDay .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart checkDay .insidePublishedExtent [⟨2020, 4, 1, by decide +kernel⟩] [] = .wholeStarted ⟨2020, 4, 1, by decide +kernel⟩ ∧
    readOrdinary checkDay (.wholeStarted ⟨2020, 4, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2020/7 · 100 pairs
example : readStart checkDay .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart checkDay .insidePublishedExtent [⟨2020, 4, 2, by decide +kernel⟩] [] = .wholeStarted ⟨2020, 4, 2, by decide +kernel⟩ ∧
    readOrdinary checkDay (.wholeStarted ⟨2020, 4, 2, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2020/7 · 33 pairs
example : readStart checkDay .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart checkDay .insidePublishedExtent [⟨2020, 4, 5, by decide +kernel⟩] [] = .wholeStarted ⟨2020, 4, 5, by decide +kernel⟩ ∧
    readOrdinary checkDay (.wholeStarted ⟨2020, 4, 5, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2020/7 · 36 pairs
example : readStart checkDay .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart checkDay .outsidePublishedExtent [] [] = .outsidePublishedExtent ∧
    readOrdinary checkDay (.outsidePublishedExtent) none true = .outsidePublishedExtent := by decide +kernel
-- ukpga/2020/7 · 3690 pairs
example : readStart checkDay .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart checkDay .insidePublishedExtent [⟨2020, 3, 25, by decide +kernel⟩] [] = .wholeStarted ⟨2020, 3, 25, by decide +kernel⟩ ∧
    readOrdinary checkDay (.wholeStarted ⟨2020, 3, 25, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2020/7 · 123 pairs
example : readStart checkDay .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart checkDay .insidePublishedExtent [⟨2020, 3, 26, by decide +kernel⟩] [] = .wholeStarted ⟨2020, 3, 26, by decide +kernel⟩ ∧
    readOrdinary checkDay (.wholeStarted ⟨2020, 3, 26, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2020/7 · 51 pairs
example : readStart checkDay .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart checkDay .insidePublishedExtent [⟨2020, 3, 31, by decide +kernel⟩] [] = .wholeStarted ⟨2020, 3, 31, by decide +kernel⟩ ∧
    readOrdinary checkDay (.wholeStarted ⟨2020, 3, 31, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2020/7 · 45 pairs
example : readStart checkDay .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart checkDay .insidePublishedExtent [⟨2020, 4, 1, by decide +kernel⟩] [] = .wholeStarted ⟨2020, 4, 1, by decide +kernel⟩ ∧
    readOrdinary checkDay (.wholeStarted ⟨2020, 4, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2020/7 · 22 pairs
example : readStart checkDay .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart checkDay .insidePublishedExtent [⟨2020, 4, 2, by decide +kernel⟩] [] = .wholeStarted ⟨2020, 4, 2, by decide +kernel⟩ ∧
    readOrdinary checkDay (.wholeStarted ⟨2020, 4, 2, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : 0 + 4292 = 4292 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 4292 + 0 + 0 + 29932 = 34224 := by decide +kernel
example : 0 + 8028 = 8028 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 8028 + 0 + 0 + 18692 = 26720 := by decide +kernel
example : 0 + 230 + 6 + 4283 = 4519 := by decide +kernel
example : 0 + 40 + 83 + 2196 + 83 + 524 = 2926 := by decide +kernel
example : 0 + 161 = 161 := by decide +kernel
example : 4519 + 2926 + 161 + 2160 = 9766 := by decide +kernel
example : 0 + 9332 = 9332 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 9332 + 0 + 0 + 11248 = 20580 := by decide +kernel
example : 0 + 7166 + 184 + 26 + 54 + 50 + 100 + 33 + 3690 + 123 + 51 + 45 + 22 = 11544 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 0 + 4472 + 36 = 4508 := by decide +kernel
example : 11544 + 0 + 4508 + 1697 = 17749 := by decide +kernel
example : 549307 + 4292 + 8028 + 4519 + 9332 + 11544 = 587022 := by decide +kernel
example : 131900 + 0 + 0 + 2926 + 0 + 0 = 134826 := by decide +kernel
example : 901141 + 0 + 0 + 161 + 0 + 4508 = 905810 := by decide +kernel
example : 4292 + 8028 + 40 + 83 + 2196 + 83 + 524 + 161 + 230 + 6 + 4283 + 9332 + 4472 + 7166 + 184 + 26 + 54 + 50 + 100 + 33 + 36 + 3690 + 123 + 51 + 45 + 22 = 45310 := by decide +kernel
example : 45310 + 1115394 = 1160704 := by decide +kernel
example : 134160 + 13704 + 73060 + 0 + 66872 = 287796 := by decide +kernel
example : 79692 + 29202 + 105091 + 0 + 18719 = 232704 := by decide +kernel
example : 46975 + 28629 + 46676 + 0 + 25428 = 147708 := by decide +kernel
example : 27783 + 15521 + 51103 + 0 + 85197 = 179604 := by decide +kernel
example : 13141 + 1646 + 87710 + 0 + 120155 = 222652 := by decide +kernel
example : 24326 + 3017 + 53612 + 0 + 77413 = 158368 := by decide +kernel
example : 23603 + 7526 + 106121 + 0 + 104982 = 242232 := by decide +kernel
example : 24484 + 2862 + 31688 + 0 + 76294 = 135328 := by decide +kernel
example : 17931 + 177 + 29991 + 0 + 81965 = 130064 := by decide +kernel
example : 9174 + 519 + 27428 + 0 + 32643 = 69764 := by decide +kernel
example : 42196 + 655 + 63996 + 0 + 69369 = 176216 := by decide +kernel
example : 29877 + 1139 + 46137 + 0 + 61099 = 138252 := by decide +kernel
example : 29260 + 7464 + 51696 + 54 + 72174 = 160648 := by decide +kernel
example : 55652 + 7757 + 33654 + 0 + 117209 = 214272 := by decide +kernel
example : 10938 + 3677 + 37085 + 1614 + 55062 = 108376 := by decide +kernel
example : 17830 + 11331 + 60762 + 3720 + 50813 = 144456 := by decide +kernel
example : 587022 + 134826 + 905810 + 5388 + 1115394 = 2748440 := by decide +kernel
example : 91 + 80 + 44 + 73 + 72 + 69 + 87 + 48 + 66 + 53 + 61 + 70 + 93 + 69 + 53 + 68 = 1097 := by decide +kernel
example : 71949 + 58176 + 36927 + 44901 + 55663 + 39592 + 60558 + 33832 + 32516 + 17441 + 44054 + 34563 + 40162 + 53568 + 27094 + 36114 = 687110 := by decide +kernel
example : 287796 + 232704 + 147708 + 179604 + 222652 + 158368 + 242232 + 135328 + 130064 + 69764 + 176216 + 138252 + 160648 + 214272 + 108376 + 144456 = 2748440 := by decide +kernel
example : 66872 + 18719 + 25428 + 85197 + 120155 + 77413 + 104982 + 76294 + 81965 + 32643 + 69369 + 61099 + 72174 + 117209 + 55062 + 50813 = 1115394 := by decide +kernel
example : 134160 + 79692 + 46975 + 27783 + 13141 + 24326 + 23603 + 24484 + 17931 + 9174 + 42196 + 29877 + 29260 + 55652 + 10938 + 17830 = 587022 := by decide +kernel
example : 13704 + 29202 + 28629 + 15521 + 1646 + 3017 + 7526 + 2862 + 177 + 519 + 655 + 1139 + 7464 + 7757 + 3677 + 11331 = 134826 := by decide +kernel
example : 73060 + 105091 + 46676 + 51103 + 87710 + 53612 + 106121 + 31688 + 29991 + 27428 + 63996 + 46137 + 51696 + 33654 + 37085 + 60762 = 905810 := by decide +kernel
example : 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 54 + 0 + 1614 + 3720 = 5388 := by decide +kernel
