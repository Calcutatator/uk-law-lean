import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/179/435/335/428/306"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/309"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/310"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/311"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/312"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/325"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/326"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/329"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/330"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/331"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/333"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/334"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/179/435/335/428/336"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/337"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/339"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/341/0"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/341/152"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/342"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/343"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/345"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/348"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/349"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/353"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/354"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/179/435/335/428/356"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/358"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/359"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/362"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/387"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/6"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/8"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/9"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/11/0"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/11/152/389"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/15/0"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/17"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/179/435/335/428/19"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/22/0"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/22/257"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/23"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/25"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/26/394"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/27"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/28"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/33/0"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/34"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/36"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/40"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/179/435/335/428/43"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/44"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/46"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/54"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/56"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/57"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/58"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/68"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/69"), none, (some ⟨2016, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/257/352/394"), (some "443/158/303/392/257/404/408"), (some ⟨2016, 9, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/152"), (some "443/158/303/392/257/404/409"), (some ⟨2016, 9, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/158/303/392/257/404/409"), (some ⟨2016, 9, 1, by decide +kernel⟩), none, .qualified⟩, [], .targetUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/179/435/335/428/257/352/394"), (some "443/157/143/392/152/404/408"), (some ⟨2015, 12, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/152"), (some "443/157/143/392/152/404/409"), (some ⟨2015, 12, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/157/143/392/152/404/409"), (some ⟨2015, 12, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/179/435/335/428/73"), (some "443/157/143/392/152/404/410"), (some ⟨2015, 12, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/68"), (some "443/157/143/392/152/404/411"), (some ⟨2015, 12, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/18"), (some "443/157/143/392/257/402/408"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/32/152"), (some "443/157/143/392/257/402/409"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/32/0"), (some "443/157/143/392/257/402/410"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/52"), (some "443/157/143/392/257/402/411"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/157/143/392/257/402/444"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/179/435/335/428/78/0"), (some "443/157/143/392/257/402/445"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/90"), (some "443/157/143/392/257/402/446"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/179/435/335/428/105"), (some "443/157/143/392/257/402/446"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/122"), (some "443/157/143/392/257/402/446"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/152"), (some "443/157/143/392/257/402/447"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/257/352/394"), (some "443/157/72/392/152/402/408"), (some ⟨2015, 7, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/152"), (some "443/157/72/392/152/402/409"), (some ⟨2015, 7, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/157/72/392/152/402/409"), (some ⟨2015, 7, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/179/435/335/428/257/352/394"), (some "443/157/72/392/257/402/408"), (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/152"), (some "443/157/72/392/257/402/409"), (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/157/72/392/257/402/409"), (some ⟨2015, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "442/156/179/435/335/428/257/352/394"), (some "443/157/72/392/287/396/408"), (some ⟨2015, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/152"), (some "443/157/72/392/287/396/409"), (some ⟨2015, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/157/72/392/287/396/409"), (some ⟨2015, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/179/435/335/428/152"), (some "443/156/269/392/152/152/400/408"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/384"), (some "443/156/269/392/152/152/400/409"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/33/0"), (some "443/156/269/392/152/152/400/410"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/33/152/394"), (some "443/156/269/392/152/152/400/411"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/335/428/33/257"), (some "443/156/269/392/152/152/400/444"), (some ⟨2015, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/179/435/369/428/0"), (some "443/156/128/392/152/394"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/156/128/392/152/394", ⟨2014, 7, 14, by decide +kernel⟩, ⟨["442/156/179/435/369"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/179/435/369/428/152"), (some "443/156/128/392/152/394"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/156/128/392/152/394", ⟨2014, 7, 14, by decide +kernel⟩, ⟨["442/156/179/435/369"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/179/435/369/428/257"), (some "443/156/128/392/152/394"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/156/128/392/152/394", ⟨2014, 7, 14, by decide +kernel⟩, ⟨["442/156/179/435/369"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/179/435/369/428/287"), (some "443/156/128/392/152/394"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/156/128/392/152/394", ⟨2014, 7, 14, by decide +kernel⟩, ⟨["442/156/179/435/369"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/179/435/369/428/308"), (some "443/156/128/392/152/394"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/156/128/392/152/394", ⟨2014, 7, 14, by decide +kernel⟩, ⟨["442/156/179/435/369"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/179/435/369/428/322"), (some "443/156/128/392/152/394"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/156/128/392/152/394", ⟨2014, 7, 14, by decide +kernel⟩, ⟨["442/156/179/435/369"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/179/435/369/428/335"), (some "443/156/128/392/152/394"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/156/128/392/152/394", ⟨2014, 7, 14, by decide +kernel⟩, ⟨["442/156/179/435/369"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
