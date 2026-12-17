-- The reader checks CLML and indexes exact paths. These proofs compare
-- the path components, preserve unmatched addresses and check partitions.
private def samePlace (enRoot cyRoot : String) (enNo cyNo : Nat)
    (enTail cyTail : String) : Bool :=
  enRoot == cyRoot && enNo == cyNo && enTail == cyTail

set_option maxHeartbeats 0

example : samePlace "part/1" "part/2" 1 1 "2" "2" = false := by decide +kernel
example : samePlace "part/1" "part/1" 1 2 "2" "2" = false := by decide +kernel
example : samePlace "part/1" "part/1" 1 1 "2" "2/a" = false := by decide +kernel

-- original mwa/2011/1
example : 2178 + 0 + 3 = 2181 ∧ 2178 + 0 + 2 = 2180 ∧ 0 ≤ 2178 + 0 := by decide +kernel
-- original mwa/2011/2
example : 144 + 0 + 19 = 163 ∧ 144 + 0 + 11 = 155 ∧ 0 ≤ 144 + 0 := by decide +kernel
-- original mwa/2011/3
example : 166 + 0 + 0 = 166 ∧ 166 + 0 + 0 = 166 ∧ 0 ≤ 166 + 0 := by decide +kernel
-- original mwa/2011/4
example : 1402 + 0 + 0 = 1402 ∧ 1402 + 0 + 0 = 1402 ∧ 0 ≤ 1402 + 0 := by decide +kernel
-- original mwa/2011/5
example : 412 + 0 + 1 = 413 ∧ 412 + 0 + 0 = 412 ∧ 0 ≤ 412 + 0 := by decide +kernel
-- original mwa/2011/6
example : 32 + 0 + 0 = 32 ∧ 32 + 0 + 0 = 32 ∧ 0 ≤ 32 + 0 := by decide +kernel
-- original mwa/2011/7
example : 281 + 0 + 1 = 282 ∧ 281 + 0 + 1 = 282 ∧ 0 ≤ 281 + 0 := by decide +kernel
-- original total
example : 4615 + 0 + 24 = 4639 ∧ 4615 + 0 + 14 = 4629 ∧ 0 ≤ 4615 + 0 := by decide +kernel
example : 2181 + 163 + 166 + 1402 + 413 + 32 + 282 = 4639 := by decide +kernel
example : 2180 + 155 + 166 + 1402 + 412 + 32 + 282 = 4629 := by decide +kernel
example : 2178 + 144 + 166 + 1402 + 412 + 32 + 281 = 4615 := by decide +kernel
example : 0 + 0 + 0 + 0 + 0 + 0 + 0 = 0 := by decide +kernel
example : 3 + 19 + 0 + 0 + 1 + 0 + 1 = 24 := by decide +kernel
example : 2 + 11 + 0 + 0 + 0 + 0 + 1 = 14 := by decide +kernel
example : 0 + 0 + 0 + 0 + 0 + 0 + 0 = 0 := by decide +kernel
-- dated mwa/2011/1
example : 2164 + 0 + 13 = 2177 ∧ 2164 + 0 + 2 = 2166 ∧ 39 ≤ 2164 + 0 := by decide +kernel
-- dated mwa/2011/2
example : 120 + 167 + 1 = 288 ∧ 120 + 167 + 1 = 288 ∧ 109 ≤ 120 + 167 := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 10 10 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 10 10 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 11 11 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 11 11 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 12 12 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 12 12 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 13 13 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 13 13 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 13 13 "2/a" "2/a" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 13 13 "2/b" "2/b" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 14 14 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 14 14 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 14 14 "3" "3" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 15 15 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 15 15 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 16 16 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 16 16 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 18 18 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 18 18 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 18 18 "3" "3" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 19 19 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 19 19 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 2 2 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 2 2 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 20 20 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 20 20 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 20 20 "3" "3" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 22 22 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 22 22 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 23 23 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 23 23 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 23 23 "3" "3" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 23 23 "4" "4" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 24 24 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 24 24 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 24 24 "2/a" "2/a" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 24 24 "2/b" "2/b" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 24 24 "2/c" "2/c" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 24 24 "2/d" "2/d" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 24 24 "2/e" "2/e" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 24 24 "2/f" "2/f" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 24 24 "3" "3" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 24 24 "4" "4" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 26 26 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 26 26 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 27 27 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 27 27 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 27 27 "3" "3" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 27 27 "4" "4" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 28 28 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 28 28 "1/a" "1/a" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 28 28 "1/b" "1/b" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 28 28 "1/c" "1/c" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 28 28 "1/d" "1/d" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 28 28 "1/e" "1/e" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 28 28 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 28 28 "3" "3" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 29 29 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 29 29 "1/a" "1/a" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 29 29 "1/b" "1/b" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 29 29 "1/c" "1/c" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 29 29 "1/d" "1/d" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 29 29 "1/e" "1/e" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 29 29 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 3 3 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 3 3 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 3 3 "3" "3" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 31 31 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 31 31 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 32 32 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 32 32 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 32 32 "2/a" "2/a" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 32 32 "2/b" "2/b" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 32 32 "2/c" "2/c" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 38 38 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 38 38 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 38 38 "3" "3" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 38 38 "4" "4" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 40 40 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 40 40 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 40 40 "2/a" "2/a" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 40 40 "2/b" "2/b" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 40 40 "2/b/i" "2/b/i" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 40 40 "2/b/ii" "2/b/ii" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 40 40 "2/b/iii" "2/b/iii" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 40 40 "2/b/iv" "2/b/iv" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 40 40 "2/b/v" "2/b/v" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 40 40 "2/b/vi" "2/b/vi" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 40 40 "2/b/vii" "2/b/vii" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 40 40 "3" "3" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 40 40 "3/a" "3/a" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 40 40 "3/b" "3/b" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 40 40 "4" "4" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 6 6 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 6 6 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 7 7 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 7 7 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 8 8 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 8 8 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 9 9 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 9 9 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 9 9 "3" "3" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/1" "mwa/2011/2/schedule/part/1" 9 9 "4" "4" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/1" "mwa/2011/2/schedule/part/2/chapter/1" 3 3 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/1" "mwa/2011/2/schedule/part/2/chapter/1" 3 3 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/1" "mwa/2011/2/schedule/part/2/chapter/1" 3 3 "3" "3" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/1" "mwa/2011/2/schedule/part/2/chapter/1" 3 3 "3/a" "3/a" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/1" "mwa/2011/2/schedule/part/2/chapter/1" 3 3 "3/b" "3/b" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/1" "mwa/2011/2/schedule/part/2/chapter/1" 3 3 "3/c" "3/c" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/1" "mwa/2011/2/schedule/part/2/chapter/1" 3 3 "3/d" "3/d" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/1" "mwa/2011/2/schedule/part/2/chapter/1" 3 3 "4" "4" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/1" "mwa/2011/2/schedule/part/2/chapter/1" 3 3 "5" "5" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/1" "mwa/2011/2/schedule/part/2/chapter/1" 4 4 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/1" "mwa/2011/2/schedule/part/2/chapter/1" 4 4 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/1" "mwa/2011/2/schedule/part/2/chapter/1" 4 4 "3" "3" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/1" "mwa/2011/2/schedule/part/2/chapter/1" 6 6 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/1" "mwa/2011/2/schedule/part/2/chapter/1" 6 6 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/1" "mwa/2011/2/schedule/part/2/chapter/1" 6 6 "3" "3" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/1" "mwa/2011/2/schedule/part/2/chapter/1" 7 7 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/1" "mwa/2011/2/schedule/part/2/chapter/1" 7 7 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 10 10 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 10 10 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 10 10 "3" "3" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 10 10 "4" "4" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 3 3 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 3 3 "1/a" "1/a" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 3 3 "1/a/i" "1/a/i" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 3 3 "1/a/i/a" "1/a/i/a" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 3 3 "1/a/i/b" "1/a/i/b" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 3 3 "1/a/i/c" "1/a/i/c" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 3 3 "1/a/ii" "1/a/ii" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 3 3 "1/b" "1/b" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 3 3 "1/c" "1/c" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 3 3 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 3 3 "3" "3" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 3 3 "4" "4" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 3 3 "5" "5" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 4 4 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 4 4 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 4 4 "2/a" "2/a" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 4 4 "2/b" "2/b" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 4 4 "3" "3" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 4 4 "4" "4" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 5 5 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 5 5 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 5 5 "3" "3" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 5 5 "4" "4" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 5 5 "5" "5" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 6 6 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 6 6 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 8 8 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 8 8 "1/a" "1/a" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 8 8 "1/b" "1/b" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 8 8 "1/c" "1/c" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 8 8 "1/d" "1/d" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 8 8 "1/e" "1/e" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 8 8 "1/f" "1/f" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 8 8 "1/g" "1/g" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 8 8 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 8 8 "3" "3" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 8 8 "4" "4" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 8 8 "5" "5" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 9 9 "1" "1" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 9 9 "2" "2" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 9 9 "3" "3" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 9 9 "4" "4" = true := by decide +kernel
example : samePlace "mwa/2011/2/schedule/part/2/chapter/2" "mwa/2011/2/schedule/part/2/chapter/2" 9 9 "5" "5" = true := by decide +kernel
-- dated mwa/2011/3
example : 23 + 0 + 0 = 23 ∧ 23 + 0 + 0 = 23 ∧ 0 ≤ 23 + 0 := by decide +kernel
-- dated mwa/2011/4
example : 1091 + 0 + 0 = 1091 ∧ 1091 + 0 + 0 = 1091 ∧ 8 ≤ 1091 + 0 := by decide +kernel
-- dated mwa/2011/5
example : 175 + 0 + 1 = 176 ∧ 175 + 0 + 0 = 175 ∧ 34 ≤ 175 + 0 := by decide +kernel
-- dated mwa/2011/6
example : 32 + 0 + 0 = 32 ∧ 32 + 0 + 0 = 32 ∧ 32 ≤ 32 + 0 := by decide +kernel
-- dated mwa/2011/7
example : 244 + 0 + 1 = 245 ∧ 244 + 0 + 1 = 245 ∧ 108 ≤ 244 + 0 := by decide +kernel
-- dated total
example : 3849 + 167 + 16 = 4032 ∧ 3849 + 167 + 4 = 4020 ∧ 330 ≤ 3849 + 167 := by decide +kernel
example : 2177 + 288 + 23 + 1091 + 176 + 32 + 245 = 4032 := by decide +kernel
example : 2166 + 288 + 23 + 1091 + 175 + 32 + 245 = 4020 := by decide +kernel
example : 2164 + 120 + 23 + 1091 + 175 + 32 + 244 = 3849 := by decide +kernel
example : 0 + 167 + 0 + 0 + 0 + 0 + 0 = 167 := by decide +kernel
example : 13 + 1 + 0 + 0 + 1 + 0 + 1 = 16 := by decide +kernel
example : 2 + 1 + 0 + 0 + 0 + 0 + 1 = 4 := by decide +kernel
example : 39 + 109 + 0 + 8 + 34 + 32 + 108 = 330 := by decide +kernel
