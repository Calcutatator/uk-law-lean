import UKLaw.Interpretation.OriginalScope
open UKLaw.Interpretation.OriginalScope
set_option maxHeartbeats 0
set_option maxRecDepth 8192
def weight (bs : List Band) (k : Evidence → Bool) : Nat :=
  ((bs.filter (fun b => k b.evidence)).map (fun b => b.stop - b.first)).sum
-- asp/2010/1
def act0 : List Band := [⟨0, 757, .unresolved⟩,
  ⟨757, 763, .enactedClause ⟨2010, 1, 5, by decide +kernel⟩⟩,
  ⟨763, 840, .unresolved⟩,
  ⟨840, 867, .enactedClause ⟨2010, 1, 5, by decide +kernel⟩⟩,
  ⟨867, 877, .unresolved⟩,
  ⟨877, 878, .enactedClause ⟨2010, 1, 5, by decide +kernel⟩⟩,
  ⟨878, 900, .unresolved⟩]
theorem coverage0 : covers 0 900 act0 = true := by decide +kernel
example (n : Nat) (h : n < 900) : (hits n act0).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage0).1
example : weight act0 (fun | .enactedClause _ => true | _ => false) = 34 := by decide +kernel
example : weight act0 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act0 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act0 (fun e => e == .unresolved) = 866 := by decide +kernel
-- asp/2010/10
def act1 : List Band := [⟨0, 73, .unresolved⟩,
  ⟨73, 205, .enactedClause ⟨2010, 6, 4, by decide +kernel⟩⟩,
  ⟨205, 247, .unresolved⟩,
  ⟨247, 250, .enactedClause ⟨2010, 6, 4, by decide +kernel⟩⟩,
  ⟨250, 306, .unresolved⟩,
  ⟨306, 379, .enactedClause ⟨2010, 6, 4, by decide +kernel⟩⟩,
  ⟨379, 400, .unresolved⟩,
  ⟨400, 411, .enactedClause ⟨2010, 6, 4, by decide +kernel⟩⟩,
  ⟨411, 453, .unresolved⟩,
  ⟨453, 458, .enactedClause ⟨2010, 6, 4, by decide +kernel⟩⟩,
  ⟨458, 459, .unresolved⟩,
  ⟨459, 491, .enactedClause ⟨2010, 6, 4, by decide +kernel⟩⟩]
theorem coverage1 : covers 0 491 act1 = true := by decide +kernel
example (n : Nat) (h : n < 491) : (hits n act1).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage1).1
example : weight act1 (fun | .enactedClause _ => true | _ => false) = 256 := by decide +kernel
example : weight act1 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act1 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act1 (fun e => e == .unresolved) = 235 := by decide +kernel
-- asp/2010/11
def act2 : List Band := [⟨0, 92, .unresolved⟩,
  ⟨92, 93, .enactedClause ⟨2010, 10, 1, by decide +kernel⟩⟩,
  ⟨93, 277, .unresolved⟩,
  ⟨277, 478, .enactedClause ⟨2011, 4, 1, by decide +kernel⟩⟩,
  ⟨478, 479, .enactedClause ⟨2010, 7, 19, by decide +kernel⟩⟩,
  ⟨479, 480, .unresolved⟩,
  ⟨480, 485, .enactedClause ⟨2010, 7, 19, by decide +kernel⟩⟩,
  ⟨485, 553, .enactedClause ⟨2011, 4, 1, by decide +kernel⟩⟩]
theorem coverage2 : covers 0 553 act2 = true := by decide +kernel
example (n : Nat) (h : n < 553) : (hits n act2).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage2).1
example : weight act2 (fun | .enactedClause _ => true | _ => false) = 276 := by decide +kernel
example : weight act2 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act2 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act2 (fun e => e == .unresolved) = 277 := by decide +kernel
-- asp/2010/12
def act3 : List Band := [⟨0, 14, .enactedClause ⟨2010, 9, 27, by decide +kernel⟩⟩,
  ⟨14, 17, .statutoryDefault ⟨2010, 7, 28, by decide +kernel⟩⟩]
theorem coverage3 : covers 0 17 act3 = true := by decide +kernel
example (n : Nat) (h : n < 17) : (hits n act3).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage3).1
example : weight act3 (fun | .enactedClause _ => true | _ => false) = 14 := by decide +kernel
example : weight act3 (fun | .statutoryDefault _ => true | _ => false) = 3 := by decide +kernel
example : weight act3 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act3 (fun e => e == .unresolved) = 0 := by decide +kernel
-- asp/2010/13
def act4 : List Band := [⟨0, 1837, .unresolved⟩,
  ⟨1837, 1850, .statutoryDefault ⟨2010, 8, 7, by decide +kernel⟩⟩,
  ⟨1850, 1851, .unresolved⟩,
  ⟨1851, 1860, .statutoryDefault ⟨2010, 8, 7, by decide +kernel⟩⟩,
  ⟨1860, 2597, .unresolved⟩]
theorem coverage4 : covers 0 2597 act4 = true := by decide +kernel
example (n : Nat) (h : n < 2597) : (hits n act4).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage4).1
example : weight act4 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act4 (fun | .statutoryDefault _ => true | _ => false) = 22 := by decide +kernel
example : weight act4 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act4 (fun e => e == .unresolved) = 2575 := by decide +kernel
-- asp/2010/14
def act5 : List Band := [⟨0, 730, .unresolved⟩,
  ⟨730, 754, .statutoryDefault ⟨2010, 8, 7, by decide +kernel⟩⟩,
  ⟨754, 758, .unresolved⟩,
  ⟨758, 763, .statutoryDefault ⟨2010, 8, 7, by decide +kernel⟩⟩,
  ⟨763, 820, .unresolved⟩]
theorem coverage5 : covers 0 820 act5 = true := by decide +kernel
example (n : Nat) (h : n < 820) : (hits n act5).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage5).1
example : weight act5 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act5 (fun | .statutoryDefault _ => true | _ => false) = 29 := by decide +kernel
example : weight act5 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act5 (fun e => e == .unresolved) = 791 := by decide +kernel
-- asp/2010/15
def act6 : List Band := [⟨0, 47, .enactedClause ⟨2010, 10, 30, by decide +kernel⟩⟩]
theorem coverage6 : covers 0 47 act6 = true := by decide +kernel
example (n : Nat) (h : n < 47) : (hits n act6).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage6).1
example : weight act6 (fun | .enactedClause _ => true | _ => false) = 47 := by decide +kernel
example : weight act6 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act6 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act6 (fun e => e == .unresolved) = 0 := by decide +kernel
-- asp/2010/16
def act7 : List Band := [⟨0, 953, .unresolved⟩,
  ⟨953, 1008, .enactedClause ⟨2010, 11, 10, by decide +kernel⟩⟩,
  ⟨1008, 1015, .unresolved⟩,
  ⟨1015, 1023, .enactedClause ⟨2010, 11, 10, by decide +kernel⟩⟩,
  ⟨1023, 2275, .unresolved⟩]
theorem coverage7 : covers 0 2275 act7 = true := by decide +kernel
example (n : Nat) (h : n < 2275) : (hits n act7).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage7).1
example : weight act7 (fun | .enactedClause _ => true | _ => false) = 63 := by decide +kernel
example : weight act7 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act7 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act7 (fun e => e == .unresolved) = 2212 := by decide +kernel
-- asp/2010/17
def act8 : List Band := [⟨0, 565, .unresolved⟩,
  ⟨565, 577, .enactedClause ⟨2010, 12, 9, by decide +kernel⟩⟩,
  ⟨577, 578, .unresolved⟩,
  ⟨578, 583, .enactedClause ⟨2010, 12, 9, by decide +kernel⟩⟩,
  ⟨583, 589, .unresolved⟩,
  ⟨589, 594, .enactedClause ⟨2010, 12, 9, by decide +kernel⟩⟩,
  ⟨594, 1530, .unresolved⟩]
theorem coverage8 : covers 0 1530 act8 = true := by decide +kernel
example (n : Nat) (h : n < 1530) : (hits n act8).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage8).1
example : weight act8 (fun | .enactedClause _ => true | _ => false) = 22 := by decide +kernel
example : weight act8 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act8 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act8 (fun e => e == .unresolved) = 1508 := by decide +kernel
-- asp/2010/18
def act9 : List Band := [⟨0, 86, .unresolved⟩,
  ⟨86, 93, .statutoryDefault ⟨2010, 12, 16, by decide +kernel⟩⟩,
  ⟨93, 133, .unresolved⟩]
theorem coverage9 : covers 0 133 act9 = true := by decide +kernel
example (n : Nat) (h : n < 133) : (hits n act9).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage9).1
example : weight act9 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act9 (fun | .statutoryDefault _ => true | _ => false) = 7 := by decide +kernel
example : weight act9 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act9 (fun e => e == .unresolved) = 126 := by decide +kernel
-- asp/2010/2
def act10 : List Band := [⟨0, 308, .unresolved⟩,
  ⟨308, 309, .enactedClause ⟨2010, 1, 6, by decide +kernel⟩⟩,
  ⟨309, 316, .unresolved⟩,
  ⟨316, 342, .enactedClause ⟨2010, 1, 6, by decide +kernel⟩⟩,
  ⟨342, 458, .unresolved⟩]
