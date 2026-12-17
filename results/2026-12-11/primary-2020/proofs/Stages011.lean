import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/0/523/368/434"), (some "529/133/82/520/417/501"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/523/368/356"), (some "529/133/421/520/128/512"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"529/133/421/520/128/512", ⟨2020, 5, 19, by decide +kernel⟩, ⟨["528/133/0/523/368/356", "528/133/0/523/368/434"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "528/133/0/523/368/434"), (some "529/133/421/520/128/512"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"529/133/421/520/128/512", ⟨2020, 5, 19, by decide +kernel⟩, ⟨["528/133/0/523/368/356", "528/133/0/523/368/434"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "528/133/0/523/368/356"), (some "529/133/455/520/245/485"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/523/368/356"), (some "529/133/455/520/356/510"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/523/368/434"), (some "529/133/455/520/356/510"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/0/516/0"), (some "529/133/421/520/128/514"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/421/520/128/514", ⟨2020, 5, 19, by decide +kernel⟩, ⟨["528/133/0/522/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 5, 19, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/522/0/516/128"), (some "529/133/421/520/128/514"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/421/520/128/514", ⟨2020, 5, 19, by decide +kernel⟩, ⟨["528/133/0/522/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 5, 19, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/522/0/516/245"), (some "529/133/421/520/128/514"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/421/520/128/514", ⟨2020, 5, 19, by decide +kernel⟩, ⟨["528/133/0/522/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 5, 19, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/522/0/516/356"), (some "529/133/421/520/128/514"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/421/520/128/514", ⟨2020, 5, 19, by decide +kernel⟩, ⟨["528/133/0/522/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 5, 19, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/522/0/516/417"), (some "529/133/421/520/128/514"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/421/520/128/514", ⟨2020, 5, 19, by decide +kernel⟩, ⟨["528/133/0/522/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 5, 19, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/522/0/516/434"), (some "529/133/421/520/128/514"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/421/520/128/514", ⟨2020, 5, 19, by decide +kernel⟩, ⟨["528/133/0/522/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 5, 19, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/0/522/0/516/445"), (some "529/133/421/520/128/514"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/421/520/128/514", ⟨2020, 5, 19, by decide +kernel⟩, ⟨["528/133/0/522/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 5, 19, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/522/0/516/461"), (some "529/133/421/520/128/514"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/421/520/128/514", ⟨2020, 5, 19, by decide +kernel⟩, ⟨["528/133/0/522/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 5, 19, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/522/128/516/157/0"), (some "529/133/82/520/417/502"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/157/128"), (some "529/133/82/520/417/502"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/168"), (some "529/133/82/520/417/502"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/179"), (some "529/133/82/520/417/502"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/190"), (some "529/133/82/520/417/502"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/201"), (some "529/133/82/520/417/502"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/212"), (some "529/133/82/520/417/502"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/223"), (some "529/133/82/520/417/502"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/234"), (some "529/133/82/520/417/502"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/246"), (some "529/133/82/520/417/502"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/0/522/128/516/257"), (some "529/133/82/520/417/502"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/279"), (some "529/133/82/520/417/502"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/301"), (some "529/133/82/520/417/502"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/312"), (some "529/133/82/520/417/502"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/323"), (some "529/133/82/520/417/502"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/334"), (some "529/133/82/520/417/502"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/345"), (some "529/133/82/520/417/502"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/357"), (some "529/133/82/520/417/502"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/54"), (some "529/133/265/520/245/491/503"), (some ⟨2020, 3, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/265/520/245/491/503", ⟨2020, 3, 19, by decide +kernel⟩, ⟨["528/133/0/522/128/516/54", "528/133/0/522/128/516/65", "528/133/0/522/128/516/77", "528/133/0/522/128/516/95"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 3, 19, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/522/128/516/65"), (some "529/133/265/520/245/491/503"), (some ⟨2020, 3, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/265/520/245/491/503", ⟨2020, 3, 19, by decide +kernel⟩, ⟨["528/133/0/522/128/516/54", "528/133/0/522/128/516/65", "528/133/0/522/128/516/77", "528/133/0/522/128/516/95"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 3, 19, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/522/128/516/77"), (some "529/133/265/520/245/491/503"), (some ⟨2020, 3, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/265/520/245/491/503", ⟨2020, 3, 19, by decide +kernel⟩, ⟨["528/133/0/522/128/516/54", "528/133/0/522/128/516/65", "528/133/0/522/128/516/77", "528/133/0/522/128/516/95"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 3, 19, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/522/128/516/95"), (some "529/133/265/520/245/491/503"), (some ⟨2020, 3, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/265/520/245/491/503", ⟨2020, 3, 19, by decide +kernel⟩, ⟨["528/133/0/522/128/516/54", "528/133/0/522/128/516/65", "528/133/0/522/128/516/77", "528/133/0/522/128/516/95"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 3, 19, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/0/522/128/516/129"), (some "529/133/265/520/245/491/504"), (some ⟨2020, 3, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/265/520/245/491/504", ⟨2020, 3, 19, by decide +kernel⟩, ⟨["528/133/0/522/128/516/129", "528/133/0/522/128/516/146"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 3, 19, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/522/128/516/146"), (some "529/133/265/520/245/491/504"), (some ⟨2020, 3, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/265/520/245/491/504", ⟨2020, 3, 19, by decide +kernel⟩, ⟨["528/133/0/522/128/516/129", "528/133/0/522/128/516/146"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 3, 19, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/522/128/516/157/245"), (some "529/133/265/520/245/491/505"), (some ⟨2020, 3, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/268"), (some "529/133/265/520/245/491/506"), (some ⟨2020, 3, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/265/520/245/491/506", ⟨2020, 3, 19, by decide +kernel⟩, ⟨["528/133/0/522/128/516/268"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 3, 19, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/522/128/516/0"), (some "529/133/455/520/356/511"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/128"), (some "529/133/455/520/356/511"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/245"), (some "529/133/455/520/356/511"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/356"), (some "529/133/455/520/356/511"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/417"), (some "529/133/455/520/356/511"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/434"), (some "529/133/455/520/356/511"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/445"), (some "529/133/455/520/356/511"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/461"), (some "529/133/455/520/356/511"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/0/522/128/516/473"), (some "529/133/455/520/356/511"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/1"), (some "529/133/455/520/356/511"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/14"), (some "529/133/455/520/356/511"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/27"), (some "529/133/455/520/356/511"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/43"), (some "529/133/455/520/356/511"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/106"), (some "529/133/455/520/356/511"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/117"), (some "529/133/455/520/356/511"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/290"), (some "529/133/455/520/356/511"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/128/516/368"), (some "529/133/455/520/356/511"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/245/516/0"), (some "529/133/82/520/417/503"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/245/516/128"), (some "529/133/82/520/417/503"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/245/516/245"), (some "529/133/82/520/417/503"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/0/522/245/516/356"), (some "529/133/82/520/417/503"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/245/516/434"), (some "529/133/82/520/417/503"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/245/516/445"), (some "529/133/82/520/417/503"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/245/516/461"), (some "529/133/82/520/417/503"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/245/516/417"), (some "529/133/421/520/128/509"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"529/133/421/520/128/509", ⟨2020, 5, 19, by decide +kernel⟩, ⟨["528/133/0/523/168"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "528/133/0/522/245/516/417"), (some "529/133/265/520/356"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/265/520/356", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["528/133/0/522/245/516/417"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/522/417/516/430"), (some "529/133/82/520/356/491"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"529/133/82/520/356/491", ⟨2020, 12, 31, by decide +kernel⟩, ⟨["528/133/0/522/417/516/430"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 12, 31, by decide +kernel⟩], 1),
  (⟨(some "528/133/0/522/417/516/434"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/473"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/1"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/27/495"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/43"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/0/522/417/516/54"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/65"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/77"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/106"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/117"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/146"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/168"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/190"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/201"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/223"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/234"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/246"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/0/522/417/516/290"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/312/495"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/323/485"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/323/497"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/323/499"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/345"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/357/245"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/357/356"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .targetUnresolved, [], 3),
  (⟨(some "528/133/0/522/417/516/415/245"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/428/245"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/429/445/485"), (some "529/133/82/520/417/508"), (some ⟨2020, 12, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel
