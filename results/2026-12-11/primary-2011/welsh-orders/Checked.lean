import UKLaw.Core
open Std.Time UKLaw

-- Dates are civil dates in the original order text. Attaching a date
-- to the right provision and establishing all qualifications are separate.
private def reached (start atTime : CivilInstant) : Bool := compare atTime start != .lt

private def start : CivilInstant := ⟨⟨2015, 3, 25, by decide +kernel⟩, 16 * 3600⟩
example : reached start ⟨⟨2015, 3, 25, by decide +kernel⟩, 57599⟩ = false ∧
    reached start ⟨⟨2015, 3, 25, by decide +kernel⟩, 57600⟩ = true := by decide +kernel

-- wsi/2011/1586
example : ([⟨2011, 6, 28, by decide +kernel⟩] : List PlainDate).all (fun d => compare d ⟨2011, 6, 25, by decide +kernel⟩ != .lt) = true := by decide +kernel
-- 12 published stages
example : ([⟨2011, 6, 28, by decide +kernel⟩] : List PlainDate).contains ⟨2011, 6, 28, by decide +kernel⟩ = true := by decide +kernel

-- wsi/2011/2011
example : ([⟨2011, 8, 31, by decide +kernel⟩] : List PlainDate).all (fun d => compare d ⟨2011, 8, 9, by decide +kernel⟩ != .lt) = true := by decide +kernel
-- 35 published stages
example : ([⟨2011, 8, 31, by decide +kernel⟩] : List PlainDate).contains ⟨2011, 8, 31, by decide +kernel⟩ = true := by decide +kernel

-- wsi/2011/2475
example : ([⟨2011, 10, 18, by decide +kernel⟩, ⟨2011, 12, 2, by decide +kernel⟩] : List PlainDate).all (fun d => compare d ⟨2011, 10, 17, by decide +kernel⟩ != .lt) = true := by decide +kernel
-- 67 published stages
example : ([⟨2011, 10, 18, by decide +kernel⟩, ⟨2011, 12, 2, by decide +kernel⟩] : List PlainDate).contains ⟨2011, 10, 18, by decide +kernel⟩ = true := by decide +kernel
-- 15 published stages
example : ([⟨2011, 10, 18, by decide +kernel⟩, ⟨2011, 12, 2, by decide +kernel⟩] : List PlainDate).contains ⟨2011, 12, 2, by decide +kernel⟩ = true := by decide +kernel

-- wsi/2012/1096
example : ([⟨2012, 4, 17, by decide +kernel⟩] : List PlainDate).all (fun d => compare d ⟨2012, 4, 13, by decide +kernel⟩ != .lt) = true := by decide +kernel
-- 4 published stages
example : ([⟨2012, 4, 17, by decide +kernel⟩] : List PlainDate).contains ⟨2012, 4, 17, by decide +kernel⟩ = true := by decide +kernel

-- wsi/2012/1187
example : ([⟨2012, 4, 30, by decide +kernel⟩] : List PlainDate).all (fun d => compare d ⟨2012, 4, 29, by decide +kernel⟩ != .lt) = true := by decide +kernel
-- 94 published stages
example : ([⟨2012, 4, 30, by decide +kernel⟩] : List PlainDate).contains ⟨2012, 4, 30, by decide +kernel⟩ = true := by decide +kernel

-- wsi/2012/1423
example : ([⟨2012, 6, 1, by decide +kernel⟩] : List PlainDate).all (fun d => compare d ⟨2012, 5, 29, by decide +kernel⟩ != .lt) = true := by decide +kernel
-- 4 published stages
example : ([⟨2012, 6, 1, by decide +kernel⟩] : List PlainDate).contains ⟨2012, 6, 1, by decide +kernel⟩ = true := by decide +kernel

-- wsi/2012/2091
example : ([⟨2012, 9, 3, by decide +kernel⟩] : List PlainDate).all (fun d => compare d ⟨2012, 8, 9, by decide +kernel⟩ != .lt) = true := by decide +kernel
-- 34 published stages
example : ([⟨2012, 9, 3, by decide +kernel⟩] : List PlainDate).contains ⟨2012, 9, 3, by decide +kernel⟩ = true := by decide +kernel

-- wsi/2012/223
example : ([⟨2012, 2, 5, by decide +kernel⟩] : List PlainDate).all (fun d => compare d ⟨2012, 1, 30, by decide +kernel⟩ != .lt) = true := by decide +kernel
-- 2 published stages
example : ([⟨2012, 2, 5, by decide +kernel⟩] : List PlainDate).contains ⟨2012, 2, 5, by decide +kernel⟩ = true := by decide +kernel

-- wsi/2012/2656
example : ([⟨2012, 11, 16, by decide +kernel⟩] : List PlainDate).all (fun d => compare d ⟨2012, 10, 22, by decide +kernel⟩ != .lt) = true := by decide +kernel
-- 9 published stages
example : ([⟨2012, 11, 16, by decide +kernel⟩] : List PlainDate).contains ⟨2012, 11, 16, by decide +kernel⟩ = true := by decide +kernel

-- wsi/2012/46
example : ([⟨2012, 1, 10, by decide +kernel⟩] : List PlainDate).all (fun d => compare d ⟨2012, 1, 9, by decide +kernel⟩ != .lt) = true := by decide +kernel
-- 6 published stages
example : ([⟨2012, 1, 10, by decide +kernel⟩] : List PlainDate).contains ⟨2012, 1, 10, by decide +kernel⟩ = true := by decide +kernel