theorem coverage10 : covers 0 458 act10 = true := by decide +kernel
example (n : Nat) (h : n < 458) : (hits n act10).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage10).1
example : weight act10 (fun | .enactedClause _ => true | _ => false) = 27 := by decide +kernel
example : weight act10 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act10 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act10 (fun e => e == .unresolved) = 431 := by decide +kernel
-- asp/2010/3
def act11 : List Band := [⟨0, 360, .unresolved⟩,
  ⟨360, 377, .enactedClause ⟨2010, 3, 3, by decide +kernel⟩⟩,
  ⟨377, 412, .unresolved⟩]
theorem coverage11 : covers 0 412 act11 = true := by decide +kernel
example (n : Nat) (h : n < 412) : (hits n act11).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage11).1
example : weight act11 (fun | .enactedClause _ => true | _ => false) = 17 := by decide +kernel
example : weight act11 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act11 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act11 (fun e => e == .unresolved) = 395 := by decide +kernel
-- asp/2010/4
def act12 : List Band := [⟨0, 54, .statutoryDefault ⟨2010, 3, 10, by decide +kernel⟩⟩]
theorem coverage12 : covers 0 54 act12 = true := by decide +kernel
example (n : Nat) (h : n < 54) : (hits n act12).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage12).1
example : weight act12 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act12 (fun | .statutoryDefault _ => true | _ => false) = 54 := by decide +kernel
example : weight act12 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act12 (fun e => e == .unresolved) = 0 := by decide +kernel
-- asp/2010/5
def act13 : List Band := [⟨0, 298, .unresolved⟩,
  ⟨298, 301, .statutoryDefault ⟨2010, 3, 10, by decide +kernel⟩⟩,
  ⟨301, 368, .unresolved⟩,
  ⟨368, 369, .statutoryDefault ⟨2010, 3, 10, by decide +kernel⟩⟩,
  ⟨369, 621, .unresolved⟩,
  ⟨621, 622, .statutoryDefault ⟨2010, 3, 10, by decide +kernel⟩⟩,
  ⟨622, 836, .unresolved⟩,
  ⟨836, 842, .statutoryDefault ⟨2010, 3, 10, by decide +kernel⟩⟩,
  ⟨842, 911, .unresolved⟩,
  ⟨911, 928, .statutoryDefault ⟨2010, 3, 10, by decide +kernel⟩⟩,
  ⟨928, 929, .unresolved⟩,
  ⟨929, 932, .statutoryDefault ⟨2010, 3, 10, by decide +kernel⟩⟩,
  ⟨932, 965, .unresolved⟩,
  ⟨965, 969, .statutoryDefault ⟨2010, 3, 10, by decide +kernel⟩⟩,
  ⟨969, 1634, .unresolved⟩,
  ⟨1634, 1641, .statutoryDefault ⟨2010, 3, 10, by decide +kernel⟩⟩,
  ⟨1641, 2108, .unresolved⟩]
theorem coverage13 : covers 0 2108 act13 = true := by decide +kernel
example (n : Nat) (h : n < 2108) : (hits n act13).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage13).1
example : weight act13 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act13 (fun | .statutoryDefault _ => true | _ => false) = 42 := by decide +kernel
example : weight act13 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act13 (fun e => e == .unresolved) = 2066 := by decide +kernel
-- asp/2010/6
def act14 : List Band := [⟨0, 24, .unresolved⟩,
  ⟨24, 38, .enactedClause ⟨2010, 3, 18, by decide +kernel⟩⟩,
  ⟨38, 90, .unresolved⟩]
theorem coverage14 : covers 0 90 act14 = true := by decide +kernel
example (n : Nat) (h : n < 90) : (hits n act14).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage14).1
example : weight act14 (fun | .enactedClause _ => true | _ => false) = 14 := by decide +kernel
example : weight act14 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act14 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act14 (fun e => e == .unresolved) = 76 := by decide +kernel
-- asp/2010/7
def act15 : List Band := [⟨0, 10, .enactedClause ⟨2010, 6, 9, by decide +kernel⟩⟩]
theorem coverage15 : covers 0 10 act15 = true := by decide +kernel
example (n : Nat) (h : n < 10) : (hits n act15).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage15).1
example : weight act15 (fun | .enactedClause _ => true | _ => false) = 10 := by decide +kernel
example : weight act15 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act15 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act15 (fun e => e == .unresolved) = 0 := by decide +kernel
-- asp/2010/8
def act16 : List Band := [⟨0, 982, .unresolved⟩,
  ⟨982, 990, .enactedClause ⟨2010, 4, 28, by decide +kernel⟩⟩,
  ⟨990, 1008, .unresolved⟩,
  ⟨1008, 1019, .enactedClause ⟨2010, 4, 28, by decide +kernel⟩⟩,
  ⟨1019, 1279, .unresolved⟩,
  ⟨1279, 1304, .enactedClause ⟨2010, 4, 28, by decide +kernel⟩⟩,
  ⟨1304, 2216, .unresolved⟩]
theorem coverage16 : covers 0 2216 act16 = true := by decide +kernel
example (n : Nat) (h : n < 2216) : (hits n act16).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage16).1
example : weight act16 (fun | .enactedClause _ => true | _ => false) = 44 := by decide +kernel
example : weight act16 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act16 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act16 (fun e => e == .unresolved) = 2172 := by decide +kernel
-- asp/2010/9
def act17 : List Band := [⟨0, 16, .unresolved⟩,
  ⟨16, 65, .enactedClause ⟨2011, 2, 26, by decide +kernel⟩⟩,
  ⟨65, 68, .statutoryDefault ⟨2010, 5, 26, by decide +kernel⟩⟩,
  ⟨68, 209, .enactedClause ⟨2011, 2, 26, by decide +kernel⟩⟩]
theorem coverage17 : covers 0 209 act17 = true := by decide +kernel
example (n : Nat) (h : n < 209) : (hits n act17).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage17).1
example : weight act17 (fun | .enactedClause _ => true | _ => false) = 190 := by decide +kernel
example : weight act17 (fun | .statutoryDefault _ => true | _ => false) = 3 := by decide +kernel
example : weight act17 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act17 (fun e => e == .unresolved) = 16 := by decide +kernel
-- mwa/2010/1
def act18 : List Band := [⟨0, 17, .unresolved⟩,
  ⟨17, 18, .enactedClause ⟨2010, 2, 10, by decide +kernel⟩⟩,
  ⟨18, 19, .unresolved⟩,
  ⟨19, 22, .enactedClause ⟨2010, 2, 10, by decide +kernel⟩⟩,
  ⟨22, 51, .unresolved⟩,
  ⟨51, 80, .enactedClause ⟨2010, 4, 10, by decide +kernel⟩⟩,
  ⟨80, 281, .unresolved⟩,
  ⟨281, 297, .enactedClause ⟨2010, 4, 10, by decide +kernel⟩⟩,
  ⟨297, 771, .unresolved⟩,
  ⟨771, 785, .enactedClause ⟨2010, 4, 10, by decide +kernel⟩⟩,
  ⟨785, 796, .unresolved⟩]
theorem coverage18 : covers 0 796 act18 = true := by decide +kernel
example (n : Nat) (h : n < 796) : (hits n act18).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage18).1
example : weight act18 (fun | .enactedClause _ => true | _ => false) = 63 := by decide +kernel
example : weight act18 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act18 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act18 (fun e => e == .unresolved) = 733 := by decide +kernel
-- mwa/2010/2
def act19 : List Band := [⟨0, 86, .unresolved⟩,
  ⟨86, 106, .enactedClause ⟨2010, 5, 17, by decide +kernel⟩⟩,
  ⟨106, 186, .unresolved⟩]
theorem coverage19 : covers 0 186 act19 = true := by decide +kernel
example (n : Nat) (h : n < 186) : (hits n act19).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage19).1
example : weight act19 (fun | .enactedClause _ => true | _ => false) = 20 := by decide +kernel
example : weight act19 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act19 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act19 (fun e => e == .unresolved) = 166 := by decide +kernel
-- mwa/2010/3
def act20 : List Band := [⟨0, 141, .unresolved⟩,
  ⟨141, 153, .enactedClause ⟨2010, 7, 11, by decide +kernel⟩⟩,
  ⟨153, 232, .unresolved⟩]
