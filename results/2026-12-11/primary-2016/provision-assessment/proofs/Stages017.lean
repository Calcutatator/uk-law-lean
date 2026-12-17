import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/256/456/385"), (some "424/154/256/456/393/150/432"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/256/456/393/150/432", ⟨2016, 5, 21, by decide +kernel⟩, ⟨["424/154/256/456/385"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 5, 21, by decide +kernel⟩], 1),
  (⟨(some "424/154/256/456/387"), (some "424/154/256/456/393/150/433"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/256/456/393/150/433", ⟨2016, 5, 21, by decide +kernel⟩, ⟨["424/154/256/456/387"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 5, 21, by decide +kernel⟩], 1),
  (⟨(some "424/154/256/456/390"), (some "424/154/256/456/393/0"), (some ⟨2016, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/256/456/393/0", ⟨2016, 3, 21, by decide +kernel⟩, ⟨["424/154/256/450/372", "424/154/256/456/390", "424/154/256/456/393", "424/154/256/456/394"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "424/154/256/456/393"), (some "424/154/256/456/393/0"), (some ⟨2016, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/256/456/393/0", ⟨2016, 3, 21, by decide +kernel⟩, ⟨["424/154/256/450/372", "424/154/256/456/390", "424/154/256/456/393", "424/154/256/456/394"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "424/154/256/456/394"), (some "424/154/256/456/393/0"), (some ⟨2016, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/256/456/393/0", ⟨2016, 3, 21, by decide +kernel⟩, ⟨["424/154/256/450/372", "424/154/256/456/390", "424/154/256/456/393", "424/154/256/456/394"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 3, 21, by decide +kernel⟩], 1),
  (⟨(some "424/154/256/455/0/449/0"), (some "424/154/256/456/393/256/422"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/0/449/150"), (some "424/154/256/456/393/256/422"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/0/449/256"), (some "424/154/256/456/393/256/422"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/0/449/293"), (some "424/154/256/456/393/256/422"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/0/449/312"), (some "424/154/256/456/393/256/422"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/0/449/332"), (some "424/154/256/456/393/256/422"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/0/449/353"), (some "424/154/256/456/393/256/422"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/256/455/0/449/372"), (some "424/154/256/456/393/256/422"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/0/449/396"), (some "424/154/256/456/393/256/422"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/0/449/1"), (some "424/154/256/456/393/256/422"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/0/449/21"), (some "424/154/256/456/393/256/422"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/0/449/42"), (some "424/154/256/456/393/256/422"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/0/449/62"), (some "424/154/256/456/393/256/422"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/0/449/80"), (some "424/154/256/456/393/256/422"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/0/449/91"), (some "424/154/256/456/393/256/422"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/0/449/102"), (some "424/154/256/456/393/256/422"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/0/449/113"), (some "424/154/256/456/393/256/422"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/0/449/126"), (some "424/154/256/456/393/256/422"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/0/449/138"), (some "424/154/256/456/393/256/422"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/256/455/150/449/80"), (some "468/162/20/425/150/431"), (some ⟨2023, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/256/455/150/449/91"), (some "468/162/20/425/150/431"), (some ⟨2023, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/256/455/150/449/102"), (some "468/162/20/425/150/431"), (some ⟨2023, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/256/455/150/449/113"), (some "468/162/20/425/150/431"), (some ⟨2023, 10, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/256/455/150/449/126"), (some "468/155/358/425/150"), (some ⟨2017, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/256/455/150/449/138"), (some "468/155/358/425/150"), (some ⟨2017, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/256/455/150/449/151"), (some "468/155/358/425/150"), (some ⟨2017, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/256/455/150/449/173"), (some "468/155/358/425/150"), (some ⟨2017, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/256/455/150/449/184"), (some "468/155/358/425/150"), (some ⟨2017, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/256/455/150/449/195"), (some "468/155/358/425/150"), (some ⟨2017, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/256/455/150/449/207"), (some "468/155/358/425/150"), (some ⟨2017, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/256/455/150/449/219"), (some "468/155/358/425/150"), (some ⟨2017, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/256/455/150/449/234"), (some "468/155/358/425/150"), (some ⟨2017, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/256/455/150/449/238"), (some "468/155/358/425/150"), (some ⟨2017, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/256/455/150/449/0"), (some "424/154/256/456/393/150/422"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/256/456/393/150/422", ⟨2016, 5, 21, by decide +kernel⟩, ⟨["424/154/256/450/0", "424/154/256/456/0", "424/154/256/456/150", "424/154/256/456/256", "424/154/256/456/293", "424/154/256/456/312", "424/154/256/456/332", "424/154/256/456/353", "424/154/256/456/372", "424/154/256/456/396", "424/154/256/456/1", "424/154/256/456/21", "424/154/256/456/42", "424/154/256/456/62", "424/154/256/456/80", "424/154/256/456/91", "424/154/256/456/102", "424/154/256/456/113", "424/154/256/456/126", "424/154/256/456/138", "424/154/256/456/151", "424/154/256/456/173", "424/154/256/456/184", "424/154/256/456/195", "424/154/256/456/207", "424/154/256/456/219", "424/154/256/456/234", "424/154/256/456/238"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/150"), (some "424/154/256/456/393/150/422"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/256/456/393/150/422", ⟨2016, 5, 21, by decide +kernel⟩, ⟨["424/154/256/450/0", "424/154/256/456/0", "424/154/256/456/150", "424/154/256/456/256", "424/154/256/456/293", "424/154/256/456/312", "424/154/256/456/332", "424/154/256/456/353", "424/154/256/456/372", "424/154/256/456/396", "424/154/256/456/1", "424/154/256/456/21", "424/154/256/456/42", "424/154/256/456/62", "424/154/256/456/80", "424/154/256/456/91", "424/154/256/456/102", "424/154/256/456/113", "424/154/256/456/126", "424/154/256/456/138", "424/154/256/456/151", "424/154/256/456/173", "424/154/256/456/184", "424/154/256/456/195", "424/154/256/456/207", "424/154/256/456/219", "424/154/256/456/234", "424/154/256/456/238"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/256"), (some "424/154/256/456/393/150/422"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/256/456/393/150/422", ⟨2016, 5, 21, by decide +kernel⟩, ⟨["424/154/256/450/0", "424/154/256/456/0", "424/154/256/456/150", "424/154/256/456/256", "424/154/256/456/293", "424/154/256/456/312", "424/154/256/456/332", "424/154/256/456/353", "424/154/256/456/372", "424/154/256/456/396", "424/154/256/456/1", "424/154/256/456/21", "424/154/256/456/42", "424/154/256/456/62", "424/154/256/456/80", "424/154/256/456/91", "424/154/256/456/102", "424/154/256/456/113", "424/154/256/456/126", "424/154/256/456/138", "424/154/256/456/151", "424/154/256/456/173", "424/154/256/456/184", "424/154/256/456/195", "424/154/256/456/207", "424/154/256/456/219", "424/154/256/456/234", "424/154/256/456/238"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/293"), (some "424/154/256/456/393/150/422"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/256/456/393/150/422", ⟨2016, 5, 21, by decide +kernel⟩, ⟨["424/154/256/450/0", "424/154/256/456/0", "424/154/256/456/150", "424/154/256/456/256", "424/154/256/456/293", "424/154/256/456/312", "424/154/256/456/332", "424/154/256/456/353", "424/154/256/456/372", "424/154/256/456/396", "424/154/256/456/1", "424/154/256/456/21", "424/154/256/456/42", "424/154/256/456/62", "424/154/256/456/80", "424/154/256/456/91", "424/154/256/456/102", "424/154/256/456/113", "424/154/256/456/126", "424/154/256/456/138", "424/154/256/456/151", "424/154/256/456/173", "424/154/256/456/184", "424/154/256/456/195", "424/154/256/456/207", "424/154/256/456/219", "424/154/256/456/234", "424/154/256/456/238"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/312"), (some "424/154/256/456/393/150/422"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/256/456/393/150/422", ⟨2016, 5, 21, by decide +kernel⟩, ⟨["424/154/256/450/0", "424/154/256/456/0", "424/154/256/456/150", "424/154/256/456/256", "424/154/256/456/293", "424/154/256/456/312", "424/154/256/456/332", "424/154/256/456/353", "424/154/256/456/372", "424/154/256/456/396", "424/154/256/456/1", "424/154/256/456/21", "424/154/256/456/42", "424/154/256/456/62", "424/154/256/456/80", "424/154/256/456/91", "424/154/256/456/102", "424/154/256/456/113", "424/154/256/456/126", "424/154/256/456/138", "424/154/256/456/151", "424/154/256/456/173", "424/154/256/456/184", "424/154/256/456/195", "424/154/256/456/207", "424/154/256/456/219", "424/154/256/456/234", "424/154/256/456/238"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/332"), (some "424/154/256/456/393/150/422"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/256/456/393/150/422", ⟨2016, 5, 21, by decide +kernel⟩, ⟨["424/154/256/450/0", "424/154/256/456/0", "424/154/256/456/150", "424/154/256/456/256", "424/154/256/456/293", "424/154/256/456/312", "424/154/256/456/332", "424/154/256/456/353", "424/154/256/456/372", "424/154/256/456/396", "424/154/256/456/1", "424/154/256/456/21", "424/154/256/456/42", "424/154/256/456/62", "424/154/256/456/80", "424/154/256/456/91", "424/154/256/456/102", "424/154/256/456/113", "424/154/256/456/126", "424/154/256/456/138", "424/154/256/456/151", "424/154/256/456/173", "424/154/256/456/184", "424/154/256/456/195", "424/154/256/456/207", "424/154/256/456/219", "424/154/256/456/234", "424/154/256/456/238"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/353"), (some "424/154/256/456/393/150/422"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/256/456/393/150/422", ⟨2016, 5, 21, by decide +kernel⟩, ⟨["424/154/256/450/0", "424/154/256/456/0", "424/154/256/456/150", "424/154/256/456/256", "424/154/256/456/293", "424/154/256/456/312", "424/154/256/456/332", "424/154/256/456/353", "424/154/256/456/372", "424/154/256/456/396", "424/154/256/456/1", "424/154/256/456/21", "424/154/256/456/42", "424/154/256/456/62", "424/154/256/456/80", "424/154/256/456/91", "424/154/256/456/102", "424/154/256/456/113", "424/154/256/456/126", "424/154/256/456/138", "424/154/256/456/151", "424/154/256/456/173", "424/154/256/456/184", "424/154/256/456/195", "424/154/256/456/207", "424/154/256/456/219", "424/154/256/456/234", "424/154/256/456/238"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/372"), (some "424/154/256/456/393/150/422"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/256/456/393/150/422", ⟨2016, 5, 21, by decide +kernel⟩, ⟨["424/154/256/450/0", "424/154/256/456/0", "424/154/256/456/150", "424/154/256/456/256", "424/154/256/456/293", "424/154/256/456/312", "424/154/256/456/332", "424/154/256/456/353", "424/154/256/456/372", "424/154/256/456/396", "424/154/256/456/1", "424/154/256/456/21", "424/154/256/456/42", "424/154/256/456/62", "424/154/256/456/80", "424/154/256/456/91", "424/154/256/456/102", "424/154/256/456/113", "424/154/256/456/126", "424/154/256/456/138", "424/154/256/456/151", "424/154/256/456/173", "424/154/256/456/184", "424/154/256/456/195", "424/154/256/456/207", "424/154/256/456/219", "424/154/256/456/234", "424/154/256/456/238"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/396"), (some "424/154/256/456/393/150/422"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/256/456/393/150/422", ⟨2016, 5, 21, by decide +kernel⟩, ⟨["424/154/256/450/0", "424/154/256/456/0", "424/154/256/456/150", "424/154/256/456/256", "424/154/256/456/293", "424/154/256/456/312", "424/154/256/456/332", "424/154/256/456/353", "424/154/256/456/372", "424/154/256/456/396", "424/154/256/456/1", "424/154/256/456/21", "424/154/256/456/42", "424/154/256/456/62", "424/154/256/456/80", "424/154/256/456/91", "424/154/256/456/102", "424/154/256/456/113", "424/154/256/456/126", "424/154/256/456/138", "424/154/256/456/151", "424/154/256/456/173", "424/154/256/456/184", "424/154/256/456/195", "424/154/256/456/207", "424/154/256/456/219", "424/154/256/456/234", "424/154/256/456/238"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/1"), (some "424/154/256/456/393/150/422"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/256/456/393/150/422", ⟨2016, 5, 21, by decide +kernel⟩, ⟨["424/154/256/450/0", "424/154/256/456/0", "424/154/256/456/150", "424/154/256/456/256", "424/154/256/456/293", "424/154/256/456/312", "424/154/256/456/332", "424/154/256/456/353", "424/154/256/456/372", "424/154/256/456/396", "424/154/256/456/1", "424/154/256/456/21", "424/154/256/456/42", "424/154/256/456/62", "424/154/256/456/80", "424/154/256/456/91", "424/154/256/456/102", "424/154/256/456/113", "424/154/256/456/126", "424/154/256/456/138", "424/154/256/456/151", "424/154/256/456/173", "424/154/256/456/184", "424/154/256/456/195", "424/154/256/456/207", "424/154/256/456/219", "424/154/256/456/234", "424/154/256/456/238"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/256/455/150/449/21"), (some "424/154/256/456/393/150/422"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/256/456/393/150/422", ⟨2016, 5, 21, by decide +kernel⟩, ⟨["424/154/256/450/0", "424/154/256/456/0", "424/154/256/456/150", "424/154/256/456/256", "424/154/256/456/293", "424/154/256/456/312", "424/154/256/456/332", "424/154/256/456/353", "424/154/256/456/372", "424/154/256/456/396", "424/154/256/456/1", "424/154/256/456/21", "424/154/256/456/42", "424/154/256/456/62", "424/154/256/456/80", "424/154/256/456/91", "424/154/256/456/102", "424/154/256/456/113", "424/154/256/456/126", "424/154/256/456/138", "424/154/256/456/151", "424/154/256/456/173", "424/154/256/456/184", "424/154/256/456/195", "424/154/256/456/207", "424/154/256/456/219", "424/154/256/456/234", "424/154/256/456/238"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/247"), (some "424/154/256/456/393/150/433"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/256/456/393/150/433", ⟨2016, 5, 21, by decide +kernel⟩, ⟨["424/154/256/456/387"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/250"), (some "424/154/256/456/393/150/433"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/256/456/393/150/433", ⟨2016, 5, 21, by decide +kernel⟩, ⟨["424/154/256/456/387"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/257"), (some "424/154/256/456/393/150/433"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"424/154/256/456/393/150/433", ⟨2016, 5, 21, by decide +kernel⟩, ⟨["424/154/256/456/387"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/42"), (some "424/154/256/456/393/256/422"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/62"), (some "424/154/256/456/393/256/422"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/80"), (some "424/154/256/456/393/256/427"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/91"), (some "424/154/256/456/393/256/427"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/102"), (some "424/154/256/456/393/256/427"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/113"), (some "424/154/256/456/393/256/427"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/126"), (some "424/154/256/456/393/256/430"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/138"), (some "424/154/256/456/393/256/430"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/256/455/150/449/151"), (some "424/154/256/456/393/256/430"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/173"), (some "424/154/256/456/393/256/430"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/184"), (some "424/154/256/456/393/256/430"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/195"), (some "424/154/256/456/393/256/430"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/207"), (some "424/154/256/456/393/256/430"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/219"), (some "424/154/256/456/393/256/430"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/234"), (some "424/154/256/456/393/256/430"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/256/455/150/449/238"), (some "424/154/256/456/393/256/430"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/293/456/0"), (some "424/154/293/456/295/0/422"), (some ⟨2016, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/150"), (some "424/154/293/456/295/0/427"), (some ⟨2016, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/256"), (some "424/154/293/456/295/0/429"), (some ⟨2016, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/293"), (some "424/154/293/456/295/256"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/293/456/312"), (some "424/154/293/456/295/0/429"), (some ⟨2016, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/332"), (some "424/154/293/456/295/150"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/353"), (some "424/154/293/456/295/150"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/372"), (some "424/154/293/456/295/150"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/396"), (some "424/154/293/456/295/150"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/1"), (some "424/154/293/456/295/256"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/293/456/21"), (some "424/154/293/456/295/0/429"), (some ⟨2016, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/42"), (some "424/154/293/456/295/150"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/62"), (some "424/154/293/456/295/150"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/80"), (some "424/154/293/456/295/150"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/91"), (some "424/154/293/456/295/150"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/102"), (some "424/154/293/456/295/150"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "424/154/293/456/113"), (some "424/154/293/456/295/150"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/126"), (some "424/154/293/456/295/256"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/293/456/138"), (some "424/154/293/456/295/150"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/151"), (some "424/154/293/456/295/150"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/173"), (some "424/154/293/456/295/150"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/184"), (some "424/154/293/456/295/150"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/195"), (some "424/154/293/456/295/0/430"), (some ⟨2016, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/207"), (some "424/154/293/456/295/0/431"), (some ⟨2016, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/219"), (some "424/154/293/456/295/256"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/293/456/234"), (some "424/154/293/456/295/256"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "424/154/293/456/238"), (some "424/154/293/456/295/150"), (some ⟨2016, 5, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "424/154/293/456/247"), (some "424/154/293/456/295/0/431"), (some ⟨2016, 3, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
