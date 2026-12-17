import Std
open Std.Time
set_option maxHeartbeats 0
set_option maxRecDepth 8192
private def corroborated (english : PlainDate) (welsh : Option PlainDate) : Bool :=
  welsh == some english
theorem missingYear (day : PlainDate) : corroborated day none = false := by rfl
private def records : List (String × String × Nat) := [
  ("asp/2010/1", "asp", 900),
  ("asp/2010/10", "asp", 491),
  ("asp/2010/11", "asp", 553),
  ("asp/2010/12", "asp", 17),
  ("asp/2010/13", "asp", 2597),
  ("asp/2010/14", "asp", 820),
  ("asp/2010/15", "asp", 47),
  ("asp/2010/16", "asp", 2275),
  ("asp/2010/17", "asp", 1530),
  ("asp/2010/18", "asp", 133),
  ("asp/2010/2", "asp", 458),
  ("asp/2010/3", "asp", 412),
  ("asp/2010/4", "asp", 54),
  ("asp/2010/5", "asp", 2108),
  ("asp/2010/6", "asp", 90),
  ("asp/2010/7", "asp", 10),
  ("asp/2010/8", "asp", 2216),
  ("asp/2010/9", "asp", 209),
  ("mwa/2010/1", "mwa", 796),
  ("mwa/2010/2", "mwa", 186),
  ("mwa/2010/3", "mwa", 232),
  ("mwa/2010/4", "mwa", 171),
  ("mwa/2010/5", "mwa", 64),
  ("mwa/2010/6", "mwa", 34),
  ("mwa/2010/7", "mwa", 423),
  ("mwa/2010/8", "mwa", 164),
  ("nia/2010/1", "nia", 69),
  ("nia/2010/10", "nia", 401),
  ("nia/2010/11", "nia", 29),
  ("nia/2010/12", "nia", 52),
  ("nia/2010/13", "nia", 373),
  ("nia/2010/14", "nia", 96),
  ("nia/2010/15", "nia", 80),
  ("nia/2010/16", "nia", 78),
  ("nia/2010/2", "nia", 862),
  ("nia/2010/3", "nia", 50),
  ("nia/2010/4", "nia", 95),
  ("nia/2010/5", "nia", 2),
  ("nia/2010/6", "nia", 42),
  ("nia/2010/7", "nia", 218),
  ("nia/2010/8", "nia", 23),
  ("nia/2010/9", "nia", 40),
  ("ukcm/2010/1", "ukcm", 72),
  ("ukcm/2010/2", "ukcm", 22),
  ("ukcm/2010/3", "ukcm", 9),
  ("ukla/2010/1", "ukla", 13),
  ("ukla/2010/2", "ukla", 74),
  ("ukla/2010/3", "ukla", 74),
  ("ukla/2010/4", "ukla", 27),
  ("ukla/2010/5", "ukla", 60),
  ("ukpga/2010/1", "ukpga", 29),
  ("ukpga/2010/10", "ukpga", 303),
  ("ukpga/2010/11", "ukpga", 472),
  ("ukpga/2010/12", "ukpga", 14),
  ("ukpga/2010/13", "ukpga", 1480),
  ("ukpga/2010/14", "ukpga", 16),
  ("ukpga/2010/15", "ukpga", 4955),
  ("ukpga/2010/16", "ukpga", 24),
  ("ukpga/2010/17", "ukpga", 582),
  ("ukpga/2010/18", "ukpga", 16),
  ("ukpga/2010/19", "ukpga", 48),
  ("ukpga/2010/2", "ukpga", 30),
  ("ukpga/2010/20", "ukpga", 120),
  ("ukpga/2010/21", "ukpga", 11),
  ("ukpga/2010/22", "ukpga", 110),
  ("ukpga/2010/23", "ukpga", 261),
  ("ukpga/2010/24", "ukpga", 346),
  ("ukpga/2010/25", "ukpga", 1173),
  ("ukpga/2010/26", "ukpga", 275),
  ("ukpga/2010/27", "ukpga", 551),
  ("ukpga/2010/28", "ukpga", 310),
  ("ukpga/2010/29", "ukpga", 1374),
  ("ukpga/2010/3", "ukpga", 52),
  ("ukpga/2010/30", "ukpga", 21),
  ("ukpga/2010/31", "ukpga", 353),
  ("ukpga/2010/32", "ukpga", 386),
  ("ukpga/2010/33", "ukpga", 804),
  ("ukpga/2010/34", "ukpga", 16),
  ("ukpga/2010/35", "ukpga", 7),
  ("ukpga/2010/36", "ukpga", 21),
  ("ukpga/2010/37", "ukpga", 61),
  ("ukpga/2010/38", "ukpga", 577),
  ("ukpga/2010/39", "ukpga", 11),
  ("ukpga/2010/4", "ukpga", 13544),
  ("ukpga/2010/40", "ukpga", 204),
  ("ukpga/2010/41", "ukpga", 34),
  ("ukpga/2010/5", "ukpga", 128),
  ("ukpga/2010/6", "ukpga", 37),
  ("ukpga/2010/7", "ukpga", 58),
  ("ukpga/2010/8", "ukpga", 4942),
  ("ukpga/2010/9", "ukpga", 426)
]
example : (records.map (·.1)).Nodup := by decide +kernel
example : records.length = 91 := by decide +kernel
example : records.all (fun r => r.2.2 > 0) = true := by decide +kernel
example : (records.map (·.2.2)).sum = 54033 := by decide +kernel
example : (records.filter (·.2.1 == "ukpga")).length = 41 := by decide +kernel
example : (records.filter (·.2.1 == "ukla")).length = 5 := by decide +kernel
example : (records.filter (·.2.1 == "asp")).length = 18 := by decide +kernel
example : (records.filter (·.2.1 == "nia")).length = 16 := by decide +kernel
example : (records.filter (·.2.1 == "ukcm")).length = 3 := by decide +kernel
example : (records.filter (·.2.1 == "mwa")).length = 8 := by decide +kernel
-- asp/2010/1
example : [(((⟨2010, 1, 5, by decide +kernel⟩ : PlainDate) == ⟨2010, 1, 5, by decide +kernel⟩) == true), (((⟨2010, 1, 5, by decide +kernel⟩ : PlainDate) == ⟨2010, 1, 5, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- asp/2010/10
example : [(((⟨2010, 6, 3, by decide +kernel⟩ : PlainDate) == ⟨2010, 6, 3, by decide +kernel⟩) == true), (((⟨2010, 6, 3, by decide +kernel⟩ : PlainDate) == ⟨2010, 6, 3, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- asp/2010/11
example : [(((⟨2010, 7, 19, by decide +kernel⟩ : PlainDate) == ⟨2010, 7, 19, by decide +kernel⟩) == true), (((⟨2010, 7, 19, by decide +kernel⟩ : PlainDate) == ⟨2010, 7, 19, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- asp/2010/12
example : [(((⟨2010, 7, 27, by decide +kernel⟩ : PlainDate) == ⟨2010, 7, 27, by decide +kernel⟩) == true), (((⟨2010, 7, 27, by decide +kernel⟩ : PlainDate) == ⟨2010, 7, 27, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- asp/2010/13
example : [(((⟨2010, 8, 6, by decide +kernel⟩ : PlainDate) == ⟨2010, 8, 6, by decide +kernel⟩) == true), (((⟨2010, 8, 6, by decide +kernel⟩ : PlainDate) == ⟨2010, 8, 6, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- asp/2010/14
example : [(((⟨2010, 8, 6, by decide +kernel⟩ : PlainDate) == ⟨2010, 8, 6, by decide +kernel⟩) == true), (((⟨2010, 8, 6, by decide +kernel⟩ : PlainDate) == ⟨2010, 8, 6, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- asp/2010/15
example : [(((⟨2010, 10, 29, by decide +kernel⟩ : PlainDate) == ⟨2010, 10, 29, by decide +kernel⟩) == true), (((⟨2010, 10, 29, by decide +kernel⟩ : PlainDate) == ⟨2010, 10, 29, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- asp/2010/16
example : [(((⟨2010, 11, 9, by decide +kernel⟩ : PlainDate) == ⟨2010, 11, 9, by decide +kernel⟩) == true), (((⟨2010, 11, 9, by decide +kernel⟩ : PlainDate) == ⟨2010, 11, 9, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- asp/2010/17
example : [(((⟨2010, 12, 9, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 9, by decide +kernel⟩) == true), (((⟨2010, 12, 9, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 9, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- asp/2010/18
example : [(((⟨2010, 12, 15, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 15, by decide +kernel⟩) == true), (((⟨2010, 12, 15, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 15, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- asp/2010/2
example : [(((⟨2010, 1, 5, by decide +kernel⟩ : PlainDate) == ⟨2010, 1, 5, by decide +kernel⟩) == true), (((⟨2010, 1, 5, by decide +kernel⟩ : PlainDate) == ⟨2010, 1, 5, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- asp/2010/3
example : [(((⟨2010, 3, 3, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 3, by decide +kernel⟩) == true), (((⟨2010, 3, 3, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 3, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- asp/2010/4
example : [(((⟨2010, 3, 10, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 10, by decide +kernel⟩) == true), (((⟨2010, 3, 10, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 10, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- asp/2010/5
example : [(((⟨2010, 3, 10, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 10, by decide +kernel⟩) == true), (((⟨2010, 3, 10, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 10, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- asp/2010/6
example : [(((⟨2010, 3, 18, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 18, by decide +kernel⟩) == true), (((⟨2010, 3, 18, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 18, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- asp/2010/7
example : [(((⟨2010, 4, 9, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 9, by decide +kernel⟩) == true), (((⟨2010, 4, 9, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 9, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- asp/2010/8
example : [(((⟨2010, 4, 28, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 28, by decide +kernel⟩) == true), (((⟨2010, 4, 28, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 28, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- asp/2010/9
example : [(((⟨2010, 5, 26, by decide +kernel⟩ : PlainDate) == ⟨2010, 5, 26, by decide +kernel⟩) == true), (((⟨2010, 5, 26, by decide +kernel⟩ : PlainDate) == ⟨2010, 5, 26, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- mwa/2010/1
example : corroborated ⟨2009, 11, 10, by decide +kernel⟩ none = false := by decide +kernel
example : compare (⟨2009, 11, 10, by decide +kernel⟩ : PlainDate) ⟨2010, 2, 10, by decide +kernel⟩ ≠ .gt := by decide +kernel
example : [(((⟨2010, 2, 23, by decide +kernel⟩ : PlainDate) == ⟨2010, 2, 10, by decide +kernel⟩) == false), (((⟨2010, 2, 10, by decide +kernel⟩ : PlainDate) == ⟨2010, 2, 10, by decide +kernel⟩) == true), (((⟨2010, 2, 23, by decide +kernel⟩ : PlainDate) == ⟨2010, 2, 10, by decide +kernel⟩) == false), (((⟨2010, 2, 23, by decide +kernel⟩ : PlainDate) == ⟨2010, 2, 10, by decide +kernel⟩) == false), (((⟨2010, 2, 23, by decide +kernel⟩ : PlainDate) == ⟨2010, 2, 10, by decide +kernel⟩) == false)].all id = true := by decide +kernel
-- mwa/2010/2
example : corroborated ⟨2010, 1, 19, by decide +kernel⟩ (some ⟨2010, 1, 19, by decide +kernel⟩) = true := by decide +kernel
example : compare (⟨2010, 1, 19, by decide +kernel⟩ : PlainDate) ⟨2010, 3, 17, by decide +kernel⟩ ≠ .gt := by decide +kernel
example : [(((⟨2010, 3, 17, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 17, by decide +kernel⟩) == true), (((⟨2010, 3, 17, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 17, by decide +kernel⟩) == true), (((⟨2010, 3, 17, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 17, by decide +kernel⟩) == true), (((⟨2010, 3, 17, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 17, by decide +kernel⟩) == true), (((⟨2010, 3, 17, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 17, by decide +kernel⟩) == true), (((⟨2010, 3, 17, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 17, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- mwa/2010/3
example : corroborated ⟨2010, 3, 10, by decide +kernel⟩ (some ⟨2010, 3, 10, by decide +kernel⟩) = true := by decide +kernel
example : compare (⟨2010, 3, 10, by decide +kernel⟩ : PlainDate) ⟨2010, 5, 11, by decide +kernel⟩ ≠ .gt := by decide +kernel
example : [(((⟨2010, 6, 9, by decide +kernel⟩ : PlainDate) == ⟨2010, 5, 11, by decide +kernel⟩) == false), (((⟨2010, 5, 11, by decide +kernel⟩ : PlainDate) == ⟨2010, 5, 11, by decide +kernel⟩) == true), (((⟨2010, 6, 9, by decide +kernel⟩ : PlainDate) == ⟨2010, 5, 11, by decide +kernel⟩) == false), (((⟨2010, 6, 9, by decide +kernel⟩ : PlainDate) == ⟨2010, 5, 11, by decide +kernel⟩) == false), (((⟨2010, 6, 9, by decide +kernel⟩ : PlainDate) == ⟨2010, 5, 11, by decide +kernel⟩) == false)].all id = true := by decide +kernel
-- mwa/2010/4
example : corroborated ⟨2010, 5, 26, by decide +kernel⟩ (some ⟨2010, 5, 26, by decide +kernel⟩) = true := by decide +kernel
example : compare (⟨2010, 5, 26, by decide +kernel⟩ : PlainDate) ⟨2010, 7, 21, by decide +kernel⟩ ≠ .gt := by decide +kernel
example : [(((⟨2010, 5, 26, by decide +kernel⟩ : PlainDate) == ⟨2010, 7, 21, by decide +kernel⟩) == false), (((⟨2010, 7, 21, by decide +kernel⟩ : PlainDate) == ⟨2010, 7, 21, by decide +kernel⟩) == true), (((⟨2010, 5, 26, by decide +kernel⟩ : PlainDate) == ⟨2010, 7, 21, by decide +kernel⟩) == false), (((⟨2010, 5, 26, by decide +kernel⟩ : PlainDate) == ⟨2010, 7, 21, by decide +kernel⟩) == false), (((⟨2010, 5, 26, by decide +kernel⟩ : PlainDate) == ⟨2010, 7, 21, by decide +kernel⟩) == false)].all id = true := by decide +kernel
-- mwa/2010/5
example : corroborated ⟨2010, 9, 21, by decide +kernel⟩ (some ⟨2010, 9, 21, by decide +kernel⟩) = true := by decide +kernel
example : compare (⟨2010, 9, 21, by decide +kernel⟩ : PlainDate) ⟨2010, 11, 10, by decide +kernel⟩ ≠ .gt := by decide +kernel
example : [(((⟨2010, 9, 21, by decide +kernel⟩ : PlainDate) == ⟨2010, 11, 10, by decide +kernel⟩) == false), (((⟨2010, 11, 10, by decide +kernel⟩ : PlainDate) == ⟨2010, 11, 10, by decide +kernel⟩) == true), (((⟨2010, 9, 21, by decide +kernel⟩ : PlainDate) == ⟨2010, 11, 10, by decide +kernel⟩) == false), (((⟨2010, 9, 21, by decide +kernel⟩ : PlainDate) == ⟨2010, 11, 10, by decide +kernel⟩) == false), (((⟨2010, 9, 21, by decide +kernel⟩ : PlainDate) == ⟨2010, 11, 10, by decide +kernel⟩) == false)].all id = true := by decide +kernel
-- mwa/2010/6
example : corroborated ⟨2010, 10, 6, by decide +kernel⟩ (some ⟨2010, 10, 6, by decide +kernel⟩) = true := by decide +kernel
example : compare (⟨2010, 10, 6, by decide +kernel⟩ : PlainDate) ⟨2010, 12, 15, by decide +kernel⟩ ≠ .gt := by decide +kernel
example : [(((⟨2010, 10, 6, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 15, by decide +kernel⟩) == false), (((⟨2010, 12, 15, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 15, by decide +kernel⟩) == true), (((⟨2010, 10, 6, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 15, by decide +kernel⟩) == false), (((⟨2010, 10, 6, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 15, by decide +kernel⟩) == false), (((⟨2010, 10, 6, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 15, by decide +kernel⟩) == false)].all id = true := by decide +kernel
-- mwa/2010/7
example : corroborated ⟨2010, 11, 2, by decide +kernel⟩ (some ⟨2010, 11, 2, by decide +kernel⟩) = true := by decide +kernel
example : compare (⟨2010, 11, 2, by decide +kernel⟩ : PlainDate) ⟨2010, 12, 15, by decide +kernel⟩ ≠ .gt := by decide +kernel
example : [(((⟨2010, 11, 2, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 15, by decide +kernel⟩) == false), (((⟨2010, 12, 15, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 15, by decide +kernel⟩) == true), (((⟨2010, 11, 2, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 15, by decide +kernel⟩) == false), (((⟨2010, 11, 2, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 15, by decide +kernel⟩) == false), (((⟨2010, 11, 2, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 15, by decide +kernel⟩) == false)].all id = true := by decide +kernel
-- mwa/2010/8
example : corroborated ⟨2010, 11, 2, by decide +kernel⟩ (some ⟨2010, 11, 2, by decide +kernel⟩) = true := by decide +kernel
example : compare (⟨2010, 11, 2, by decide +kernel⟩ : PlainDate) ⟨2010, 12, 15, by decide +kernel⟩ ≠ .gt := by decide +kernel
example : [(((⟨2010, 11, 2, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 15, by decide +kernel⟩) == false), (((⟨2010, 12, 15, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 15, by decide +kernel⟩) == true), (((⟨2010, 11, 2, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 15, by decide +kernel⟩) == false), (((⟨2010, 11, 2, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 15, by decide +kernel⟩) == false), (((⟨2010, 11, 2, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 15, by decide +kernel⟩) == false)].all id = true := by decide +kernel
-- nia/2010/1
example : [(((⟨2010, 1, 22, by decide +kernel⟩ : PlainDate) == ⟨2010, 1, 22, by decide +kernel⟩) == true), (((⟨2010, 1, 22, by decide +kernel⟩ : PlainDate) == ⟨2010, 1, 22, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- nia/2010/10
example : [(((⟨2010, 6, 28, by decide +kernel⟩ : PlainDate) == ⟨2010, 6, 28, by decide +kernel⟩) == true), (((⟨2010, 6, 28, by decide +kernel⟩ : PlainDate) == ⟨2010, 6, 28, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- nia/2010/11
example : [(((⟨2010, 6, 28, by decide +kernel⟩ : PlainDate) == ⟨2010, 6, 28, by decide +kernel⟩) == true), (((⟨2010, 6, 28, by decide +kernel⟩ : PlainDate) == ⟨2010, 6, 28, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- nia/2010/12
example : [(((⟨2010, 8, 2, by decide +kernel⟩ : PlainDate) == ⟨2010, 8, 2, by decide +kernel⟩) == true), (((⟨2010, 8, 2, by decide +kernel⟩ : PlainDate) == ⟨2010, 8, 2, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- nia/2010/13
example : [(((⟨2010, 8, 13, by decide +kernel⟩ : PlainDate) == ⟨2010, 8, 13, by decide +kernel⟩) == true), (((⟨2010, 8, 13, by decide +kernel⟩ : PlainDate) == ⟨2010, 8, 13, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- nia/2010/14
example : [(((⟨2010, 8, 13, by decide +kernel⟩ : PlainDate) == ⟨2010, 8, 13, by decide +kernel⟩) == true), (((⟨2010, 8, 13, by decide +kernel⟩ : PlainDate) == ⟨2010, 8, 13, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- nia/2010/15
example : [(((⟨2010, 12, 15, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 15, by decide +kernel⟩) == true), (((⟨2010, 12, 15, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 15, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- nia/2010/16
example : [(((⟨2010, 12, 15, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 15, by decide +kernel⟩) == true), (((⟨2010, 12, 15, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 15, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- nia/2010/2
example : [(((⟨2010, 1, 22, by decide +kernel⟩ : PlainDate) == ⟨2010, 1, 22, by decide +kernel⟩) == true), (((⟨2010, 1, 22, by decide +kernel⟩ : PlainDate) == ⟨2010, 1, 22, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- nia/2010/3
example : [(((⟨2010, 2, 12, by decide +kernel⟩ : PlainDate) == ⟨2010, 2, 12, by decide +kernel⟩) == true), (((⟨2010, 2, 12, by decide +kernel⟩ : PlainDate) == ⟨2010, 2, 12, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- nia/2010/4
example : [(((⟨2010, 2, 12, by decide +kernel⟩ : PlainDate) == ⟨2010, 2, 12, by decide +kernel⟩) == true), (((⟨2010, 2, 12, by decide +kernel⟩ : PlainDate) == ⟨2010, 2, 12, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- nia/2010/5
example : [(((⟨2010, 3, 12, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 12, by decide +kernel⟩) == true), (((⟨2010, 3, 12, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 12, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- nia/2010/6
example : [(((⟨2010, 3, 12, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 12, by decide +kernel⟩) == true), (((⟨2010, 3, 12, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 12, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- nia/2010/7
example : [(((⟨2010, 3, 26, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 26, by decide +kernel⟩) == true), (((⟨2010, 3, 26, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 26, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- nia/2010/8
example : [(((⟨2010, 3, 26, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 26, by decide +kernel⟩) == true), (((⟨2010, 3, 26, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 26, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- nia/2010/9
example : [(((⟨2010, 4, 13, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 13, by decide +kernel⟩) == true), (((⟨2010, 4, 13, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 13, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukcm/2010/1
example : [(((⟨2010, 3, 18, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 18, by decide +kernel⟩) == true), (((⟨2010, 3, 18, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 18, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukcm/2010/2
example : [(((⟨2010, 3, 18, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 18, by decide +kernel⟩) == true), (((⟨2010, 3, 18, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 18, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukcm/2010/3
example : [(((⟨2010, 3, 18, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 18, by decide +kernel⟩) == true), (((⟨2010, 3, 18, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 18, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukla/2010/1
example : [(((⟨2010, 1, 21, by decide +kernel⟩ : PlainDate) == ⟨2010, 1, 21, by decide +kernel⟩) == true), (((⟨2010, 1, 21, by decide +kernel⟩ : PlainDate) == ⟨2010, 1, 21, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukla/2010/2
example : [(((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true), (((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukla/2010/3
example : [(((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true), (((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukla/2010/4
example : [(((⟨2010, 7, 27, by decide +kernel⟩ : PlainDate) == ⟨2010, 7, 27, by decide +kernel⟩) == true), (((⟨2010, 7, 27, by decide +kernel⟩ : PlainDate) == ⟨2010, 7, 27, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukla/2010/5
example : [(((⟨2010, 7, 27, by decide +kernel⟩ : PlainDate) == ⟨2010, 7, 27, by decide +kernel⟩) == true), (((⟨2010, 7, 27, by decide +kernel⟩ : PlainDate) == ⟨2010, 7, 27, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/1
example : [(((⟨2010, 1, 21, by decide +kernel⟩ : PlainDate) == ⟨2010, 1, 21, by decide +kernel⟩) == true), (((⟨2010, 1, 21, by decide +kernel⟩ : PlainDate) == ⟨2010, 1, 21, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/10
example : [(((⟨2010, 3, 25, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 25, by decide +kernel⟩) == true), (((⟨2010, 3, 25, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 25, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/11
example : [(((⟨2010, 3, 25, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 25, by decide +kernel⟩) == true), (((⟨2010, 3, 25, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 25, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/12
example : [(((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true), (((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/13
example : [(((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true), (((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/14
example : [(((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true), (((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/15
example : [(((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true), (((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/16
example : [(((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true), (((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/17
example : [(((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true), (((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/18
example : [(((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true), (((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/19
example : [(((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true), (((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/2
example : [(((⟨2010, 2, 10, by decide +kernel⟩ : PlainDate) == ⟨2010, 2, 10, by decide +kernel⟩) == true), (((⟨2010, 2, 10, by decide +kernel⟩ : PlainDate) == ⟨2010, 2, 10, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/20
example : [(((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true), (((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/21
example : [(((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true), (((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/22
example : [(((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true), (((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/23
example : [(((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true), (((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/24
example : [(((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true), (((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/25
example : [(((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true), (((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/26
example : [(((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true), (((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/27
example : [(((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true), (((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/28
example : [(((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true), (((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/29
example : [(((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true), (((⟨2010, 4, 8, by decide +kernel⟩ : PlainDate) == ⟨2010, 4, 8, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/3
example : [(((⟨2010, 2, 10, by decide +kernel⟩ : PlainDate) == ⟨2010, 2, 10, by decide +kernel⟩) == true), (((⟨2010, 2, 10, by decide +kernel⟩ : PlainDate) == ⟨2010, 2, 10, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/30
example : [(((⟨2010, 7, 29, by decide +kernel⟩ : PlainDate) == ⟨2010, 7, 29, by decide +kernel⟩) == true), (((⟨2010, 7, 29, by decide +kernel⟩ : PlainDate) == ⟨2010, 7, 29, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/31
example : [(((⟨2010, 7, 27, by decide +kernel⟩ : PlainDate) == ⟨2010, 7, 27, by decide +kernel⟩) == true), (((⟨2010, 7, 27, by decide +kernel⟩ : PlainDate) == ⟨2010, 7, 27, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/32
example : [(((⟨2010, 7, 27, by decide +kernel⟩ : PlainDate) == ⟨2010, 7, 27, by decide +kernel⟩) == true), (((⟨2010, 7, 27, by decide +kernel⟩ : PlainDate) == ⟨2010, 7, 27, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/33
example : [(((⟨2010, 12, 16, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 16, by decide +kernel⟩) == true), (((⟨2010, 12, 16, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 16, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/34
example : [(((⟨2010, 12, 16, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 16, by decide +kernel⟩) == true), (((⟨2010, 12, 16, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 16, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/35
example : [(((⟨2010, 12, 16, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 16, by decide +kernel⟩) == true), (((⟨2010, 12, 16, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 16, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/36
example : [(((⟨2010, 12, 16, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 16, by decide +kernel⟩) == true), (((⟨2010, 12, 16, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 16, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/37
example : [(((⟨2010, 12, 16, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 16, by decide +kernel⟩) == true), (((⟨2010, 12, 16, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 16, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/38
example : [(((⟨2010, 12, 16, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 16, by decide +kernel⟩) == true), (((⟨2010, 12, 16, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 16, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/39
example : [(((⟨2010, 12, 21, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 21, by decide +kernel⟩) == true), (((⟨2010, 12, 21, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 21, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/4
example : [(((⟨2010, 3, 3, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 3, by decide +kernel⟩) == true), (((⟨2010, 3, 3, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 3, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/40
example : [(((⟨2010, 12, 21, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 21, by decide +kernel⟩) == true), (((⟨2010, 12, 21, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 21, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/41
example : [(((⟨2010, 12, 21, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 21, by decide +kernel⟩) == true), (((⟨2010, 12, 21, by decide +kernel⟩ : PlainDate) == ⟨2010, 12, 21, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/5
example : [(((⟨2010, 3, 18, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 18, by decide +kernel⟩) == true), (((⟨2010, 3, 18, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 18, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/6
example : [(((⟨2010, 3, 18, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 18, by decide +kernel⟩) == true), (((⟨2010, 3, 18, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 18, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/7
example : [(((⟨2010, 3, 18, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 18, by decide +kernel⟩) == true), (((⟨2010, 3, 18, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 18, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/8
example : [(((⟨2010, 3, 18, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 18, by decide +kernel⟩) == true), (((⟨2010, 3, 18, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 18, by decide +kernel⟩) == true)].all id = true := by decide +kernel
-- ukpga/2010/9
example : [(((⟨2010, 3, 25, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 25, by decide +kernel⟩) == true), (((⟨2010, 3, 25, by decide +kernel⟩ : PlainDate) == ⟨2010, 3, 25, by decide +kernel⟩) == true)].all id = true := by decide +kernel