-- wsi/2012/969
example : ([⟨2012, 4, 1, by decide +kernel⟩] : List PlainDate).all (fun d => compare d ⟨2012, 3, 27, by decide +kernel⟩ != .lt) = true := by decide +kernel
-- 126 published stages
example : ([⟨2012, 4, 1, by decide +kernel⟩] : List PlainDate).contains ⟨2012, 4, 1, by decide +kernel⟩ = true := by decide +kernel

-- wsi/2013/2090
example : ([⟨2013, 8, 22, by decide +kernel⟩] : List PlainDate).all (fun d => compare d ⟨2013, 8, 22, by decide +kernel⟩ != .lt) = true := by decide +kernel
-- 4 published stages
example : ([⟨2013, 8, 22, by decide +kernel⟩] : List PlainDate).contains ⟨2013, 8, 22, by decide +kernel⟩ = true := by decide +kernel

-- wsi/2013/2727
example : ([⟨2014, 4, 30, by decide +kernel⟩, ⟨2016, 1, 1, by decide +kernel⟩] : List PlainDate).all (fun d => compare d ⟨2013, 10, 22, by decide +kernel⟩ != .lt) = true := by decide +kernel
-- 3 published stages
example : ([⟨2014, 4, 30, by decide +kernel⟩, ⟨2016, 1, 1, by decide +kernel⟩] : List PlainDate).contains ⟨2014, 4, 30, by decide +kernel⟩ = true := by decide +kernel
-- 3 published stages
example : ([⟨2014, 4, 30, by decide +kernel⟩, ⟨2016, 1, 1, by decide +kernel⟩] : List PlainDate).contains ⟨2016, 1, 1, by decide +kernel⟩ = true := by decide +kernel

-- wsi/2013/3140
example : ([⟨2014, 1, 7, by decide +kernel⟩] : List PlainDate).all (fun d => compare d ⟨2013, 12, 10, by decide +kernel⟩ != .lt) = true := by decide +kernel
-- 25 published stages
example : ([⟨2014, 1, 7, by decide +kernel⟩] : List PlainDate).contains ⟨2014, 1, 7, by decide +kernel⟩ = true := by decide +kernel

-- wsi/2014/1066
example : ([⟨2014, 4, 28, by decide +kernel⟩] : List PlainDate).all (fun d => compare d ⟨2014, 4, 16, by decide +kernel⟩ != .lt) = true := by decide +kernel
-- 11 published stages
example : ([⟨2014, 4, 28, by decide +kernel⟩] : List PlainDate).contains ⟨2014, 4, 28, by decide +kernel⟩ = true := by decide +kernel

-- wsi/2014/453
example : ([⟨2014, 2, 28, by decide +kernel⟩] : List PlainDate).all (fun d => compare d ⟨2014, 2, 27, by decide +kernel⟩ != .lt) = true := by decide +kernel
-- 2 published stages
example : ([⟨2014, 2, 28, by decide +kernel⟩] : List PlainDate).contains ⟨2014, 2, 28, by decide +kernel⟩ = true := by decide +kernel

-- wsi/2015/1217
example : ([⟨2015, 4, 30, by decide +kernel⟩] : List PlainDate).all (fun d => compare d ⟨2015, 4, 20, by decide +kernel⟩ != .lt) = true := by decide +kernel
-- 7 published stages
example : ([⟨2015, 4, 30, by decide +kernel⟩] : List PlainDate).contains ⟨2015, 4, 30, by decide +kernel⟩ = true := by decide +kernel

-- wsi/2015/1413
example : ([⟨2015, 7, 6, by decide +kernel⟩, ⟨2015, 7, 7, by decide +kernel⟩] : List PlainDate).all (fun d => compare d ⟨2015, 6, 23, by decide +kernel⟩ != .lt) = true := by decide +kernel
-- 2 published stages
example : ([⟨2015, 7, 6, by decide +kernel⟩, ⟨2015, 7, 7, by decide +kernel⟩] : List PlainDate).contains ⟨2015, 7, 6, by decide +kernel⟩ = true := by decide +kernel
-- 88 published stages
example : ([⟨2015, 7, 6, by decide +kernel⟩, ⟨2015, 7, 7, by decide +kernel⟩] : List PlainDate).contains ⟨2015, 7, 7, by decide +kernel⟩ = true := by decide +kernel

-- wsi/2015/985
example : ([⟨2015, 3, 25, by decide +kernel⟩] : List PlainDate).all (fun d => compare d ⟨2015, 3, 25, by decide +kernel⟩ != .lt) = true := by decide +kernel
-- 1 published stages
example : ([⟨2015, 3, 25, by decide +kernel⟩] : List PlainDate).contains ⟨2015, 3, 25, by decide +kernel⟩ = true := by decide +kernel

-- Only the sections in the three original Education orders.
private def educationDay (n : Nat) : Option PlainDate :=
  if 1 ≤ n && n ≤ 9 then some ⟨2012, 11, 16, by decide⟩
  else if 22 ≤ n && n ≤ 25 then some ⟨2013, 8, 22, by decide⟩
  else if (10 ≤ n && n ≤ 15) || (17 ≤ n && n ≤ 21) then some ⟨2014, 4, 28, by decide⟩
  else none

example : educationDay 16 = none := by decide +kernel
example : ([1, 2, 3, 4, 5, 6, 7, 8, 9] : List Nat).all (fun n => educationDay n == some ⟨2012, 11, 16, by decide +kernel⟩) = true := by decide +kernel
example : ([22, 23, 24, 25] : List Nat).all (fun n => educationDay n == some ⟨2013, 8, 22, by decide +kernel⟩) = true := by decide +kernel
example : ([10, 11, 12, 13, 14, 15, 17, 18, 19, 20, 21] : List Nat).all (fun n => educationDay n == some ⟨2014, 4, 28, by decide +kernel⟩) = true := by decide +kernel