theorem coverage20 : covers 0 232 act20 = true := by decide +kernel
example (n : Nat) (h : n < 232) : (hits n act20).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage20).1
example : weight act20 (fun | .enactedClause _ => true | _ => false) = 12 := by decide +kernel
example : weight act20 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act20 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act20 (fun e => e == .unresolved) = 220 := by decide +kernel
-- mwa/2010/4
def act21 : List Band := [⟨0, 31, .enactedClause ⟨2010, 7, 22, by decide +kernel⟩⟩,
  ⟨31, 50, .enactedClause ⟨2010, 9, 24, by decide +kernel⟩⟩,
  ⟨50, 60, .enactedClause ⟨2010, 7, 22, by decide +kernel⟩⟩,
  ⟨60, 66, .enactedClause ⟨2010, 9, 24, by decide +kernel⟩⟩,
  ⟨66, 72, .enactedClause ⟨2010, 7, 22, by decide +kernel⟩⟩,
  ⟨72, 100, .enactedClause ⟨2010, 9, 24, by decide +kernel⟩⟩,
  ⟨100, 106, .enactedClause ⟨2010, 7, 22, by decide +kernel⟩⟩,
  ⟨106, 123, .enactedClause ⟨2010, 9, 24, by decide +kernel⟩⟩,
  ⟨123, 131, .enactedClause ⟨2010, 7, 22, by decide +kernel⟩⟩,
  ⟨131, 144, .enactedClause ⟨2010, 9, 24, by decide +kernel⟩⟩,
  ⟨144, 171, .enactedClause ⟨2010, 7, 22, by decide +kernel⟩⟩]
theorem coverage21 : covers 0 171 act21 = true := by decide +kernel
example (n : Nat) (h : n < 171) : (hits n act21).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage21).1
example : weight act21 (fun | .enactedClause _ => true | _ => false) = 171 := by decide +kernel
example : weight act21 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act21 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act21 (fun e => e == .unresolved) = 0 := by decide +kernel
-- mwa/2010/5
def act22 : List Band := [⟨0, 64, .unresolved⟩]
theorem coverage22 : covers 0 64 act22 = true := by decide +kernel
example (n : Nat) (h : n < 64) : (hits n act22).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage22).1
example : weight act22 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act22 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act22 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act22 (fun e => e == .unresolved) = 64 := by decide +kernel
-- mwa/2010/6
def act23 : List Band := [⟨0, 34, .enactedClause ⟨2010, 12, 15, by decide +kernel⟩⟩]
theorem coverage23 : covers 0 34 act23 = true := by decide +kernel
example (n : Nat) (h : n < 34) : (hits n act23).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage23).1
example : weight act23 (fun | .enactedClause _ => true | _ => false) = 34 := by decide +kernel
example : weight act23 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act23 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act23 (fun e => e == .unresolved) = 0 := by decide +kernel
-- mwa/2010/7
def act24 : List Band := [⟨0, 296, .unresolved⟩,
  ⟨296, 311, .enactedClause ⟨2011, 2, 15, by decide +kernel⟩⟩,
  ⟨311, 319, .unresolved⟩,
  ⟨319, 343, .enactedClause ⟨2011, 2, 15, by decide +kernel⟩⟩,
  ⟨343, 345, .unresolved⟩,
  ⟨345, 350, .enactedClause ⟨2011, 2, 15, by decide +kernel⟩⟩,
  ⟨350, 351, .unresolved⟩,
  ⟨351, 358, .enactedClause ⟨2011, 2, 15, by decide +kernel⟩⟩,
  ⟨358, 423, .unresolved⟩]
theorem coverage24 : covers 0 423 act24 = true := by decide +kernel
example (n : Nat) (h : n < 423) : (hits n act24).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage24).1
example : weight act24 (fun | .enactedClause _ => true | _ => false) = 51 := by decide +kernel
example : weight act24 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act24 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act24 (fun e => e == .unresolved) = 372 := by decide +kernel
-- mwa/2010/8
def act25 : List Band := [⟨0, 103, .enactedClause ⟨2011, 2, 15, by decide +kernel⟩⟩,
  ⟨103, 123, .unresolved⟩,
  ⟨123, 164, .enactedClause ⟨2011, 2, 15, by decide +kernel⟩⟩]
theorem coverage25 : covers 0 164 act25 = true := by decide +kernel
example (n : Nat) (h : n < 164) : (hits n act25).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage25).1
example : weight act25 (fun | .enactedClause _ => true | _ => false) = 144 := by decide +kernel
example : weight act25 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act25 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act25 (fun e => e == .unresolved) = 20 := by decide +kernel
-- nia/2010/1
def act26 : List Band := [⟨0, 42, .unresolved⟩,
  ⟨42, 46, .statutoryDefault ⟨2010, 1, 22, by decide +kernel⟩⟩,
  ⟨46, 69, .unresolved⟩]
theorem coverage26 : covers 0 69 act26 = true := by decide +kernel
example (n : Nat) (h : n < 69) : (hits n act26).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage26).1
example : weight act26 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act26 (fun | .statutoryDefault _ => true | _ => false) = 4 := by decide +kernel
example : weight act26 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act26 (fun e => e == .unresolved) = 65 := by decide +kernel
-- nia/2010/10
def act27 : List Band := [⟨0, 320, .unresolved⟩,
  ⟨320, 333, .statutoryDefault ⟨2010, 6, 28, by decide +kernel⟩⟩,
  ⟨333, 339, .unresolved⟩,
  ⟨339, 343, .statutoryDefault ⟨2010, 6, 28, by decide +kernel⟩⟩,
  ⟨343, 346, .unresolved⟩,
  ⟨346, 347, .statutoryDefault ⟨2010, 6, 28, by decide +kernel⟩⟩,
  ⟨347, 401, .unresolved⟩]
theorem coverage27 : covers 0 401 act27 = true := by decide +kernel
example (n : Nat) (h : n < 401) : (hits n act27).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage27).1
example : weight act27 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act27 (fun | .statutoryDefault _ => true | _ => false) = 18 := by decide +kernel
example : weight act27 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act27 (fun e => e == .unresolved) = 383 := by decide +kernel
-- nia/2010/11
def act28 : List Band := [⟨0, 29, .statutoryDefault ⟨2010, 6, 28, by decide +kernel⟩⟩]
theorem coverage28 : covers 0 29 act28 = true := by decide +kernel
example (n : Nat) (h : n < 29) : (hits n act28).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage28).1
example : weight act28 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act28 (fun | .statutoryDefault _ => true | _ => false) = 29 := by decide +kernel
example : weight act28 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act28 (fun e => e == .unresolved) = 0 := by decide +kernel
-- nia/2010/12
def act29 : List Band := [⟨0, 29, .enactedClause ⟨2010, 8, 3, by decide +kernel⟩⟩,
  ⟨29, 30, .unresolved⟩,
  ⟨30, 52, .enactedClause ⟨2010, 8, 3, by decide +kernel⟩⟩]
theorem coverage29 : covers 0 52 act29 = true := by decide +kernel
example (n : Nat) (h : n < 52) : (hits n act29).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage29).1
example : weight act29 (fun | .enactedClause _ => true | _ => false) = 51 := by decide +kernel
example : weight act29 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act29 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act29 (fun e => e == .unresolved) = 1 := by decide +kernel
-- nia/2010/13
def act30 : List Band := [⟨0, 79, .unresolved⟩,
  ⟨79, 124, .enactedClause ⟨2010, 8, 13, by decide +kernel⟩⟩,
  ⟨124, 125, .unresolved⟩,
  ⟨125, 131, .enactedClause ⟨2010, 8, 13, by decide +kernel⟩⟩,
  ⟨131, 154, .unresolved⟩,
  ⟨154, 162, .enactedClause ⟨2010, 8, 13, by decide +kernel⟩⟩,
  ⟨162, 185, .unresolved⟩,
  ⟨185, 202, .enactedClause ⟨2010, 8, 13, by decide +kernel⟩⟩,
  ⟨202, 203, .unresolved⟩,
  ⟨203, 214, .enactedClause ⟨2010, 8, 13, by decide +kernel⟩⟩,
  ⟨214, 228, .unresolved⟩,
  ⟨228, 265, .enactedClause ⟨2010, 8, 13, by decide +kernel⟩⟩,
  ⟨265, 272, .unresolved⟩,
  ⟨272, 279, .enactedClause ⟨2010, 8, 13, by decide +kernel⟩⟩,
  ⟨279, 281, .unresolved⟩,
  ⟨281, 310, .enactedClause ⟨2010, 8, 13, by decide +kernel⟩⟩,
  ⟨310, 350, .unresolved⟩,
  ⟨350, 360, .enactedClause ⟨2010, 8, 13, by decide +kernel⟩⟩,
  ⟨360, 373, .unresolved⟩]
