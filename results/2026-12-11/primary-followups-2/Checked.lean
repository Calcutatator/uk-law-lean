import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.ProvisionLifecycle
private def snapshot : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩

-- ukpga/2010/4 · 388 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2010, 4, 8, by decide +kernel⟩] [] = .wholeStarted ⟨2010, 4, 8, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2010, 4, 8, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/4 · 796 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2011, 7, 19, by decide +kernel⟩] [] = .wholeStarted ⟨2011, 7, 19, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2011, 7, 19, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/4 · 1752 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2012, 7, 17, by decide +kernel⟩] [] = .wholeStarted ⟨2012, 7, 17, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2012, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/4 · 804 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2013, 7, 17, by decide +kernel⟩] [] = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2013, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/4 · 480 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2014, 4, 1, by decide +kernel⟩] [] = .wholeStarted ⟨2014, 4, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2014, 4, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/4 · 1160 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2014, 7, 17, by decide +kernel⟩] [] = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2014, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/4 · 2748 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2015, 3, 26, by decide +kernel⟩] [] = .wholeStarted ⟨2015, 3, 26, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2015, 3, 26, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/4 · 1724 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2015, 11, 18, by decide +kernel⟩] [] = .wholeStarted ⟨2015, 11, 18, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2015, 11, 18, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/4 · 2464 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2016, 9, 15, by decide +kernel⟩] [] = .wholeStarted ⟨2016, 9, 15, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2016, 9, 15, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/4 · 720 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2017, 11, 16, by decide +kernel⟩] [] = .wholeStarted ⟨2017, 11, 16, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2017, 11, 16, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/4 · 748 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2021, 6, 10, by decide +kernel⟩] [] = .wholeStarted ⟨2021, 6, 10, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2021, 6, 10, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/8 · 5876 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2012, 7, 17, by decide +kernel⟩] [] = .wholeStarted ⟨2012, 7, 17, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2012, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/8 · 4232 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2016, 9, 15, by decide +kernel⟩] [] = .wholeStarted ⟨2016, 9, 15, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2016, 9, 15, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/8 · 1492 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2017, 11, 16, by decide +kernel⟩] [] = .wholeStarted ⟨2017, 11, 16, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2017, 11, 16, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/8 · 560 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2021, 6, 10, by decide +kernel⟩] [] = .wholeStarted ⟨2021, 6, 10, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2021, 6, 10, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/8 · 1344 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2026, 3, 18, by decide +kernel⟩] [] = .wholeStarted ⟨2026, 3, 18, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2026, 3, 18, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2013/29 · 24 pairs
example : readStart snapshot .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart snapshot .insidePublishedExtent [] [⟨2013, 7, 17, by decide +kernel⟩] = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2013/29 · 48 pairs
example : readStart snapshot .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart snapshot .insidePublishedExtent [] [⟨2014, 1, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2013/29 · 220 pairs
example : readStart snapshot .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart snapshot .insidePublishedExtent [⟨2013, 7, 17, by decide +kernel⟩] [] = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2013, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2013/29 · 1436 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2013, 7, 17, by decide +kernel⟩] = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2013/29 · 60 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2013, 7, 19, by decide +kernel⟩] = .fullyStartedBy ⟨2013, 7, 19, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2013, 7, 19, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2013/29 · 296 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2013, 9, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2013, 9, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2013, 9, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2013/29 · 20 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2013, 10, 31, by decide +kernel⟩] = .fullyStartedBy ⟨2013, 10, 31, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2013, 10, 31, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2013/29 · 404 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2014, 1, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2013/29 · 432 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2014, 4, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2014, 4, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2014, 4, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2013/29 · 80 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2025, 3, 20, by decide +kernel⟩] = .fullyStartedBy ⟨2025, 3, 20, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2025, 3, 20, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2013/29 · 36 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨1993, 3, 20, by decide +kernel⟩] [] = .wholeStarted ⟨1993, 3, 20, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨1993, 3, 20, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2013/29 · 72 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2013, 4, 6, by decide +kernel⟩] [] = .wholeStarted ⟨2013, 4, 6, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2013, 4, 6, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2013/29 · 20004 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2013, 7, 17, by decide +kernel⟩] [] = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2013, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2013/29 · 92 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2014, 7, 17, by decide +kernel⟩] [] = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2014, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2013/29 · 120 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2015, 3, 26, by decide +kernel⟩] [] = .wholeStarted ⟨2015, 3, 26, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2015, 3, 26, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2013/29 · 4 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2015, 4, 6, by decide +kernel⟩] [] = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2015, 4, 6, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2013/29 · 1668 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2016, 9, 15, by decide +kernel⟩] [] = .wholeStarted ⟨2016, 9, 15, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2016, 9, 15, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2013/29 · 160 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2020, 7, 22, by decide +kernel⟩] [] = .wholeStarted ⟨2020, 7, 22, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2020, 7, 22, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2013/29 · 548 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2021, 6, 10, by decide +kernel⟩] [] = .wholeStarted ⟨2021, 6, 10, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2021, 6, 10, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2014/26 · 80 pairs
example : readStart snapshot .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart snapshot .insidePublishedExtent [] [⟨2014, 7, 17, by decide +kernel⟩] = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2014/26 · 672 pairs
example : readStart snapshot .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart snapshot .insidePublishedExtent [⟨2014, 7, 17, by decide +kernel⟩] [] = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2014, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2014/26 · 1468 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2014, 7, 17, by decide +kernel⟩] = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2014/26 · 12 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2014, 7, 18, by decide +kernel⟩] = .fullyStartedBy ⟨2014, 7, 18, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2014, 7, 18, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2014/26 · 132 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2014, 8, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2014, 8, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2014, 8, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2014/26 · 132 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2014, 8, 22, by decide +kernel⟩] = .fullyStartedBy ⟨2014, 8, 22, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2014, 8, 22, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2014/26 · 28 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2014, 9, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2014, 9, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2014, 9, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2014/26 · 440 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2014, 10, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2014, 10, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2014, 10, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2014/26 · 4 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2014, 12, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2014, 12, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2014, 12, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2014/26 · 24 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2015, 1, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2015, 1, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2015, 1, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2014/26 · 12 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2015, 4, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2015, 4, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2015, 4, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2014/26 · 32 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2015, 4, 6, by decide +kernel⟩] = .fullyStartedBy ⟨2015, 4, 6, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2015, 4, 6, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2014/26 · 68 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2017, 1, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2017, 1, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2017, 1, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2014/26 · 88 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2014, 4, 1, by decide +kernel⟩] [] = .wholeStarted ⟨2014, 4, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2014, 4, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2014/26 · 2436 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2014, 4, 6, by decide +kernel⟩] [] = .wholeStarted ⟨2014, 4, 6, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2014, 4, 6, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2014/26 · 4 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2014, 4, 28, by decide +kernel⟩] [] = .wholeStarted ⟨2014, 4, 28, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2014, 4, 28, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2014/26 · 15484 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2014, 7, 17, by decide +kernel⟩] [] = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2014, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2014/26 · 232 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2014, 12, 1, by decide +kernel⟩] [] = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2014, 12, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2014/26 · 432 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2015, 3, 26, by decide +kernel⟩] [] = .wholeStarted ⟨2015, 3, 26, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2015, 3, 26, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2014/26 · 280 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2015, 4, 6, by decide +kernel⟩] [] = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2015, 4, 6, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2014/26 · 1444 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2016, 9, 15, by decide +kernel⟩] [] = .wholeStarted ⟨2016, 9, 15, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2016, 9, 15, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2014/26 · 100 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2017, 11, 16, by decide +kernel⟩] [] = .wholeStarted ⟨2017, 11, 16, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2017, 11, 16, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2014/26 · 1864 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2021, 6, 10, by decide +kernel⟩] [] = .wholeStarted ⟨2021, 6, 10, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2021, 6, 10, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2015/11 · 2280 pairs
example : readStart snapshot .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart snapshot .insidePublishedExtent [⟨2015, 3, 26, by decide +kernel⟩] [] = .wholeStarted ⟨2015, 3, 26, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2015, 3, 26, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2015/11 · 5432 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2015, 3, 26, by decide +kernel⟩] [] = .wholeStarted ⟨2015, 3, 26, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2015, 3, 26, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2015/33 · 32 pairs
example : readStart snapshot .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart snapshot .insidePublishedExtent [⟨2015, 11, 18, by decide +kernel⟩] [] = .wholeStarted ⟨2015, 11, 18, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2015, 11, 18, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2015/33 · 2248 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2015, 11, 18, by decide +kernel⟩] [] = .wholeStarted ⟨2015, 11, 18, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2015, 11, 18, by decide +kernel⟩) none false = .startedWithNoApplicableEndingLocated := by decide +kernel
-- ukpga/2015/33 · 60 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2015, 11, 18, by decide +kernel⟩] [] = .wholeStarted ⟨2015, 11, 18, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2015, 11, 18, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2016/24 · 44 pairs
example : readStart snapshot .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart snapshot .insidePublishedExtent [⟨2016, 9, 15, by decide +kernel⟩] [] = .wholeStarted ⟨2016, 9, 15, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2016, 9, 15, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2016/24 · 240 pairs
example : readStart snapshot .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart snapshot .insidePublishedExtent [⟨2016, 11, 28, by decide +kernel⟩] [] = .wholeStarted ⟨2016, 11, 28, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2016, 11, 28, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2016/24 · 308 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2016, 9, 15, by decide +kernel⟩] = .fullyStartedBy ⟨2016, 9, 15, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2016, 9, 15, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2016/24 · 48 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2016, 9, 16, by decide +kernel⟩] = .fullyStartedBy ⟨2016, 9, 16, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2016, 9, 16, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2016/24 · 96 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2016, 11, 14, by decide +kernel⟩] = .fullyStartedBy ⟨2016, 11, 14, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2016, 11, 14, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2016/24 · 160 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2016, 11, 30, by decide +kernel⟩] = .fullyStartedBy ⟨2016, 11, 30, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2016, 11, 30, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2016/24 · 20 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2016, 12, 6, by decide +kernel⟩] = .fullyStartedBy ⟨2016, 12, 6, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2016, 12, 6, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2016/24 · 4 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2017, 1, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2017, 1, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2017, 1, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2016/24 · 256 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2017, 4, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2017, 4, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2017, 4, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2016/24 · 4 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2017, 4, 6, by decide +kernel⟩] = .fullyStartedBy ⟨2017, 4, 6, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2017, 4, 6, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2016/24 · 8 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2017, 10, 7, by decide +kernel⟩] = .fullyStartedBy ⟨2017, 10, 7, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2017, 10, 7, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2016/24 · 68 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2017, 11, 16, by decide +kernel⟩] = .fullyStartedBy ⟨2017, 11, 16, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2017, 11, 16, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2016/24 · 288 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2018, 1, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2018, 1, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2018, 1, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2016/24 · 52 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2024, 11, 18, by decide +kernel⟩] = .fullyStartedBy ⟨2024, 11, 18, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2024, 11, 18, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2016/24 · 16572 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2016, 9, 15, by decide +kernel⟩] [] = .wholeStarted ⟨2016, 9, 15, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2016, 9, 15, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2016/24 · 864 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2017, 1, 1, by decide +kernel⟩] [] = .wholeStarted ⟨2017, 1, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2017, 1, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2016/24 · 692 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2017, 4, 1, by decide +kernel⟩] [] = .wholeStarted ⟨2017, 4, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2017, 4, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2017/10 · 1524 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2017, 4, 27, by decide +kernel⟩] [] = .wholeStarted ⟨2017, 4, 27, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2017, 4, 27, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2018/12 · 1453 pairs
example : readStart snapshot .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart snapshot .insidePublishedExtent [] [⟨2018, 5, 25, by decide +kernel⟩] = .fullyStartedBy ⟨2018, 5, 25, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2018, 5, 25, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2018/12 · 8 pairs
example : readStart snapshot .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart snapshot .insidePublishedExtent [] [⟨2018, 7, 23, by decide +kernel⟩] = .fullyStartedBy ⟨2018, 7, 23, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2018, 7, 23, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2018/12 · 23 pairs
example : readStart snapshot .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart snapshot .outsidePublishedExtent [] [] = .outsidePublishedExtent ∧
    readOrdinary snapshot (.outsidePublishedExtent) none true = .outsidePublishedExtent := by decide +kernel
