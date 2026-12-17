namespace WordingEditions

inductive Source where
  | dated | made | print
deriving DecidableEq

def evidence : List (Nat × Source) := [
  (1, .dated),
  (2, .dated),
  (3, .dated),
  (4, .dated),
  (5, .dated),
  (6, .dated),
  (7, .dated),
  (8, .dated),
  (9, .dated),
  (10, .dated),
  (11, .dated),
  (12, .dated),
  (13, .dated),
  (14, .made),
  (15, .dated),
  (16, .dated),
  (17, .dated),
  (18, .dated),
  (19, .dated),
  (20, .dated),
  (21, .dated),
  (22, .dated),
  (23, .dated),
  (24, .print),
  (25, .made),
  (26, .dated),
  (27, .dated),
  (28, .dated),
  (29, .dated),
  (30, .dated),
  (31, .dated),
  (32, .dated),
  (33, .print),
  (34, .print),
  (35, .print),
  (36, .print),
  (37, .print),
  (38, .print),
  (39, .dated),
  (40, .dated),
  (41, .dated),
  (42, .dated),
  (43, .dated),
  (44, .dated),
  (45, .dated),
  (46, .dated),
  (47, .dated),
  (48, .dated),
  (49, .dated),
  (50, .dated),
  (51, .dated),
  (52, .dated),
  (53, .dated),
  (54, .dated),
  (55, .dated),
  (56, .dated),
  (57, .dated),
  (58, .dated),
  (59, .dated),
  (60, .dated),
  (61, .dated),
  (62, .dated),
  (63, .dated),
  (64, .made)
]
def selected (s : Source) := (evidence.filter (fun row => row.2 == s)).map Prod.fst
set_option maxHeartbeats 0

example : evidence.map Prod.fst = List.range' 1 64 := by decide +kernel
example : (evidence.map Prod.fst).Nodup := by decide +kernel
example : (selected .dated).length = 54 := by decide +kernel
example : (selected .made).length = 3 := by decide +kernel
example : (selected .print).length = 7 := by decide +kernel
example : (selected .made) = [14, 25, 64] := by decide +kernel
example : (selected .print) = [24, 33, 34, 35, 36, 37, 38] := by decide +kernel
example : 62 ∈ selected .dated ∧ 63 ∈ selected .dated := by decide +kernel
example : (selected .dated).length + (selected .made).length +
    (selected .print).length = evidence.length := by decide +kernel

example : (["a", "b", "c", "d", "e", "f", "f", "g", "h", "i", "j", "k"] : List String).count "f" = 2 := by decide +kernel
example : (["a", "a"] : List String).count "a" = 2 := by decide +kernel
example : (["a", "b", "c", "d", "e", "e"] : List String).count "e" = 2 := by decide +kernel
example : (["a", "a"] : List String).count "a" = 2 := by decide +kernel
example : (["a", "a"] : List String).count "a" = 2 := by decide +kernel
example : (["1", "2", "3", "4", "5", "6", "7", "8", "9", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "50"] : List String).count "9" = 2 := by decide +kernel

end WordingEditions