theorem coverage30 : covers 0 373 act30 = true := by decide +kernel
example (n : Nat) (h : n < 373) : (hits n act30).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage30).1
example : weight act30 (fun | .enactedClause _ => true | _ => false) = 170 := by decide +kernel
example : weight act30 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act30 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act30 (fun e => e == .unresolved) = 203 := by decide +kernel
-- nia/2010/14
def act31 : List Band := [⟨0, 2, .unresolved⟩,
  ⟨2, 4, .enactedClause ⟨2010, 8, 14, by decide +kernel⟩⟩,
  ⟨4, 10, .unresolved⟩,
  ⟨10, 15, .enactedClause ⟨2010, 8, 14, by decide +kernel⟩⟩,
  ⟨15, 16, .unresolved⟩,
  ⟨16, 81, .enactedClause ⟨2010, 8, 14, by decide +kernel⟩⟩,
  ⟨81, 85, .unresolved⟩,
  ⟨85, 86, .enactedClause ⟨2010, 8, 14, by decide +kernel⟩⟩,
  ⟨86, 89, .unresolved⟩,
  ⟨89, 96, .enactedClause ⟨2010, 8, 14, by decide +kernel⟩⟩]
theorem coverage31 : covers 0 96 act31 = true := by decide +kernel
example (n : Nat) (h : n < 96) : (hits n act31).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage31).1
example : weight act31 (fun | .enactedClause _ => true | _ => false) = 80 := by decide +kernel
example : weight act31 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act31 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act31 (fun e => e == .unresolved) = 16 := by decide +kernel
-- nia/2010/15
def act32 : List Band := [⟨0, 80, .enactedClause ⟨2011, 2, 15, by decide +kernel⟩⟩]
theorem coverage32 : covers 0 80 act32 = true := by decide +kernel
example (n : Nat) (h : n < 80) : (hits n act32).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage32).1
example : weight act32 (fun | .enactedClause _ => true | _ => false) = 80 := by decide +kernel
example : weight act32 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act32 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act32 (fun e => e == .unresolved) = 0 := by decide +kernel
-- nia/2010/16
def act33 : List Band := [⟨0, 66, .unresolved⟩,
  ⟨66, 72, .statutoryDefault ⟨2010, 12, 15, by decide +kernel⟩⟩,
  ⟨72, 73, .unresolved⟩,
  ⟨73, 78, .statutoryDefault ⟨2010, 12, 15, by decide +kernel⟩⟩]
theorem coverage33 : covers 0 78 act33 = true := by decide +kernel
example (n : Nat) (h : n < 78) : (hits n act33).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage33).1
example : weight act33 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act33 (fun | .statutoryDefault _ => true | _ => false) = 11 := by decide +kernel
example : weight act33 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act33 (fun e => e == .unresolved) = 67 := by decide +kernel
-- nia/2010/2
def act34 : List Band := [⟨0, 777, .unresolved⟩,
  ⟨777, 778, .enactedClause ⟨2010, 1, 22, by decide +kernel⟩⟩,
  ⟨778, 786, .unresolved⟩,
  ⟨786, 822, .enactedClause ⟨2010, 1, 22, by decide +kernel⟩⟩,
  ⟨822, 829, .unresolved⟩,
  ⟨829, 841, .enactedClause ⟨2010, 1, 22, by decide +kernel⟩⟩,
  ⟨841, 862, .unresolved⟩]
theorem coverage34 : covers 0 862 act34 = true := by decide +kernel
example (n : Nat) (h : n < 862) : (hits n act34).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage34).1
example : weight act34 (fun | .enactedClause _ => true | _ => false) = 49 := by decide +kernel
example : weight act34 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act34 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act34 (fun e => e == .unresolved) = 813 := by decide +kernel
-- nia/2010/3
def act35 : List Band := [⟨0, 47, .unresolved⟩,
  ⟨47, 50, .statutoryDefault ⟨2010, 2, 12, by decide +kernel⟩⟩]
theorem coverage35 : covers 0 50 act35 = true := by decide +kernel
example (n : Nat) (h : n < 50) : (hits n act35).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage35).1
example : weight act35 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act35 (fun | .statutoryDefault _ => true | _ => false) = 3 := by decide +kernel
example : weight act35 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act35 (fun e => e == .unresolved) = 47 := by decide +kernel
-- nia/2010/4
def act36 : List Band := [⟨0, 80, .unresolved⟩,
  ⟨80, 86, .enactedClause ⟨2010, 2, 13, by decide +kernel⟩⟩,
  ⟨86, 90, .unresolved⟩,
  ⟨90, 95, .enactedClause ⟨2010, 2, 13, by decide +kernel⟩⟩]
theorem coverage36 : covers 0 95 act36 = true := by decide +kernel
example (n : Nat) (h : n < 95) : (hits n act36).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage36).1
example : weight act36 (fun | .enactedClause _ => true | _ => false) = 11 := by decide +kernel
example : weight act36 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act36 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act36 (fun e => e == .unresolved) = 84 := by decide +kernel
-- nia/2010/5
def act37 : List Band := [⟨0, 2, .statutoryDefault ⟨2010, 3, 12, by decide +kernel⟩⟩]
theorem coverage37 : covers 0 2 act37 = true := by decide +kernel
example (n : Nat) (h : n < 2) : (hits n act37).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage37).1
example : weight act37 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act37 (fun | .statutoryDefault _ => true | _ => false) = 2 := by decide +kernel
example : weight act37 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act37 (fun e => e == .unresolved) = 0 := by decide +kernel
-- nia/2010/6
def act38 : List Band := [⟨0, 42, .statutoryDefault ⟨2010, 3, 12, by decide +kernel⟩⟩]
theorem coverage38 : covers 0 42 act38 = true := by decide +kernel
example (n : Nat) (h : n < 42) : (hits n act38).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage38).1
example : weight act38 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act38 (fun | .statutoryDefault _ => true | _ => false) = 42 := by decide +kernel
example : weight act38 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act38 (fun e => e == .unresolved) = 0 := by decide +kernel
-- nia/2010/7
def act39 : List Band := [⟨0, 6, .unresolved⟩,
  ⟨6, 106, .enactedClause ⟨2010, 3, 27, by decide +kernel⟩⟩,
  ⟨106, 118, .unresolved⟩,
  ⟨118, 155, .enactedClause ⟨2010, 3, 27, by decide +kernel⟩⟩,
  ⟨155, 173, .unresolved⟩,
  ⟨173, 174, .enactedClause ⟨2010, 3, 27, by decide +kernel⟩⟩,
  ⟨174, 213, .unresolved⟩,
  ⟨213, 218, .enactedClause ⟨2010, 3, 27, by decide +kernel⟩⟩]
theorem coverage39 : covers 0 218 act39 = true := by decide +kernel
example (n : Nat) (h : n < 218) : (hits n act39).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage39).1
example : weight act39 (fun | .enactedClause _ => true | _ => false) = 143 := by decide +kernel
example : weight act39 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act39 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act39 (fun e => e == .unresolved) = 75 := by decide +kernel
-- nia/2010/8
def act40 : List Band := [⟨0, 23, .statutoryDefault ⟨2010, 3, 26, by decide +kernel⟩⟩]
theorem coverage40 : covers 0 23 act40 = true := by decide +kernel
example (n : Nat) (h : n < 23) : (hits n act40).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage40).1
example : weight act40 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act40 (fun | .statutoryDefault _ => true | _ => false) = 23 := by decide +kernel
example : weight act40 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act40 (fun e => e == .unresolved) = 0 := by decide +kernel
-- nia/2010/9
def act41 : List Band := [⟨0, 9, .unresolved⟩,
  ⟨9, 13, .statutoryDefault ⟨2010, 4, 13, by decide +kernel⟩⟩,
  ⟨13, 14, .unresolved⟩,
  ⟨14, 15, .statutoryDefault ⟨2010, 4, 13, by decide +kernel⟩⟩,
  ⟨15, 40, .unresolved⟩]