-- ukpga/2018/12 · 16 pairs
example : readStart snapshot .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart snapshot .insidePublishedExtent [⟨2018, 5, 23, by decide +kernel⟩] [] = .wholeStarted ⟨2018, 5, 23, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2018, 5, 23, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2018/12 · 16048 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2018, 5, 25, by decide +kernel⟩] = .fullyStartedBy ⟨2018, 5, 25, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2018, 5, 25, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2018/12 · 428 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2018, 7, 23, by decide +kernel⟩] = .fullyStartedBy ⟨2018, 7, 23, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2018, 7, 23, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2018/12 · 176 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2019, 9, 16, by decide +kernel⟩] = .fullyStartedBy ⟨2019, 9, 16, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2019, 9, 16, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2018/12 · 24 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2019, 12, 3, by decide +kernel⟩] = .fullyStartedBy ⟨2019, 12, 3, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2019, 12, 3, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2018/12 · 552 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2021, 1, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2021, 1, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2021, 1, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2018/12 · 84 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2024, 3, 8, by decide +kernel⟩] = .fullyStartedBy ⟨2024, 3, 8, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2024, 3, 8, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2018/12 · 156 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2025, 8, 19, by decide +kernel⟩] = .fullyStartedBy ⟨2025, 8, 19, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2025, 8, 19, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2018/12 · 1455 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2025, 8, 20, by decide +kernel⟩] = .fullyStartedBy ⟨2025, 8, 20, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2025, 8, 20, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2018/12 · 168 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2025, 9, 5, by decide +kernel⟩] = .fullyStartedBy ⟨2025, 9, 5, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2025, 9, 5, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2018/12 · 312 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2025, 11, 17, by decide +kernel⟩] = .fullyStartedBy ⟨2025, 11, 17, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2025, 11, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2018/12 · 924 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2026, 2, 5, by decide +kernel⟩] = .fullyStartedBy ⟨2026, 2, 5, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2026, 2, 5, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2018/12 · 120 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2026, 6, 19, by decide +kernel⟩] = .fullyStartedBy ⟨2026, 6, 19, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2026, 6, 19, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2018/12 · 2 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .outsidePublishedExtent [] [] = .outsidePublishedExtent ∧
    readOrdinary snapshot (.outsidePublishedExtent) none true = .outsidePublishedExtent := by decide +kernel
