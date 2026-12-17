import UKLaw.Interpretation.PrimaryCommencement
import UKLaw.Interpretation.ProvisionLifecycle
import UKLaw.Legislation.ControlledForeignCompanies
import UKLaw.Legislation.HybridMismatches
import UKLaw.Legislation.PatentBox

open UKLaw.Interpretation.PrimaryCommencement UKLaw.Interpretation.ProvisionLifecycle

-- ukpga/2010/13
example : readTiming .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .statutoryDefault =
    .dated .commencement ⟨2010, 4, 8, by decide +kernel⟩ := by decide +kernel
-- ukpga/2011/11
example : readTiming .parliamentAct ⟨2011, 7, 19, by decide +kernel⟩ .commencement .statutoryDefault =
    .dated .commencement ⟨2011, 7, 19, by decide +kernel⟩ := by decide +kernel
-- ukpga/2012/14
example : readTiming .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .commencement .statutoryDefault =
    .dated .commencement ⟨2012, 7, 17, by decide +kernel⟩ := by decide +kernel
-- ukpga/2013/29
example : readTiming .parliamentAct ⟨2013, 7, 17, by decide +kernel⟩ .commencement .statutoryDefault =
    .dated .commencement ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- ukpga/2014/26
example : readTiming .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .commencement .statutoryDefault =
    .dated .commencement ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
example : readTiming .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2014, 4, 1, by decide +kernel⟩) =
    .dated .commencement ⟨2014, 4, 1, by decide +kernel⟩ := by decide +kernel
-- ukpga/2015/11
example : readTiming .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement .statutoryDefault =
    .dated .commencement ⟨2015, 3, 26, by decide +kernel⟩ := by decide +kernel
-- ukpga/2015/33
example : readTiming .parliamentAct ⟨2015, 11, 18, by decide +kernel⟩ .commencement .statutoryDefault =
    .dated .commencement ⟨2015, 11, 18, by decide +kernel⟩ := by decide +kernel
-- ukpga/2016/24
example : readTiming .parliamentAct ⟨2016, 9, 15, by decide +kernel⟩ .commencement .statutoryDefault =
    .dated .commencement ⟨2016, 9, 15, by decide +kernel⟩ := by decide +kernel
-- ukpga/2017/32
example : readTiming .parliamentAct ⟨2017, 11, 16, by decide +kernel⟩ .commencement .statutoryDefault =
    .dated .commencement ⟨2017, 11, 16, by decide +kernel⟩ := by decide +kernel
-- ukpga/2021/26
example : readTiming .parliamentAct ⟨2021, 6, 10, by decide +kernel⟩ .commencement .statutoryDefault =
    .dated .commencement ⟨2021, 6, 10, by decide +kernel⟩ := by decide +kernel
-- ukpga/2026/11
example : readTiming .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .commencement .statutoryDefault =
    .dated .commencement ⟨2026, 3, 18, by decide +kernel⟩ := by decide +kernel
