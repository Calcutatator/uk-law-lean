import Std
open Std.Time
set_option maxHeartbeats 0
set_option maxRecDepth 8192

-- These are tests of the supplied date evidence. A failed test says
-- nothing about the legal validity of an Act or Measure.
def assent (printed metadata : PlainDate) : Option PlainDate :=
  if printed = metadata then some printed else none

theorem assent_iff (p m d : PlainDate) :
    assent p m = some d ↔ p = m ∧ p = d := by
  unfold assent
  split <;> simp_all

def council (passedEN passedCY approvedEN approvedCY : PlainDate) : Option PlainDate :=
  if passedEN = passedCY ∧ approvedEN = approvedCY ∧ compare passedEN approvedEN ≠ .gt
  then some approvedEN else none

theorem council_iff (p q a b d : PlainDate) :
    council p q a b = some d ↔ (p = q ∧ a = b ∧ compare p a ≠ .gt) ∧ a = d := by
  unfold council
  split
  · rename_i h
    rw [and_iff_right h, Option.some.injEq]
  · rename_i h
    simp [h]

-- A month and day alone cannot produce a full date here.
abbrev Fragment := Month.Ordinal × Day.Ordinal

def supported (p q : PlainDate) (en cy : Fragment)
    (paper : Option (PlainDate × PlainDate)) : Option PlainDate :=
  match paper with
  | none => none
  | some (a,b) =>
    if en = (a.month, a.day) ∧ cy = (b.month, b.day)
    then council p q a b else none

theorem need_print (p q : PlainDate) (en cy : Fragment) :
    supported p q en cy none = none := rfl

theorem supported_iff (p q a b d : PlainDate) (en cy : Fragment) :
    supported p q en cy (some (a,b)) = some d ↔
      (en = (a.month, a.day) ∧ cy = (b.month, b.day)) ∧
      (p = q ∧ a = b ∧ compare p a ≠ .gt) ∧ a = d := by
  simp only [supported]
  split
  · rename_i h
    rw [and_iff_right h, council_iff]
  · rename_i h
    simp [h]

