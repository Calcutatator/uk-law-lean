import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/436/261"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/265"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/266"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/271"), (some "443/156/366/392/257/394"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/271"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/272"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/275"), (some "443/156/366/392/257/396"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/275"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/279"), (some "443/156/366/392/257/396"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/279"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/283"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/285"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/436/288"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/291"), (some "443/156/366/392/257/398"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/291"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/294"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/296"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/297"), (some "443/156/366/392/257/400"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/297"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/298"), (some "443/156/366/392/257/400"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/298"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/300"), (some "443/156/366/392/257/400"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/300"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/304"), (some "443/156/366/392/257/400"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/436/304"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/305"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/306"), (some "443/156/366/392/257/402"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/306"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/309"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/310"), (some "443/156/366/392/257/404"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/310"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/311"), (some "443/156/366/392/257/404"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/311"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/312"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/314"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/315"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/436/317"), (some "443/156/366/392/257/406"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/317"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/318"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/320"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/321"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/323"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/324"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/325"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/326"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/328"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/329"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/330"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/436/331"), (some "443/156/366/392/257/408"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/331"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/333"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/334"), (some "443/156/366/392/257/413"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/334"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/336/0"), (some "443/157/282/392/152/389"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/336/0"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/336/152"), (some "443/157/282/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/336/257"), (some "443/157/282/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/336/287"), (some "443/157/282/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/336/308"), (some "443/157/282/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/336/322"), (some "443/157/282/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/436/336/335"), (some "443/157/282/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/337"), (some "443/157/282/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/339"), (some "443/157/282/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/340"), (some "443/157/282/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/341"), (some "443/157/282/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/342"), (some "443/157/282/392/152/394"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/343"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/345"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/348"), (some "443/156/366/392/307"), (some ⟨2014, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/349"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/353"), (some "443/156/366/392/257/415"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/353"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/436/354"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/356"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/358"), (some "443/156/366/392/335/389"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/359"), (some "443/156/366/392/257/417"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/359"), (some "443/156/366/392/335/394"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/361"), (some "443/156/366/392/308/398"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/362"), (some "443/156/366/392/308/398"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/363"), (some "443/156/366/392/308/398"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/365"), (some "443/156/366/392/308/398"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/367"), (some "443/156/366/392/308/398"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/372"), (some "443/157/282/392/257"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/372"), (some "443/156/241/392/152"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/156/241/392/152", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["442/156/322/436/372", "442/156/322/436/374", "442/156/322/436/376", "442/156/322/436/378", "442/156/322/436/381"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/322/436/374"), (some "443/157/282/392/257"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/374"), (some "443/156/241/392/152"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/156/241/392/152", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["442/156/322/436/372", "442/156/322/436/374", "442/156/322/436/376", "442/156/322/436/378", "442/156/322/436/381"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/322/436/376"), (some "443/157/282/392/257"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/376"), (some "443/156/241/392/152"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/156/241/392/152", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["442/156/322/436/372", "442/156/322/436/374", "442/156/322/436/376", "442/156/322/436/378", "442/156/322/436/381"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/322/436/378"), (some "443/157/282/392/257"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/378"), (some "443/156/241/392/152"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"443/156/241/392/152", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["442/156/322/436/372", "442/156/322/436/374", "442/156/322/436/376", "442/156/322/436/378", "442/156/322/436/381"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/322/436/381"), (some "443/157/282/392/257"), (some ⟨2015, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/381"), (some "443/156/241/392/152"), (some ⟨2014, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/156/241/392/152", ⟨2014, 10, 1, by decide +kernel⟩, ⟨["442/156/322/436/372", "442/156/322/436/374", "442/156/322/436/376", "442/156/322/436/378", "442/156/322/436/381"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/322/436/383"), (some "443/157/282/392/152/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/282/392/152/396", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["442/156/322/436/383", "442/156/322/436/384"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/322/436/384"), (some "443/157/282/392/152/396"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/282/392/152/396", ⟨2015, 4, 1, by decide +kernel⟩, ⟨["442/156/322/436/383", "442/156/322/436/384"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "442/156/322/436/385"), (some "443/156/366/392/308/400"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/322/436/387"), (some "443/156/366/392/308/400"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
