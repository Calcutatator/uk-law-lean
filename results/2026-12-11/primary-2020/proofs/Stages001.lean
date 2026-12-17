import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/133/0/523/473"), (some "535/136/324/488/245/0/502"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/502", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/523/473"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/523/1"), (some "535/136/324/488/245/0/503"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/503", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/523/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/523/14"), (some "535/136/324/488/245/128/491"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"535/136/324/488/245/128/491", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/523/14"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "489/133/0/523/43"), (some "535/136/324/488/245/0/508"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/508", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/523/43"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/523/54"), (some "535/136/324/488/245/0/509"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/509", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/523/54"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/523/65"), (some "535/136/324/488/245/0/510"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/510", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/523/65"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/523/77"), (some "535/136/324/488/245/0/511"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/511", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/523/77"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/523/95"), (some "535/136/324/488/245/0/512"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/512", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/523/95"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/523/106"), (some "535/136/324/488/245/0/514"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/514", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/523/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/523/129"), (some "535/136/324/488/245/0/515"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/515", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/523/129"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/523/168/0"), (some "535/136/324/488/245/0/518"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/518", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/523/168/0", "489/133/0/523/168/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/523/168/128"), (some "535/136/324/488/245/0/518"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/518", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/523/168/0", "489/133/0/523/168/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/133/0/523/168/245"), (some "535/136/324/488/128/485"), (some ⟨2023, 3, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/128/485", ⟨2023, 3, 29, by decide +kernel⟩, ⟨["489/133/0/523/168/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 3, 29, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/523/212"), (some "535/136/324/488/245/0/519"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/519", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/523/212"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/522/0/516/434"), (some "535/136/324/488/245/0/521"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/521", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/522/0/516/434", "489/133/0/522/0/516/445", "489/133/0/522/0/516/461"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/522/0/516/445"), (some "535/136/324/488/245/0/521"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/521", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/522/0/516/434", "489/133/0/522/0/516/445", "489/133/0/522/0/516/461"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/522/0/516/461"), (some "535/136/324/488/245/0/521"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/521", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/522/0/516/434", "489/133/0/522/0/516/445", "489/133/0/522/0/516/461"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/522/128/516/0"), (some "535/136/324/488/128/491"), (some ⟨2023, 3, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/128/491", ⟨2023, 3, 29, by decide +kernel⟩, ⟨["489/133/0/522/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 3, 29, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/522/245/516/0"), (some "535/136/324/488/245/0/525"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/525", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/522/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/522/245/516/128"), (some "535/136/324/488/245/0/525"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/525", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/522/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/522/245/516/245"), (some "535/136/324/488/245/0/525"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/525", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/522/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/522/245/516/356"), (some "535/136/324/488/245/0/525"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/525", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/522/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/522/245/516/417"), (some "535/136/324/488/245/0/525"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/525", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/522/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/522/245/516/434"), (some "535/136/324/488/245/0/525"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/525", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/522/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/133/0/522/245/516/445"), (some "535/136/324/488/245/0/525"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/525", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/522/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/522/245/516/461"), (some "535/136/324/488/245/0/525"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/525", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/522/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/522/245/516/473"), (some "535/136/324/488/245/0/525"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/525", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/522/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/522/245/516/1"), (some "535/136/324/488/245/0/525"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/525", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/522/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/522/245/516/14"), (some "535/136/324/488/245/0/525"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/525", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/522/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/522/245/516/27"), (some "535/136/324/488/245/0/525"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/525", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/522/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/522/245/516/43"), (some "535/136/324/488/245/0/525"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/525", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/522/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/522/245/516/54"), (some "535/136/324/488/245/0/525"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/525", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/522/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/522/245/516/65"), (some "535/136/324/488/245/0/525"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/525", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/522/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/522/245/516/77"), (some "535/136/324/488/245/0/525"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/525", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/522/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/522/245/516/95"), (some "535/136/324/488/245/0/525"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/525", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/522/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/522/245/516/106"), (some "535/136/324/488/245/0/525"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/324/488/245/0/525", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["489/133/0/522/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 4, 1, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/133/0/523/356"), (some "535/136/200/488/128/0/485"), (some ⟨2023, 3, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "489/133/0/523/14"), (some "535/136/200/488/128/0/491"), (some ⟨2023, 3, 7, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "489/133/0/523/190"), (some "535/136/200/488/128/128/485"), (some ⟨2023, 3, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/200/488/128/128/485", ⟨2023, 3, 7, by decide +kernel⟩, ⟨["489/133/0/523/190"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 3, 7, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/523/223"), (some "535/136/200/488/128/128/491"), (some ⟨2023, 3, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/136/200/488/128/128/491", ⟨2023, 3, 7, by decide +kernel⟩, ⟨["489/133/0/523/223"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 3, 7, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/523/0"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/128"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/245"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/356"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/417"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/434"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/445"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/461"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/133/0/523/473"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/1"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/14"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/27"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/43"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/54"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/65"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/77"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/95"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/106"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/117"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/129"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/133/0/523/146"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/157"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/168"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/179"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/190"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/201"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/212"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/223"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/523/234"), (some "489/133/0/523/234/0"), (some ⟨2020, 6, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/0/523/234/0", ⟨2020, 6, 2, by decide +kernel⟩, ⟨["489/133/0/523/234", "489/133/0/523/246"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 6, 2, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/523/246"), (some "489/133/0/523/234/0"), (some ⟨2020, 6, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/0/523/234/0", ⟨2020, 6, 2, by decide +kernel⟩, ⟨["489/133/0/523/234", "489/133/0/523/246"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 6, 2, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/522/0/516/0"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/0/516/128"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/133/0/522/0/516/245"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/0/516/356"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/0/516/417"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/0/516/434"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/0/516/445"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/0/516/461"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/0/516/473"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/0/516/1"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/0/516/14"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/0/516/27"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/0/516/43"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/0/516/54"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/133/0/522/0/516/65"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/0/516/77"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/0/516/95"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/0/516/106"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/0/516/117"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/0/516/129"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/0/516/146"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/0/516/157"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/0/516/168"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/0/516/179"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/0/516/190"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/128/516/0"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
