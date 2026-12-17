import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/456/84"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/85"), (some "468/155/261/425/150/431"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/85"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/86"), (some "468/155/261/425/150/431"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/86"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/87"), (some "468/155/261/425/150/431"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/87"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/88"), (some "468/155/261/425/150/431"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/88"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/89"), (some "468/155/261/425/150/431"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/89"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/90"), (some "468/155/261/425/150/431"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/456/90"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/92"), (some "468/155/261/425/150/431"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/92"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/93"), (some "468/155/261/425/150/431"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/93"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/94"), (some "468/155/261/425/150/431"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/94"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/95"), (some "468/155/261/425/150/431"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/95"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/96"), (some "468/155/261/425/150/431"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/96"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/97"), (some "468/155/261/425/150/431"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/456/97"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/98"), (some "468/155/261/425/150/431"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/98"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/99"), (some "468/155/261/425/150/431"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/99"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/100"), (some "468/155/261/425/150/431"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/100"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/101"), (some "468/155/261/425/150/431"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/101"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/103"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/103/0"), (some "468/155/261/425/150/431"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/103/150"), (some "468/155/261/425/150/431"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/456/103/256"), (some "468/155/261/425/150/431"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/103/293"), (some "468/155/261/425/150/431"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/103/312"), (some "468/164/285/425/150"), (some ⟨2025, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"468/164/285/425/150", ⟨2025, 3, 31, by decide +kernel⟩, ⟨["424/154/150/456/103/312"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2025, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "424/154/150/456/104"), (some "468/155/261/425/150/431"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/104"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/105"), (some "468/155/261/425/150/431"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/105"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/106"), (some "468/155/261/425/150/431"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/106"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/107"), (some "468/155/261/425/150/431"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/107"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/108"), (some "468/155/261/425/150/432"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"468/155/261/425/150/432", ⟨2017, 4, 3, by decide +kernel⟩, ⟨["424/154/150/450/353", "424/154/150/456/108", "424/154/150/456/109", "424/154/150/456/110", "424/154/150/456/111", "424/154/150/456/112", "424/154/150/456/114", "424/154/150/456/115", "424/154/150/456/116", "424/154/150/456/117"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/456/108"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/109"), (some "468/155/261/425/150/432"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"468/155/261/425/150/432", ⟨2017, 4, 3, by decide +kernel⟩, ⟨["424/154/150/450/353", "424/154/150/456/108", "424/154/150/456/109", "424/154/150/456/110", "424/154/150/456/111", "424/154/150/456/112", "424/154/150/456/114", "424/154/150/456/115", "424/154/150/456/116", "424/154/150/456/117"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/150/456/109"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/110"), (some "468/155/261/425/150/432"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"468/155/261/425/150/432", ⟨2017, 4, 3, by decide +kernel⟩, ⟨["424/154/150/450/353", "424/154/150/456/108", "424/154/150/456/109", "424/154/150/456/110", "424/154/150/456/111", "424/154/150/456/112", "424/154/150/456/114", "424/154/150/456/115", "424/154/150/456/116", "424/154/150/456/117"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/150/456/110"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/111"), (some "468/155/261/425/150/432"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"468/155/261/425/150/432", ⟨2017, 4, 3, by decide +kernel⟩, ⟨["424/154/150/450/353", "424/154/150/456/108", "424/154/150/456/109", "424/154/150/456/110", "424/154/150/456/111", "424/154/150/456/112", "424/154/150/456/114", "424/154/150/456/115", "424/154/150/456/116", "424/154/150/456/117"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/150/456/111"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/112"), (some "468/155/261/425/150/432"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"468/155/261/425/150/432", ⟨2017, 4, 3, by decide +kernel⟩, ⟨["424/154/150/450/353", "424/154/150/456/108", "424/154/150/456/109", "424/154/150/456/110", "424/154/150/456/111", "424/154/150/456/112", "424/154/150/456/114", "424/154/150/456/115", "424/154/150/456/116", "424/154/150/456/117"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/150/456/112"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/114"), (some "468/155/261/425/150/432"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"468/155/261/425/150/432", ⟨2017, 4, 3, by decide +kernel⟩, ⟨["424/154/150/450/353", "424/154/150/456/108", "424/154/150/456/109", "424/154/150/456/110", "424/154/150/456/111", "424/154/150/456/112", "424/154/150/456/114", "424/154/150/456/115", "424/154/150/456/116", "424/154/150/456/117"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/150/456/114"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/115"), (some "468/155/261/425/150/432"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"468/155/261/425/150/432", ⟨2017, 4, 3, by decide +kernel⟩, ⟨["424/154/150/450/353", "424/154/150/456/108", "424/154/150/456/109", "424/154/150/456/110", "424/154/150/456/111", "424/154/150/456/112", "424/154/150/456/114", "424/154/150/456/115", "424/154/150/456/116", "424/154/150/456/117"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/456/115"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/116"), (some "468/155/261/425/150/432"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"468/155/261/425/150/432", ⟨2017, 4, 3, by decide +kernel⟩, ⟨["424/154/150/450/353", "424/154/150/456/108", "424/154/150/456/109", "424/154/150/456/110", "424/154/150/456/111", "424/154/150/456/112", "424/154/150/456/114", "424/154/150/456/115", "424/154/150/456/116", "424/154/150/456/117"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/150/456/116"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/117"), (some "468/155/261/425/150/432"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"468/155/261/425/150/432", ⟨2017, 4, 3, by decide +kernel⟩, ⟨["424/154/150/450/353", "424/154/150/456/108", "424/154/150/456/109", "424/154/150/456/110", "424/154/150/456/111", "424/154/150/456/112", "424/154/150/456/114", "424/154/150/456/115", "424/154/150/456/116", "424/154/150/456/117"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/150/456/117"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/118"), (some "468/155/261/425/150/433"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"468/155/261/425/150/433", ⟨2017, 4, 3, by decide +kernel⟩, ⟨["424/154/150/450/372", "424/154/150/456/118", "424/154/150/456/120"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/150/456/118"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/120"), (some "468/155/261/425/150/433"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"468/155/261/425/150/433", ⟨2017, 4, 3, by decide +kernel⟩, ⟨["424/154/150/450/372", "424/154/150/456/118", "424/154/150/456/120"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/150/456/120"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/121"), (some "468/155/261/425/150/434"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"468/155/261/425/150/434", ⟨2017, 4, 3, by decide +kernel⟩, ⟨["424/154/150/450/396", "424/154/150/456/121", "424/154/150/456/122", "424/154/150/456/124", "424/154/150/456/125", "424/154/150/456/127", "424/154/150/456/128", "424/154/150/456/129"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/150/456/121"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/122"), (some "468/155/261/425/150/434"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"468/155/261/425/150/434", ⟨2017, 4, 3, by decide +kernel⟩, ⟨["424/154/150/450/396", "424/154/150/456/121", "424/154/150/456/122", "424/154/150/456/124", "424/154/150/456/125", "424/154/150/456/127", "424/154/150/456/128", "424/154/150/456/129"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/456/122"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/124"), (some "468/155/261/425/150/434"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"468/155/261/425/150/434", ⟨2017, 4, 3, by decide +kernel⟩, ⟨["424/154/150/450/396", "424/154/150/456/121", "424/154/150/456/122", "424/154/150/456/124", "424/154/150/456/125", "424/154/150/456/127", "424/154/150/456/128", "424/154/150/456/129"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/150/456/124"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/125"), (some "468/155/261/425/150/434"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"468/155/261/425/150/434", ⟨2017, 4, 3, by decide +kernel⟩, ⟨["424/154/150/450/396", "424/154/150/456/121", "424/154/150/456/122", "424/154/150/456/124", "424/154/150/456/125", "424/154/150/456/127", "424/154/150/456/128", "424/154/150/456/129"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/150/456/125"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/127"), (some "468/155/261/425/150/434"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"468/155/261/425/150/434", ⟨2017, 4, 3, by decide +kernel⟩, ⟨["424/154/150/450/396", "424/154/150/456/121", "424/154/150/456/122", "424/154/150/456/124", "424/154/150/456/125", "424/154/150/456/127", "424/154/150/456/128", "424/154/150/456/129"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/150/456/127"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/128"), (some "468/155/261/425/150/434"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"468/155/261/425/150/434", ⟨2017, 4, 3, by decide +kernel⟩, ⟨["424/154/150/450/396", "424/154/150/456/121", "424/154/150/456/122", "424/154/150/456/124", "424/154/150/456/125", "424/154/150/456/127", "424/154/150/456/128", "424/154/150/456/129"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/150/456/128"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/129"), (some "468/155/261/425/150/434"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"468/155/261/425/150/434", ⟨2017, 4, 3, by decide +kernel⟩, ⟨["424/154/150/450/396", "424/154/150/456/121", "424/154/150/456/122", "424/154/150/456/124", "424/154/150/456/125", "424/154/150/456/127", "424/154/150/456/128", "424/154/150/456/129"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/150/456/129"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/130"), (some "468/155/261/425/150/435"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"468/155/261/425/150/435", ⟨2017, 4, 3, by decide +kernel⟩, ⟨["424/154/150/450/1", "424/154/150/456/130", "424/154/150/456/131"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/150/456/130"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/131"), (some "468/155/261/425/150/435"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"468/155/261/425/150/435", ⟨2017, 4, 3, by decide +kernel⟩, ⟨["424/154/150/450/1", "424/154/150/456/130", "424/154/150/456/131"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/150/456/131"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/132"), none, (some ⟨2019, 4, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/132"), none, (some ⟨2018, 4, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/132"), (some "468/155/261/425/150/440"), (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/132"), (some "468/154/307/425/150"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/132"), (some "468/154/307/425/256"), (some ⟨2016, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/150/456/132"), (some "424/154/150/456/136/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/150/456/133"), (some "424/154/150/456/136/150"), (some ⟨2016, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/150/456/136/150", ⟨2016, 1, 19, by decide +kernel⟩, ⟨["424/154/150/456/136", "424/154/150/456/133", "424/154/150/456/135", "424/154/150/456/137", "424/154/150/456/139"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 19, by decide +kernel⟩], 1),
  (⟨(some "424/154/150/456/135"), (some "424/154/150/456/136/150"), (some ⟨2016, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/150/456/136/150", ⟨2016, 1, 19, by decide +kernel⟩, ⟨["424/154/150/456/136", "424/154/150/456/133", "424/154/150/456/135", "424/154/150/456/137", "424/154/150/456/139"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 19, by decide +kernel⟩], 1),
  (⟨(some "424/154/150/456/136"), (some "424/154/150/456/136/150"), (some ⟨2016, 1, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/150/456/136/150", ⟨2016, 1, 19, by decide +kernel⟩, ⟨["424/154/150/456/136", "424/154/150/456/133", "424/154/150/456/135", "424/154/150/456/137", "424/154/150/456/139"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 1, 19, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
