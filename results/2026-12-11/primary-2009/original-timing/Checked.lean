import UKLaw.Legislation.OriginalTiming2009
open Std.Time UKLaw.Legislation.OriginalTiming2009
set_option maxHeartbeats 0
set_option maxRecDepth 8192

private def ecclesiastical : List (MeasureSubject × Position × Nat) := [
  (.first (.firstSchedule 1), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 11),
  (.first (.firstSchedule 2), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 8),
  (.first (.secondSchedule 1), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 1),
  (.first (.secondSchedule 10), .unresolved, 1),
  (.first (.secondSchedule 11), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 1),
  (.first (.secondSchedule 12), .unresolved, 1),
  (.first (.secondSchedule 13), .unresolved, 1),
  (.first (.secondSchedule 14), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 1),
  (.first (.secondSchedule 15), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 1),
  (.first (.secondSchedule 16), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 3),
  (.first (.secondSchedule 17), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 3),
  (.first (.secondSchedule 18), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 1),
  (.first (.secondSchedule 19), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 1),
  (.first (.secondSchedule 2), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 1),
  (.first (.secondSchedule 20), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 1),
  (.first (.secondSchedule 21), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 3),
  (.first (.secondSchedule 22), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 1),
  (.first (.secondSchedule 3), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 4),
  (.first (.secondSchedule 4), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 6),
  (.first (.secondSchedule 5), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 3),
  (.first (.secondSchedule 6), .unresolved, 1),
  (.first (.secondSchedule 7), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 1),
  (.first (.secondSchedule 8), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 1),
  (.first (.secondSchedule 9), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 1),
  (.first (.sectionNo 1), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 19),
  (.first (.sectionNo 10), .exactStart ⟨2009, 7, 1, by decide +kernel⟩, 1),
  (.first (.sectionNo 12), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 1),
  (.first (.sectionNo 13), .exactStart ⟨2009, 7, 1, by decide +kernel⟩, 4),
  (.first (.sectionNo 2), .exactStart ⟨2009, 7, 1, by decide +kernel⟩, 22),
  (.first (.sectionNo 3), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 17),
  (.first (.sectionNo 4), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 12),
  (.first (.sectionNo 5), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 3),
  (.first (.sectionNo 6), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 5),
  (.first (.sectionNo 7), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 25),
  (.first (.sectionNo 8), .exactStart ⟨2009, 11, 24, by decide +kernel⟩, 8),
  (.first (.sectionNo 9), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 10),
  (.first (.subsection11 1), .exactStart ⟨2010, 9, 27, by decide +kernel⟩, 3),
  (.first (.subsection11 2), .exactStart ⟨2010, 9, 27, by decide +kernel⟩, 1),
  (.first (.subsection11 3), .exactStart ⟨2010, 9, 27, by decide +kernel⟩, 1),
  (.first (.subsection11 4), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 1),
  (.first (.subsection11 5), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 1),
  (.first (.subsection11 6), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 3),
  (.first (.subsection11 7), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 1),
  (.first (.subsection11 8), .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 1),
  (.first .thirdSchedule, .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 1),
  (.pensions, .exactStart ⟨2009, 4, 2, by decide +kernel⟩, 6),
  (.scheduleOne, .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 1),
  (.scheduleTwo, .unresolved, 1),
  (.sectionEleven, .startedBy ⟨2011, 1, 31, by decide +kernel⟩, 1)
]
example : ecclesiastical.all (fun (s, r, n) =>
  n > 0 && decide (measure s = r)) = true := by decide +kernel
example : (ecclesiastical.map (fun x => x.2.2)).sum = 206 := by decide +kernel
example : (List.range 101).filter neverOperative = [71,99] := by decide +kernel

