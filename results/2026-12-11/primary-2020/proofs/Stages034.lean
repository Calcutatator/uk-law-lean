import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/212/523/77"), (some "529/133/81/520/128/485"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/95"), (some "529/133/81/520/128/491"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/106"), (some "529/133/81/520/128/491"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/117"), (some "529/133/81/520/128/491"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/129"), (some "529/133/81/520/128/491"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/146"), (some "529/133/81/520/128/491"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/157"), (some "529/133/81/520/128/491"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/168"), (some "529/133/81/520/128/491"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/179"), (some "529/133/81/520/128/493"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/190"), (some "529/133/81/520/128/493"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/201"), (some "529/133/81/520/128/493"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/212"), (some "529/133/81/520/128/493"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/212/523/223"), (some "529/133/81/520/128/493"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/234"), (some "529/133/81/520/128/493"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/246/1"), (some "529/133/81/520/128/495"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/268"), (some "529/133/81/520/128/497"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/345"), (some "529/133/81/520/128/499"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/412"), (some "529/133/81/520/128/501"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/414"), (some "529/133/81/520/128/501"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/415"), (some "529/133/81/520/128/501"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/416"), (some "529/133/81/520/128/501"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/418"), (some "529/133/81/520/128/502"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/420"), (some "529/133/81/520/128/502"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/422"), (some "529/133/81/520/128/503"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/212/523/423"), (some "529/133/81/520/128/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/426"), (some "529/133/81/520/128/509"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/428"), (some "529/133/81/520/128/510"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/429"), (some "529/133/81/520/128/511"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/430"), (some "529/133/81/520/128/512"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/523/431"), (some "529/133/81/520/128/514"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/522/0/516/0"), (some "529/133/81/520/128/515"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/522/0/516/128"), (some "529/133/81/520/128/515"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/522/0/516/245"), (some "529/133/81/520/128/515"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/522/0/516/356"), (some "529/133/81/520/128/515"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/522/0/516/417"), (some "529/133/81/520/128/515"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/522/0/516/434"), (some "529/133/81/520/128/515"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/212/522/0/516/445"), (some "529/133/81/520/128/515"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/522/0/516/461"), (some "529/133/81/520/128/515"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/522/0/516/473"), (some "529/133/81/520/128/515"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/522/0/516/1"), (some "529/133/81/520/128/515"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/522/0/516/14"), (some "529/133/81/520/128/515"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/522/0/516/27"), (some "529/133/81/520/128/515"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/522/128/517/0"), (some "529/133/81/520/128/518"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/522/128/517/128"), (some "529/133/81/520/128/518"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/522/128/517/245"), (some "529/133/81/520/128/518"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/522/128/517/356"), (some "529/133/81/520/128/518"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/522/245/516/0"), (some "529/133/81/520/128/519"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/522/245/516/128"), (some "529/133/81/520/128/519"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/212/522/245/516/245"), (some "529/133/81/520/128/519"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/522/245/516/356"), (some "529/133/81/520/128/519"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/522/245/516/417"), (some "529/133/81/520/128/519"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/522/245/516/434"), (some "529/133/81/520/128/519"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/522/245/516/445"), (some "529/133/81/520/128/519"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/212/522/245/516/461"), (some "529/133/81/520/128/519"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/523/461"), (some "529/136/425/520/128"), (some ⟨2023, 5, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/136/425/520/128", ⟨2023, 5, 23, by decide +kernel⟩, ⟨["528/133/234/523/461"], []⟩, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2023, 5, 23, by decide +kernel⟩], 1),
  (⟨(some "528/133/234/523/473"), (some "529/133/91/520/128/502"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/523/1"), (some "529/133/91/520/128/503"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/523/14"), (some "529/133/91/520/128/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/523/27"), (some "529/133/91/520/128/509"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/523/43"), (some "529/133/91/520/128/510"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/234/523/54"), (some "529/133/91/520/128/511"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/523/65"), (some "529/133/91/520/128/512"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/523/77"), (some "529/133/91/520/128/514"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/523/95"), (some "529/133/91/520/128/515"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/523/106"), (some "529/133/91/520/128/518"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/523/117"), (some "529/133/91/520/128/519"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/523/129"), (some "529/133/91/520/128/521"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/523/146"), (some "529/133/91/520/245/485"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/91/520/245/485", ⟨2021, 3, 1, by decide +kernel⟩, ⟨["528/133/234/523/146"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/234/523/157"), (some "529/133/91/520/128/525"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/523/168"), (some "529/133/91/520/128/526"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/523/179"), (some "529/133/91/520/128/530"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/523/190"), (some "529/133/91/520/128/534"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/234/523/201"), (some "529/133/91/520/128/536"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/523/212"), (some "529/133/91/520/245/491"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/91/520/245/491", ⟨2021, 3, 1, by decide +kernel⟩, ⟨["528/133/234/523/212"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/234/523/223"), (some "529/133/91/520/128/556"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/523/234"), (some "529/133/91/520/128/557"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/523/290"), (some "529/133/91/520/245/493"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/91/520/245/493", ⟨2021, 3, 1, by decide +kernel⟩, ⟨["528/133/234/523/290"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 3, 1, by decide +kernel⟩], 1),
  (⟨(some "528/133/234/523/345/245"), (some "529/133/91/520/128/486"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/523/345/417"), (some "529/133/91/520/128/486"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/522/0/516/0"), (some "529/133/91/520/128/492"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/522/0/516/128"), (some "529/133/91/520/128/492"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/522/0/516/245"), (some "529/133/91/520/128/492"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/522/0/516/356"), (some "529/133/91/520/128/492"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/522/0/516/417"), (some "529/133/91/520/128/492"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/234/522/0/516/434"), (some "529/133/91/520/128/492"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/522/0/516/445"), (some "529/133/91/520/128/492"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/522/0/516/461"), (some "529/133/91/520/128/492"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/522/0/516/473"), (some "529/133/91/520/128/492"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/522/0/516/1"), (some "529/133/91/520/128/492"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/522/0/516/14"), (some "529/133/91/520/128/492"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/522/0/516/27"), (some "529/133/91/520/128/492"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/522/0/516/43"), (some "529/133/91/520/128/492"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/522/0/516/54"), (some "529/133/91/520/128/492"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/522/0/516/65"), (some "529/133/91/520/128/492"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/522/0/516/77"), (some "529/133/91/520/128/492"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/234/522/0/516/95"), (some "529/133/91/520/128/492"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
