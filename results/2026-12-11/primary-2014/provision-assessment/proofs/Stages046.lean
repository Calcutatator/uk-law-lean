import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/152/435/32/428/328"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/329"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/330"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/331"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/333"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/334/0"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/334/152"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/336"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/337"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/339"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/340"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/341"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/152/435/32/428/342"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/343"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/345"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/348"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/349"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/353"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/354"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/356"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/358"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/359"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/361"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/362"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/152/435/32/428/363"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/365/0"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/365/152"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/367"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/370"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/372"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/374"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/376"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/378"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/381"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/383"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/384"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/152/435/32/428/385"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/387"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/2"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/6"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/8"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/9"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/10"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/11"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/12"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/14"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/15"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/17"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/152/435/32/428/19"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/20"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/22"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/23"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/25"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/26"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/27"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/28"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/38"), (some "443/157/360/392/257/450"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/298"), (some "443/157/360/392/287"), (some ⟨2017, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/29"), (some "443/157/360/392/287"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/31"), (some "443/157/360/392/287"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/152/435/32/428/33"), (some "443/157/360/392/287"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/34"), (some "443/157/360/392/287"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/36"), (some "443/157/360/392/287"), (some ⟨2017, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/279"), (some "443/157/197/392/152"), (some ⟨2015, 2, 12, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/296/0"), (some "443/157/197/392/152"), (some ⟨2015, 2, 12, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/296/287"), (some "443/157/197/392/152"), (some ⟨2015, 2, 12, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/306"), (some "443/157/121/392/152"), (some ⟨2015, 2, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/309/0"), (some "443/157/121/392/152"), (some ⟨2015, 2, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/309/257"), (some "443/157/121/392/152"), (some ⟨2015, 2, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/310"), (some "443/157/121/392/152"), (some ⟨2015, 2, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/311"), (some "443/157/121/392/152"), (some ⟨2015, 2, 10, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/152/0"), (some "443/156/371/392/152/417/408"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/152/435/32/428/152/308"), (some "443/156/371/392/152/417/408"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/261/0"), (some "443/156/371/392/152/417/409"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/261/308"), (some "443/156/371/392/152/417/409"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/297/0"), (some "443/156/371/392/152/417/410"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/297/287"), (some "443/156/371/392/152/417/410"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/300/0"), (some "443/156/371/392/152/417/411"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/300/308"), (some "443/156/371/392/152/417/411"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/334/0"), (some "443/156/371/392/152/417/444"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/334/257"), (some "443/156/371/392/152/417/444"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/334/287"), (some "443/156/371/392/152/417/444"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/365/0"), (some "443/156/371/392/152/417/445"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/32/428/365/257"), (some "443/156/371/392/152/417/445"), (some ⟨2014, 4, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/152/435/52/428/322"), (some "443/157/360/392/257/464"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/52/428/335"), (some "443/157/360/392/257/464"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/52/428/352"), (some "443/157/360/392/257/464"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/52/428/369"), (some "443/157/360/392/257/464"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/52/428/1"), (some "443/157/360/392/257/464"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/52/428/32"), (some "443/157/360/392/257/464"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/52/428/52"), (some "443/157/360/392/257/464"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/52/428/0"), (some "443/156/268/392/152/404/408"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/52/428/152"), (some "443/156/268/392/152/404/408"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/52/428/257"), (some "443/156/268/392/152/404/408"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/52/428/287"), (some "443/156/268/392/152/404/408"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/152/435/52/428/308"), (some "443/156/268/392/152/404/408"), (some ⟨2014, 12, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
