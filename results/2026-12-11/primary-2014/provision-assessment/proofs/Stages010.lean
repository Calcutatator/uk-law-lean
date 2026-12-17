import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/335/436/358"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/359"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/359"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/361"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/361"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/362"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/362"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/362"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/363"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/363"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/365"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/365"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/335/436/367"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/367"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/370"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/370"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/372"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/372"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/374"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/374"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/376"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/376"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/378"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/378"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/335/436/381"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/381"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/381"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/383"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/383"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/384"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/384"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/385"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/385"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/385"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/387"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/387"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/335/436/387"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/2"), none, (some ⟨2015, 4, 27, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/2"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/6"), (some "449/157/284/392/152/389"), (some ⟨2015, 2, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"449/157/284/392/152/389", ⟨2015, 2, 25, by decide +kernel⟩, ⟨["391/156/335/436/6"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 2, 25, by decide +kernel⟩], 1),
  (⟨(some "391/156/335/436/6"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/8"), (some "449/157/284/392/152/394"), (some ⟨2015, 2, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"449/157/284/392/152/394", ⟨2015, 2, 25, by decide +kernel⟩, ⟨["391/156/335/436/8"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 2, 25, by decide +kernel⟩], 1),
  (⟨(some "391/156/335/436/8"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/9"), (some "449/158/244/392/152/389"), (some ⟨2016, 3, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"449/158/244/392/152/389", ⟨2016, 3, 16, by decide +kernel⟩, ⟨["391/156/335/436/9"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 3, 16, by decide +kernel⟩], 1),
  (⟨(some "391/156/335/436/9"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/10"), (some "449/158/244/392/152/394"), (some ⟨2016, 3, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"449/158/244/392/152/394", ⟨2016, 3, 16, by decide +kernel⟩, ⟨["391/156/335/436/10"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2016, 3, 16, by decide +kernel⟩], 1),
  (⟨(some "391/156/335/436/10"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/11"), (some "449/157/284/392/152/396"), (some ⟨2015, 2, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"449/157/284/392/152/396", ⟨2015, 2, 25, by decide +kernel⟩, ⟨["391/156/335/436/11"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 2, 25, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/335/436/11"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/12"), (some "449/157/284/392/152/398"), (some ⟨2015, 2, 25, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"449/157/284/392/152/398", ⟨2015, 2, 25, by decide +kernel⟩, ⟨["391/156/335/436/12"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "391/156/335/436/12"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/12"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/14"), (some "449/157/284/392/152/400"), (some ⟨2015, 2, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"449/157/284/392/152/400", ⟨2015, 2, 25, by decide +kernel⟩, ⟨["391/156/335/436/14"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 2, 25, by decide +kernel⟩], 1),
  (⟨(some "391/156/335/436/14"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/15"), (some "449/157/284/392/152/402"), (some ⟨2015, 2, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"449/157/284/392/152/402", ⟨2015, 2, 25, by decide +kernel⟩, ⟨["391/156/335/436/15"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 2, 25, by decide +kernel⟩], 1),
  (⟨(some "391/156/335/436/15"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/17"), (some "449/157/284/392/152/404"), (some ⟨2015, 2, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"449/157/284/392/152/404", ⟨2015, 2, 25, by decide +kernel⟩, ⟨["391/156/335/436/17"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 2, 25, by decide +kernel⟩], 1),
  (⟨(some "391/156/335/436/17"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/19"), (some "449/157/284/392/152/406"), (some ⟨2015, 2, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/19"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/335/436/20"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/20"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/22"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/22"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/23"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/23"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/25"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/25"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/26"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/26"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/27"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/27"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/335/436/28"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/28"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/29"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/29"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/31"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/31"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/33"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/33"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/34"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/34"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/36"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/36"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "391/156/335/436/38"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/38"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/40"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/40"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/43"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/43"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/44"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/44"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/46"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/46"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "391/156/335/436/48"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "391/156/335/436/48"), (some "391/156/335/436/70/257"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