theorem coverage41 : covers 0 40 act41 = true := by decide +kernel
example (n : Nat) (h : n < 40) : (hits n act41).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage41).1
example : weight act41 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act41 (fun | .statutoryDefault _ => true | _ => false) = 5 := by decide +kernel
example : weight act41 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act41 (fun e => e == .unresolved) = 35 := by decide +kernel
-- ukcm/2010/1
def act42 : List Band := [⟨0, 72, .unresolved⟩]
theorem coverage42 : covers 0 72 act42 = true := by decide +kernel
example (n : Nat) (h : n < 72) : (hits n act42).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage42).1
example : weight act42 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act42 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act42 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act42 (fun e => e == .unresolved) = 72 := by decide +kernel
-- ukcm/2010/2
def act43 : List Band := [⟨0, 22, .unresolved⟩]
theorem coverage43 : covers 0 22 act43 = true := by decide +kernel
example (n : Nat) (h : n < 22) : (hits n act43).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage43).1
example : weight act43 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act43 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act43 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act43 (fun e => e == .unresolved) = 22 := by decide +kernel
-- ukcm/2010/3
def act44 : List Band := [⟨0, 9, .unresolved⟩]
theorem coverage44 : covers 0 9 act44 = true := by decide +kernel
example (n : Nat) (h : n < 9) : (hits n act44).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage44).1
example : weight act44 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act44 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act44 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act44 (fun e => e == .unresolved) = 9 := by decide +kernel
-- ukla/2010/1
def act45 : List Band := [⟨0, 13, .statutoryDefault ⟨2010, 1, 21, by decide +kernel⟩⟩]
theorem coverage45 : covers 0 13 act45 = true := by decide +kernel
example (n : Nat) (h : n < 13) : (hits n act45).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage45).1
example : weight act45 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act45 (fun | .statutoryDefault _ => true | _ => false) = 13 := by decide +kernel
example : weight act45 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act45 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukla/2010/2
def act46 : List Band := [⟨0, 74, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩]
theorem coverage46 : covers 0 74 act46 = true := by decide +kernel
example (n : Nat) (h : n < 74) : (hits n act46).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage46).1
example : weight act46 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act46 (fun | .statutoryDefault _ => true | _ => false) = 74 := by decide +kernel
example : weight act46 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act46 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukla/2010/3
def act47 : List Band := [⟨0, 74, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩]
theorem coverage47 : covers 0 74 act47 = true := by decide +kernel
example (n : Nat) (h : n < 74) : (hits n act47).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage47).1
example : weight act47 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act47 (fun | .statutoryDefault _ => true | _ => false) = 74 := by decide +kernel
example : weight act47 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act47 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukla/2010/4
def act48 : List Band := [⟨0, 27, .statutoryDefault ⟨2010, 7, 27, by decide +kernel⟩⟩]
theorem coverage48 : covers 0 27 act48 = true := by decide +kernel
example (n : Nat) (h : n < 27) : (hits n act48).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage48).1
example : weight act48 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act48 (fun | .statutoryDefault _ => true | _ => false) = 27 := by decide +kernel
example : weight act48 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act48 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukla/2010/5
def act49 : List Band := [⟨0, 60, .statutoryDefault ⟨2010, 7, 27, by decide +kernel⟩⟩]
theorem coverage49 : covers 0 60 act49 = true := by decide +kernel
example (n : Nat) (h : n < 60) : (hits n act49).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage49).1
example : weight act49 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act49 (fun | .statutoryDefault _ => true | _ => false) = 60 := by decide +kernel
example : weight act49 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act49 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukpga/2010/1
def act50 : List Band := [⟨0, 29, .enactedClause ⟨2010, 1, 21, by decide +kernel⟩⟩]
theorem coverage50 : covers 0 29 act50 = true := by decide +kernel
example (n : Nat) (h : n < 29) : (hits n act50).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage50).1
example : weight act50 (fun | .enactedClause _ => true | _ => false) = 29 := by decide +kernel
example : weight act50 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act50 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act50 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukpga/2010/10
def act51 : List Band := [⟨0, 303, .unresolved⟩]
theorem coverage51 : covers 0 303 act51 = true := by decide +kernel
example (n : Nat) (h : n < 303) : (hits n act51).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage51).1
example : weight act51 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act51 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act51 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act51 (fun e => e == .unresolved) = 303 := by decide +kernel
-- ukpga/2010/11
def act52 : List Band := [⟨0, 472, .enactedClause ⟨2010, 3, 25, by decide +kernel⟩⟩]
theorem coverage52 : covers 0 472 act52 = true := by decide +kernel
example (n : Nat) (h : n < 472) : (hits n act52).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage52).1
example : weight act52 (fun | .enactedClause _ => true | _ => false) = 472 := by decide +kernel
example : weight act52 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act52 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act52 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukpga/2010/12
def act53 : List Band := [⟨0, 14, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩]
theorem coverage53 : covers 0 14 act53 = true := by decide +kernel
example (n : Nat) (h : n < 14) : (hits n act53).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage53).1
example : weight act53 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act53 (fun | .statutoryDefault _ => true | _ => false) = 14 := by decide +kernel
example : weight act53 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act53 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukpga/2010/13
def act54 : List Band := [⟨0, 443, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨443, 469, .unresolved⟩,
  ⟨469, 514, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨514, 516, .unresolved⟩,
  ⟨516, 524, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨524, 525, .unresolved⟩,
  ⟨525, 538, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨538, 539, .unresolved⟩,
  ⟨539, 661, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨661, 679, .unresolved⟩,
  ⟨679, 682, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨682, 700, .unresolved⟩,
  ⟨700, 813, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨813, 918, .unresolved⟩,
  ⟨918, 925, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨925, 934, .unresolved⟩,
  ⟨934, 948, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨948, 968, .unresolved⟩,
  ⟨968, 1036, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨1036, 1038, .unresolved⟩,
  ⟨1038, 1044, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨1044, 1051, .unresolved⟩,
  ⟨1051, 1052, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨1052, 1072, .unresolved⟩,
  ⟨1072, 1191, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨1191, 1195, .unresolved⟩,
  ⟨1195, 1217, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨1217, 1225, .unresolved⟩,
  ⟨1225, 1352, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨1352, 1353, .unresolved⟩,
  ⟨1353, 1370, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨1370, 1371, .unresolved⟩,
  ⟨1371, 1372, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨1372, 1375, .unresolved⟩,
  ⟨1375, 1466, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨1466, 1467, .unresolved⟩,
  ⟨1467, 1468, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨1468, 1478, .unresolved⟩,
  ⟨1478, 1480, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩]
theorem coverage54 : covers 0 1480 act54 = true := by decide +kernel
example (n : Nat) (h : n < 1480) : (hits n act54).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage54).1
example : weight act54 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act54 (fun | .statutoryDefault _ => true | _ => false) = 1223 := by decide +kernel
example : weight act54 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act54 (fun e => e == .unresolved) = 257 := by decide +kernel
-- ukpga/2010/14
def act55 : List Band := [⟨0, 16, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩]
theorem coverage55 : covers 0 16 act55 = true := by decide +kernel
example (n : Nat) (h : n < 16) : (hits n act55).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage55).1
example : weight act55 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act55 (fun | .statutoryDefault _ => true | _ => false) = 16 := by decide +kernel
example : weight act55 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act55 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukpga/2010/15
def act56 : List Band := [⟨0, 3225, .unresolved⟩,
  ⟨3225, 3226, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨3226, 3419, .unresolved⟩,
  ⟨3419, 3469, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨3469, 3470, .unresolved⟩,
  ⟨3470, 3527, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨3527, 3531, .unresolved⟩,
  ⟨3531, 3546, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨3546, 3549, .unresolved⟩,
  ⟨3549, 3598, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨3598, 4955, .unresolved⟩]
theorem coverage56 : covers 0 4955 act56 = true := by decide +kernel
example (n : Nat) (h : n < 4955) : (hits n act56).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage56).1
example : weight act56 (fun | .enactedClause _ => true | _ => false) = 172 := by decide +kernel
example : weight act56 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act56 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act56 (fun e => e == .unresolved) = 4783 := by decide +kernel
-- ukpga/2010/16
def act57 : List Band := [⟨0, 20, .unresolved⟩,
  ⟨20, 24, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩]
theorem coverage57 : covers 0 24 act57 = true := by decide +kernel
example (n : Nat) (h : n < 24) : (hits n act57).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage57).1
example : weight act57 (fun | .enactedClause _ => true | _ => false) = 4 := by decide +kernel
example : weight act57 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act57 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act57 (fun e => e == .unresolved) = 20 := by decide +kernel
-- ukpga/2010/17
def act58 : List Band := [⟨0, 324, .unresolved⟩,
  ⟨324, 329, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨329, 424, .unresolved⟩,
  ⟨424, 450, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨450, 453, .unresolved⟩,
  ⟨453, 508, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨508, 518, .unresolved⟩,
  ⟨518, 557, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨557, 564, .unresolved⟩,
  ⟨564, 565, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨565, 582, .unresolved⟩]
theorem coverage58 : covers 0 582 act58 = true := by decide +kernel
example (n : Nat) (h : n < 582) : (hits n act58).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage58).1
example : weight act58 (fun | .enactedClause _ => true | _ => false) = 126 := by decide +kernel
example : weight act58 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act58 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act58 (fun e => e == .unresolved) = 456 := by decide +kernel
-- ukpga/2010/18
def act59 : List Band := [⟨0, 16, .unresolved⟩]
theorem coverage59 : covers 0 16 act59 = true := by decide +kernel
example (n : Nat) (h : n < 16) : (hits n act59).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage59).1
example : weight act59 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act59 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act59 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act59 (fun e => e == .unresolved) = 16 := by decide +kernel
-- ukpga/2010/19
def act60 : List Band := [⟨0, 43, .unresolved⟩,
  ⟨43, 48, .statutoryDefault ⟨2010, 4, 8, by decide +kernel⟩⟩]
