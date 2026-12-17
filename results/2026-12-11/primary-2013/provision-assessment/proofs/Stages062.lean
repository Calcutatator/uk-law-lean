import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/233/375/28/370/316"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/28/370/318"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/28/370/321"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/28/370/323"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/28/370/324"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/28/370/325"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/28/370/326"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/28/370/327"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/28/370/331"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/28/370/332"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/28/370/333"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/28/370/334"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/233/375/28/370/335"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/28/370/337"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/28/370/341"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/28/370/342"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/28/370/343"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/28/370/2"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/28/370/4"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/233/375/28/370/7"), (some "383/149/201/347/249"), (some ⟨2014, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/45/0"), (some "383/153/42/347/143/363"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/249"), (some "383/151/268/347/143/345"), (some ⟨2016, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/45/0"), (some "383/151/268/347/143/349"), (some ⟨2016, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/45/143/349"), (some "383/151/268/347/143/349"), (some ⟨2016, 4, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/236/376/0"), (some "383/153/42/347/143/345"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/153/42/347/143/345", ⟨2019, 1, 1, by decide +kernel⟩, ⟨["382/148/236/376/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/143"), (some "383/153/42/347/143/349"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/153/42/347/143/349", ⟨2019, 1, 1, by decide +kernel⟩, ⟨["382/148/236/376/143"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/222"), (some "383/153/42/347/143/350"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/153/42/347/143/350", ⟨2019, 1, 1, by decide +kernel⟩, ⟨["382/148/236/376/222"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/249"), (some "383/153/42/347/143/351"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/265"), (some "383/153/42/347/143/352"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/153/42/347/143/352", ⟨2019, 1, 1, by decide +kernel⟩, ⟨["382/148/236/376/265"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/294"), (some "383/153/42/347/143/353"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/153/42/347/143/353", ⟨2019, 1, 1, by decide +kernel⟩, ⟨["382/148/236/376/294"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/310"), (some "383/153/42/347/143/354"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/153/42/347/143/354", ⟨2019, 1, 1, by decide +kernel⟩, ⟨["382/148/236/376/310"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/329"), (some "383/153/42/347/143/355"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/153/42/347/143/355", ⟨2019, 1, 1, by decide +kernel⟩, ⟨["382/148/236/376/329"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/1"), (some "383/153/42/347/143/356"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/153/42/347/143/356", ⟨2019, 1, 1, by decide +kernel⟩, ⟨["382/148/236/376/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/15"), (some "383/153/42/347/143/361"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/153/42/347/143/361", ⟨2019, 1, 1, by decide +kernel⟩, ⟨["382/148/236/376/15"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/28"), (some "383/153/42/347/143/362"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/153/42/347/143/362", ⟨2019, 1, 1, by decide +kernel⟩, ⟨["382/148/236/376/28"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/375/279/370/0"), (some "383/153/322/347/143/349"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/236/375/279/370/143"), (some "383/153/322/347/143/349"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/279/370/222"), (some "383/153/322/347/143/349"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/279/370/249"), (some "383/153/322/347/143/349"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/279/370/265"), (some "383/153/322/347/143/349"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/279/370/279"), (some "383/153/322/347/143/349"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/294/370/0"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/294/370/143"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/294/370/222"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/294/370/249"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/294/370/265"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/294/370/279"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/294/370/294"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/236/375/294/370/310"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/294/370/329"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/375/294/370/1"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/17"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/18"), (some "383/153/322/347/143/345"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/20"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/21"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/22"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/23"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/24"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/25"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/27"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/236/376/29"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/30/0"), (some "383/153/322/347/143/349"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/30/222"), (some "383/153/322/347/143/349"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/30/143"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/31"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/32"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/34"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/35"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/36"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/37"), (some "383/153/322/347/143/350"), (some ⟨2018, 7, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/249"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/279"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/236/376/40"), (some "383/149/230/347/143/0/345"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/230/347/143/0/345", ⟨2014, 12, 31, by decide +kernel⟩, ⟨["382/148/236/376/40"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 12, 31, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/52"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/69"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/82"), (some "383/149/244/347/143/143/345"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/98"), (some "383/149/230/347/143/0/349"), (some ⟨2014, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/98/0"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/98/143"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/98/222"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/98/249"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/98/265"), none, (some ⟨2014, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/112"), (some "383/150/264/347/143/0/349"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/112"), (some "383/149/119/347/143/143/345"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/236/376/129"), (some "383/149/119/347/143/0/345"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/119/347/143/0/345", ⟨2014, 7, 25, by decide +kernel⟩, ⟨["382/148/236/376/129"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 7, 25, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/144"), (some "383/150/264/347/143/0/349"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/144"), (some "383/149/119/347/143/222"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/164"), (some "383/150/264/347/143/0/350"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/176"), (some "383/150/264/347/143/0/350"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/190"), (some "383/150/264/347/143/0/350"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/194"), (some "383/150/264/347/143/0/350"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/200"), (some "383/150/264/347/143/0/350"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/207"), (some "383/150/264/347/143/0/350"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/236/376/211"), (some "383/149/119/347/143/0/349"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/119/347/143/0/349", ⟨2014, 7, 25, by decide +kernel⟩, ⟨["382/148/236/376/211"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 7, 25, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/214"), (some "383/149/119/347/143/0/350"), (some ⟨2014, 7, 25, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/119/347/143/0/350", ⟨2014, 7, 25, by decide +kernel⟩, ⟨["382/148/236/376/214"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 7, 25, by decide +kernel⟩], 1),
  (⟨(some "382/148/236/376/218"), (some "383/150/264/347/143/0/345"), (some ⟨2016, 3, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
