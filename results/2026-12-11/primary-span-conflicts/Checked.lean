import UKLaw.Legislation.NorthernIrelandJusticeCommencement
import UKLaw.Legislation.CriminalFinancesCommencement

open Std.Time UKLaw.Legislation.NorthernIrelandJusticeCommencement
open UKLaw.CriminalFinancesCommencement UKLaw.Interpretation.ProvisionLifecycle

private def reviewedDay : StartReading → Option PlainDate
  | .wholeStarted day => some day
  | _ => none

private def auditDay : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩

-- ukpga/2013/22/schedule/8/paragraph/13 in england
example : readStart auditDay .insidePublishedExtent [⟨2013, 5, 8, by decide +kernel⟩, ⟨2013, 10, 7, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row0 : Option PlainDate := reviewedDay (readStart auditDay .insidePublishedExtent [⟨2013, 5, 8, by decide +kernel⟩, ⟨2013, 10, 7, by decide +kernel⟩] [])
example : row0 = none := by decide +kernel

-- ukpga/2013/22/schedule/8/paragraph/13 in wales
example : readStart auditDay .insidePublishedExtent [⟨2013, 5, 8, by decide +kernel⟩, ⟨2013, 10, 7, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row1 : Option PlainDate := reviewedDay (readStart auditDay .insidePublishedExtent [⟨2013, 5, 8, by decide +kernel⟩, ⟨2013, 10, 7, by decide +kernel⟩] [])
example : row1 = none := by decide +kernel

-- ukpga/2013/22/schedule/8/paragraph/13 in scotland
example : readStart auditDay .insidePublishedExtent [⟨2013, 5, 8, by decide +kernel⟩, ⟨2013, 10, 7, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row2 : Option PlainDate := reviewedDay (readStart auditDay .insidePublishedExtent [⟨2013, 5, 8, by decide +kernel⟩, ⟨2013, 10, 7, by decide +kernel⟩] [])
example : row2 = none := by decide +kernel

-- ukpga/2013/22/schedule/8/paragraph/13 in northernIreland
example : readStart auditDay .insidePublishedExtent [⟨2013, 5, 8, by decide +kernel⟩, ⟨2013, 10, 7, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row3 : Option PlainDate := reviewedDay (readStart auditDay .insidePublishedExtent [⟨2013, 5, 8, by decide +kernel⟩, ⟨2013, 10, 7, by decide +kernel⟩] [])
example : row3 = none := by decide +kernel

-- nia/2015/9/schedule/8/paragraph/1 in northernIreland
example : readStart auditDay .insidePublishedExtent [⟨2015, 7, 25, by decide +kernel⟩, ⟨2016, 10, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row4 : Option PlainDate := reviewedDay (commencement auditDay "schedule/8/paragraph/1")
example : row4 = some ⟨2015, 7, 25, by decide +kernel⟩ := by decide +kernel

-- nia/2015/9/schedule/8/paragraph/2 in northernIreland
example : readStart auditDay .insidePublishedExtent [⟨2015, 7, 25, by decide +kernel⟩, ⟨2016, 10, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row5 : Option PlainDate := reviewedDay (commencement auditDay "schedule/8/paragraph/2")
example : row5 = some ⟨2015, 7, 25, by decide +kernel⟩ := by decide +kernel

-- nia/2015/9/schedule/8/paragraph/2/a in northernIreland
example : readStart auditDay .insidePublishedExtent [⟨2015, 7, 25, by decide +kernel⟩, ⟨2016, 10, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row6 : Option PlainDate := reviewedDay (commencement auditDay "schedule/8/paragraph/2/a")
example : row6 = some ⟨2015, 7, 25, by decide +kernel⟩ := by decide +kernel

-- nia/2015/9/schedule/8/paragraph/2/b in northernIreland
example : readStart auditDay .insidePublishedExtent [⟨2015, 7, 25, by decide +kernel⟩, ⟨2016, 10, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row7 : Option PlainDate := reviewedDay (commencement auditDay "schedule/8/paragraph/2/b")
example : row7 = some ⟨2015, 7, 25, by decide +kernel⟩ := by decide +kernel

-- nia/2015/9/schedule/8/paragraph/3 in northernIreland
example : readStart auditDay .insidePublishedExtent [⟨2015, 7, 25, by decide +kernel⟩, ⟨2016, 10, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row8 : Option PlainDate := reviewedDay (commencement auditDay "schedule/8/paragraph/3")
example : row8 = some ⟨2015, 7, 25, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/14 in england
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row9 : Option PlainDate := wholeCommencement .fourteen .england
example : row9 = some ⟨2017, 10, 31, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/14 in wales
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row10 : Option PlainDate := wholeCommencement .fourteen .wales
example : row10 = some ⟨2017, 10, 31, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/14 in scotland
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row11 : Option PlainDate := wholeCommencement .fourteen .scotland
example : row11 = some ⟨2017, 10, 31, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/14 in northernIreland
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row12 : Option PlainDate := wholeCommencement .fourteen .northernIreland
example : row12 = some ⟨2021, 6, 28, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/14/1 in england
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row13 : Option PlainDate := wholeCommencement .fourteen .england
example : row13 = some ⟨2017, 10, 31, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/14/1 in wales
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row14 : Option PlainDate := wholeCommencement .fourteen .wales
example : row14 = some ⟨2017, 10, 31, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/14/1 in scotland
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row15 : Option PlainDate := wholeCommencement .fourteen .scotland
example : row15 = some ⟨2017, 10, 31, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/14/1 in northernIreland
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row16 : Option PlainDate := wholeCommencement .fourteen .northernIreland
example : row16 = some ⟨2021, 6, 28, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/14/2 in england
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row17 : Option PlainDate := wholeCommencement .fourteen .england
example : row17 = some ⟨2017, 10, 31, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/14/2 in wales
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row18 : Option PlainDate := wholeCommencement .fourteen .wales
example : row18 = some ⟨2017, 10, 31, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/14/2 in scotland
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row19 : Option PlainDate := wholeCommencement .fourteen .scotland
example : row19 = some ⟨2017, 10, 31, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/14/2 in northernIreland
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row20 : Option PlainDate := wholeCommencement .fourteen .northernIreland
example : row20 = some ⟨2021, 6, 28, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/14/3 in england
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row21 : Option PlainDate := wholeCommencement .fourteen .england
example : row21 = some ⟨2017, 10, 31, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/14/3 in wales
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row22 : Option PlainDate := wholeCommencement .fourteen .wales
example : row22 = some ⟨2017, 10, 31, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/14/3 in scotland
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row23 : Option PlainDate := wholeCommencement .fourteen .scotland
example : row23 = some ⟨2017, 10, 31, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/14/3 in northernIreland
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row24 : Option PlainDate := wholeCommencement .fourteen .northernIreland
example : row24 = some ⟨2021, 6, 28, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/14/4 in england
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row25 : Option PlainDate := wholeCommencement .fourteen .england
example : row25 = some ⟨2017, 10, 31, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/14/4 in wales
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row26 : Option PlainDate := wholeCommencement .fourteen .wales
example : row26 = some ⟨2017, 10, 31, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/14/4 in scotland
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row27 : Option PlainDate := wholeCommencement .fourteen .scotland
example : row27 = some ⟨2017, 10, 31, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/14/4 in northernIreland
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row28 : Option PlainDate := wholeCommencement .fourteen .northernIreland
example : row28 = some ⟨2021, 6, 28, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/24 in england
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row29 : Option PlainDate := wholeCommencement .twentyFour .england
example : row29 = some ⟨2017, 10, 31, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/24 in wales
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row30 : Option PlainDate := wholeCommencement .twentyFour .wales
example : row30 = some ⟨2017, 10, 31, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/24 in northernIreland
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row31 : Option PlainDate := wholeCommencement .twentyFour .northernIreland
example : row31 = some ⟨2021, 6, 28, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/6 in england
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row32 : Option PlainDate := wholeCommencement .six .england
example : row32 = some ⟨2017, 10, 31, by decide +kernel⟩ := by decide +kernel

-- ukpga/2017/22/schedule/1/paragraph/6 in wales
example : readStart auditDay .insidePublishedExtent [⟨2017, 10, 31, by decide +kernel⟩, ⟨2018, 1, 31, by decide +kernel⟩] [] = .conflictingWholeDates := by decide +kernel
private def row33 : Option PlainDate := wholeCommencement .six .wales
example : row33 = some ⟨2017, 10, 31, by decide +kernel⟩ := by decide +kernel

private def rows := [row0, row1, row2, row3, row4, row5, row6, row7, row8, row9, row10, row11, row12, row13, row14, row15, row16, row17, row18, row19, row20, row21, row22, row23, row24, row25, row26, row27, row28, row29, row30, row31, row32, row33]
theorem reviewPartition :
    rows.length = 34 ∧
    (rows.filter Option.isSome).length = 30 ∧
    (rows.filter Option.isNone).length = 4 ∧
    (rows.filter (· == some ⟨2015, 7, 25, by decide +kernel⟩)).length = 5 ∧
    (rows.filter (· == some ⟨2017, 10, 31, by decide +kernel⟩)).length = 19 ∧
    (rows.filter (· == some ⟨2021, 6, 28, by decide +kernel⟩)).length = 6 ∧
    300766 + (rows.filter Option.isSome).length = 300796 ∧
    1037369 + (rows.filter Option.isSome).length = 1037399 ∧
    300796 + 60365 + 5388 + 676314 + 1037369 = 2080232 := by decide +kernel
