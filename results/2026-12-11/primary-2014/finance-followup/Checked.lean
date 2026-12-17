import UKLaw.Legislation.FinanceFollowup2014
open Std.Time UKLaw.Interpretation.ProvisionLifecycle UKLaw.Legislation.FinanceFollowup2014
set_option maxHeartbeats 800000

-- 85 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 1 0 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 45 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 0 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 15 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 3 0 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, theatreProspective
example : scheduleStart 4 0 0 false = .noWholeAuthorityLocated := by decide +kernel
-- 1 original addresses, uksi/2014/2228/article/2 + ukpga/1978/30/section/4/b
example : scheduleStart 4 1 0 false = .fullyStartedBy ⟨2014, 8, 22, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, uksi/2014/2228/article/2 + ukpga/1978/30/section/4/b
example : scheduleStart 4 2 0 false = .fullyStartedBy ⟨2014, 8, 22, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, uksi/2014/2228/article/2 + ukpga/1978/30/section/4/b
example : scheduleStart 4 3 0 false = .fullyStartedBy ⟨2014, 8, 22, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, uksi/2014/2228/article/2 + ukpga/1978/30/section/4/b
example : scheduleStart 4 4 0 false = .fullyStartedBy ⟨2014, 8, 22, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, uksi/2014/2228/article/2 + ukpga/1978/30/section/4/b
example : scheduleStart 4 5 0 false = .fullyStartedBy ⟨2014, 8, 22, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, uksi/2014/2228/article/2 + ukpga/1978/30/section/4/b
example : scheduleStart 4 6 0 false = .fullyStartedBy ⟨2014, 8, 22, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, uksi/2014/2228/article/2 + ukpga/1978/30/section/4/b
example : scheduleStart 4 7 0 false = .fullyStartedBy ⟨2014, 8, 22, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, uksi/2014/2228/article/2 + ukpga/1978/30/section/4/b
example : scheduleStart 4 8 0 false = .fullyStartedBy ⟨2014, 8, 22, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, uksi/2014/2228/article/2 + ukpga/1978/30/section/4/b
example : scheduleStart 4 9 0 false = .fullyStartedBy ⟨2014, 8, 22, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, uksi/2014/2228/article/2 + ukpga/1978/30/section/4/b
example : scheduleStart 4 10 0 false = .fullyStartedBy ⟨2014, 8, 22, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, uksi/2014/2228/article/2 + ukpga/1978/30/section/4/b
example : scheduleStart 4 11 0 false = .fullyStartedBy ⟨2014, 8, 22, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, uksi/2014/2228/article/2 + ukpga/1978/30/section/4/b
example : scheduleStart 4 12 0 false = .fullyStartedBy ⟨2014, 8, 22, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, uksi/2014/2228/article/2 + ukpga/1978/30/section/4/b
example : scheduleStart 4 13 0 false = .fullyStartedBy ⟨2014, 8, 22, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, uksi/2014/2228/article/2 + ukpga/1978/30/section/4/b
example : scheduleStart 4 14 0 false = .fullyStartedBy ⟨2014, 8, 22, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, theatreProspective
example : scheduleStart 4 15 0 false = .noWholeAuthorityLocated := by decide +kernel
-- 4 original addresses, theatreProspective
example : scheduleStart 4 16 0 false = .noWholeAuthorityLocated := by decide +kernel
-- 6 original addresses, theatreProspective
example : scheduleStart 4 17 0 false = .noWholeAuthorityLocated := by decide +kernel
-- 44 original addresses, ukpga/2014/26/schedule/5/paragraph/15 + ukpga/1978/30/section/4/b
example : scheduleStart 5 0 0 false = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 73 original addresses, ukpga/2014/26/schedule/6/paragraph/10/2 + ukpga/1978/30/section/4/b
example : scheduleStart 6 0 0 false = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/7/paragraph/8/3 + ukpga/1978/30/section/4/b
example : scheduleStart 7 0 0 false = .fullyStartedBy ⟨2014, 9, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 7 1 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/2014/26/schedule/7/paragraph/5/1 + ukpga/1978/30/section/4/b
example : scheduleStart 7 2 0 false = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/7/paragraph/5/1 + ukpga/1978/30/section/4/b
example : scheduleStart 7 3 0 false = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/7/paragraph/5/1 + ukpga/1978/30/section/4/b
example : scheduleStart 7 4 0 false = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 7 5 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/7/paragraph/8/3 + ukpga/1978/30/section/4/b
example : scheduleStart 7 6 0 false = .fullyStartedBy ⟨2014, 9, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/7/paragraph/8/2 + ukpga/1978/30/section/4/b
example : scheduleStart 7 6 1 false = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/2014/26/schedule/7/paragraph/8/2 + ukpga/1978/30/section/4/b
example : scheduleStart 7 6 2 false = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2014/26/schedule/7/paragraph/8/3 + ukpga/1978/30/section/4/b
example : scheduleStart 7 6 3 false = .fullyStartedBy ⟨2014, 9, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/7/paragraph/8/2 + ukpga/1978/30/section/4/b
example : scheduleStart 7 6 4 false = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/7/paragraph/8/3 + ukpga/1978/30/section/4/b
example : scheduleStart 7 7 0 false = .fullyStartedBy ⟨2014, 9, 1, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 7 8 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 7 9 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 7 10 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 7 11 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 7 12 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 7 13 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 7 14 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 7 15 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 7 16 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 7 17 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 7 18 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 7 19 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 7 20 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 7 21 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 7 22 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 7 23 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 598 original addresses, ukpga/2014/26/schedule/8 paras 89,146,204,222,232
example : scheduleStart 8 0 0 false = .wholeStarted ⟨2014, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47 + ukpga/1978/30/section/4/b
example : scheduleStart 9 0 0 false = .fullyStartedBy ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 1 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 2 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 3 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 4 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 5 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 6 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 7 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 8 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 9 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 10 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 11 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 12 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 13 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 14 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 15 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 16 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 17 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 18 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 19 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 20 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 21 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 22 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 23 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 24 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 25 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 26 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 27 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 28 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 29 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 30 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 31 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 32 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 33 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 9 34 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 9 35 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 9 36 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 9 37 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 9 38 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 9 39 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 40 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 41 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 42 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 43 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 9 44 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 45 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47
example : scheduleStart 9 46 0 false = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 9 47 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 9 48 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 9 49 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 9 50 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 17 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 10 0 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 17 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 11 0 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 12 0 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 32 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 13 0 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 14 0 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 51 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 15 0 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 22 original addresses, ukpga/2014/26/schedule/16/paragraph/6
example : scheduleStart 16 0 0 false = .wholeStarted ⟨2014, 4, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/17/paragraph/6/2 + ukpga/1978/30/section/4/b
example : scheduleStart 17 0 0 false = .fullyStartedBy ⟨2014, 7, 18, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/17/paragraph/6/2 + ukpga/1978/30/section/4/b
example : scheduleStart 17 1 0 false = .fullyStartedBy ⟨2014, 7, 18, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/17/paragraph/6 + ukpga/1978/30/section/4/b
example : scheduleStart 17 2 0 false = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/2014/26/schedule/17/paragraph/6 + ukpga/1978/30/section/4/b
example : scheduleStart 17 3 0 false = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/2014/26/schedule/17/paragraph/6 + ukpga/1978/30/section/4/b
example : scheduleStart 17 4 0 false = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/17/paragraph/6 + ukpga/1978/30/section/4/b
example : scheduleStart 17 5 0 false = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 17 6 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/2014/26/schedule/17/paragraph/11 + ukpga/1978/30/section/4/b
example : scheduleStart 17 7 0 false = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 17 8 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 17 9 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/2014/26/schedule/17/paragraph/11 + ukpga/1978/30/section/4/b
example : scheduleStart 17 10 0 false = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 17 11 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 17 12 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 17 13 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 17 14 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 17 15 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 17 16 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 17 17 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 17 18 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 17 19 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 17 20 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 17 21 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 17 22 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 17 23 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 17 24 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 17 25 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 17 26 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 17 27 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 17 28 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 17 29 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, vehicleClasses
example : scheduleStart 18 0 0 false = .noWholeAuthorityLocated := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/18/paragraph/19 + ukpga/1978/30/section/4/b
example : scheduleStart 18 1 0 false = .fullyStartedBy ⟨2017, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/18/paragraph/19 + ukpga/1978/30/section/4/b
example : scheduleStart 18 2 0 false = .fullyStartedBy ⟨2017, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 15 original addresses, ukpga/2014/26/schedule/18/paragraph/19 + ukpga/1978/30/section/4/b
example : scheduleStart 18 3 0 false = .fullyStartedBy ⟨2017, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, vehicleClasses
example : scheduleStart 18 4 0 false = .noWholeAuthorityLocated := by decide +kernel
-- 4 original addresses, vehicleClasses
example : scheduleStart 18 5 0 false = .noWholeAuthorityLocated := by decide +kernel
-- 1 original addresses, vehicleClasses
example : scheduleStart 18 6 0 false = .noWholeAuthorityLocated := by decide +kernel
-- 1 original addresses, vehicleClasses
example : scheduleStart 18 7 0 false = .noWholeAuthorityLocated := by decide +kernel
-- 1 original addresses, vehicleClasses
example : scheduleStart 18 8 0 false = .noWholeAuthorityLocated := by decide +kernel
-- 3 original addresses, vehicleClasses
example : scheduleStart 18 9 0 false = .noWholeAuthorityLocated := by decide +kernel
-- 12 original addresses, vehicleClasses
example : scheduleStart 18 10 0 false = .noWholeAuthorityLocated := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 18 11 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 18 12 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 18 13 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 18 14 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 18 15 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 18 16 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 18 17 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 18 18 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 18 19 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 18 20 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 59 original addresses, ukpga/2014/26/schedule/19/paragraph/22 + ukpga/1978/30/section/4/b
example : scheduleStart 19 0 0 false = .fullyStartedBy ⟨2014, 10, 1, by decide +kernel⟩ := by decide +kernel
-- 63 original addresses, ukpga/2014/26/schedule/20/paragraph/10/1 + ukpga/1978/30/section/4/b
example : scheduleStart 20 0 0 false = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, storesPower
example : scheduleStart 21 0 0 false = .noWholeAuthorityLocated := by decide +kernel
-- 4 original addresses, uksi/2015/812/article/2
example : scheduleStart 21 1 0 false = .wholeStarted ⟨2015, 4, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, uksi/2015/812/article/2
example : scheduleStart 21 2 0 false = .wholeStarted ⟨2015, 4, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, storesPower
example : scheduleStart 21 3 0 false = .noWholeAuthorityLocated := by decide +kernel
-- 7 original addresses, uksi/2015/812/article/2
example : scheduleStart 21 4 0 false = .wholeStarted ⟨2015, 4, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, uksi/2015/812/article/2
example : scheduleStart 21 5 0 false = .wholeStarted ⟨2015, 4, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, uksi/2015/812/article/2
example : scheduleStart 21 6 0 false = .wholeStarted ⟨2015, 4, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, uksi/2015/812/article/2
example : scheduleStart 21 7 0 false = .wholeStarted ⟨2015, 4, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, uksi/2015/812/article/2
example : scheduleStart 21 8 0 false = .wholeStarted ⟨2015, 4, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, uksi/2015/812/article/2
example : scheduleStart 21 9 0 false = .wholeStarted ⟨2015, 4, 1, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, storesPower
example : scheduleStart 21 10 0 false = .noWholeAuthorityLocated := by decide +kernel
-- 3 original addresses, storesPower
example : scheduleStart 21 11 0 false = .noWholeAuthorityLocated := by decide +kernel
-- 115 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 22 0 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 12 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 23 0 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/24/paragraph/4 + ukpga/1978/30/section/4/b
example : scheduleStart 24 0 0 false = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 24 1 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 24 2 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/24/paragraph/4 + ukpga/1978/30/section/4/b
example : scheduleStart 24 3 0 false = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 24 4 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 24 5 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 24 6 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 24 7 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/24/paragraph/12/3
example : scheduleStart 24 8 0 false = .wholeStarted ⟨2014, 4, 28, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 24 9 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 24 10 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 24 11 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 24 12 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 33 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 25 0 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 55 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 26 0 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 68 original addresses, ukpga/2014/26/section/198/1
example : scheduleStart 27 0 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, treasuryAppointment
example : scheduleStart 28 0 0 false = .noWholeAuthorityLocated := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 1 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 2 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 3 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 4 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 5 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 6 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 7 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 8 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 9 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 10 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 11 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 12 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 13 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 14 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 15 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 16 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 17 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 18 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 19 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 20 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 21 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 22 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 23 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 24 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 25 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 26 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 27 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, treasuryAppointment
example : scheduleStart 28 28 0 false = .noWholeAuthorityLocated := by decide +kernel
-- 4 original addresses, treasuryAppointment
example : scheduleStart 28 29 0 false = .noWholeAuthorityLocated := by decide +kernel
-- 4 original addresses, treasuryAppointment
example : scheduleStart 28 30 0 false = .noWholeAuthorityLocated := by decide +kernel
-- 5 original addresses, ukpga/2014/26/section/198/2/c
example : scheduleStart 28 31 0 false = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 123 original addresses, ukpga/2014/26/section/198/1
example : scheduleStart 29 0 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 28 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 30 0 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 51 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 31 0 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 78 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 32 0 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 33 0 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 140 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 34 0 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 89 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 35 0 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 127 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 36 0 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/37 paras 13-16,19-22 + uksi/2014/2461/article/2 + ukpga/1978/30/section/4/b
example : scheduleStart 37 0 0 false = .fullyStartedBy ⟨2014, 10, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 37 1 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 37 2 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 15 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 37 3 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 37 4 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 37 5 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 37 6 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 37 7 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 37 8 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 37 9 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 37 10 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 37 11 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 37 12 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/2014/26/schedule/37/paragraph/13 + ukpga/1978/30/section/4/b
example : scheduleStart 37 13 0 false = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2014/26/schedule/37/paragraph/14 + ukpga/1978/30/section/4/b
example : scheduleStart 37 14 0 false = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/2014/26/schedule/37/paragraph/15 + ukpga/1978/30/section/4/b
example : scheduleStart 37 15 0 false = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2014/26/schedule/37/paragraph/16 + ukpga/1978/30/section/4/b
example : scheduleStart 37 16 0 false = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 37 17 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 37 18 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/2014/26/schedule/37/paragraph/19 + ukpga/1978/30/section/4/b
example : scheduleStart 37 19 0 false = .fullyStartedBy ⟨2014, 10, 1, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/2014/26/schedule/37/paragraph/20 + ukpga/1978/30/section/4/b
example : scheduleStart 37 20 0 false = .fullyStartedBy ⟨2014, 10, 1, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2014/26/schedule/37/paragraph/21 + ukpga/1978/30/section/4/b
example : scheduleStart 37 21 0 false = .fullyStartedBy ⟨2014, 10, 1, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, uksi/2014/2461/article/2 + ukpga/1978/30/section/4/b
example : scheduleStart 37 22 0 false = .fullyStartedBy ⟨2014, 10, 1, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 37 23 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, scotlandAppointment
example : scheduleStart 38 0 0 false = .noWholeAuthorityLocated := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 1 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 2 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 3 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 4 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 5 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 6 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 7 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 8 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 9 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 10 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 11 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 12 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 13 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 14 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 15 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, scotlandAppointment
example : scheduleStart 38 16 0 false = .noWholeAuthorityLocated := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 16 1 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 16 2 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 16 3 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 16 4 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 16 5 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 16 6 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 16 7 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, scotlandAppointment
example : scheduleStart 38 16 8 false = .noWholeAuthorityLocated := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 16 9 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 16 10 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 2 original addresses, scotlandAppointment
example : scheduleStart 38 16 10 true = .noWholeAuthorityLocated := by decide +kernel
-- 1 original addresses, scotlandAppointment
example : scheduleStart 38 16 11 false = .noWholeAuthorityLocated := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 16 12 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 16 13 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 17 0 false = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 32 original addresses, ukpga/2014/26/schedule/39/paragraph/15 + ukpga/1978/30/section/4/b
example : scheduleStart 39 0 0 false = .fullyStartedBy ⟨2014, 8, 1, by decide +kernel⟩ := by decide +kernel
-- 12 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 1 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 18 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 2 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 3 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 4 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 5 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 6 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 7 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 8 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 9 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 10 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 22 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 11 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, uksi/2014/3226/article/2 + ukpga/1978/30/section/4/b
example : sectionStart 12 0 = .fullyStartedBy ⟨2015, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 13 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 14 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 15 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 18 original addresses, ukpga/2014/26/section/16/11 + ukpga/1978/30/section/4/b
example : sectionStart 16 0 = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 17 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, uksi/2015/931/article/2 + ukpga/1978/30/section/4/b
example : sectionStart 18 0 = .fullyStartedBy ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 19 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/2014/26/section/20/4 + ukpga/1978/30/section/4/b
example : sectionStart 20 0 = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 23 original addresses, ukpga/2014/26/section/21/9 + ukpga/1978/30/section/4/b
example : sectionStart 21 0 = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 22 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 23 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 29 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 24 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 25 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 26 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 14 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 27 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 28 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 14 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 29 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 30 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 31 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 12 original addresses, uksi/2014/2880/article/2 + ukpga/1978/30/section/4/b
example : sectionStart 32 0 = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 33 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 27 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 34 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 22 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 35 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, mixedSchedule
example : sectionStart 36 0 = .noWholeAuthorityLocated := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 37 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 38 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 39 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 40 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 41 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 22 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 42 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/5/paragraph/15 + ukpga/1978/30/section/4/b
example : sectionStart 43 0 = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/6/paragraph/10/2 + ukpga/1978/30/section/4/b
example : sectionStart 44 0 = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 45 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/7/paragraph/8 + ukpga/1978/30/section/4/b
example : sectionStart 46 0 = .fullyStartedBy ⟨2014, 9, 1, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/2014/26/section/47/6
example : sectionStart 47 0 = .wholeStarted ⟨2014, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 17 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 48 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/2014/26/section/49/4 + ukpga/1978/30/section/4/b
example : sectionStart 49 0 = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 50 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/8 + ukpga/1978/30/section/4/b
example : sectionStart 51 0 = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/9/paragraph/47 + ukpga/1978/30/section/4/b
example : sectionStart 52 0 = .fullyStartedBy ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 53 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 54 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 55 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 20 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 56 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 57 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 58 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 59 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 60 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 61 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 62 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 12 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 63 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 64 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 65 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 20 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 66 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 14 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 67 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 68 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 69 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 70 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 71 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 72 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/16/paragraph/6 + ukpga/1978/30/section/4/b
example : sectionStart 73 0 = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/17/paragraph/6 + ukpga/1978/30/section/4/b
example : sectionStart 74 0 = .fullyStartedBy ⟨2014, 7, 18, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 75 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/2014/26/section/76/6 + ukpga/1978/30/section/4/b
example : sectionStart 76 0 = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2014/26/section/77/2 + ukpga/1978/30/section/4/b
example : sectionStart 77 0 = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 12 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 78 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 30 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 79 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 80 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 14 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 81 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/2014/26/section/82/4 + ukpga/1978/30/section/4/b
example : sectionStart 82 0 = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 15 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 83 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/2014/26/section/84/2 + ukpga/1978/30/section/4/b
example : sectionStart 84 0 = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2014/26/section/85/2 + ukpga/1978/30/section/4/b
example : sectionStart 85 0 = .fullyStartedBy ⟨2015, 4, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, mixedSchedule
example : sectionStart 86 0 = .noWholeAuthorityLocated := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 87 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 88 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 31 original addresses, ukpga/2014/26/section/89/10 + ukpga/1978/30/section/4/b
example : sectionStart 89 0 = .fullyStartedBy ⟨2014, 10, 1, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 90 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/19/paragraph/22 + ukpga/1978/30/section/4/b
example : sectionStart 91 0 = .fullyStartedBy ⟨2014, 10, 1, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/2014/26/section/92/4 + ukpga/1978/30/section/4/b
example : sectionStart 92 0 = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 93 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 21 original addresses, ukpga/2014/26/section/94/12 + ukpga/1978/30/section/4/b
example : sectionStart 94 0 = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 95 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 96 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 97 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 98 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/20/paragraph/10 + ukpga/1978/30/section/4/b
example : sectionStart 99 0 = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 100 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, mixedSchedule
example : sectionStart 101 0 = .noWholeAuthorityLocated := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 102 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 103 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 104 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 105 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 106 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 16 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 107 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 108 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 109 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 110 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 17 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 111 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 112 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 113 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 14 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 114 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/24 + ukpga/1978/30/section/4/b
example : sectionStart 115 0 = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 116 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 117 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 118 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 26 original addresses, ukpga/2014/26/section/119/5 + ukpga/1978/30/section/4/b
example : sectionStart 119 0 = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 120 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 121 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 122 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 123 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 124 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 125 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 14 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 126 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 127 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 128 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 129 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 130 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 131 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 132 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 133 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 16 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 134 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 135 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 136 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 137 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 138 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 15 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 139 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 140 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 141 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 16 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 142 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 17 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 143 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 144 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 145 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 146 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 147 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 19 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 148 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 149 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 150 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 151 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 152 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 13 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 153 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 13 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 154 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 13 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 155 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 156 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 157 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 158 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 159 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 20 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 160 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 21 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 161 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 162 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 163 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/1 + ukpga/2014/26/section/198/2/a
example : sectionStart 164 0 = .fullyStartedBy ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 164 1 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/2
example : sectionStart 164 2 = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 164 3 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 164 4 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 164 5 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 164 6 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 164 7 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 14 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 165 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 166 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 167 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 168 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 169 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 16 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 170 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 14 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 171 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 12 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 172 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/2014/26/section/198/2
example : sectionStart 173 0 = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 16 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 174 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 14 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 175 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 176 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 177 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 178 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 179 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 180 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 181 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 182 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 183 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 184 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 185 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 13 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 186 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 187 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 188 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 189 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 190 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 191 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 192 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 193 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 23 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 194 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 195 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, mixedSchedule
example : sectionStart 196 0 = .noWholeAuthorityLocated := by decide +kernel
-- 1 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 197 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 14 original addresses, ukpga/2014/26/section/198/1
example : sectionStart 198 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 199 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 200 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 201 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 20 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 202 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 12 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 203 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 13 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 204 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 15 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 205 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 206 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 207 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 21 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 208 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 209 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 13 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 210 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 17 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 211 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 31 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 212 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 213 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 20 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 214 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 215 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 15 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 216 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 217 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 218 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 20 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 219 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 19 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 220 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 12 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 221 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 13 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 222 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 19 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 223 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 224 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 225 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 226 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 32 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 227 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 228 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 229 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 18 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 230 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 18 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 231 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 232 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 233 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 13 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 234 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 18 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 235 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 236 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 17 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 237 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 24 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 238 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 12 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 239 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 240 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 241 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 242 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 243 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 244 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 21 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 245 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 246 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 247 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 15 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 248 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 26 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 249 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 15 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 250 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 22 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 251 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 13 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 252 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 18 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 253 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 12 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 254 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 29 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 255 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 12 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 256 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 257 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 18 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 258 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 28 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 259 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 20 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 260 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 13 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 261 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 262 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 263 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 14 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 264 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 265 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 23 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 266 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 267 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 268 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 269 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 270 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 271 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 272 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 273 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 274 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 275 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 276 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 23 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 277 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 278 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 279 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 280 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 281 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 282 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 283 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 20 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 284 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 25 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 285 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 286 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 53 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 287 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 12 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 288 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/2014/26/section/289/6 + ukpga/1978/30/section/4/b
example : sectionStart 289 0 = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/37 + ukpga/1978/30/section/4/b
example : sectionStart 290 0 = .fullyStartedBy ⟨2014, 10, 1, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 291 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 292 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 293 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 294 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 295 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, mixedSchedule
example : sectionStart 296 0 = .noWholeAuthorityLocated := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 297 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2014/26/schedule/39/paragraph/15 + ukpga/1978/30/section/4/b
example : sectionStart 298 0 = .fullyStartedBy ⟨2014, 8, 1, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 299 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, uksi/2017/1183/article/2
example : sectionStart 300 0 = .wholeStarted ⟨2017, 12, 1, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 301 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 302 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 303 0 = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ := by decide +kernel
example : readStart review .unresolvedExtent [] [] = .extentUnresolved ∧ readStart review .insidePublishedExtent [] [⟨2014, 7, 17, by decide +kernel⟩] = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ ∧ readOrdinary review (.fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .unresolvedExtent [] [] = .extentUnresolved ∧ readStart review .insidePublishedExtent [⟨2014, 7, 17, by decide +kernel⟩] [] = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ ∧ readOrdinary review (.wholeStarted ⟨2014, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [] [⟨2014, 7, 17, by decide +kernel⟩] = .fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩ ∧ readOrdinary review (.fullyStartedBy ⟨2014, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [] [⟨2014, 7, 18, by decide +kernel⟩] = .fullyStartedBy ⟨2014, 7, 18, by decide +kernel⟩ ∧ readOrdinary review (.fullyStartedBy ⟨2014, 7, 18, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [] [⟨2014, 8, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2014, 8, 1, by decide +kernel⟩ ∧ readOrdinary review (.fullyStartedBy ⟨2014, 8, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [] [⟨2014, 8, 22, by decide +kernel⟩] = .fullyStartedBy ⟨2014, 8, 22, by decide +kernel⟩ ∧ readOrdinary review (.fullyStartedBy ⟨2014, 8, 22, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [] [⟨2014, 9, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2014, 9, 1, by decide +kernel⟩ ∧ readOrdinary review (.fullyStartedBy ⟨2014, 9, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [] [⟨2014, 10, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2014, 10, 1, by decide +kernel⟩ ∧ readOrdinary review (.fullyStartedBy ⟨2014, 10, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [] [⟨2014, 12, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2014, 12, 1, by decide +kernel⟩ ∧ readOrdinary review (.fullyStartedBy ⟨2014, 12, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [] [⟨2015, 1, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2015, 1, 1, by decide +kernel⟩ ∧ readOrdinary review (.fullyStartedBy ⟨2015, 1, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [] [⟨2015, 4, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2015, 4, 1, by decide +kernel⟩ ∧ readOrdinary review (.fullyStartedBy ⟨2015, 4, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [] [⟨2015, 4, 6, by decide +kernel⟩] = .fullyStartedBy ⟨2015, 4, 6, by decide +kernel⟩ ∧ readOrdinary review (.fullyStartedBy ⟨2015, 4, 6, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [] [⟨2017, 1, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2017, 1, 1, by decide +kernel⟩ ∧ readOrdinary review (.fullyStartedBy ⟨2017, 1, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [⟨2014, 4, 1, by decide +kernel⟩] [] = .wholeStarted ⟨2014, 4, 1, by decide +kernel⟩ ∧ readOrdinary review (.wholeStarted ⟨2014, 4, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [⟨2014, 4, 6, by decide +kernel⟩] [] = .wholeStarted ⟨2014, 4, 6, by decide +kernel⟩ ∧ readOrdinary review (.wholeStarted ⟨2014, 4, 6, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [⟨2014, 4, 28, by decide +kernel⟩] [] = .wholeStarted ⟨2014, 4, 28, by decide +kernel⟩ ∧ readOrdinary review (.wholeStarted ⟨2014, 4, 28, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [⟨2014, 7, 17, by decide +kernel⟩] [] = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ ∧ readOrdinary review (.wholeStarted ⟨2014, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [⟨2014, 12, 1, by decide +kernel⟩] [] = .wholeStarted ⟨2014, 12, 1, by decide +kernel⟩ ∧ readOrdinary review (.wholeStarted ⟨2014, 12, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [⟨2015, 3, 26, by decide +kernel⟩] [] = .wholeStarted ⟨2015, 3, 26, by decide +kernel⟩ ∧ readOrdinary review (.wholeStarted ⟨2015, 3, 26, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [⟨2015, 4, 6, by decide +kernel⟩] [] = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ ∧ readOrdinary review (.wholeStarted ⟨2015, 4, 6, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [⟨2016, 9, 15, by decide +kernel⟩] [] = .wholeStarted ⟨2016, 9, 15, by decide +kernel⟩ ∧ readOrdinary review (.wholeStarted ⟨2016, 9, 15, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [⟨2017, 11, 16, by decide +kernel⟩] [] = .wholeStarted ⟨2017, 11, 16, by decide +kernel⟩ ∧ readOrdinary review (.wholeStarted ⟨2017, 11, 16, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [⟨2021, 6, 10, by decide +kernel⟩] [] = .wholeStarted ⟨2021, 6, 10, by decide +kernel⟩ ∧ readOrdinary review (.wholeStarted ⟨2021, 6, 10, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : 85 + 45 + 15 + 1 + 1 + 8 + 1 + 3 + 6 + 4 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 3 + 6 + 4 + 6 + 44 + 73 + 1 + 1 + 5 + 1 + 1 + 3 + 1 + 1 + 5 + 3 + 1 + 1 + 4 + 5 + 4 + 1 + 1 = 351 := by decide +kernel
example : 4 + 7 + 7 + 1 + 1 + 1 + 1 + 1 + 6 + 1 + 5 + 598 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 4 + 1 + 1 + 1 + 1 + 1 + 4 + 1 + 1 + 4 + 11 + 1 + 1 + 1 + 9 + 1 + 1 + 3 = 690 := by decide +kernel
example : 1 + 1 + 1 + 1 + 1 + 1 + 1 + 4 + 1 + 5 + 1 + 1 + 1 + 3 + 1 + 1 + 4 + 1 + 1 + 1 + 1 + 3 + 5 + 17 + 17 + 4 + 32 + 5 + 51 + 22 + 1 + 1 + 1 + 4 + 7 + 1 + 3 + 4 + 4 + 4 = 219 := by decide +kernel
example : 4 + 3 + 5 + 5 + 7 + 1 + 4 + 1 + 1 + 1 + 8 + 1 + 1 + 5 + 3 + 3 + 1 + 5 + 3 + 3 + 1 + 1 + 1 + 15 + 3 + 4 + 1 + 1 + 1 + 3 + 12 + 1 + 3 + 3 + 1 + 5 + 1 + 4 + 8 + 1 = 135 := by decide +kernel
example : 1 + 59 + 63 + 1 + 4 + 1 + 1 + 7 + 1 + 1 + 1 + 1 + 1 + 3 + 3 + 115 + 12 + 1 + 1 + 1 + 1 + 9 + 1 + 1 + 1 + 1 + 1 + 1 + 10 + 11 + 33 + 55 + 68 + 1 + 1 + 1 + 1 + 1 + 1 + 1 = 478 := by decide +kernel
example : 1 + 1 + 1 + 1 + 7 + 1 + 4 + 1 + 1 + 3 + 1 + 7 + 4 + 4 + 1 + 1 + 1 + 1 + 1 + 1 + 4 + 1 + 4 + 4 + 5 + 123 + 28 + 51 + 78 + 8 + 140 + 89 + 127 + 1 + 1 + 1 + 15 + 3 + 1 + 1 = 728 := by decide +kernel
example : 1 + 1 + 1 + 3 + 3 + 5 + 5 + 3 + 5 + 3 + 3 + 3 + 5 + 5 + 3 + 4 + 3 + 1 + 1 + 3 + 1 + 3 + 1 + 6 + 1 + 1 + 1 + 3 + 1 + 1 + 1 + 3 + 5 + 1 + 1 + 1 + 1 + 1 + 1 + 1 = 96 := by decide +kernel
example : 1 + 3 + 1 + 1 + 2 + 1 + 1 + 1 + 4 + 32 + 12 + 18 + 6 + 9 + 1 + 8 + 3 + 3 + 3 + 8 + 22 + 6 + 11 + 3 + 1 + 18 + 9 + 6 + 3 + 5 + 23 + 3 + 3 + 29 + 4 + 5 + 14 + 9 + 14 + 3 = 309 := by decide +kernel
example : 3 + 12 + 7 + 27 + 22 + 1 + 7 + 3 + 5 + 7 + 9 + 22 + 1 + 1 + 5 + 1 + 11 + 17 + 5 + 5 + 1 + 1 + 1 + 4 + 5 + 20 + 3 + 8 + 4 + 7 + 5 + 6 + 12 + 8 + 1 + 20 + 14 + 5 + 1 + 1 = 298 := by decide +kernel
example : 3 + 3 + 1 + 1 + 7 + 9 + 3 + 12 + 30 + 5 + 14 + 5 + 15 + 6 + 3 + 1 + 3 + 5 + 31 + 9 + 1 + 5 + 3 + 21 + 7 + 3 + 6 + 3 + 1 + 7 + 1 + 3 + 1 + 6 + 6 + 5 + 16 + 6 + 8 + 5 = 280 := by decide +kernel
example : 17 + 10 + 1 + 14 + 1 + 5 + 1 + 6 + 26 + 1 + 3 + 3 + 3 + 7 + 1 + 14 + 9 + 6 + 9 + 9 + 1 + 5 + 11 + 16 + 10 + 11 + 3 + 5 + 15 + 8 + 11 + 16 + 17 + 10 + 11 + 3 + 5 + 19 + 9 + 3 = 335 := by decide +kernel
example : 10 + 5 + 13 + 13 + 13 + 11 + 5 + 5 + 7 + 20 + 21 + 4 + 5 + 1 + 4 + 1 + 7 + 1 + 1 + 1 + 1 + 14 + 11 + 9 + 3 + 7 + 16 + 14 + 12 + 8 + 16 + 14 + 3 + 1 + 3 + 1 + 8 + 3 + 8 + 1 = 301 := by decide +kernel
example : 7 + 9 + 13 + 11 + 7 + 1 + 1 + 5 + 3 + 1 + 23 + 1 + 1 + 1 + 14 + 11 + 7 + 11 + 20 + 12 + 13 + 15 + 4 + 9 + 21 + 6 + 13 + 17 + 31 + 4 + 20 + 1 + 15 + 3 + 1 + 20 + 19 + 12 + 13 + 19 = 415 := by decide +kernel
example : 7 + 4 + 8 + 32 + 1 + 1 + 18 + 18 + 10 + 1 + 13 + 18 + 4 + 17 + 24 + 12 + 6 + 7 + 10 + 9 + 10 + 21 + 8 + 10 + 15 + 26 + 15 + 22 + 13 + 18 + 12 + 29 + 12 + 7 + 18 + 28 + 20 + 13 + 5 + 1 = 523 := by decide +kernel
example : 14 + 10 + 23 + 6 + 8 + 8 + 3 + 4 + 10 + 10 + 1 + 1 + 5 + 23 + 7 + 7 + 7 + 1 + 11 + 4 + 20 + 25 + 10 + 53 + 12 + 10 + 1 + 10 + 11 + 3 + 10 + 4 + 1 + 3 + 1 + 3 + 6 + 5 + 3 + 1 = 355 := by decide +kernel
example : 351 + 690 + 219 + 135 + 478 + 728 + 96 + 309 + 298 + 280 + 335 + 301 + 415 + 523 + 355 = 5513 := by decide +kernel
example : 672 + 88 + 2436 + 4 + 15484 + 232 + 432 + 280 + 1444 + 100 + 1864 = 23036 := by decide +kernel
example : 80 + 1468 + 12 + 132 + 132 + 28 + 440 + 4 + 24 + 12 + 32 + 68 = 2432 := by decide +kernel
example : 23036 + 2432 = 25468 := by decide +kernel
example : 25468 + 1272 = 26740 := by decide +kernel
example : 21628 + 128 + 296 = 22052 := by decide +kernel
example : 12 + 6 + 1 + 5 + 1 = 25 := by decide +kernel
example : readStart review .insidePublishedExtent [⟨2017, 11, 16, by decide +kernel⟩] [] = .wholeStarted ⟨2017, 11, 16, by decide +kernel⟩ := by decide +kernel
example : 21 + 8 + 37 + 1 + 3 + 1 + 1 + 4 + 1 + 1 + 1 + 3 + 1 + 3 + 4 + 3 + 1 + 1 + 3 + 1 + 1 + 4 + 1 + 1 + 1 + 1 = 108 := by decide +kernel
example : readStart review .insidePublishedExtent [⟨2015, 3, 26, by decide +kernel⟩] [] = .wholeStarted ⟨2015, 3, 26, by decide +kernel⟩ := by decide +kernel
example : 75 + 38 + 218 + 9 + 1 + 10 + 3 + 1 + 1 + 1 + 1 + 1 + 1 + 1 = 361 := by decide +kernel
example : readStart review .insidePublishedExtent [⟨2016, 9, 15, by decide +kernel⟩] [] = .wholeStarted ⟨2016, 9, 15, by decide +kernel⟩ := by decide +kernel
example : 30 + 9 + 14 + 1 + 163 + 36 + 73 + 7 + 6 + 1 + 3 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 5 + 5 + 1 + 1 + 4 + 1 + 3 + 3 + 1 + 1 + 5 + 1 + 1 + 8 + 1 + 1 + 1 + 1 + 1 + 3 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 5 + 1 + 3 + 1 + 1 + 3 + 1 + 1 + 1 + 6 + 1 + 8 + 1 + 1 + 1 + 3 + 3 + 3 + 1 + 3 + 1 + 1 + 1 + 1 + 1 + 1 + 1 = 466 := by decide +kernel
example : readStart review .insidePublishedExtent [⟨2021, 6, 10, by decide +kernel⟩] [] = .wholeStarted ⟨2021, 6, 10, by decide +kernel⟩ := by decide +kernel
example : 100 + 432 + 1444 + 1864 = 3840 := by decide +kernel
example : 3840 + 976 = 4816 := by decide +kernel

private def old : PlainDate := ⟨2014,11,30,by decide⟩
private def cutoff : PlainDate := ⟨2018,11,30,by decide⟩
private def g : Game := ⟨.company false true, true, true, false, true, .none, false, false⟩

example : application .betMade december old december old = false ∧
    application .betDetermined december old december old = true ∧
    application .gameBegan december old december old = false ∧
    application .gameBegan december old december december = true := by decide +kernel

example : included g ∧ !included { g with player := .company false false } ∧
    !included { g with facilitiesUsableInOrFromUK := false } ∧
    !included { g with overlap := .expresslyExcepted } ∧
    included { g with overlap := .expresslyExcepted, unlicensedBingo := true } ∧
    included { g with overlap := .exceptedMachineGamesDuty } := by decide +kernel

example : earlierPrize ⟨2018,9,1,by decide⟩ cutoff old true false false false = .requiredOldValue ∧
    earlierPrize ⟨2018,9,1,by decide⟩ cutoff old false false true true = .permittedNewValue ∧
    earlierPrize ⟨2018,9,1,by decide⟩ ⟨2018,12,1,by decide⟩ old true false false false = .outside ∧
    earlierPrize december december december true false false false = .outside := by decide +kernel

example : calculate ⟨100,80,5,10,40,65,1⟩ 3 0 = some ⟨0,12⟩ ∧
    calculate ⟨100,80,5,10,40,35,1⟩ 3 2 = some ⟨19,1⟩ ∧
    calculate ⟨100,80,5,10,40,35,1⟩ 3 4 = none := by decide +kernel

private def mar19 : PlainDate := ⟨2019,3,31,by decide⟩
private def mar26 : PlainDate := ⟨2026,3,31,by decide⟩
example : duty old old (.total 100) = none ∧
    duty mar19 mar19 (.total 100) = some ⟨1500,100⟩ ∧
    duty mar19 rate19 (.total 100) = none ∧
    duty mar19 rate19 (.reconstructed 80 20) = some ⟨1620,100⟩ ∧
    duty rate19 rate19 (.total 100) = some ⟨2100,100⟩ := by decide +kernel

example : duty mar26 rate26 (.reconstructed 80 20) = none ∧
    duty mar26 rate26 (.total 100) = some ⟨6100,200⟩ ∧
    duty ⟨2026,3,1,by decide⟩ ⟨2026,5,31,by decide⟩ (.total 9200) = some ⟨28437200,9200⟩ ∧
    duty rate26 rate26 (.total 100) = some ⟨4000,100⟩ ∧
    duty rate26 mar26 (.total 100) = none := by decide +kernel