theorem coverage60 : covers 0 48 act60 = true := by decide +kernel
example (n : Nat) (h : n < 48) : (hits n act60).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage60).1
example : weight act60 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act60 (fun | .statutoryDefault _ => true | _ => false) = 5 := by decide +kernel
example : weight act60 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act60 (fun e => e == .unresolved) = 43 := by decide +kernel
-- ukpga/2010/2
def act61 : List Band := [⟨0, 30, .instantUnknown⟩]
theorem coverage61 : covers 0 30 act61 = true := by decide +kernel
example (n : Nat) (h : n < 30) : (hits n act61).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage61).1
example : weight act61 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act61 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act61 (fun e => e == .instantUnknown) = 30 := by decide +kernel
example : weight act61 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukpga/2010/20
def act62 : List Band := [⟨0, 120, .enactedClause ⟨2011, 4, 8, by decide +kernel⟩⟩]
theorem coverage62 : covers 0 120 act62 = true := by decide +kernel
example (n : Nat) (h : n < 120) : (hits n act62).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage62).1
example : weight act62 (fun | .enactedClause _ => true | _ => false) = 120 := by decide +kernel
example : weight act62 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act62 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act62 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukpga/2010/21
def act63 : List Band := [⟨0, 11, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩]
theorem coverage63 : covers 0 11 act63 = true := by decide +kernel
example (n : Nat) (h : n < 11) : (hits n act63).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage63).1
example : weight act63 (fun | .enactedClause _ => true | _ => false) = 11 := by decide +kernel
example : weight act63 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act63 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act63 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukpga/2010/22
def act64 : List Band := [⟨0, 110, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩]
theorem coverage64 : covers 0 110 act64 = true := by decide +kernel
example (n : Nat) (h : n < 110) : (hits n act64).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage64).1
example : weight act64 (fun | .enactedClause _ => true | _ => false) = 110 := by decide +kernel
example : weight act64 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act64 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act64 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukpga/2010/23
def act65 : List Band := [⟨0, 127, .unresolved⟩,
  ⟨127, 128, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨128, 132, .unresolved⟩,
  ⟨132, 133, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨133, 135, .unresolved⟩,
  ⟨135, 150, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨150, 151, .unresolved⟩,
  ⟨151, 157, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨157, 177, .unresolved⟩,
  ⟨177, 178, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨178, 261, .unresolved⟩]
theorem coverage65 : covers 0 261 act65 = true := by decide +kernel
example (n : Nat) (h : n < 261) : (hits n act65).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage65).1
example : weight act65 (fun | .enactedClause _ => true | _ => false) = 24 := by decide +kernel
example : weight act65 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act65 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act65 (fun e => e == .unresolved) = 237 := by decide +kernel
-- ukpga/2010/24
def act66 : List Band := [⟨0, 1, .unresolved⟩,
  ⟨1, 2, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨2, 3, .unresolved⟩,
  ⟨3, 4, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨4, 5, .unresolved⟩,
  ⟨5, 9, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨9, 24, .unresolved⟩,
  ⟨24, 25, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨25, 52, .unresolved⟩,
  ⟨52, 60, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨60, 61, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨61, 62, .unresolved⟩,
  ⟨62, 63, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨63, 116, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨116, 117, .unresolved⟩,
  ⟨117, 118, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨118, 123, .unresolved⟩,
  ⟨123, 193, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨193, 195, .unresolved⟩,
  ⟨195, 199, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨199, 209, .unresolved⟩,
  ⟨209, 214, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨214, 217, .unresolved⟩,
  ⟨217, 218, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨218, 237, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨237, 272, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨272, 273, .unresolved⟩,
  ⟨273, 274, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨274, 279, .unresolved⟩,
  ⟨279, 280, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨280, 282, .unresolved⟩,
  ⟨282, 283, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨283, 286, .unresolved⟩,
  ⟨286, 290, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨290, 301, .unresolved⟩,
  ⟨301, 310, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨310, 311, .unresolved⟩,
  ⟨311, 344, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨344, 346, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩]
theorem coverage66 : covers 0 346 act66 = true := by decide +kernel
example (n : Nat) (h : n < 346) : (hits n act66).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage66).1
example : weight act66 (fun | .enactedClause _ => true | _ => false) = 256 := by decide +kernel
example : weight act66 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act66 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act66 (fun e => e == .unresolved) = 90 := by decide +kernel
-- ukpga/2010/25
def act67 : List Band := [⟨0, 996, .unresolved⟩,
  ⟨996, 1043, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨1043, 1078, .unresolved⟩,
  ⟨1078, 1091, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨1091, 1100, .unresolved⟩,
  ⟨1100, 1124, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨1124, 1173, .unresolved⟩]
theorem coverage67 : covers 0 1173 act67 = true := by decide +kernel
example (n : Nat) (h : n < 1173) : (hits n act67).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage67).1
example : weight act67 (fun | .enactedClause _ => true | _ => false) = 84 := by decide +kernel
example : weight act67 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act67 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act67 (fun e => e == .unresolved) = 1089 := by decide +kernel
-- ukpga/2010/26
def act68 : List Band := [⟨0, 212, .unresolved⟩,
  ⟨212, 213, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨213, 216, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨216, 217, .unresolved⟩,
  ⟨217, 239, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨239, 246, .unresolved⟩,
  ⟨246, 249, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨249, 275, .unresolved⟩]
theorem coverage68 : covers 0 275 act68 = true := by decide +kernel
example (n : Nat) (h : n < 275) : (hits n act68).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage68).1
example : weight act68 (fun | .enactedClause _ => true | _ => false) = 29 := by decide +kernel
example : weight act68 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act68 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act68 (fun e => e == .unresolved) = 246 := by decide +kernel
-- ukpga/2010/27
def act69 : List Band := [⟨0, 2, .unresolved⟩,
  ⟨2, 22, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨22, 23, .unresolved⟩,
  ⟨23, 28, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨28, 30, .unresolved⟩,
  ⟨30, 146, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨146, 190, .unresolved⟩,
  ⟨190, 230, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨230, 295, .unresolved⟩,
  ⟨295, 392, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨392, 443, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨443, 444, .unresolved⟩,
  ⟨444, 458, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨458, 551, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩]
theorem coverage69 : covers 0 551 act69 = true := by decide +kernel
example (n : Nat) (h : n < 551) : (hits n act69).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage69).1
example : weight act69 (fun | .enactedClause _ => true | _ => false) = 436 := by decide +kernel
example : weight act69 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act69 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act69 (fun e => e == .unresolved) = 115 := by decide +kernel
-- ukpga/2010/28
def act70 : List Band := [⟨0, 2, .unresolved⟩,
  ⟨2, 20, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨20, 21, .unresolved⟩,
  ⟨21, 22, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨22, 28, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨28, 29, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨29, 30, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨30, 31, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨31, 33, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨33, 34, .unresolved⟩,
  ⟨34, 36, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨36, 47, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨47, 51, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨51, 58, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨58, 59, .unresolved⟩,
  ⟨59, 60, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨60, 62, .unresolved⟩,
  ⟨62, 64, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨64, 65, .unresolved⟩,
  ⟨65, 69, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨69, 70, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨70, 72, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨72, 80, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨80, 86, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨86, 87, .unresolved⟩,
  ⟨87, 88, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨88, 91, .unresolved⟩,
  ⟨91, 92, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨92, 93, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨93, 102, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨102, 103, .unresolved⟩,
  ⟨103, 113, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨113, 117, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨117, 128, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨128, 142, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨142, 146, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨146, 155, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨155, 168, .unresolved⟩,
  ⟨168, 171, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨171, 172, .unresolved⟩,
  ⟨172, 176, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨176, 188, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨188, 189, .unresolved⟩,
  ⟨189, 190, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨190, 195, .unresolved⟩,
  ⟨195, 196, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨196, 197, .unresolved⟩,
  ⟨197, 226, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨226, 229, .unresolved⟩,
  ⟨229, 262, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨262, 263, .unresolved⟩,
  ⟨263, 264, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨264, 268, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨268, 269, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨269, 272, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩,
  ⟨272, 301, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨301, 310, .enactedClause ⟨2010, 6, 8, by decide +kernel⟩⟩]
theorem coverage70 : covers 0 310 act70 = true := by decide +kernel
example (n : Nat) (h : n < 310) : (hits n act70).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage70).1
example : weight act70 (fun | .enactedClause _ => true | _ => false) = 272 := by decide +kernel
example : weight act70 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act70 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act70 (fun e => e == .unresolved) = 38 := by decide +kernel
-- ukpga/2010/29
def act71 : List Band := [⟨0, 1208, .unresolved⟩,
  ⟨1208, 1251, .enactedClause ⟨2010, 4, 8, by decide +kernel⟩⟩,
  ⟨1251, 1374, .unresolved⟩]
