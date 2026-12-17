import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/236/376/218"), (some "383/150/264/347/143/143"), (some ⟨2017, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/218"), (some "383/149/119/347/143/143/349"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/223"), (some "383/149/119/347/143/143/350"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/223/0"), (some "383/150/264/347/143/0/349"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/223/143"), (some "383/150/264/347/143/0/349"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/229"), (some "383/150/264/347/143/0/349"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/229"), (some "383/149/119/347/143/143/351"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/233/0"), (some "383/150/264/347/143/0/350"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/233/143"), (some "383/151/275/347/143"), (some ⟨2016, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/233/143"), (some "383/150/264/347/143/0/352"), (some ⟨2017, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/236"), (some "383/149/119/347/143/0/351"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/119/347/143/0/351", ⟨2014, 7, 25, by decide +kernel⟩, ⟨["382/148/236/376/236"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 7, 25, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/239"), (some "383/150/264/347/143/0/350"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/236/376/241"), (some "383/150/264/347/143/0/349"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/241"), (some "383/149/119/347/143/249"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/242"), (some "383/150/264/347/143/0/350"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/243"), (some "383/150/264/347/143/0/350"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/245"), (some "383/150/264/347/143/0/350"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/247"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/250"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/251"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/254"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/256"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/258"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/259"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/236/376/260"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/261"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/262"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/263"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/266"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/267"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/269"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/270"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/271"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/272"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/273"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/276"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/236/376/277"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/278"), (some "383/149/317/347/143/345"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/317/347/143/345", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/236/376/278"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/280/0"), (some "383/149/317/347/143/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/317/347/143/349", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/236/376/280/0", "382/148/236/376/280/143", "382/148/236/376/280/222", "382/148/236/376/280/294"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/280/143"), (some "383/149/317/347/143/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/317/347/143/349", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/236/376/280/0", "382/148/236/376/280/143", "382/148/236/376/280/222", "382/148/236/376/280/294"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/280/222"), (some "383/149/317/347/143/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/317/347/143/349", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/236/376/280/0", "382/148/236/376/280/143", "382/148/236/376/280/222", "382/148/236/376/280/294"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/280/294"), (some "383/149/317/347/143/349"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/317/347/143/349", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/236/376/280/0", "382/148/236/376/280/143", "382/148/236/376/280/222", "382/148/236/376/280/294"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/280/249"), (some "383/149/196/347/222/349/356"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/280/265"), (some "383/149/196/347/222/349/356"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/280/279"), (some "383/149/196/347/222/349/356"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/281"), (some "383/149/196/347/143/345/356"), (some ⟨2014, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/281"), (some "383/149/196/347/222/349/357"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/283"), (some "383/149/196/347/222/345"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/236/376/284"), (some "383/149/317/347/143/350"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/317/347/143/350", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/236/376/284"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/285"), (some "383/149/317/347/143/351"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/317/347/143/351", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/236/376/285"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/287"), (some "383/149/317/347/143/352"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/317/347/143/352", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/236/376/287"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/288"), (some "383/149/317/347/143/353"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/317/347/143/353", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/236/376/288"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/289/0"), (some "383/149/196/347/222/349/358"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/289/143"), (some "383/149/196/347/143/345/357"), (some ⟨2014, 11, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/289/143"), (some "383/149/196/347/222/349/358"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/289/222"), (some "383/149/317/347/143/354"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/317/347/143/354", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/236/376/289/222", "382/148/236/376/289/249", "382/148/236/376/289/265"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/289/249"), (some "383/149/317/347/143/354"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/317/347/143/354", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/236/376/289/222", "382/148/236/376/289/249", "382/148/236/376/289/265"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/289/265"), (some "383/149/317/347/143/354"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/317/347/143/354", ⟨2014, 4, 1, by decide +kernel⟩, ⟨["382/148/236/376/289/222", "382/148/236/376/289/249", "382/148/236/376/289/265"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/292"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/293"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/236/376/295"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/297"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/298"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/299"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/300"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/301"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/302"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/303"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/306"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/308"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/311"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/312"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/236/376/316"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/318"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/321"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/323"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/324"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/325"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/326"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/327"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/330"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/331"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/332"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/333"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/236/376/334"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/335"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/337"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/341"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/342"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/343"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/2"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/4"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/6"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/7"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/8"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/10"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
