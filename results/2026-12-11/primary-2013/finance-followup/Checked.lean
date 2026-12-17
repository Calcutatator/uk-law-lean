import UKLaw.Legislation.FinanceFollowup2013
open Std.Time UKLaw.Interpretation.ProvisionLifecycle UKLaw.Legislation.FinanceFollowup2013
set_option maxHeartbeats 800000
private def review : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩

-- 41 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 1 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, uksi/2013/2796/article/2 + ukpga/1978/30/section/4/b
example : scheduleStart 2 0 = .fullyStartedBy ⟨2013, 10, 31, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 1 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 2 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 3 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 4 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 5 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 6 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 7 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 8 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 9 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 10 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 11 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 12 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 13 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 14 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 15 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 16 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 17 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 18 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 19 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 20 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 21 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 22 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 23 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 24 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 25 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 26 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 27 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 28 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 29 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 30 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, uksi/2013/2796/article/2 + ukpga/1978/30/section/4/b
example : scheduleStart 2 31 = .fullyStartedBy ⟨2013, 10, 31, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 32 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 33 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 34 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 35 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 36 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 37 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 38 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 39 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 40 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 41 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 42 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 43 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 44 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 45 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 46 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 47 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 48 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 49 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 50 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 51 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 52 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 53 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 54 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 55 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 56 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 57 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 58 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 59 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 60 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 61 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 62 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 63 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 64 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 65 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 66 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 67 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 68 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 69 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 70 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 71 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 72 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 73 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 74 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 75 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 76 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 77 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 78 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 79 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 80 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 81 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 82 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 83 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 84 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 85 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 86 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 87 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 88 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 89 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 90 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 91 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 92 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 93 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 2 94 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 20 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 3 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 83 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 4 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 5 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 6 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 31 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 7 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 26 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 8 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/9/paragraph/6/2 + uksi/2013/759/article/2 + ukpga/1978/30/section/4/b
example : scheduleStart 9 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 9 1 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 9 2 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 9 3 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 9 4 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 9 5 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2013/29/schedule/9/paragraph/6/2 + uksi/2013/759/article/2 + ukpga/1978/30/section/4/b
example : scheduleStart 9 6 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 9 7 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 9 8 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 9 9 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 9 10 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 9 11 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 9 12 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 73 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 10 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 19 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 11 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 51 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 12 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 19 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 13 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 14 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 14 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 68 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 15 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 14 original addresses, uksi/2013/1817/article/2/1 + ukpga/1978/30/section/4/b
example : scheduleStart 16 0 = .fullyStartedBy ⟨2013, 7, 19, by decide +kernel⟩ := by decide +kernel
-- 23 original addresses, uksi/2014/1962/article/2/1 + ukpga/1978/30/section/4/b
example : scheduleStart 17 0 = .fullyStartedBy ⟨2014, 4, 1, by decide +kernel⟩ := by decide +kernel
-- 82 original addresses, uksi/2013/1817/article/2/2 + uksi/2014/1962/article/2/3 + ukpga/1978/30/section/4/b
example : scheduleStart 18 0 = .fullyStartedBy ⟨2014, 4, 1, by decide +kernel⟩ := by decide +kernel
-- 43 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 19 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 12 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 20 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 42 original addresses, uksi/2015/674/article/2 + ukpga/1978/30/section/4/b
example : scheduleStart 21 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 89 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 22 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 66 original addresses, uksi/2013/1755/article/2 + ukpga/1978/30/section/4/b
example : scheduleStart 23 0 = .fullyStartedBy ⟨2013, 9, 1, by decide +kernel⟩ := by decide +kernel
-- 29 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 24 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 35 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 25 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 56 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 26 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 26 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 27 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 28 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 0 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 29 1 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 29 2 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 3 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 4 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 5 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 6 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 7 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 8 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 9 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 10 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 11 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 12 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 13 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 14 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 15 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 16 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 17 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 18 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 19 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 20 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 21 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 22 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 23 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 24 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 25 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 26 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 27 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 28 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 29 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 30 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 31 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 32 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 33 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 34 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 35 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 36 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 37 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 38 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 39 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 40 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 41 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 42 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 43 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 44 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 45 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 46 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 47 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 48 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 49 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : scheduleStart 29 50 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 29 51 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 29 52 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 47 original addresses, ukpga/2013/29/schedule/30 paras 2,4,12,13 + ukpga/1978/30/section/4/b
example : scheduleStart 30 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 70 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 31 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 17 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 32 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 492 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 33 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 27 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 34 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 35 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 14 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 36 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 22 original addresses, ukpga/2013/29/schedule/37/paragraph/7 + ukpga/1978/30/section/4/b
example : scheduleStart 37 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, prescribedPeriods
example : scheduleStart 38 0 = .noWholeAuthorityLocated := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 1 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, prescribedPeriods
example : scheduleStart 38 2 = .noWholeAuthorityLocated := by decide +kernel
-- 1 original addresses, prescribedPeriods
example : scheduleStart 38 3 = .noWholeAuthorityLocated := by decide +kernel
-- 1 original addresses, prescribedPeriods
example : scheduleStart 38 4 = .noWholeAuthorityLocated := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 5 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/38/paragraph/8/1 + ukpga/1978/30/section/4/b
example : scheduleStart 38 6 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 7 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 38 8 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 18 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 39 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 49 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 40 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 35 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 41 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 62 original addresses, ukpga/2013/29/schedule/42 paras 1,21 + ukpga/1978/30/section/4/b
example : scheduleStart 42 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 69 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 43 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 90 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 44 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 828 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 45 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, fundRegulations
example : scheduleStart 46 0 = .noWholeAuthorityLocated := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 1 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 2 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 3 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 4 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 5 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 6 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 7 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 8 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 9 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 10 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 11 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 12 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 13 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 14 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 15 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 16 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 17 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 18 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 19 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 20 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 21 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 22 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 23 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 24 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 25 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 26 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 27 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 28 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 29 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 30 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 31 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 32 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 33 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 34 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 35 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 36 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 37 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 38 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 39 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 40 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 41 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 42 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 43 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 44 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 45 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 46 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 47 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 48 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 49 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 50 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 51 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 52 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 53 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 54 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 55 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 56 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 57 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 58 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 59 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 60 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 61 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 62 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 63 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 64 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 65 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 66 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 67 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 68 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 69 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 70 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 71 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 72 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 15 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 73 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 74 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 75 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 76 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 77 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 78 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 79 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 80 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 81 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 82 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 83 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 84 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 85 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 86 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 87 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 88 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 89 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 90 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 91 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 92 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 93 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 94 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 95 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 96 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 97 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 98 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 99 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 100 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 101 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 102 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 103 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 104 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 105 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 106 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 107 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 108 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 22 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 109 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 110 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 111 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 112 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 113 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 114 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 115 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, fundRegulations
example : scheduleStart 46 116 = .noWholeAuthorityLocated := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 117 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 118 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 119 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 120 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 121 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 122 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 123 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 124 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 125 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 126 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 127 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 128 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 129 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 130 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 131 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 132 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 133 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 134 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 135 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 136 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 137 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 138 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 139 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 140 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 141 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 142 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 143 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 144 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 145 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 146 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 46 147 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 51 original addresses, ukpga/2013/29/schedule/47/paragraph/21 + ukpga/1978/30/section/4/b
example : scheduleStart 47 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 63 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 48 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 20 original addresses, ukpga/2013/29/schedule/49/paragraph/8 + ukpga/1978/30/section/4/b
example : scheduleStart 49 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 45 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 50 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 28 original addresses, ukpga/1978/30/section/4/b
example : scheduleStart 51 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 1 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 2 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 3 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 4 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 5 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 6 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 7 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/2013/29/section/8/6
example : sectionStart 8 0 = .wholeStarted ⟨2013, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 9 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 10 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 11 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 12 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 13 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, uksi/2013/2796/article/2 + ukpga/1978/30/section/4/b
example : sectionStart 14 0 = .fullyStartedBy ⟨2013, 10, 31, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 15 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 16 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 17 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 18 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 19 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 20 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 21 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 22 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 17 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 23 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 24 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/9/paragraph/6 + ukpga/1978/30/section/4/b
example : sectionStart 25 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 26 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 27 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 28 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 14 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 29 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 30 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 31 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 32 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 33 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 34 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 35 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, uksi/2013/1817/article/2 + uksi/2014/1962/article/2 + ukpga/1978/30/section/4/b
example : sectionStart 36 0 = .fullyStartedBy ⟨2014, 4, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, uksi/2013/1817/article/2/1 + ukpga/1978/30/section/4/b
example : sectionStart 36 1 = .fullyStartedBy ⟨2013, 7, 19, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, uksi/2014/1962/article/2/1 + ukpga/1978/30/section/4/b
example : sectionStart 36 2 = .fullyStartedBy ⟨2014, 4, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, uksi/2013/1817/article/2/2 + uksi/2014/1962/article/2/3 + ukpga/1978/30/section/4/b
example : sectionStart 36 3 = .fullyStartedBy ⟨2014, 4, 1, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 37 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2013/29/section/38/2 + ukpga/1978/30/section/4/b
example : sectionStart 38 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 39 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 40 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 41 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 42 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/2013/29/section/43/6 + ukpga/1978/30/section/4/b
example : sectionStart 43 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 44 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 45 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, uksi/2015/674/article/2 + ukpga/1978/30/section/4/b
example : sectionStart 46 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/2013/29/section/47/4 + ukpga/1978/30/section/4/b
example : sectionStart 47 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 48 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 49 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/2013/29/section/50/5 + ukpga/1978/30/section/4/b
example : sectionStart 50 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 51 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, pensionRepeal
example : sectionStart 52 0 = .noWholeAuthorityLocated := by decide +kernel
-- 1 original addresses, ukpga/2013/29/section/52/10
example : sectionStart 52 1 = .wholeStarted ⟨2013, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/section/52/11
example : sectionStart 52 2 = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/section/52/10
example : sectionStart 52 3 = .wholeStarted ⟨2013, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/section/52/10
example : sectionStart 52 4 = .wholeStarted ⟨2013, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/section/52/10
example : sectionStart 52 5 = .wholeStarted ⟨2013, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, pensionRepeal
example : sectionStart 52 6 = .noWholeAuthorityLocated := by decide +kernel
-- 1 original addresses, ukpga/2013/29/section/52/10
example : sectionStart 52 7 = .wholeStarted ⟨2013, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/section/52/10
example : sectionStart 52 8 = .wholeStarted ⟨2013, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/section/52/10
example : sectionStart 52 9 = .wholeStarted ⟨2013, 4, 6, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 52 10 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 52 11 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 52 12 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 12 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 53 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 54 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, uksi/2013/1755/article/2 + ukpga/1978/30/section/4/b
example : sectionStart 55 0 = .fullyStartedBy ⟨2013, 9, 1, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 56 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 15 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 57 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 58 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 13 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 59 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 60 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 61 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 62 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 63 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 64 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 65 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, uksi/2013/1815/article/2 + ukpga/1978/30/section/4/b
example : sectionStart 66 0 = .fullyStartedBy ⟨2013, 9, 1, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 67 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 17 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 68 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 69 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 70 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 71 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 72 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 21 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 73 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 74 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 75 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 76 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/29/paragraph/52 + ukpga/1978/30/section/4/b
example : sectionStart 77 0 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 18 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 78 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/30 + ukpga/1978/30/section/4/b
example : sectionStart 79 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 17 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 80 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 14 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 81 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 82 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 14 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 83 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 13 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 84 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 85 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/2013/29/section/86/4
example : sectionStart 86 0 = .wholeStarted ⟨1993, 3, 20, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 87 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 13 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 88 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 89 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 90 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 91 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 17 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 92 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 93 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 14 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 94 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 95 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 13 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 96 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 97 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 14 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 98 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 12 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 99 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 17 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 100 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 101 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 18 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 102 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 13 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 103 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 104 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 105 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 14 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 106 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 13 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 107 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 14 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 108 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 109 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 20 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 110 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 20 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 111 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 112 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 113 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 114 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 115 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 21 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 116 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 16 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 117 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 16 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 118 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 119 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 120 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 12 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 121 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 23 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 122 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 23 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 123 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 12 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 124 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 125 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 126 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 13 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 127 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 14 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 128 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 129 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 12 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 130 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 17 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 131 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 132 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 133 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 134 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 17 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 135 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 22 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 136 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 137 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 138 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 15 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 139 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 26 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 140 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 141 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 18 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 142 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 143 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 20 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 144 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 145 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 18 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 146 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 24 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 147 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 148 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 15 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 149 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 15 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 150 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 22 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 151 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 17 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 152 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 153 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 154 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 12 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 155 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 156 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 23 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 157 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 158 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 159 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 160 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 12 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 161 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 162 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 163 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 164 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 165 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 25 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 166 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 16 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 167 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 168 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 169 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 170 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 171 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 12 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 172 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 12 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 173 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 174 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2013/29/section/175/2 + ukpga/1978/30/section/4/b
example : sectionStart 175 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 176 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 177 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 178 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 19 original addresses, ukpga/2013/29/section/179/8 + ukpga/1978/30/section/4/b
example : sectionStart 179 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 13 original addresses, ukpga/2013/29/section/180/7 + ukpga/1978/30/section/4/b
example : sectionStart 180 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2013/29/section/181/2 + ukpga/1978/30/section/4/b
example : sectionStart 181 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/2013/29/section/182/6 + ukpga/1978/30/section/4/b
example : sectionStart 182 0 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 183 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 184 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 12 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 185 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 186 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 17 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 187 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 188 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 189 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/37/paragraph/7 + ukpga/1978/30/section/4/b
example : sectionStart 190 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2013/29/section/191/2 + ukpga/1978/30/section/4/b
example : sectionStart 191 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, prescribedPeriods
example : sectionStart 192 0 = .noWholeAuthorityLocated := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 193 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 23 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 194 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 195 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 196 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 197 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 198 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 199 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/42 + ukpga/1978/30/section/4/b
example : sectionStart 200 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 8 original addresses, ukpga/2013/29/section/201/5 + ukpga/1978/30/section/4/b
example : sectionStart 201 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 27 original addresses, ukpga/2013/29/section/202/5 + ukpga/1978/30/section/4/b
example : sectionStart 202 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 13 original addresses, ukpga/2013/29/section/203/8 + ukpga/1978/30/section/4/b
example : sectionStart 203 0 = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 204 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 205 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 206 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 13 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 207 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 208 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 209 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 22 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 210 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 10 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 211 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 212 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 213 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 214 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 215 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 216 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 14 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 217 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 11 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 218 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, fundRegulations
example : sectionStart 219 0 = .noWholeAuthorityLocated := by decide +kernel
-- 1 original addresses, fundRegulations
example : sectionStart 219 1 = .noWholeAuthorityLocated := by decide +kernel
-- 4 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 219 2 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 219 3 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 219 4 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 219 5 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 219 6 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 219 7 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 219 8 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/47/paragraph/21 + ukpga/1978/30/section/4/b
example : sectionStart 220 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/2013/29/section/221/2 + ukpga/1978/30/section/4/b
example : sectionStart 221 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 21 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 222 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 7 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 223 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 224 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 225 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 9 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 226 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 15 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 227 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 228 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/2013/29/schedule/49/paragraph/8 + ukpga/1978/30/section/4/b
example : sectionStart 229 0 = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 230 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 6 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 231 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 5 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 232 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 233 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 17 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 234 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 3 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 235 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
-- 1 original addresses, ukpga/1978/30/section/4/b
example : sectionStart 236 0 = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ := by decide +kernel
example : readStart review .unresolvedExtent [] [] = .extentUnresolved ∧ readStart review .insidePublishedExtent [] [⟨2013, 7, 17, by decide +kernel⟩] = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ ∧ readOrdinary review (.fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .unresolvedExtent [] [] = .extentUnresolved ∧ readStart review .insidePublishedExtent [] [⟨2014, 1, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ ∧ readOrdinary review (.fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .unresolvedExtent [] [] = .extentUnresolved ∧ readStart review .insidePublishedExtent [⟨2013, 7, 17, by decide +kernel⟩] [] = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ ∧ readOrdinary review (.wholeStarted ⟨2013, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [] [⟨2013, 7, 17, by decide +kernel⟩] = .fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩ ∧ readOrdinary review (.fullyStartedBy ⟨2013, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [] [⟨2013, 7, 19, by decide +kernel⟩] = .fullyStartedBy ⟨2013, 7, 19, by decide +kernel⟩ ∧ readOrdinary review (.fullyStartedBy ⟨2013, 7, 19, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [] [⟨2013, 9, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2013, 9, 1, by decide +kernel⟩ ∧ readOrdinary review (.fullyStartedBy ⟨2013, 9, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [] [⟨2013, 10, 31, by decide +kernel⟩] = .fullyStartedBy ⟨2013, 10, 31, by decide +kernel⟩ ∧ readOrdinary review (.fullyStartedBy ⟨2013, 10, 31, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [] [⟨2014, 1, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩ ∧ readOrdinary review (.fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [] [⟨2014, 4, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2014, 4, 1, by decide +kernel⟩ ∧ readOrdinary review (.fullyStartedBy ⟨2014, 4, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [] [⟨2025, 3, 20, by decide +kernel⟩] = .fullyStartedBy ⟨2025, 3, 20, by decide +kernel⟩ ∧ readOrdinary review (.fullyStartedBy ⟨2025, 3, 20, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [⟨1993, 3, 20, by decide +kernel⟩] [] = .wholeStarted ⟨1993, 3, 20, by decide +kernel⟩ ∧ readOrdinary review (.wholeStarted ⟨1993, 3, 20, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [⟨2013, 4, 6, by decide +kernel⟩] [] = .wholeStarted ⟨2013, 4, 6, by decide +kernel⟩ ∧ readOrdinary review (.wholeStarted ⟨2013, 4, 6, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [⟨2013, 7, 17, by decide +kernel⟩] [] = .wholeStarted ⟨2013, 7, 17, by decide +kernel⟩ ∧ readOrdinary review (.wholeStarted ⟨2013, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [⟨2014, 7, 17, by decide +kernel⟩] [] = .wholeStarted ⟨2014, 7, 17, by decide +kernel⟩ ∧ readOrdinary review (.wholeStarted ⟨2014, 7, 17, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [⟨2015, 3, 26, by decide +kernel⟩] [] = .wholeStarted ⟨2015, 3, 26, by decide +kernel⟩ ∧ readOrdinary review (.wholeStarted ⟨2015, 3, 26, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [⟨2015, 4, 6, by decide +kernel⟩] [] = .wholeStarted ⟨2015, 4, 6, by decide +kernel⟩ ∧ readOrdinary review (.wholeStarted ⟨2015, 4, 6, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [⟨2016, 9, 15, by decide +kernel⟩] [] = .wholeStarted ⟨2016, 9, 15, by decide +kernel⟩ ∧ readOrdinary review (.wholeStarted ⟨2016, 9, 15, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [⟨2020, 7, 22, by decide +kernel⟩] [] = .wholeStarted ⟨2020, 7, 22, by decide +kernel⟩ ∧ readOrdinary review (.wholeStarted ⟨2020, 7, 22, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : readStart review .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧ readStart review .insidePublishedExtent [⟨2021, 6, 10, by decide +kernel⟩] [] = .wholeStarted ⟨2021, 6, 10, by decide +kernel⟩ ∧ readOrdinary review (.wholeStarted ⟨2021, 6, 10, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
example : 41 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 4 + 3 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 4 + 1 + 1 + 3 + 1 + 1 + 7 + 10 + 7 + 6 + 1 + 3 + 1 + 7 + 3 + 1 + 1 + 3 + 3 + 1 + 1 + 3 = 132 := by decide +kernel
example : 1 + 1 + 1 + 1 + 3 + 4 + 1 + 1 + 3 + 1 + 1 + 1 + 1 + 1 + 6 + 1 + 1 + 1 + 1 + 4 + 1 + 3 + 1 + 1 + 1 + 1 + 1 + 1 + 5 + 1 + 1 + 3 + 1 + 1 + 1 + 1 + 1 + 1 + 6 + 1 = 68 := by decide +kernel
example : 6 + 1 + 3 + 1 + 5 + 1 + 1 + 4 + 1 + 1 + 3 + 8 + 1 + 3 + 3 + 3 + 20 + 83 + 10 + 11 + 31 + 26 + 1 + 1 + 1 + 1 + 6 + 1 + 3 + 1 + 1 + 1 + 1 + 3 + 1 + 73 + 19 + 51 + 19 + 14 = 424 := by decide +kernel
example : 68 + 14 + 23 + 82 + 43 + 12 + 42 + 89 + 66 + 29 + 35 + 56 + 26 + 9 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 5 + 3 + 1 + 4 + 1 + 1 + 1 + 3 + 1 + 1 + 3 + 4 + 1 + 1 + 1 + 4 + 1 + 1 + 1 = 639 := by decide +kernel
example : 1 + 1 + 4 + 1 + 1 + 1 + 1 + 4 + 1 + 1 + 1 + 4 + 1 + 3 + 1 + 1 + 3 + 1 + 4 + 1 + 1 + 1 + 5 + 1 + 5 + 1 + 1 + 47 + 70 + 17 + 492 + 27 + 10 + 14 + 22 + 1 + 1 + 1 + 1 + 1 = 755 := by decide +kernel
example : 3 + 1 + 3 + 5 + 18 + 49 + 35 + 62 + 69 + 90 + 828 + 1 + 1 + 1 + 3 + 3 + 1 + 1 + 5 + 1 + 5 + 1 + 4 + 3 + 3 + 3 + 4 + 3 + 1 + 4 + 1 + 1 + 1 + 1 + 1 + 3 + 1 + 10 + 1 + 3 = 1234 := by decide +kernel
example : 1 + 3 + 3 + 1 + 1 + 1 + 1 + 1 + 5 + 6 + 3 + 3 + 5 + 1 + 1 + 1 + 1 + 1 + 1 + 3 + 1 + 1 + 1 + 7 + 3 + 1 + 1 + 5 + 6 + 1 + 1 + 1 + 5 + 1 + 6 + 1 + 3 + 1 + 3 + 5 = 97 := by decide +kernel
example : 5 + 3 + 7 + 3 + 15 + 1 + 4 + 1 + 5 + 1 + 1 + 1 + 1 + 5 + 1 + 1 + 6 + 1 + 1 + 6 + 1 + 1 + 5 + 4 + 3 + 5 + 1 + 1 + 3 + 4 + 4 + 4 + 7 + 1 + 1 + 4 + 1 + 7 + 11 + 9 = 146 := by decide +kernel
example : 22 + 8 + 1 + 3 + 1 + 7 + 1 + 3 + 1 + 8 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 3 + 1 + 3 + 1 + 1 + 3 + 3 + 3 + 3 + 3 + 3 + 3 + 6 + 1 + 3 + 51 = 160 := by decide +kernel
example : 63 + 20 + 45 + 28 + 1 + 3 + 3 + 6 + 8 + 3 + 3 + 11 + 10 + 3 + 3 + 3 + 3 + 1 + 9 + 1 + 1 + 1 + 1 + 1 + 8 + 3 + 17 + 1 + 1 + 1 + 1 + 1 + 14 + 9 + 8 + 3 + 3 + 3 + 1 + 1 = 306 := by decide +kernel
example : 1 + 1 + 1 + 1 + 3 + 1 + 11 + 11 + 1 + 7 + 3 + 3 + 1 + 9 + 6 + 5 + 11 + 10 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 12 + 9 + 3 + 7 + 15 + 10 + 13 + 5 + 9 = 182 := by decide +kernel
example : 10 + 3 + 1 + 1 + 5 + 8 + 17 + 1 + 5 + 1 + 3 + 21 + 1 + 1 + 9 + 1 + 18 + 1 + 17 + 14 + 11 + 14 + 13 + 9 + 9 + 4 + 13 + 3 + 9 + 3 + 17 + 1 + 14 + 9 + 13 + 9 + 14 + 12 + 17 + 8 = 340 := by decide +kernel
example : 18 + 13 + 1 + 3 + 14 + 13 + 14 + 6 + 20 + 20 + 9 + 9 + 3 + 5 + 21 + 16 + 16 + 1 + 8 + 12 + 23 + 23 + 12 + 9 + 7 + 13 + 14 + 10 + 12 + 17 + 5 + 11 + 7 + 17 + 22 + 9 + 10 + 15 + 26 + 8 = 492 := by decide +kernel
example : 18 + 7 + 20 + 9 + 18 + 24 + 11 + 15 + 15 + 22 + 17 + 7 + 3 + 12 + 8 + 23 + 1 + 7 + 11 + 12 + 5 + 10 + 3 + 3 + 25 + 16 + 3 + 10 + 3 + 1 + 12 + 12 + 3 + 3 + 1 + 4 + 5 + 19 + 13 + 3 = 414 := by decide +kernel
example : 7 + 3 + 5 + 12 + 4 + 17 + 6 + 4 + 1 + 3 + 1 + 5 + 23 + 1 + 1 + 1 + 5 + 3 + 1 + 8 + 27 + 13 + 10 + 3 + 11 + 13 + 7 + 10 + 22 + 10 + 6 + 4 + 1 + 4 + 1 + 14 + 11 + 1 + 1 + 4 = 284 := by decide +kernel
example : 1 + 1 + 3 + 1 + 1 + 1 + 1 + 3 + 21 + 7 + 1 + 1 + 9 + 15 + 3 + 1 + 1 + 6 + 5 + 1 + 17 + 3 + 1 = 104 := by decide +kernel
example : 132 + 68 + 424 + 639 + 755 + 1234 + 97 + 146 + 160 + 306 + 182 + 340 + 492 + 414 + 284 + 104 = 5777 := by decide +kernel
example : 220 + 36 + 72 + 20004 + 92 + 120 + 4 + 1668 + 160 + 548 = 22924 := by decide +kernel
example : 24 + 48 + 1436 + 60 + 296 + 20 + 404 + 432 + 80 = 2800 := by decide +kernel
example : 22924 + 2800 = 25724 := by decide +kernel
example : 25724 + 256 = 25980 := by decide +kernel
example : 23056 + 52 = 23108 := by decide +kernel
example : 3 + 3 + 1 + 3 + 5 + 1 + 3 + 3 + 1 = 23 := by decide +kernel
example : 22 + 1 + 3 + 1 + 3 = 30 := by decide +kernel
example : 14 + 10 + 25 + 103 + 82 + 126 + 17 + 1 + 19 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 3 + 3 + 3 = 417 := by decide +kernel
example : 22 + 15 + 3 = 40 := by decide +kernel
example : 15 + 89 + 17 + 12 + 1 + 1 + 1 + 1 = 137 := by decide +kernel
example : 20 = 20 := by decide +kernel
example : 92 + 120 + 1668 + 160 + 548 + 80 = 2668 := by decide +kernel
example : 2668 + 204 = 2872 := by decide +kernel

open UKLaw.Legislation.FinanceFollowup2013.Residence
example : programme ⟨1993,3,19,by decide⟩ assent = .outside ∧
    programme ⟨1993,3,20,by decide⟩ assent = .act1987 ∧
    programme assent assent = .act1998 ∧
    section65Exclusion true false ∧ !section65Exclusion true true := by decide +kernel

example : !fuelAmendments true ⟨2014,1,31,by decide⟩ ∧ fuelAmendments true february ∧
    !fuelAmendments false february := by decide +kernel

private def recent : Ties := ⟨true, true, 0, false, true, 200⟩
private def slow : Work := ⟨365, 0, false, false⟩
private def abroad : Work := ⟨350, 105000, false, false⟩
private def f : Facts := ⟨true, ⟨45,0,0,31⟩, recent, [], false, slow, 0, none⟩
example : transit true true false ∧ !transit true true true ∧
    exceptional true true ∧ !exceptional true false ∧
    ordinaryDays ⟨80,3,61,0⟩ = 17 ∧ ordinaryDays ⟨80,3,60,0⟩ = 17 := by decide +kernel

example : emergencyDay ⟨2020,3,1,by decide⟩ true true true ∧
    !emergencyDay ⟨2020,4,6,by decide⟩ true true true ∧
    emergencyDay ⟨2020,6,1,by decide⟩ false true true ∧
    !emergencyDay ⟨2020,6,2,by decide⟩ false true true ∧
    !emergencyDay ⟨2020,5,1,by decide⟩ false true false := by decide +kernel

example : !accommodation 90 2 false ∧ accommodation 91 1 false ∧
    !accommodation 91 15 true ∧ accommodation 91 16 true ∧
    !ninety 90 90 ∧ ninety 91 0 ∧
    tieCount ⟨100,0,0,0⟩ { recent with greatestOtherMidnights := 100 } true false = 4 ∧
    tieCount ⟨100,0,0,0⟩ { recent with greatestOtherMidnights := 100 } false false = 3 := by decide +kernel

example : homeTest ⟨91,30,30,[29]⟩ ∧ !homeTest ⟨91,30,30,[29,30]⟩ ∧
    !homeTest ⟨91,29,30,[]⟩ ∧ !homeTest ⟨90,30,30,[]⟩ ∧
    hours abroad ∧ !hours {abroad with netMinutes := 104999} ∧
    !ukWork abroad 150 200 1 ∧ ukWork abroad 151 200 1 := by decide +kernel

example : countedDays f.days f.ties true = 45 ∧
    countedDays f.days {recent with priorNinetyWithoutDeeming := true} true = 46 ∧
    decideYear f = .insufficientTies ∧
    decideYear {f with ties := {recent with priorNinetyWithoutDeeming := true}} = .enoughTies ∧
    decideYear {f with recent := false, anyUKWorkWindow := true} = .automaticOverseas := by decide +kernel

example : !sufficient true false 45 3 0 ∧ sufficient true false 46 3 0 ∧
    !sufficient false false 90 3 0 ∧ sufficient false false 91 3 0 ∧
    !sufficient false false 120 2 0 ∧ sufficient false false 121 2 0 ∧
    band 45 6 = 22 ∧ sufficient true true 14 4 0 := by decide +kernel

example : overseasWork abroad 30 ⟨90,0,0,100⟩ ∧
    !overseasWork abroad 31 ⟨90,0,0,100⟩ ∧ !overseasWork abroad 30 ⟨91,0,0,0⟩ ∧
    !overseasWork {abroad with transportExclusion := true} 30 ⟨90,0,0,0⟩ ∧
    decideYear {f with days := ⟨183,0,0,0⟩} = .automaticUK := by decide +kernel