theorem coverage71 : covers 0 1374 act71 = true := by decide +kernel
example (n : Nat) (h : n < 1374) : (hits n act71).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage71).1
example : weight act71 (fun | .enactedClause _ => true | _ => false) = 43 := by decide +kernel
example : weight act71 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act71 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act71 (fun e => e == .unresolved) = 1331 := by decide +kernel
-- ukpga/2010/3
def act72 : List Band := [⟨0, 52, .statutoryDefault ⟨2010, 2, 10, by decide +kernel⟩⟩]
theorem coverage72 : covers 0 52 act72 = true := by decide +kernel
example (n : Nat) (h : n < 52) : (hits n act72).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage72).1
example : weight act72 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act72 (fun | .statutoryDefault _ => true | _ => false) = 52 := by decide +kernel
example : weight act72 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act72 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukpga/2010/30
def act73 : List Band := [⟨0, 21, .statutoryDefault ⟨2010, 7, 29, by decide +kernel⟩⟩]
theorem coverage73 : covers 0 21 act73 = true := by decide +kernel
example (n : Nat) (h : n < 21) : (hits n act73).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage73).1
example : weight act73 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act73 (fun | .statutoryDefault _ => true | _ => false) = 21 := by decide +kernel
example : weight act73 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act73 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukpga/2010/31
def act74 : List Band := [⟨0, 353, .statutoryDefault ⟨2010, 7, 27, by decide +kernel⟩⟩]
theorem coverage74 : covers 0 353 act74 = true := by decide +kernel
example (n : Nat) (h : n < 353) : (hits n act74).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage74).1
example : weight act74 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act74 (fun | .statutoryDefault _ => true | _ => false) = 353 := by decide +kernel
example : weight act74 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act74 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukpga/2010/32
def act75 : List Band := [⟨0, 239, .unresolved⟩,
  ⟨239, 283, .enactedClause ⟨2010, 7, 27, by decide +kernel⟩⟩,
  ⟨283, 294, .unresolved⟩,
  ⟨294, 297, .enactedClause ⟨2010, 7, 27, by decide +kernel⟩⟩,
  ⟨297, 386, .unresolved⟩]
theorem coverage75 : covers 0 386 act75 = true := by decide +kernel
example (n : Nat) (h : n < 386) : (hits n act75).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage75).1
example : weight act75 (fun | .enactedClause _ => true | _ => false) = 47 := by decide +kernel
example : weight act75 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act75 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act75 (fun e => e == .unresolved) = 339 := by decide +kernel
-- ukpga/2010/33
def act76 : List Band := [⟨0, 97, .statutoryDefault ⟨2010, 12, 16, by decide +kernel⟩⟩,
  ⟨97, 164, .unresolved⟩,
  ⟨164, 195, .statutoryDefault ⟨2010, 12, 16, by decide +kernel⟩⟩,
  ⟨195, 248, .unresolved⟩,
  ⟨248, 249, .statutoryDefault ⟨2010, 12, 16, by decide +kernel⟩⟩,
  ⟨249, 251, .unresolved⟩,
  ⟨251, 252, .statutoryDefault ⟨2010, 12, 16, by decide +kernel⟩⟩,
  ⟨252, 253, .unresolved⟩,
  ⟨253, 254, .statutoryDefault ⟨2010, 12, 16, by decide +kernel⟩⟩,
  ⟨254, 256, .unresolved⟩,
  ⟨256, 263, .statutoryDefault ⟨2010, 12, 16, by decide +kernel⟩⟩,
  ⟨263, 264, .unresolved⟩,
  ⟨264, 307, .statutoryDefault ⟨2010, 12, 16, by decide +kernel⟩⟩,
  ⟨307, 320, .unresolved⟩,
  ⟨320, 550, .statutoryDefault ⟨2010, 12, 16, by decide +kernel⟩⟩,
  ⟨550, 552, .unresolved⟩,
  ⟨552, 553, .statutoryDefault ⟨2010, 12, 16, by decide +kernel⟩⟩,
  ⟨553, 554, .unresolved⟩,
  ⟨554, 555, .statutoryDefault ⟨2010, 12, 16, by decide +kernel⟩⟩,
  ⟨555, 556, .unresolved⟩,
  ⟨556, 558, .statutoryDefault ⟨2010, 12, 16, by decide +kernel⟩⟩,
  ⟨558, 559, .unresolved⟩,
  ⟨559, 566, .statutoryDefault ⟨2010, 12, 16, by decide +kernel⟩⟩,
  ⟨566, 572, .enactedClause ⟨2011, 1, 1, by decide +kernel⟩⟩,
  ⟨572, 609, .unresolved⟩,
  ⟨609, 706, .statutoryDefault ⟨2010, 12, 16, by decide +kernel⟩⟩,
  ⟨706, 711, .unresolved⟩,
  ⟨711, 804, .statutoryDefault ⟨2010, 12, 16, by decide +kernel⟩⟩]
theorem coverage76 : covers 0 804 act76 = true := by decide +kernel
example (n : Nat) (h : n < 804) : (hits n act76).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage76).1
example : weight act76 (fun | .enactedClause _ => true | _ => false) = 6 := by decide +kernel
example : weight act76 (fun | .statutoryDefault _ => true | _ => false) = 612 := by decide +kernel
example : weight act76 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act76 (fun e => e == .unresolved) = 186 := by decide +kernel
-- ukpga/2010/34
def act77 : List Band := [⟨0, 16, .statutoryDefault ⟨2010, 12, 16, by decide +kernel⟩⟩]
theorem coverage77 : covers 0 16 act77 = true := by decide +kernel
example (n : Nat) (h : n < 16) : (hits n act77).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage77).1
example : weight act77 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act77 (fun | .statutoryDefault _ => true | _ => false) = 16 := by decide +kernel
example : weight act77 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act77 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukpga/2010/35
def act78 : List Band := [⟨0, 7, .enactedClause ⟨2010, 12, 16, by decide +kernel⟩⟩]
theorem coverage78 : covers 0 7 act78 = true := by decide +kernel
example (n : Nat) (h : n < 7) : (hits n act78).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage78).1
example : weight act78 (fun | .enactedClause _ => true | _ => false) = 7 := by decide +kernel
example : weight act78 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act78 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act78 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukpga/2010/36
def act79 : List Band := [⟨0, 5, .enactedClause ⟨2010, 12, 16, by decide +kernel⟩⟩,
  ⟨5, 11, .enactedClause ⟨2011, 2, 16, by decide +kernel⟩⟩,
  ⟨11, 21, .enactedClause ⟨2010, 12, 16, by decide +kernel⟩⟩]
theorem coverage79 : covers 0 21 act79 = true := by decide +kernel
example (n : Nat) (h : n < 21) : (hits n act79).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage79).1
example : weight act79 (fun | .enactedClause _ => true | _ => false) = 21 := by decide +kernel
example : weight act79 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act79 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act79 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukpga/2010/37
def act80 : List Band := [⟨0, 9, .enactedClause ⟨2010, 12, 16, by decide +kernel⟩⟩,
  ⟨9, 14, .enactedClause ⟨2011, 2, 16, by decide +kernel⟩⟩,
  ⟨14, 61, .enactedClause ⟨2010, 12, 16, by decide +kernel⟩⟩]
theorem coverage80 : covers 0 61 act80 = true := by decide +kernel
example (n : Nat) (h : n < 61) : (hits n act80).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage80).1
example : weight act80 (fun | .enactedClause _ => true | _ => false) = 61 := by decide +kernel
example : weight act80 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act80 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act80 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukpga/2010/38
def act81 : List Band := [⟨0, 1, .unresolved⟩,
  ⟨1, 9, .enactedClause ⟨2010, 12, 17, by decide +kernel⟩⟩,
  ⟨9, 17, .unresolved⟩,
  ⟨17, 52, .enactedClause ⟨2010, 12, 17, by decide +kernel⟩⟩,
  ⟨52, 53, .unresolved⟩,
  ⟨53, 516, .enactedClause ⟨2010, 12, 17, by decide +kernel⟩⟩,
  ⟨516, 524, .unresolved⟩,
  ⟨524, 538, .enactedClause ⟨2010, 12, 16, by decide +kernel⟩⟩,
  ⟨538, 577, .enactedClause ⟨2010, 12, 17, by decide +kernel⟩⟩]
theorem coverage81 : covers 0 577 act81 = true := by decide +kernel
example (n : Nat) (h : n < 577) : (hits n act81).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage81).1
example : weight act81 (fun | .enactedClause _ => true | _ => false) = 559 := by decide +kernel
example : weight act81 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act81 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act81 (fun e => e == .unresolved) = 18 := by decide +kernel
-- ukpga/2010/39
def act82 : List Band := [⟨0, 11, .statutoryDefault ⟨2010, 12, 21, by decide +kernel⟩⟩]
theorem coverage82 : covers 0 11 act82 = true := by decide +kernel
example (n : Nat) (h : n < 11) : (hits n act82).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage82).1
example : weight act82 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act82 (fun | .statutoryDefault _ => true | _ => false) = 11 := by decide +kernel
example : weight act82 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act82 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukpga/2010/4
def act83 : List Band := [⟨0, 4274, .enactedClause ⟨2010, 4, 1, by decide +kernel⟩⟩,
  ⟨4274, 4290, .enactedClause ⟨2010, 3, 3, by decide +kernel⟩⟩,
  ⟨4290, 4302, .enactedClause ⟨2010, 4, 1, by decide +kernel⟩⟩,
  ⟨4302, 4303, .unresolved⟩,
  ⟨4303, 4304, .enactedClause ⟨2010, 4, 1, by decide +kernel⟩⟩,
  ⟨4304, 4310, .enactedClause ⟨2010, 3, 3, by decide +kernel⟩⟩,
  ⟨4310, 4316, .enactedClause ⟨2010, 4, 1, by decide +kernel⟩⟩,
  ⟨4316, 4333, .enactedClause ⟨2010, 3, 3, by decide +kernel⟩⟩,
  ⟨4333, 13544, .enactedClause ⟨2010, 4, 1, by decide +kernel⟩⟩]