-- ukpga/2018/3 · 68 pairs
example : readStart snapshot .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart snapshot .insidePublishedExtent [⟨2018, 3, 15, by decide +kernel⟩] [] = .wholeStarted ⟨2018, 3, 15, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2018, 3, 15, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2018/3 · 3096 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2018, 3, 15, by decide +kernel⟩] [] = .wholeStarted ⟨2018, 3, 15, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2018, 3, 15, by decide +kernel⟩) none false = .startedWithNoApplicableEndingLocated := by decide +kernel
-- ukpga/2018/3 · 12 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2018, 3, 15, by decide +kernel⟩] [] = .wholeStarted ⟨2018, 3, 15, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2018, 3, 15, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2019/1 · 148 pairs
example : readStart snapshot .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart snapshot .insidePublishedExtent [⟨2019, 2, 12, by decide +kernel⟩] [] = .wholeStarted ⟨2019, 2, 12, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2019, 2, 12, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2019/1 · 10164 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2019, 2, 12, by decide +kernel⟩] [] = .wholeStarted ⟨2019, 2, 12, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2019, 2, 12, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2020/14 · 4 pairs
example : readStart snapshot .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart snapshot .insidePublishedExtent [⟨2020, 7, 22, by decide +kernel⟩] [] = .wholeStarted ⟨2020, 7, 22, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2020, 7, 22, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2020/14 · 9016 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2020, 7, 22, by decide +kernel⟩] [] = .wholeStarted ⟨2020, 7, 22, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2020, 7, 22, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2021/26 · 40 pairs
example : readStart snapshot .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart snapshot .insidePublishedExtent [⟨2021, 6, 10, by decide +kernel⟩] [] = .wholeStarted ⟨2021, 6, 10, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2021, 6, 10, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2021/26 · 980 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2021, 6, 10, by decide +kernel⟩] = .fullyStartedBy ⟨2021, 6, 10, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2021, 6, 10, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2021/26 · 16 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2021, 7, 6, by decide +kernel⟩] = .fullyStartedBy ⟨2021, 7, 6, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2021, 7, 6, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2021/26 · 4356 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2022, 4, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2022, 4, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2022, 4, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2021/26 · 560 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2022, 8, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2022, 8, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2022, 8, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2021/26 · 40 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2023, 1, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2023, 1, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2023, 1, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2021/26 · 4 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2024, 11, 12, by decide +kernel⟩] = .fullyStartedBy ⟨2024, 11, 12, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2024, 11, 12, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2021/26 · 28 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2025, 3, 28, by decide +kernel⟩] = .fullyStartedBy ⟨2025, 3, 28, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2025, 3, 28, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2021/26 · 168 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2026, 3, 31, by decide +kernel⟩] = .fullyStartedBy ⟨2026, 3, 31, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2026, 3, 31, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2021/26 · 192 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2021, 3, 9, by decide +kernel⟩] [] = .wholeStarted ⟨2021, 3, 9, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2021, 3, 9, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2021/26 · 6796 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2021, 6, 10, by decide +kernel⟩] [] = .wholeStarted ⟨2021, 6, 10, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2021, 6, 10, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2021/26 · 452 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2022, 4, 1, by decide +kernel⟩] [] = .wholeStarted ⟨2022, 4, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2022, 4, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2022/3 · 16 pairs
example : readStart snapshot .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart snapshot .insidePublishedExtent [⟨2022, 2, 24, by decide +kernel⟩] [] = .wholeStarted ⟨2022, 2, 24, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2022, 2, 24, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2022/3 · 11992 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2022, 2, 24, by decide +kernel⟩] [] = .wholeStarted ⟨2022, 2, 24, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2022, 2, 24, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2023/30 · 480 pairs
example : readStart snapshot .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart snapshot .insidePublishedExtent [] [⟨2023, 8, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2023, 8, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2023, 8, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2023/30 · 216 pairs
example : readStart snapshot .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart snapshot .insidePublishedExtent [⟨2023, 7, 11, by decide +kernel⟩] [] = .wholeStarted ⟨2023, 7, 11, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2023, 7, 11, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2023/30 · 504 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2023, 7, 11, by decide +kernel⟩] = .fullyStartedBy ⟨2023, 7, 11, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2023, 7, 11, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2023/30 · 3488 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2023, 8, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2023, 8, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2023, 8, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2023/30 · 776 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2023, 8, 25, by decide +kernel⟩] = .fullyStartedBy ⟨2023, 8, 25, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2023, 8, 25, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2023/30 · 2180 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2024, 2, 22, by decide +kernel⟩] = .fullyStartedBy ⟨2024, 2, 22, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2024, 2, 22, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2023/30 · 64 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2024, 5, 13, by decide +kernel⟩] = .fullyStartedBy ⟨2024, 5, 13, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2024, 5, 13, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2023/30 · 348 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2025, 2, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2025, 2, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2025, 2, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2023/30 · 1776 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2025, 3, 20, by decide +kernel⟩] = .fullyStartedBy ⟨2025, 3, 20, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2025, 3, 20, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2023/30 · 724 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2026, 3, 18, by decide +kernel⟩] = .fullyStartedBy ⟨2026, 3, 18, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2026, 3, 18, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2023/30 · 24 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2023, 3, 15, by decide +kernel⟩] [] = .wholeStarted ⟨2023, 3, 15, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2023, 3, 15, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2023/30 · 18212 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2023, 7, 11, by decide +kernel⟩] [] = .wholeStarted ⟨2023, 7, 11, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2023, 7, 11, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2024/12 · 832 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2024, 5, 24, by decide +kernel⟩] [] = .wholeStarted ⟨2024, 5, 24, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2024, 5, 24, by decide +kernel⟩) none false = .startedWithNoApplicableEndingLocated := by decide +kernel
-- ukpga/2024/12 · 56 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2024, 5, 24, by decide +kernel⟩] [] = .wholeStarted ⟨2024, 5, 24, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2024, 5, 24, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2024/3 · 9424 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2024, 2, 22, by decide +kernel⟩] [] = .wholeStarted ⟨2024, 2, 22, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2024, 2, 22, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2025/8 · 84 pairs
example : readStart snapshot .unresolvedExtent [] [] = .extentUnresolved ∧
    readStart snapshot .insidePublishedExtent [⟨2025, 3, 20, by decide +kernel⟩] [] = .wholeStarted ⟨2025, 3, 20, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2025, 3, 20, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2025/8 · 9276 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2025, 3, 20, by decide +kernel⟩] [] = .wholeStarted ⟨2025, 3, 20, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2025, 3, 20, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : 0 + 388 + 796 + 1752 + 804 + 480 + 1160 + 2748 + 1724 + 2464 + 720 + 748 = 13784 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 13784 + 0 + 0 + 16148 = 29932 := by decide +kernel
