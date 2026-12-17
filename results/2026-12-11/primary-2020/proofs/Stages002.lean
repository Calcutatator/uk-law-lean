import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/133/0/522/245/516/0"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/245/516/128"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/245/516/245"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/245/516/356"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/245/516/417"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/245/516/434"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/245/516/445"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/245/516/461"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/245/516/473"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/245/516/1"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/245/516/14"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/245/516/27"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/133/0/522/245/516/43"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/245/516/54"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/245/516/65"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/245/516/77"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/245/516/95"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/245/516/106"), (some "489/133/0/523/234/128"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "489/133/0/522/0/516/157"), (some "535/135/484/488/128"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/135/484/488/128", ⟨2022, 10, 1, by decide +kernel⟩, ⟨["489/133/0/522/0/516/157"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/523/27"), (some "535/135/144/488/245/485"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/135/144/488/245/485", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["489/133/0/523/27"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/523/117/0"), (some "535/135/144/488/245/491"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/135/144/488/245/491", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["489/133/0/523/117/0", "489/133/0/523/117/128", "489/133/0/523/117/417"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/523/117/128"), (some "535/135/144/488/245/491"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/135/144/488/245/491", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["489/133/0/523/117/0", "489/133/0/523/117/128", "489/133/0/523/117/417"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/523/117/417"), (some "535/135/144/488/245/491"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/135/144/488/245/491", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["489/133/0/523/117/0", "489/133/0/523/117/128", "489/133/0/523/117/417"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/523/146"), (some "535/135/144/488/245/493"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/135/144/488/245/493", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["489/133/0/523/146"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 1, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/133/0/523/157"), (some "535/135/144/488/245/495"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/135/144/488/245/495", ⟨2022, 4, 1, by decide +kernel⟩, ⟨["489/133/0/523/157"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/523/179"), (some "535/135/144/488/128/485"), (some ⟨2022, 3, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/135/144/488/128/485", ⟨2022, 3, 8, by decide +kernel⟩, ⟨["489/133/0/523/179"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/523/201"), (some "535/135/144/488/128/491"), (some ⟨2022, 3, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"535/135/144/488/128/491", ⟨2022, 3, 8, by decide +kernel⟩, ⟨["489/133/0/523/201"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 8, by decide +kernel⟩], 1),
  (⟨(some "489/133/0/522/0/516/0"), (some "535/135/144/488/245/497"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "489/133/0/522/0/516/128"), (some "535/135/144/488/245/497"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "489/133/0/522/0/516/245"), (some "535/135/144/488/245/497"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "489/133/0/522/0/516/356"), (some "535/135/144/488/245/497"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "489/133/0/522/0/516/417"), (some "535/135/144/488/245/497"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "489/133/0/522/0/516/473"), (some "535/135/144/488/245/497"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "489/133/0/522/0/516/1"), (some "535/135/144/488/245/497"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "489/133/0/522/0/516/14"), (some "535/135/144/488/245/497"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "489/133/0/522/0/516/27"), (some "535/135/144/488/245/497"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/133/0/522/0/516/43"), (some "535/135/144/488/245/497"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "489/133/0/522/0/516/54"), (some "535/135/144/488/245/497"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "489/133/0/522/0/516/65"), (some "535/135/144/488/245/497"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "489/133/0/522/0/516/77"), (some "535/135/144/488/245/497"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "489/133/0/522/0/516/95"), (some "535/135/144/488/245/497"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "489/133/0/522/0/516/106"), (some "535/135/144/488/245/497"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "489/133/0/522/0/516/117"), (some "535/135/144/488/245/497"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "489/133/0/522/0/516/129"), (some "535/135/144/488/245/497"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "489/133/0/522/0/516/146"), (some "535/135/144/488/245/497"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "489/133/0/522/0/516/168"), (some "535/135/144/488/245/497"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "489/133/0/522/0/516/179"), (some "535/135/144/488/245/497"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "489/133/0/522/0/516/190"), (some "535/135/144/488/245/497"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/133/128/523/0"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/128/523/128"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/128/523/245"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/128/523/356"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/128/523/417"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/128/523/434"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/128/523/445"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/128/523/461"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/128/523/473"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/128/523/1"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/128/523/14"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/128/523/27"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/133/128/523/43"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/128/522/516/0"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/128/522/516/128"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/128/522/516/245"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/128/522/516/356"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/128/522/516/417"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/128/522/516/434"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/128/522/516/445"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/128/522/516/461"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/128/522/516/473"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/128/522/516/1"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/128/522/516/14"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/133/128/522/516/27"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "489/133/128/522/516/43"), (some "489/133/128/523/27"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"489/133/128/523/27", ⟨2020, 12, 1, by decide +kernel⟩, ⟨["489/133/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 1, by decide +kernel⟩], 1),
  (⟨(some "490/133/0/523/128"), none, (some ⟨2020, 7, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/0/523/245"), none, (some ⟨2020, 7, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/0/523/356"), none, (some ⟨2020, 7, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/0/523/0"), none, (some ⟨2020, 3, 9, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/0/523/417"), none, (some ⟨2020, 3, 9, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/0/523/434"), none, (some ⟨2020, 3, 9, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/0/523/445"), none, (some ⟨2020, 3, 9, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/0/523/461"), none, (some ⟨2020, 3, 9, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/0/523/27"), none, (some ⟨2020, 3, 9, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/0/523/43"), none, (some ⟨2020, 3, 9, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/0/523/54"), none, (some ⟨2020, 3, 9, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/0/523/201"), none, (some ⟨2020, 3, 9, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/0/523/234"), none, (some ⟨2020, 3, 9, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/245/523/0"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/128"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/245"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/356"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/417"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/434"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/445"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/461"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "490/133/245/523/473"), (some "524/133/215/520/128"), (some ⟨2020, 9, 16, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/215/520/128", ⟨2020, 9, 16, by decide +kernel⟩, ⟨["490/133/245"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