-- ukpga/2010/4 · 388 pairs
example : readStart ⟨2026, 12, 11, by decide +kernel⟩ .insidePublishedExtent [⟨2010, 4, 8, by decide +kernel⟩] [] = .wholeStarted ⟨2010, 4, 8, by decide +kernel⟩ ∧
    readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ (.wholeStarted ⟨2010, 4, 8, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/4 · 796 pairs
example : readStart ⟨2026, 12, 11, by decide +kernel⟩ .insidePublishedExtent [⟨2011, 7, 19, by decide +kernel⟩] [] = .wholeStarted ⟨2011, 7, 19, by decide +kernel⟩ ∧
    readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ (.wholeStarted ⟨2011, 7, 19, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/4 · 1752 pairs
example : readStart ⟨2026, 12, 11, by decide +kernel⟩ .insidePublishedExtent [⟨2012, 7, 17, by decide +kernel⟩] [] = .wholeStarted ⟨2012, 7, 17, by decide +kernel⟩ ∧
    readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ (.wholeStarted ⟨2012, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/4 · 804 pairs
example : readStart ⟨2026, 12, 11, by decide +kernel⟩ .insidePublishedExtent [⟨2013, 7, 17, by decide +kernel⟩] [] = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ ∧
    readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ (.wholeStarted ⟨2013, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/4 · 480 pairs
example : readStart ⟨2026, 12, 11, by decide +kernel⟩ .insidePublishedExtent [⟨2014, 4, 1, by decide +kernel⟩] [] = .wholeStarted ⟨2014, 4, 1, by decide +kernel⟩ ∧
    readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ (.wholeStarted ⟨2014, 4, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/4 · 1160 pairs
example : readStart ⟨2026, 12, 11, by decide +kernel⟩ .insidePublishedExtent [⟨2014, 7, 17, by decide +kernel⟩] [] = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ ∧
    readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ (.wholeStarted ⟨2014, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/4 · 2748 pairs
example : readStart ⟨2026, 12, 11, by decide +kernel⟩ .insidePublishedExtent [⟨2015, 3, 26, by decide +kernel⟩] [] = .wholeStarted ⟨2015, 3, 26, by decide +kernel⟩ ∧
    readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ (.wholeStarted ⟨2015, 3, 26, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/4 · 1724 pairs
example : readStart ⟨2026, 12, 11, by decide +kernel⟩ .insidePublishedExtent [⟨2015, 11, 18, by decide +kernel⟩] [] = .wholeStarted ⟨2015, 11, 18, by decide +kernel⟩ ∧
    readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ (.wholeStarted ⟨2015, 11, 18, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/4 · 2464 pairs
example : readStart ⟨2026, 12, 11, by decide +kernel⟩ .insidePublishedExtent [⟨2016, 9, 15, by decide +kernel⟩] [] = .wholeStarted ⟨2016, 9, 15, by decide +kernel⟩ ∧
    readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ (.wholeStarted ⟨2016, 9, 15, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/4 · 720 pairs
example : readStart ⟨2026, 12, 11, by decide +kernel⟩ .insidePublishedExtent [⟨2017, 11, 16, by decide +kernel⟩] [] = .wholeStarted ⟨2017, 11, 16, by decide +kernel⟩ ∧
    readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ (.wholeStarted ⟨2017, 11, 16, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/4 · 748 pairs
example : readStart ⟨2026, 12, 11, by decide +kernel⟩ .insidePublishedExtent [⟨2021, 6, 10, by decide +kernel⟩] [] = .wholeStarted ⟨2021, 6, 10, by decide +kernel⟩ ∧
    readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ (.wholeStarted ⟨2021, 6, 10, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/8 · 5876 pairs
example : readStart ⟨2026, 12, 11, by decide +kernel⟩ .insidePublishedExtent [⟨2012, 7, 17, by decide +kernel⟩] [] = .wholeStarted ⟨2012, 7, 17, by decide +kernel⟩ ∧
    readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ (.wholeStarted ⟨2012, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/8 · 4232 pairs
example : readStart ⟨2026, 12, 11, by decide +kernel⟩ .insidePublishedExtent [⟨2016, 9, 15, by decide +kernel⟩] [] = .wholeStarted ⟨2016, 9, 15, by decide +kernel⟩ ∧
    readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ (.wholeStarted ⟨2016, 9, 15, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/8 · 1492 pairs
example : readStart ⟨2026, 12, 11, by decide +kernel⟩ .insidePublishedExtent [⟨2017, 11, 16, by decide +kernel⟩] [] = .wholeStarted ⟨2017, 11, 16, by decide +kernel⟩ ∧
    readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ (.wholeStarted ⟨2017, 11, 16, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/8 · 560 pairs
example : readStart ⟨2026, 12, 11, by decide +kernel⟩ .insidePublishedExtent [⟨2021, 6, 10, by decide +kernel⟩] [] = .wholeStarted ⟨2021, 6, 10, by decide +kernel⟩ ∧
    readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ (.wholeStarted ⟨2021, 6, 10, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- ukpga/2010/8 · 1344 pairs
example : readStart ⟨2026, 12, 11, by decide +kernel⟩ .insidePublishedExtent [⟨2026, 3, 18, by decide +kernel⟩] [] = .wholeStarted ⟨2026, 3, 18, by decide +kernel⟩ ∧
    readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ (.wholeStarted ⟨2026, 3, 18, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : (97 + 65 + 126 + 8 + 438 + 46 + 38 + 75 + 42 + 36 + 0 + 156 + 25 + 33 + 40 + 120 + 203 + 177 + 261 + 46 + 258 + 173 + 424 + 15 + 177 + 410 + 445 + 101 + 39 + 104 + 45 + 62 + 47 + 187) * 4 = 4292 + 1652 + 12132 := by decide +kernel
example : 388 + 796 + 1752 + 804 + 480 + 1160 + 2748 + 1724 + 2464 + 720 + 748 = 12132 + 1652 := by decide +kernel
example : (1469 + 1058 + 1540 + 840 + 89 + 51 + 195 + 141) * 4 = 1064 + 8028 + 12440 := by decide +kernel
example : 5876 + 4232 + 1492 + 560 + 1344 = 12440 + 1064 := by decide +kernel
example : 388 + 796 + 1752 + 804 + 480 + 1160 + 2748 + 1724 + 2464 + 720 + 748 + 5876 + 4232 + 1492 + 560 + 1344 = 27288 := by decide +kernel