private def annual : List (Counts × Nat × Nat × Counts × Nat) := [
  -- asp/2009/1
  (⟨799, 5, 0, 0⟩, 0, 0, ⟨799, 5, 0, 0⟩, 804),
  -- asp/2009/10
  (⟨4, 19, 0, 0⟩, 0, 0, ⟨4, 19, 0, 0⟩, 23),
  -- asp/2009/11
  (⟨7, 0, 0, 0⟩, 0, 0, ⟨7, 0, 0, 0⟩, 7),
  -- asp/2009/12
  (⟨1085, 0, 0, 210⟩, 0, 0, ⟨1085, 0, 0, 210⟩, 1295),
  -- asp/2009/2
  (⟨60, 0, 0, 0⟩, 0, 0, ⟨60, 0, 0, 0⟩, 60),
  -- asp/2009/3
  (⟨176, 0, 0, 0⟩, 0, 0, ⟨176, 0, 0, 0⟩, 176),
  -- asp/2009/4
  (⟨28, 1, 0, 0⟩, 0, 0, ⟨28, 1, 0, 0⟩, 29),
  -- asp/2009/5
  (⟨63, 0, 0, 34⟩, 0, 0, ⟨63, 0, 0, 34⟩, 97),
  -- asp/2009/6
  (⟨1010, 167, 0, 64⟩, 0, 0, ⟨1010, 167, 0, 64⟩, 1241),
  -- asp/2009/7
  (⟨20, 82, 0, 0⟩, 0, 0, ⟨20, 82, 0, 0⟩, 102),
  -- asp/2009/8
  (⟨4, 0, 0, 44⟩, 0, 0, ⟨4, 0, 0, 44⟩, 48),
  -- asp/2009/9
  (⟨35, 744, 0, 0⟩, 0, 0, ⟨35, 744, 0, 0⟩, 779),
  -- mwa/2009/1
  (⟨207, 8, 0, 0⟩, 0, 0, ⟨207, 8, 0, 0⟩, 215),
  -- mwa/2009/2
  (⟨344, 339, 0, 0⟩, 0, 0, ⟨344, 339, 0, 0⟩, 683),
  -- mwa/2009/3
  (⟨74, 0, 0, 0⟩, 0, 0, ⟨74, 0, 0, 0⟩, 74),
  -- mwa/2009/4
  (⟨71, 0, 0, 128⟩, 0, 0, ⟨71, 0, 0, 128⟩, 199),
  -- mwa/2009/5
  (⟨135, 0, 0, 48⟩, 0, 0, ⟨135, 0, 0, 48⟩, 183),
  -- nia/2009/1
  (⟨133, 918, 0, 0⟩, 0, 0, ⟨133, 918, 0, 0⟩, 1051),
  -- nia/2009/2
  (⟨53, 0, 0, 0⟩, 0, 0, ⟨53, 0, 0, 0⟩, 53),
  -- nia/2009/3
  (⟨183, 2, 0, 0⟩, 0, 0, ⟨183, 2, 0, 0⟩, 185),
  -- nia/2009/4
  (⟨62, 1, 0, 2⟩, 0, 0, ⟨62, 1, 0, 2⟩, 65),
  -- nia/2009/5
  (⟨42, 0, 0, 0⟩, 0, 0, ⟨42, 0, 0, 0⟩, 42),
  -- nia/2009/6
  (⟨54, 148, 0, 0⟩, 0, 0, ⟨54, 148, 0, 0⟩, 202),
  -- nia/2009/7
  (⟨25, 0, 0, 0⟩, 0, 0, ⟨25, 0, 0, 0⟩, 25),
  -- nia/2009/8
  (⟨105, 2, 0, 6⟩, 0, 0, ⟨105, 2, 0, 6⟩, 113),
  -- nia/2009/9
  (⟨34, 0, 0, 0⟩, 0, 0, ⟨34, 0, 0, 0⟩, 34),
  -- ukcm/2009/1
  (⟨40, 155, 0, 5⟩, 0, 0, ⟨40, 155, 0, 5⟩, 200),
  -- ukcm/2009/2
  (⟨6, 0, 0, 0⟩, 0, 0, ⟨6, 0, 0, 0⟩, 6),
  -- ukla/2009/1
  (⟨379, 0, 0, 189⟩, 0, 0, ⟨379, 0, 0, 189⟩, 568),
  -- ukpga/2009/1
  (⟨174, 2465, 0, 7⟩, 0, 0, ⟨174, 2465, 0, 7⟩, 2646),
  -- ukpga/2009/10
  (⟨4725, 431, 0, 484⟩, 0, 0, ⟨4725, 431, 0, 484⟩, 5640),
  -- ukpga/2009/11
  (⟨682, 0, 0, 31⟩, 0, 0, ⟨682, 0, 0, 31⟩, 713),
  -- ukpga/2009/12
  (⟨252, 2, 0, 298⟩, 0, 0, ⟨252, 2, 0, 298⟩, 552),
  -- ukpga/2009/13
  (⟨296, 0, 0, 123⟩, 0, 0, ⟨296, 0, 0, 123⟩, 419),
  -- ukpga/2009/14
  (⟨5, 0, 0, 0⟩, 0, 0, ⟨5, 0, 0, 0⟩, 5),
  -- ukpga/2009/15
  (⟨50, 0, 0, 0⟩, 0, 0, ⟨50, 0, 0, 0⟩, 50),
  -- ukpga/2009/16
  (⟨27, 0, 0, 0⟩, 0, 0, ⟨27, 0, 0, 0⟩, 27),
  -- ukpga/2009/17
  (⟨26, 3, 0, 11⟩, 0, 0, ⟨26, 3, 0, 11⟩, 40),
  -- ukpga/2009/18
  (⟨152, 0, 0, 0⟩, 0, 0, ⟨152, 0, 0, 0⟩, 152),
  -- ukpga/2009/19
  (⟨46, 0, 0, 0⟩, 0, 0, ⟨46, 0, 0, 0⟩, 46),
  -- ukpga/2009/2
  (⟨157, 0, 0, 0⟩, 0, 0, ⟨157, 0, 0, 0⟩, 157),
  -- ukpga/2009/20
  (⟨379, 34, 0, 1984⟩, 1410, 1, ⟨1789, 35, 0, 573⟩, 2397),
  -- ukpga/2009/21
  (⟨80, 0, 0, 383⟩, 269, 38, ⟨349, 38, 0, 76⟩, 463),
  -- ukpga/2009/22
  (⟨108, 0, 0, 3243⟩, 2433, 133, ⟨2541, 133, 0, 677⟩, 3351),
  -- ukpga/2009/23
  (⟨174, 780, 0, 4167⟩, 1374, 2126, ⟨1548, 2906, 0, 667⟩, 5121),
  -- ukpga/2009/24
  (⟨323, 0, 0, 504⟩, 28, 94, ⟨351, 94, 0, 382⟩, 827),
  -- ukpga/2009/25
  (⟨497, 0, 0, 2823⟩, 1880, 39, ⟨2377, 39, 0, 904⟩, 3320),
  -- ukpga/2009/26
  (⟨172, 0, 0, 1087⟩, 562, 72, ⟨734, 72, 0, 453⟩, 1259),
  -- ukpga/2009/27
  (⟨5, 0, 0, 0⟩, 0, 0, ⟨5, 0, 0, 0⟩, 5),
  -- ukpga/2009/3
  (⟨62, 357, 0, 0⟩, 0, 0, ⟨62, 357, 0, 0⟩, 419),
  -- ukpga/2009/4
  (⟨14978, 0, 14, 5⟩, 0, 0, ⟨14978, 0, 14, 5⟩, 14997),
  -- ukpga/2009/5
  (⟨10, 0, 0, 0⟩, 0, 0, ⟨10, 0, 0, 0⟩, 10),
  -- ukpga/2009/6
  (⟨25, 0, 0, 1⟩, 0, 0, ⟨25, 0, 0, 1⟩, 26),
  -- ukpga/2009/7
  (⟨45, 0, 0, 531⟩, 0, 0, ⟨45, 0, 0, 531⟩, 576),
  -- ukpga/2009/8
  (⟨12, 0, 0, 266⟩, 0, 0, ⟨12, 0, 0, 266⟩, 278),
  -- ukpga/2009/9
  (⟨21, 0, 0, 0⟩, 0, 0, ⟨21, 0, 0, 0⟩, 21)
]
example : annual.length = 56 := by decide +kernel
example : annual.all (fun (initial, e, b, final, n) =>
  decide (initial.resolve e b = some final ∧ initial.total = n ∧ final.total = n)) = true := by decide +kernel
private def total : Counts := annual.foldl (fun c (_, _, _, row, _) => c.add row) ⟨0,0,0,0⟩
example : total = ⟨36677, 9166, 14, 6219⟩ := by decide +kernel
example : total.total = 52076 := by decide +kernel