-- Registration, series, English addresses, Welsh addresses.
private def records : List (String × String × Nat × Nat) := [
  ("asp/2009/1", "asp", 804, 0),
  ("asp/2009/10", "asp", 23, 0),
  ("asp/2009/11", "asp", 7, 0),
  ("asp/2009/12", "asp", 1295, 0),
  ("asp/2009/2", "asp", 60, 0),
  ("asp/2009/3", "asp", 176, 0),
  ("asp/2009/4", "asp", 29, 0),
  ("asp/2009/5", "asp", 97, 0),
  ("asp/2009/6", "asp", 1241, 0),
  ("asp/2009/7", "asp", 102, 0),
  ("asp/2009/8", "asp", 48, 0),
  ("asp/2009/9", "asp", 779, 0),
  ("mwa/2009/1", "mwa", 215, 215),
  ("mwa/2009/2", "mwa", 683, 683),
  ("mwa/2009/3", "mwa", 74, 74),
  ("mwa/2009/4", "mwa", 199, 199),
  ("mwa/2009/5", "mwa", 183, 183),
  ("nia/2009/1", "nia", 1051, 0),
  ("nia/2009/2", "nia", 53, 0),
  ("nia/2009/3", "nia", 185, 0),
  ("nia/2009/4", "nia", 65, 0),
  ("nia/2009/5", "nia", 42, 0),
  ("nia/2009/6", "nia", 202, 0),
  ("nia/2009/7", "nia", 25, 0),
  ("nia/2009/8", "nia", 113, 0),
  ("nia/2009/9", "nia", 34, 0),
  ("ukcm/2009/1", "ukcm", 200, 0),
  ("ukcm/2009/2", "ukcm", 6, 0),
  ("ukla/2009/1", "ukla", 568, 0),
  ("ukpga/2009/1", "ukpga", 2646, 0),
  ("ukpga/2009/10", "ukpga", 5640, 0),
  ("ukpga/2009/11", "ukpga", 713, 0),
  ("ukpga/2009/12", "ukpga", 552, 0),
  ("ukpga/2009/13", "ukpga", 419, 0),
  ("ukpga/2009/14", "ukpga", 5, 0),
  ("ukpga/2009/15", "ukpga", 50, 0),
  ("ukpga/2009/16", "ukpga", 27, 0),
  ("ukpga/2009/17", "ukpga", 40, 0),
  ("ukpga/2009/18", "ukpga", 152, 0),
  ("ukpga/2009/19", "ukpga", 46, 0),
  ("ukpga/2009/2", "ukpga", 157, 0),
  ("ukpga/2009/20", "ukpga", 2397, 0),
  ("ukpga/2009/21", "ukpga", 463, 0),
  ("ukpga/2009/22", "ukpga", 3351, 0),
  ("ukpga/2009/23", "ukpga", 5121, 0),
  ("ukpga/2009/24", "ukpga", 827, 0),
  ("ukpga/2009/25", "ukpga", 3320, 0),
  ("ukpga/2009/26", "ukpga", 1259, 0),
  ("ukpga/2009/27", "ukpga", 5, 0),
  ("ukpga/2009/3", "ukpga", 419, 0),
  ("ukpga/2009/4", "ukpga", 14997, 0),
  ("ukpga/2009/5", "ukpga", 10, 0),
  ("ukpga/2009/6", "ukpga", 26, 0),
  ("ukpga/2009/7", "ukpga", 576, 0),
  ("ukpga/2009/8", "ukpga", 278, 0),
  ("ukpga/2009/9", "ukpga", 21, 0)
]
example : (records.map (·.1)).Nodup := by decide +kernel
example : records.length = 56 := by decide +kernel
example : records.all (fun r => r.2.2.1 > 0 && ((r.2.1 == "mwa") == (r.2.2.2 > 0))) = true := by decide +kernel
example : ((records.filter (·.2.1 == "ukpga")).map (·.1)) = ["ukpga/2009/1", "ukpga/2009/10", "ukpga/2009/11", "ukpga/2009/12", "ukpga/2009/13", "ukpga/2009/14", "ukpga/2009/15", "ukpga/2009/16", "ukpga/2009/17", "ukpga/2009/18", "ukpga/2009/19", "ukpga/2009/2", "ukpga/2009/20", "ukpga/2009/21", "ukpga/2009/22", "ukpga/2009/23", "ukpga/2009/24", "ukpga/2009/25", "ukpga/2009/26", "ukpga/2009/27", "ukpga/2009/3", "ukpga/2009/4", "ukpga/2009/5", "ukpga/2009/6", "ukpga/2009/7", "ukpga/2009/8", "ukpga/2009/9"] := by decide +kernel
example : ((records.filter (·.2.1 == "ukla")).map (·.1)) = ["ukla/2009/1"] := by decide +kernel
example : ((records.filter (·.2.1 == "asp")).map (·.1)) = ["asp/2009/1", "asp/2009/10", "asp/2009/11", "asp/2009/12", "asp/2009/2", "asp/2009/3", "asp/2009/4", "asp/2009/5", "asp/2009/6", "asp/2009/7", "asp/2009/8", "asp/2009/9"] := by decide +kernel
example : ((records.filter (·.2.1 == "nia")).map (·.1)) = ["nia/2009/1", "nia/2009/2", "nia/2009/3", "nia/2009/4", "nia/2009/5", "nia/2009/6", "nia/2009/7", "nia/2009/8", "nia/2009/9"] := by decide +kernel
example : ((records.filter (·.2.1 == "ukcm")).map (·.1)) = ["ukcm/2009/1", "ukcm/2009/2"] := by decide +kernel
example : ((records.filter (·.2.1 == "mwa")).map (·.1)) = ["mwa/2009/1", "mwa/2009/2", "mwa/2009/3", "mwa/2009/4", "mwa/2009/5"] := by decide +kernel
example : (records.map (·.2.2.1)).sum = 52076 := by decide +kernel
example : (records.map (·.2.2.2)).sum = 1354 := by decide +kernel
private def sourceIds : List Nat := [804, 23, 7, 1295, 60, 176, 29, 97, 1241, 102, 48, 779, 215, 683, 74, 199, 183, 1052, 53, 185, 65, 42, 202, 25, 113, 34, 200, 6, 568, 2647, 5640, 713, 552, 419, 5, 50, 27, 40, 152, 46, 157, 2398, 463, 3351, 5127, 827, 3320, 1259, 5, 419, 14997, 10, 26, 576, 278, 186]
example : sourceIds.sum = 52250 ∧ sourceIds.sum = (records.map (·.2.2.1)).sum + 165 + 2 + 4 + 3 := by decide +kernel
-- asp/2009/1
example : assent ⟨2009, 2, 25, by decide +kernel⟩ ⟨2009, 2, 25, by decide +kernel⟩ = some ⟨2009, 2, 25, by decide +kernel⟩ ∧ (⟨2009, 2, 25, by decide +kernel⟩ : PlainDate) = ⟨2009, 2, 25, by decide +kernel⟩ := by decide +kernel
-- asp/2009/10
example : assent ⟨2009, 7, 21, by decide +kernel⟩ ⟨2009, 7, 21, by decide +kernel⟩ = some ⟨2009, 7, 21, by decide +kernel⟩ ∧ (⟨2009, 7, 21, by decide +kernel⟩ : PlainDate) = ⟨2009, 7, 21, by decide +kernel⟩ := by decide +kernel
-- asp/2009/11
example : assent ⟨2009, 7, 23, by decide +kernel⟩ ⟨2009, 7, 23, by decide +kernel⟩ = some ⟨2009, 7, 23, by decide +kernel⟩ ∧ (⟨2009, 7, 23, by decide +kernel⟩ : PlainDate) = ⟨2009, 7, 23, by decide +kernel⟩ := by decide +kernel
-- asp/2009/12
example : assent ⟨2009, 8, 4, by decide +kernel⟩ ⟨2009, 8, 4, by decide +kernel⟩ = some ⟨2009, 8, 4, by decide +kernel⟩ ∧ (⟨2009, 8, 4, by decide +kernel⟩ : PlainDate) = ⟨2009, 8, 4, by decide +kernel⟩ := by decide +kernel
-- asp/2009/2
example : assent ⟨2009, 3, 10, by decide +kernel⟩ ⟨2009, 3, 10, by decide +kernel⟩ = some ⟨2009, 3, 10, by decide +kernel⟩ ∧ (⟨2009, 3, 10, by decide +kernel⟩ : PlainDate) = ⟨2009, 3, 10, by decide +kernel⟩ := by decide +kernel
-- asp/2009/3
example : assent ⟨2009, 4, 1, by decide +kernel⟩ ⟨2009, 4, 1, by decide +kernel⟩ = some ⟨2009, 4, 1, by decide +kernel⟩ ∧ (⟨2009, 4, 1, by decide +kernel⟩ : PlainDate) = ⟨2009, 4, 1, by decide +kernel⟩ := by decide +kernel
-- asp/2009/4
example : assent ⟨2009, 4, 17, by decide +kernel⟩ ⟨2009, 4, 17, by decide +kernel⟩ = some ⟨2009, 4, 17, by decide +kernel⟩ ∧ (⟨2009, 4, 17, by decide +kernel⟩ : PlainDate) = ⟨2009, 4, 17, by decide +kernel⟩ := by decide +kernel
-- asp/2009/5
example : assent ⟨2009, 4, 22, by decide +kernel⟩ ⟨2009, 4, 22, by decide +kernel⟩ = some ⟨2009, 4, 22, by decide +kernel⟩ ∧ (⟨2009, 4, 22, by decide +kernel⟩ : PlainDate) = ⟨2009, 4, 22, by decide +kernel⟩ := by decide +kernel
-- asp/2009/6
example : assent ⟨2009, 6, 16, by decide +kernel⟩ ⟨2009, 6, 16, by decide +kernel⟩ = some ⟨2009, 6, 16, by decide +kernel⟩ ∧ (⟨2009, 6, 16, by decide +kernel⟩ : PlainDate) = ⟨2009, 6, 16, by decide +kernel⟩ := by decide +kernel
-- asp/2009/7
example : assent ⟨2009, 6, 25, by decide +kernel⟩ ⟨2009, 6, 25, by decide +kernel⟩ = some ⟨2009, 6, 25, by decide +kernel⟩ ∧ (⟨2009, 6, 25, by decide +kernel⟩ : PlainDate) = ⟨2009, 6, 25, by decide +kernel⟩ := by decide +kernel
-- asp/2009/8
example : assent ⟨2009, 7, 8, by decide +kernel⟩ ⟨2009, 7, 8, by decide +kernel⟩ = some ⟨2009, 7, 8, by decide +kernel⟩ ∧ (⟨2009, 7, 8, by decide +kernel⟩ : PlainDate) = ⟨2009, 7, 8, by decide +kernel⟩ := by decide +kernel
-- asp/2009/9
example : assent ⟨2009, 7, 14, by decide +kernel⟩ ⟨2009, 7, 14, by decide +kernel⟩ = some ⟨2009, 7, 14, by decide +kernel⟩ ∧ (⟨2009, 7, 14, by decide +kernel⟩ : PlainDate) = ⟨2009, 7, 14, by decide +kernel⟩ := by decide +kernel
-- mwa/2009/1
example : council ⟨2009, 3, 17, by decide +kernel⟩ ⟨2009, 3, 17, by decide +kernel⟩ ⟨2009, 5, 13, by decide +kernel⟩ ⟨2009, 5, 13, by decide +kernel⟩ = some ⟨2009, 5, 13, by decide +kernel⟩ := by decide +kernel
example : 215 + 0 = 215 ∧ 215 + 0 = 215 := by decide +kernel
-- Catalogue CreationDate, then CLML EnactmentDate in English and Welsh
example : compare (⟨2009, 5, 13, by decide +kernel⟩ : PlainDate) ⟨2009, 6, 8, by decide +kernel⟩ = .lt ∧ compare (⟨2009, 5, 13, by decide +kernel⟩ : PlainDate) ⟨2009, 6, 8, by decide +kernel⟩ = .lt ∧ compare (⟨2009, 5, 13, by decide +kernel⟩ : PlainDate) ⟨2009, 6, 8, by decide +kernel⟩ = .lt := by decide +kernel
-- mwa/2009/2
example : council ⟨2009, 4, 28, by decide +kernel⟩ ⟨2009, 4, 28, by decide +kernel⟩ ⟨2009, 6, 10, by decide +kernel⟩ ⟨2009, 6, 10, by decide +kernel⟩ = some ⟨2009, 6, 10, by decide +kernel⟩ := by decide +kernel
example : (⟨2009, 4, 28, by decide +kernel⟩ : PlainDate) = ⟨2009, 4, 28, by decide +kernel⟩ ∧ (⟨2009, 6, 10, by decide +kernel⟩ : PlainDate) = ⟨2009, 6, 10, by decide +kernel⟩ := by decide +kernel
example : 683 + 0 = 683 ∧ 683 + 0 = 683 := by decide +kernel
-- Catalogue CreationDate, then CLML EnactmentDate in English and Welsh
example : compare (⟨2009, 6, 10, by decide +kernel⟩ : PlainDate) ⟨2009, 7, 23, by decide +kernel⟩ = .lt ∧ compare (⟨2009, 6, 10, by decide +kernel⟩ : PlainDate) ⟨2009, 7, 23, by decide +kernel⟩ = .lt ∧ compare (⟨2009, 6, 10, by decide +kernel⟩ : PlainDate) ⟨2009, 7, 23, by decide +kernel⟩ = .lt := by decide +kernel
-- mwa/2009/3
example : council ⟨2009, 7, 8, by decide +kernel⟩ ⟨2009, 7, 8, by decide +kernel⟩ ⟨2009, 10, 15, by decide +kernel⟩ ⟨2009, 10, 15, by decide +kernel⟩ = some ⟨2009, 10, 15, by decide +kernel⟩ := by decide +kernel
example : 74 + 0 = 74 ∧ 74 + 0 = 74 := by decide +kernel
-- Catalogue CreationDate, then CLML EnactmentDate in English and Welsh
example : compare (⟨2009, 10, 15, by decide +kernel⟩ : PlainDate) ⟨2009, 10, 28, by decide +kernel⟩ = .lt ∧ compare (⟨2009, 10, 15, by decide +kernel⟩ : PlainDate) ⟨2009, 10, 28, by decide +kernel⟩ = .lt ∧ compare (⟨2009, 10, 15, by decide +kernel⟩ : PlainDate) ⟨2009, 10, 28, by decide +kernel⟩ = .lt := by decide +kernel
-- mwa/2009/4
example : council ⟨2009, 10, 14, by decide +kernel⟩ ⟨2009, 10, 14, by decide +kernel⟩ ⟨2009, 12, 9, by decide +kernel⟩ ⟨2009, 12, 9, by decide +kernel⟩ = some ⟨2009, 12, 9, by decide +kernel⟩ := by decide +kernel
example : 199 + 0 = 199 ∧ 199 + 0 = 199 := by decide +kernel
-- Catalogue CreationDate, then CLML EnactmentDate in English and Welsh
example : compare (⟨2009, 12, 9, by decide +kernel⟩ : PlainDate) ⟨2009, 12, 15, by decide +kernel⟩ = .lt ∧ compare (⟨2009, 12, 9, by decide +kernel⟩ : PlainDate) ⟨2009, 12, 15, by decide +kernel⟩ = .lt ∧ compare (⟨2009, 12, 9, by decide +kernel⟩ : PlainDate) ⟨2009, 12, 15, by decide +kernel⟩ = .lt := by decide +kernel
-- mwa/2009/5
example : supported ⟨2009, 11, 3, by decide +kernel⟩ ⟨2009, 11, 3, by decide +kernel⟩ (12, 9) (12, 9) (some (⟨2009, 12, 9, by decide +kernel⟩, ⟨2009, 12, 9, by decide +kernel⟩)) = some ⟨2009, 12, 9, by decide +kernel⟩ := by decide +kernel
example : (⟨2009, 11, 3, by decide +kernel⟩ : PlainDate) = ⟨2009, 11, 3, by decide +kernel⟩ ∧ (⟨2009, 12, 9, by decide +kernel⟩ : PlainDate) = ⟨2009, 12, 9, by decide +kernel⟩ := by decide +kernel
example : (⟨2009, 11, 3, by decide +kernel⟩ : PlainDate) = ⟨2009, 11, 3, by decide +kernel⟩ ∧ (⟨2009, 12, 9, by decide +kernel⟩ : PlainDate) = ⟨2009, 12, 9, by decide +kernel⟩ := by decide +kernel
example : 183 + 0 = 183 ∧ 183 + 0 = 183 := by decide +kernel
-- Catalogue CreationDate, then CLML EnactmentDate in English and Welsh
example : compare (⟨2009, 12, 9, by decide +kernel⟩ : PlainDate) ⟨2010, 3, 8, by decide +kernel⟩ = .lt ∧ compare (⟨2009, 12, 9, by decide +kernel⟩ : PlainDate) ⟨2010, 3, 8, by decide +kernel⟩ = .lt ∧ compare (⟨2009, 12, 9, by decide +kernel⟩ : PlainDate) ⟨2010, 3, 8, by decide +kernel⟩ = .lt := by decide +kernel
-- nia/2009/1
example : assent ⟨2009, 1, 21, by decide +kernel⟩ ⟨2009, 1, 21, by decide +kernel⟩ = some ⟨2009, 1, 21, by decide +kernel⟩ ∧ (⟨2009, 1, 21, by decide +kernel⟩ : PlainDate) = ⟨2009, 1, 21, by decide +kernel⟩ := by decide +kernel
private def labels : List Nat := [1, 2, 3, 4, 5, 6, 7, 8, 9, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50]
example : labels.length = 51 ∧ labels.count 9 = 2 ∧ ¬ labels.Nodup := by decide +kernel
example : labels.eraseDups = (List.range 50).map (· + 1) := by decide +kernel
-- nia/2009/2
example : assent ⟨2009, 2, 4, by decide +kernel⟩ ⟨2009, 2, 4, by decide +kernel⟩ = some ⟨2009, 2, 4, by decide +kernel⟩ ∧ (⟨2009, 2, 4, by decide +kernel⟩ : PlainDate) = ⟨2009, 2, 4, by decide +kernel⟩ := by decide +kernel
-- nia/2009/3
example : assent ⟨2009, 2, 16, by decide +kernel⟩ ⟨2009, 2, 16, by decide +kernel⟩ = some ⟨2009, 2, 16, by decide +kernel⟩ ∧ (⟨2009, 2, 16, by decide +kernel⟩ : PlainDate) = ⟨2009, 2, 16, by decide +kernel⟩ := by decide +kernel
-- nia/2009/4
example : assent ⟨2009, 3, 2, by decide +kernel⟩ ⟨2009, 3, 2, by decide +kernel⟩ = some ⟨2009, 3, 2, by decide +kernel⟩ ∧ (⟨2009, 3, 2, by decide +kernel⟩ : PlainDate) = ⟨2009, 3, 2, by decide +kernel⟩ := by decide +kernel
-- nia/2009/5
example : assent ⟨2009, 3, 6, by decide +kernel⟩ ⟨2009, 3, 6, by decide +kernel⟩ = some ⟨2009, 3, 6, by decide +kernel⟩ ∧ (⟨2009, 3, 6, by decide +kernel⟩ : PlainDate) = ⟨2009, 3, 6, by decide +kernel⟩ := by decide +kernel
-- nia/2009/6
example : assent ⟨2009, 7, 2, by decide +kernel⟩ ⟨2009, 7, 2, by decide +kernel⟩ = some ⟨2009, 7, 2, by decide +kernel⟩ ∧ (⟨2009, 7, 2, by decide +kernel⟩ : PlainDate) = ⟨2009, 7, 2, by decide +kernel⟩ := by decide +kernel
-- nia/2009/7
example : assent ⟨2009, 7, 8, by decide +kernel⟩ ⟨2009, 7, 8, by decide +kernel⟩ = some ⟨2009, 7, 8, by decide +kernel⟩ ∧ (⟨2009, 7, 8, by decide +kernel⟩ : PlainDate) = ⟨2009, 7, 8, by decide +kernel⟩ := by decide +kernel
-- nia/2009/8
example : assent ⟨2009, 11, 3, by decide +kernel⟩ ⟨2009, 11, 3, by decide +kernel⟩ = some ⟨2009, 11, 3, by decide +kernel⟩ ∧ (⟨2009, 11, 3, by decide +kernel⟩ : PlainDate) = ⟨2009, 11, 3, by decide +kernel⟩ := by decide +kernel
-- nia/2009/9
example : assent ⟨2009, 12, 15, by decide +kernel⟩ ⟨2009, 12, 15, by decide +kernel⟩ = some ⟨2009, 12, 15, by decide +kernel⟩ ∧ (⟨2009, 12, 15, by decide +kernel⟩ : PlainDate) = ⟨2009, 12, 15, by decide +kernel⟩ := by decide +kernel
-- ukcm/2009/1
example : assent ⟨2009, 4, 2, by decide +kernel⟩ ⟨2009, 4, 2, by decide +kernel⟩ = some ⟨2009, 4, 2, by decide +kernel⟩ ∧ (⟨2009, 4, 2, by decide +kernel⟩ : PlainDate) = ⟨2009, 4, 2, by decide +kernel⟩ := by decide +kernel
-- ukcm/2009/2
example : assent ⟨2009, 4, 2, by decide +kernel⟩ ⟨2009, 4, 2, by decide +kernel⟩ = some ⟨2009, 4, 2, by decide +kernel⟩ ∧ (⟨2009, 4, 2, by decide +kernel⟩ : PlainDate) = ⟨2009, 4, 2, by decide +kernel⟩ := by decide +kernel
-- ukla/2009/1
example : assent ⟨2009, 7, 2, by decide +kernel⟩ ⟨2009, 7, 2, by decide +kernel⟩ = some ⟨2009, 7, 2, by decide +kernel⟩ ∧ (⟨2009, 7, 2, by decide +kernel⟩ : PlainDate) = ⟨2009, 7, 2, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/1
example : assent ⟨2009, 2, 12, by decide +kernel⟩ ⟨2009, 2, 12, by decide +kernel⟩ = some ⟨2009, 2, 12, by decide +kernel⟩ ∧ (⟨2009, 2, 12, by decide +kernel⟩ : PlainDate) = ⟨2009, 2, 12, by decide +kernel⟩ := by decide +kernel
private def letters : List String := ["a", "a"]
example : letters.length = 2 ∧ letters.count "a" = 2 ∧ ¬ letters.Nodup := by decide +kernel
-- ukpga/2009/10
example : assent ⟨2009, 7, 21, by decide +kernel⟩ ⟨2009, 7, 21, by decide +kernel⟩ = some ⟨2009, 7, 21, by decide +kernel⟩ ∧ (⟨2009, 7, 21, by decide +kernel⟩ : PlainDate) = ⟨2009, 7, 21, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/11
example : assent ⟨2009, 7, 21, by decide +kernel⟩ ⟨2009, 7, 21, by decide +kernel⟩ = some ⟨2009, 7, 21, by decide +kernel⟩ ∧ (⟨2009, 7, 21, by decide +kernel⟩ : PlainDate) = ⟨2009, 7, 21, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/12
example : assent ⟨2009, 7, 21, by decide +kernel⟩ ⟨2009, 7, 21, by decide +kernel⟩ = some ⟨2009, 7, 21, by decide +kernel⟩ ∧ (⟨2009, 7, 21, by decide +kernel⟩ : PlainDate) = ⟨2009, 7, 21, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/13
example : assent ⟨2009, 7, 21, by decide +kernel⟩ ⟨2009, 7, 21, by decide +kernel⟩ = some ⟨2009, 7, 21, by decide +kernel⟩ ∧ (⟨2009, 7, 21, by decide +kernel⟩ : PlainDate) = ⟨2009, 7, 21, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/14
example : assent ⟨2009, 11, 12, by decide +kernel⟩ ⟨2009, 11, 12, by decide +kernel⟩ = some ⟨2009, 11, 12, by decide +kernel⟩ ∧ (⟨2009, 11, 12, by decide +kernel⟩ : PlainDate) = ⟨2009, 11, 12, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/15
example : assent ⟨2009, 11, 12, by decide +kernel⟩ ⟨2009, 11, 12, by decide +kernel⟩ = some ⟨2009, 11, 12, by decide +kernel⟩ ∧ (⟨2009, 11, 12, by decide +kernel⟩ : PlainDate) = ⟨2009, 11, 12, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/16
example : assent ⟨2009, 11, 12, by decide +kernel⟩ ⟨2009, 11, 12, by decide +kernel⟩ = some ⟨2009, 11, 12, by decide +kernel⟩ ∧ (⟨2009, 11, 12, by decide +kernel⟩ : PlainDate) = ⟨2009, 11, 12, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/17
example : assent ⟨2009, 11, 12, by decide +kernel⟩ ⟨2009, 11, 12, by decide +kernel⟩ = some ⟨2009, 11, 12, by decide +kernel⟩ ∧ (⟨2009, 11, 12, by decide +kernel⟩ : PlainDate) = ⟨2009, 11, 12, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/18
example : assent ⟨2009, 11, 12, by decide +kernel⟩ ⟨2009, 11, 12, by decide +kernel⟩ = some ⟨2009, 11, 12, by decide +kernel⟩ ∧ (⟨2009, 11, 12, by decide +kernel⟩ : PlainDate) = ⟨2009, 11, 12, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/19
example : assent ⟨2009, 11, 12, by decide +kernel⟩ ⟨2009, 11, 12, by decide +kernel⟩ = some ⟨2009, 11, 12, by decide +kernel⟩ ∧ (⟨2009, 11, 12, by decide +kernel⟩ : PlainDate) = ⟨2009, 11, 12, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/2
example : assent ⟨2009, 3, 12, by decide +kernel⟩ ⟨2009, 3, 12, by decide +kernel⟩ = some ⟨2009, 3, 12, by decide +kernel⟩ ∧ (⟨2009, 3, 12, by decide +kernel⟩ : PlainDate) = ⟨2009, 3, 12, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/20
example : assent ⟨2009, 11, 12, by decide +kernel⟩ ⟨2009, 11, 12, by decide +kernel⟩ = some ⟨2009, 11, 12, by decide +kernel⟩ ∧ (⟨2009, 11, 12, by decide +kernel⟩ : PlainDate) = ⟨2009, 11, 12, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/20/schedule/4/paragraph/28/3
example : ¬ ([3, 3] : List Nat).Nodup ∧ ([3, 4] : List Nat).Nodup := by decide +kernel
-- ukpga/2009/21
example : assent ⟨2009, 11, 12, by decide +kernel⟩ ⟨2009, 11, 12, by decide +kernel⟩ = some ⟨2009, 11, 12, by decide +kernel⟩ ∧ (⟨2009, 11, 12, by decide +kernel⟩ : PlainDate) = ⟨2009, 11, 12, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/22
example : assent ⟨2009, 11, 12, by decide +kernel⟩ ⟨2009, 11, 12, by decide +kernel⟩ = some ⟨2009, 11, 12, by decide +kernel⟩ ∧ (⟨2009, 11, 12, by decide +kernel⟩ : PlainDate) = ⟨2009, 11, 12, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/23
example : assent ⟨2009, 11, 12, by decide +kernel⟩ ⟨2009, 11, 12, by decide +kernel⟩ = some ⟨2009, 11, 12, by decide +kernel⟩ ∧ (⟨2009, 11, 12, by decide +kernel⟩ : PlainDate) = ⟨2009, 11, 12, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/23/schedule/7/paragraph/6/2
example : ¬ ([2, 2] : List Nat).Nodup ∧ ([2, 3] : List Nat).Nodup := by decide +kernel
-- ukpga/2009/23/schedule/7/paragraph/13/5
example : ¬ ([5, 5] : List Nat).Nodup ∧ ([5, 6] : List Nat).Nodup := by decide +kernel
-- ukpga/2009/23/schedule/10/paragraph/9/5
example : ¬ ([5, 5] : List Nat).Nodup ∧ ([5, 6] : List Nat).Nodup := by decide +kernel
-- ukpga/2009/24
example : assent ⟨2009, 11, 12, by decide +kernel⟩ ⟨2009, 11, 12, by decide +kernel⟩ = some ⟨2009, 11, 12, by decide +kernel⟩ ∧ (⟨2009, 11, 12, by decide +kernel⟩ : PlainDate) = ⟨2009, 11, 12, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/25
example : assent ⟨2009, 11, 12, by decide +kernel⟩ ⟨2009, 11, 12, by decide +kernel⟩ = some ⟨2009, 11, 12, by decide +kernel⟩ ∧ (⟨2009, 11, 12, by decide +kernel⟩ : PlainDate) = ⟨2009, 11, 12, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/26
example : assent ⟨2009, 11, 12, by decide +kernel⟩ ⟨2009, 11, 12, by decide +kernel⟩ = some ⟨2009, 11, 12, by decide +kernel⟩ ∧ (⟨2009, 11, 12, by decide +kernel⟩ : PlainDate) = ⟨2009, 11, 12, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/27
example : assent ⟨2009, 12, 16, by decide +kernel⟩ ⟨2009, 12, 16, by decide +kernel⟩ = some ⟨2009, 12, 16, by decide +kernel⟩ ∧ (⟨2009, 12, 16, by decide +kernel⟩ : PlainDate) = ⟨2009, 12, 16, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/3
example : assent ⟨2009, 3, 12, by decide +kernel⟩ ⟨2009, 3, 12, by decide +kernel⟩ = some ⟨2009, 3, 12, by decide +kernel⟩ ∧ (⟨2009, 3, 12, by decide +kernel⟩ : PlainDate) = ⟨2009, 3, 12, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/4
example : assent ⟨2009, 3, 26, by decide +kernel⟩ ⟨2009, 3, 26, by decide +kernel⟩ = some ⟨2009, 3, 26, by decide +kernel⟩ ∧ (⟨2009, 3, 26, by decide +kernel⟩ : PlainDate) = ⟨2009, 3, 26, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/5
example : assent ⟨2009, 5, 21, by decide +kernel⟩ ⟨2009, 5, 21, by decide +kernel⟩ = some ⟨2009, 5, 21, by decide +kernel⟩ ∧ (⟨2009, 5, 21, by decide +kernel⟩ : PlainDate) = ⟨2009, 5, 21, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/6
example : assent ⟨2009, 7, 2, by decide +kernel⟩ ⟨2009, 7, 2, by decide +kernel⟩ = some ⟨2009, 7, 2, by decide +kernel⟩ ∧ (⟨2009, 7, 2, by decide +kernel⟩ : PlainDate) = ⟨2009, 7, 2, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/7
example : assent ⟨2009, 7, 2, by decide +kernel⟩ ⟨2009, 7, 2, by decide +kernel⟩ = some ⟨2009, 7, 2, by decide +kernel⟩ ∧ (⟨2009, 7, 2, by decide +kernel⟩ : PlainDate) = ⟨2009, 7, 2, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/8
example : assent ⟨2009, 7, 2, by decide +kernel⟩ ⟨2009, 7, 2, by decide +kernel⟩ = some ⟨2009, 7, 2, by decide +kernel⟩ ∧ (⟨2009, 7, 2, by decide +kernel⟩ : PlainDate) = ⟨2009, 7, 2, by decide +kernel⟩ := by decide +kernel
-- ukpga/2009/9
example : assent ⟨2009, 7, 21, by decide +kernel⟩ ⟨2009, 7, 21, by decide +kernel⟩ = some ⟨2009, 7, 21, by decide +kernel⟩ ∧ (⟨2009, 7, 21, by decide +kernel⟩ : PlainDate) = ⟨2009, 7, 21, by decide +kernel⟩ := by decide +kernel
private def parts : List Nat := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 56, 57]
example : parts.Nodup ∧ 55 ∉ parts ∧ parts.length = 56 ∧ 3 * parts.length - 3 = 165 := by decide +kernel