example : 0 + 5876 + 4232 + 1492 + 560 + 1344 = 13504 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 13504 + 0 + 0 + 5188 = 18692 := by decide +kernel
example : 0 + 220 + 36 + 72 + 20004 + 92 + 120 + 4 + 1668 + 160 + 548 = 22924 := by decide +kernel
example : 0 + 24 + 48 + 1436 + 60 + 296 + 20 + 404 + 432 + 80 = 2800 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 22924 + 2800 + 0 + 256 = 25980 := by decide +kernel
example : 0 + 672 + 88 + 2436 + 4 + 15484 + 232 + 432 + 280 + 1444 + 100 + 1864 = 23036 := by decide +kernel
example : 0 + 80 + 1468 + 12 + 132 + 132 + 28 + 440 + 4 + 24 + 12 + 32 + 68 = 2432 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 23036 + 2432 + 0 + 1272 = 26740 := by decide +kernel
example : 0 + 2280 + 5432 = 7712 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 7712 + 0 + 0 + 1204 = 8916 := by decide +kernel
example : 0 + 32 + 2248 + 60 = 2340 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 2340 + 0 + 0 + 3562 = 5902 := by decide +kernel
example : 0 + 44 + 240 + 16572 + 864 + 692 = 18412 := by decide +kernel
example : 0 + 308 + 48 + 96 + 160 + 20 + 4 + 256 + 4 + 8 + 68 + 288 + 52 = 1312 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 18412 + 1312 + 0 + 72 = 19796 := by decide +kernel
example : 0 + 1524 = 1524 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 1524 + 0 + 0 + 3892 = 5416 := by decide +kernel
example : 0 + 16 = 16 := by decide +kernel
example : 0 + 1453 + 8 + 16048 + 428 + 176 + 24 + 552 + 84 + 156 + 1455 + 168 + 312 + 924 + 120 = 21908 := by decide +kernel
example : 0 + 23 + 2 = 25 := by decide +kernel
example : 16 + 21908 + 25 + 5289 = 27238 := by decide +kernel
example : 0 + 68 + 3096 + 12 = 3176 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 3176 + 0 + 0 + 1376 = 4552 := by decide +kernel
example : 0 + 148 + 10164 = 10312 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 10312 + 0 + 0 + 2780 = 13092 := by decide +kernel
example : 0 + 4 + 9016 = 9020 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 9020 + 0 + 0 + 2092 = 11112 := by decide +kernel
example : 0 + 40 + 192 + 6796 + 452 = 7480 := by decide +kernel
example : 0 + 980 + 16 + 4356 + 560 + 40 + 4 + 28 + 168 = 6152 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 7480 + 6152 + 0 + 3608 = 17240 := by decide +kernel
example : 0 + 16 + 11992 = 12008 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 12008 + 0 + 0 + 1272 = 13280 := by decide +kernel
example : 0 + 216 + 24 + 18212 = 18452 := by decide +kernel
example : 0 + 480 + 504 + 3488 + 776 + 2180 + 64 + 348 + 1776 + 724 = 10340 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 18452 + 10340 + 0 + 0 = 28792 := by decide +kernel
example : 0 + 832 + 56 = 888 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 888 + 0 + 0 + 160 = 1048 := by decide +kernel
example : 0 + 9424 = 9424 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 9424 + 0 + 0 + 1000 = 10424 := by decide +kernel
example : 0 + 84 + 9276 = 9360 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 0 = 0 := by decide +kernel
example : 9360 + 0 + 0 + 1604 = 10964 := by decide +kernel
example : 587022 + 13784 + 13504 + 22924 + 23036 + 7712 + 2340 + 18412 + 1524 + 16 + 3176 + 10312 + 9020 + 7480 + 12008 + 18452 + 888 + 9424 + 9360 = 770394 := by decide +kernel
example : 134826 + 0 + 0 + 2800 + 2432 + 0 + 0 + 1312 + 0 + 21908 + 0 + 0 + 0 + 6152 + 0 + 10340 + 0 + 0 + 0 = 179770 := by decide +kernel
example : 905810 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 25 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 = 905835 := by decide +kernel
example : 388 + 796 + 1752 + 804 + 480 + 1160 + 2748 + 1724 + 2464 + 720 + 748 + 5876 + 4232 + 1492 + 560 + 1344 + 24 + 48 + 220 + 1436 + 60 + 296 + 20 + 404 + 432 + 80 + 36 + 72 + 20004 + 92 + 120 + 4 + 1668 + 160 + 548 + 80 + 672 + 1468 + 12 + 132 + 132 + 28 + 440 + 4 + 24 + 12 + 32 + 68 + 88 + 2436 + 4 + 15484 + 232 + 432 + 280 + 1444 + 100 + 1864 + 2280 + 5432 + 32 + 60 + 44 + 240 + 308 + 48 + 96 + 160 + 20 + 4 + 256 + 4 + 8 + 68 + 288 + 52 + 16572 + 864 + 692 + 1524 + 1453 + 8 + 16 + 16048 + 428 + 176 + 24 + 552 + 84 + 156 + 1455 + 168 + 312 + 924 + 120 + 68 + 12 + 148 + 10164 + 4 + 9016 + 40 + 980 + 16 + 4356 + 560 + 40 + 4 + 28 + 168 + 192 + 6796 + 452 + 16 + 11992 + 480 + 216 + 504 + 3488 + 776 + 2180 + 64 + 348 + 1776 + 724 + 24 + 18212 + 56 + 9424 + 84 + 9276 = 222140 := by decide +kernel
example : 2248 + 3096 + 832 = 6176 := by decide +kernel
example : 23 + 2 = 25 := by decide +kernel
example : 388 + 796 + 1752 + 804 + 480 + 1160 + 2748 + 1724 + 2464 + 720 + 748 + 5876 + 4232 + 1492 + 560 + 1344 + 24 + 48 + 220 + 1436 + 60 + 296 + 20 + 404 + 432 + 80 + 36 + 72 + 20004 + 92 + 120 + 4 + 1668 + 160 + 548 + 80 + 672 + 1468 + 12 + 132 + 132 + 28 + 440 + 4 + 24 + 12 + 32 + 68 + 88 + 2436 + 4 + 15484 + 232 + 432 + 280 + 1444 + 100 + 1864 + 2280 + 5432 + 32 + 2248 + 60 + 44 + 240 + 308 + 48 + 96 + 160 + 20 + 4 + 256 + 4 + 8 + 68 + 288 + 52 + 16572 + 864 + 692 + 1524 + 1453 + 8 + 23 + 16 + 16048 + 428 + 176 + 24 + 552 + 84 + 156 + 1455 + 168 + 312 + 924 + 120 + 2 + 68 + 3096 + 12 + 148 + 10164 + 4 + 9016 + 40 + 980 + 16 + 4356 + 560 + 40 + 4 + 28 + 168 + 192 + 6796 + 452 + 16 + 11992 + 480 + 216 + 504 + 3488 + 776 + 2180 + 64 + 348 + 1776 + 724 + 24 + 18212 + 832 + 56 + 9424 + 84 + 9276 = 228341 := by decide +kernel
example : 228341 + 887053 = 1115394 := by decide +kernel
example : 161448 + 13704 + 73060 + 0 + 39584 = 287796 := by decide +kernel
example : 79692 + 29202 + 105091 + 0 + 18719 = 232704 := by decide +kernel
example : 46975 + 28629 + 46676 + 0 + 25428 = 147708 := by decide +kernel
example : 50707 + 18321 + 51103 + 0 + 59473 = 179604 := by decide +kernel
example : 36177 + 4078 + 87710 + 0 + 94687 = 222652 := by decide +kernel
example : 34378 + 3017 + 53612 + 0 + 67361 = 158368 := by decide +kernel
example : 42015 + 8838 + 106121 + 0 + 85258 = 242232 := by decide +kernel
example : 26008 + 2862 + 31688 + 0 + 74770 = 135328 := by decide +kernel
example : 21123 + 22085 + 30016 + 0 + 56840 = 130064 := by decide +kernel
example : 19486 + 519 + 27428 + 0 + 22331 = 69764 := by decide +kernel
example : 51216 + 655 + 63996 + 0 + 60349 = 176216 := by decide +kernel
example : 37357 + 7291 + 46137 + 0 + 47467 = 138252 := by decide +kernel
example : 41268 + 7464 + 51696 + 54 + 60166 = 160648 := by decide +kernel
example : 74104 + 18097 + 33654 + 0 + 88417 = 214272 := by decide +kernel
example : 21250 + 3677 + 37085 + 1614 + 44750 = 108376 := by decide +kernel
example : 27190 + 11331 + 60762 + 3720 + 41453 = 144456 := by decide +kernel
example : 770394 + 179770 + 905835 + 5388 + 887053 = 2748440 := by decide +kernel
example : 91 + 80 + 44 + 73 + 72 + 69 + 87 + 48 + 66 + 53 + 61 + 70 + 93 + 69 + 53 + 68 = 1097 := by decide +kernel
example : 71949 + 58176 + 36927 + 44901 + 55663 + 39592 + 60558 + 33832 + 32516 + 17441 + 44054 + 34563 + 40162 + 53568 + 27094 + 36114 = 687110 := by decide +kernel
example : 287796 + 232704 + 147708 + 179604 + 222652 + 158368 + 242232 + 135328 + 130064 + 69764 + 176216 + 138252 + 160648 + 214272 + 108376 + 144456 = 2748440 := by decide +kernel
example : 39584 + 18719 + 25428 + 59473 + 94687 + 67361 + 85258 + 74770 + 56840 + 22331 + 60349 + 47467 + 60166 + 88417 + 44750 + 41453 = 887053 := by decide +kernel
example : 161448 + 79692 + 46975 + 50707 + 36177 + 34378 + 42015 + 26008 + 21123 + 19486 + 51216 + 37357 + 41268 + 74104 + 21250 + 27190 = 770394 := by decide +kernel
example : 13704 + 29202 + 28629 + 18321 + 4078 + 3017 + 8838 + 2862 + 22085 + 519 + 655 + 7291 + 7464 + 18097 + 3677 + 11331 = 179770 := by decide +kernel
example : 73060 + 105091 + 46676 + 51103 + 87710 + 53612 + 106121 + 31688 + 30016 + 27428 + 63996 + 46137 + 51696 + 33654 + 37085 + 60762 = 905835 := by decide +kernel
example : 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 54 + 0 + 1614 + 3720 = 5388 := by decide +kernel