theorem coverage83 : covers 0 13544 act83 = true := by decide +kernel
example (n : Nat) (h : n < 13544) : (hits n act83).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage83).1
example : weight act83 (fun | .enactedClause _ => true | _ => false) = 13543 := by decide +kernel
example : weight act83 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act83 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act83 (fun e => e == .unresolved) = 1 := by decide +kernel
-- ukpga/2010/40
def act84 : List Band := [⟨0, 108, .enactedClause ⟨2011, 1, 21, by decide +kernel⟩⟩,
  ⟨108, 126, .enactedClause ⟨2010, 12, 21, by decide +kernel⟩⟩,
  ⟨126, 204, .enactedClause ⟨2011, 1, 21, by decide +kernel⟩⟩]
theorem coverage84 : covers 0 204 act84 = true := by decide +kernel
example (n : Nat) (h : n < 204) : (hits n act84).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage84).1
example : weight act84 (fun | .enactedClause _ => true | _ => false) = 204 := by decide +kernel
example : weight act84 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act84 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act84 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukpga/2010/41
def act85 : List Band := [⟨0, 34, .enactedClause ⟨2010, 12, 21, by decide +kernel⟩⟩]
theorem coverage85 : covers 0 34 act85 = true := by decide +kernel
example (n : Nat) (h : n < 34) : (hits n act85).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage85).1
example : weight act85 (fun | .enactedClause _ => true | _ => false) = 34 := by decide +kernel
example : weight act85 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act85 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act85 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukpga/2010/5
def act86 : List Band := [⟨0, 128, .statutoryDefault ⟨2010, 3, 18, by decide +kernel⟩⟩]
theorem coverage86 : covers 0 128 act86 = true := by decide +kernel
example (n : Nat) (h : n < 128) : (hits n act86).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage86).1
example : weight act86 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act86 (fun | .statutoryDefault _ => true | _ => false) = 128 := by decide +kernel
example : weight act86 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act86 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukpga/2010/6
def act87 : List Band := [⟨0, 37, .enactedClause ⟨2010, 3, 18, by decide +kernel⟩⟩]
theorem coverage87 : covers 0 37 act87 = true := by decide +kernel
example (n : Nat) (h : n < 37) : (hits n act87).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage87).1
example : weight act87 (fun | .enactedClause _ => true | _ => false) = 37 := by decide +kernel
example : weight act87 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act87 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act87 (fun e => e == .unresolved) = 0 := by decide +kernel
-- ukpga/2010/7
def act88 : List Band := [⟨0, 51, .unresolved⟩,
  ⟨51, 58, .statutoryDefault ⟨2010, 3, 18, by decide +kernel⟩⟩]
theorem coverage88 : covers 0 58 act88 = true := by decide +kernel
example (n : Nat) (h : n < 58) : (hits n act88).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage88).1
example : weight act88 (fun | .enactedClause _ => true | _ => false) = 0 := by decide +kernel
example : weight act88 (fun | .statutoryDefault _ => true | _ => false) = 7 := by decide +kernel
example : weight act88 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act88 (fun e => e == .unresolved) = 51 := by decide +kernel
-- ukpga/2010/8
def act89 : List Band := [⟨0, 261, .enactedClause ⟨2010, 4, 1, by decide +kernel⟩⟩,
  ⟨261, 262, .unresolved⟩,
  ⟨262, 679, .enactedClause ⟨2010, 4, 1, by decide +kernel⟩⟩,
  ⟨679, 685, .enactedClause ⟨2010, 3, 18, by decide +kernel⟩⟩,
  ⟨685, 699, .enactedClause ⟨2010, 4, 1, by decide +kernel⟩⟩,
  ⟨699, 702, .enactedClause ⟨2010, 3, 18, by decide +kernel⟩⟩,
  ⟨702, 4189, .enactedClause ⟨2010, 4, 1, by decide +kernel⟩⟩,
  ⟨4189, 4199, .enactedClause ⟨2010, 3, 18, by decide +kernel⟩⟩,
  ⟨4199, 4200, .unresolved⟩,
  ⟨4200, 4216, .enactedClause ⟨2010, 3, 18, by decide +kernel⟩⟩,
  ⟨4216, 4217, .unresolved⟩,
  ⟨4217, 4218, .enactedClause ⟨2010, 4, 1, by decide +kernel⟩⟩,
  ⟨4218, 4220, .enactedClause ⟨2010, 3, 18, by decide +kernel⟩⟩,
  ⟨4220, 4236, .enactedClause ⟨2010, 4, 1, by decide +kernel⟩⟩,
  ⟨4236, 4256, .enactedClause ⟨2010, 3, 18, by decide +kernel⟩⟩,
  ⟨4256, 4942, .enactedClause ⟨2010, 4, 1, by decide +kernel⟩⟩]
theorem coverage89 : covers 0 4942 act89 = true := by decide +kernel
example (n : Nat) (h : n < 4942) : (hits n act89).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage89).1
example : weight act89 (fun | .enactedClause _ => true | _ => false) = 4939 := by decide +kernel
example : weight act89 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act89 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act89 (fun e => e == .unresolved) = 3 := by decide +kernel
-- ukpga/2010/9
def act90 : List Band := [⟨0, 213, .enactedClause ⟨2010, 3, 25, by decide +kernel⟩⟩,
  ⟨213, 219, .enactedClause ⟨2010, 5, 25, by decide +kernel⟩⟩,
  ⟨219, 226, .enactedClause ⟨2010, 3, 25, by decide +kernel⟩⟩,
  ⟨226, 320, .enactedClause ⟨2010, 5, 25, by decide +kernel⟩⟩,
  ⟨320, 426, .enactedClause ⟨2010, 3, 25, by decide +kernel⟩⟩]
theorem coverage90 : covers 0 426 act90 = true := by decide +kernel
example (n : Nat) (h : n < 426) : (hits n act90).length = 1 := by
  simpa [h] using (one_hit _ _ n _ coverage90).1
example : weight act90 (fun | .enactedClause _ => true | _ => false) = 426 := by decide +kernel
example : weight act90 (fun | .statutoryDefault _ => true | _ => false) = 0 := by decide +kernel
example : weight act90 (fun e => e == .instantUnknown) = 0 := by decide +kernel
example : weight act90 (fun e => e == .unresolved) = 0 := by decide +kernel
example : [34, 256, 276, 14, 0, 0, 47, 63, 22, 0, 27, 17, 0, 0, 14, 10, 44, 190, 63, 20, 12, 171, 0, 34, 51, 144, 0, 0, 0, 51, 170, 80, 80, 0, 49, 0, 11, 0, 0, 143, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 29, 0, 472, 0, 0, 0, 172, 4, 126, 0, 0, 0, 120, 11, 110, 24, 256, 84, 29, 436, 272, 43, 0, 0, 0, 47, 6, 0, 7, 21, 61, 559, 0, 13543, 204, 34, 0, 37, 0, 4939, 426].sum = 24165 := by decide +kernel
example : [0, 0, 0, 3, 22, 29, 0, 0, 0, 7, 0, 0, 54, 42, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 4, 18, 29, 0, 0, 0, 0, 11, 0, 3, 0, 2, 42, 0, 23, 5, 0, 0, 0, 13, 74, 74, 27, 60, 0, 0, 0, 14, 1223, 16, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 52, 21, 353, 0, 612, 16, 0, 0, 0, 0, 11, 0, 0, 0, 128, 0, 7, 0, 0].sum = 3003 := by decide +kernel
example : [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0].sum = 30 := by decide +kernel
example : [866, 235, 277, 0, 2575, 791, 0, 2212, 1508, 126, 431, 395, 0, 2066, 76, 0, 2172, 16, 733, 166, 220, 0, 64, 0, 372, 20, 65, 383, 0, 1, 203, 16, 0, 67, 813, 47, 84, 0, 0, 75, 0, 35, 72, 22, 9, 0, 0, 0, 0, 0, 0, 303, 0, 0, 257, 0, 4783, 20, 456, 16, 43, 0, 0, 0, 0, 237, 90, 1089, 246, 115, 38, 1331, 0, 0, 0, 339, 186, 0, 0, 0, 0, 18, 0, 1, 0, 0, 0, 0, 51, 3, 0].sum = 26835 := by decide +kernel
example : [26835, 24165, 3003, 30].sum = 54033 := by decide +kernel
example : 24165 + 3003 = 27168 := by decide +kernel
