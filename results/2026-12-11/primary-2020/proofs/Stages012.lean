import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/0/522/417/516/420"), (some "529/133/421/520/128/515/503"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/422/128"), (some "529/133/421/520/128/515/504"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/429/434/485"), (some "529/133/421/520/128/515/505"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/429/445/491"), (some "529/133/421/520/128/515/506"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/439"), (some "529/133/421/520/128/515/530"), (some ⟨2020, 5, 19, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/0/0"), (some "529/133/455/520/245/491"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/0/128"), (some "529/133/455/520/245/491"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/245/0"), (some "529/133/455/520/356/512/503"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/445/493"), (some "529/133/455/520/356/512/504"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/14"), (some "529/133/455/520/356/512/505"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/27/493"), (some "529/133/455/520/356/512/506"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/223"), (some "529/133/455/520/356/512/507"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/0/522/417/516/106"), (some "529/133/455/520/356/512/530"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/117"), (some "529/133/455/520/356/512/531"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/168"), (some "529/133/455/520/356/512/532"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/190"), (some "529/133/455/520/356/512/533"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/234"), (some "529/133/455/520/356/512/536"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/279"), (some "529/133/455/520/356/512/537"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/301"), (some "529/133/455/520/356/512/538"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/312/493"), (some "529/133/455/520/356/512/539"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/323/495"), (some "529/133/455/520/356/512/540"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/412"), (some "529/133/455/520/356/512/541"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/357/0"), (some "529/133/455/520/356/512/542"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/357/128"), (some "529/133/455/520/356/512/542"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/0/522/417/516/357/417"), (some "529/133/455/520/356/512/542"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/390"), (some "529/133/455/520/356/512/543"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "529/133/455/520/356/512/544"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "528/133/0/522/417/516/410"), (some "529/133/455/520/356/512/545"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/414/245"), (some "529/133/455/520/356/512/546"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/414/417"), (some "529/133/455/520/356/512/546"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/415/0"), (some "529/133/455/520/356/512/547"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/415/128"), (some "529/133/455/520/356/512/547"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/415/356"), (some "529/133/455/520/356/512/547"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/416"), (some "529/133/455/520/356/512/548"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/420"), (some "529/133/455/520/356/512/549"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "529/133/455/520/356/512/550"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/0/522/417/516/438"), (some "529/133/455/520/356/512/551"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/426/0"), (some "529/133/455/520/356/512/552"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/426/356"), (some "529/133/455/520/356/512/552"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/426/417"), (some "529/133/455/520/356/512/552"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/426/445"), (some "529/133/455/520/356/512/552"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/428/0"), (some "529/133/455/520/356/512/553"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/428/128"), (some "529/133/455/520/356/512/553"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/429/445/485"), (some "529/133/455/520/356/512/554"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/431"), (some "529/133/455/520/356/512/555"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/432"), (some "529/133/455/520/356/512/555"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/435"), (some "529/133/455/520/356/512/555"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/436"), (some "529/133/455/520/356/512/555"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/0/522/417/516/437"), (some "529/133/455/520/356/512/555"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/426/417"), (some "528/133/128/520/128/14/493"), (some ⟨2020, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/522/417/516/426/445"), (some "528/133/128/520/128/14/493"), (some ⟨2020, 1, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/523/0"), (some "529/133/455/520/356/485"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/523/128"), (some "529/133/455/520/356/491"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/523/417"), (some "529/133/455/520/356/493"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/0/523/434"), (some "529/133/455/520/356/495"), (some ⟨2020, 1, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/523/117"), (some "529/133/314/520/128/491"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/523/146"), (some "529/133/314/520/128/493"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/461/516/0"), (some "535/133/319/520/128/491"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"535/133/319/520/128/491", ⟨2020, 3, 27, by decide +kernel⟩, ⟨["528/133/445/522/461/517/0", "528/133/445/522/461/516/0", "528/133/445/522/461/516/128"], []⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "528/133/445/522/461/516/128"), (some "535/133/319/520/128/491"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"535/133/319/520/128/491", ⟨2020, 3, 27, by decide +kernel⟩, ⟨["528/133/445/522/461/517/0", "528/133/445/522/461/516/0", "528/133/445/522/461/516/128"], []⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "528/133/445/522/461/516/14"), (some "535/133/319/520/128/493"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"535/133/319/520/128/493", ⟨2020, 3, 27, by decide +kernel⟩, ⟨["528/133/445/522/461/516/14", "528/133/445/522/461/516/27", "528/133/445/522/461/516/43"], []⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/445/522/461/516/27"), (some "535/133/319/520/128/493"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"535/133/319/520/128/493", ⟨2020, 3, 27, by decide +kernel⟩, ⟨["528/133/445/522/461/516/14", "528/133/445/522/461/516/27", "528/133/445/522/461/516/43"], []⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "528/133/445/522/461/516/43"), (some "535/133/319/520/128/493"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"535/133/319/520/128/493", ⟨2020, 3, 27, by decide +kernel⟩, ⟨["528/133/445/522/461/516/14", "528/133/445/522/461/516/27", "528/133/445/522/461/516/43"], []⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "528/133/445/522/1/516/0"), (some "513/133/431/488/128/493"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"513/133/431/488/128/493", ⟨2020, 4, 2, by decide +kernel⟩, ⟨["528/133/445/522/1"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2020, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "528/133/445/522/1/516/128"), (some "513/133/431/488/128/493"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"513/133/431/488/128/493", ⟨2020, 4, 2, by decide +kernel⟩, ⟨["528/133/445/522/1"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2020, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "528/133/445/522/1/516/245"), (some "513/133/431/488/128/493"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"513/133/431/488/128/493", ⟨2020, 4, 2, by decide +kernel⟩, ⟨["528/133/445/522/1"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2020, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "528/133/445/522/1/516/356"), (some "513/133/431/488/128/493"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"513/133/431/488/128/493", ⟨2020, 4, 2, by decide +kernel⟩, ⟨["528/133/445/522/1"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2020, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "528/133/445/522/1/516/417"), (some "513/133/431/488/128/493"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"513/133/431/488/128/493", ⟨2020, 4, 2, by decide +kernel⟩, ⟨["528/133/445/522/1"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2020, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "528/133/445/522/1/516/434"), (some "513/133/431/488/128/493"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"513/133/431/488/128/493", ⟨2020, 4, 2, by decide +kernel⟩, ⟨["528/133/445/522/1"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2020, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "528/133/445/522/1/516/445"), (some "513/133/431/488/128/493"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"513/133/431/488/128/493", ⟨2020, 4, 2, by decide +kernel⟩, ⟨["528/133/445/522/1"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2020, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "528/133/445/522/1/516/461"), (some "513/133/431/488/128/493"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"513/133/431/488/128/493", ⟨2020, 4, 2, by decide +kernel⟩, ⟨["528/133/445/522/1"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2020, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "528/133/445/522/1/516/473"), (some "513/133/431/488/128/493"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"513/133/431/488/128/493", ⟨2020, 4, 2, by decide +kernel⟩, ⟨["528/133/445/522/1"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2020, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "528/133/445/522/1/516/1"), (some "513/133/431/488/128/493"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"513/133/431/488/128/493", ⟨2020, 4, 2, by decide +kernel⟩, ⟨["528/133/445/522/1"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2020, 4, 2, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/445/522/1/516/14"), (some "513/133/431/488/128/493"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"513/133/431/488/128/493", ⟨2020, 4, 2, by decide +kernel⟩, ⟨["528/133/445/522/1"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2020, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "528/133/445/522/1/516/27"), (some "513/133/431/488/128/493"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"513/133/431/488/128/493", ⟨2020, 4, 2, by decide +kernel⟩, ⟨["528/133/445/522/1"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2020, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "528/133/445/522/1/516/43"), (some "513/133/431/488/128/493"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"513/133/431/488/128/493", ⟨2020, 4, 2, by decide +kernel⟩, ⟨["528/133/445/522/1"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2020, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "528/133/445/522/1/516/54"), (some "513/133/431/488/128/493"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"513/133/431/488/128/493", ⟨2020, 4, 2, by decide +kernel⟩, ⟨["528/133/445/522/1"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2020, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "528/133/445/522/1/516/65"), (some "513/133/431/488/128/493"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"513/133/431/488/128/493", ⟨2020, 4, 2, by decide +kernel⟩, ⟨["528/133/445/522/1"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2020, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "528/133/445/522/1/516/77"), (some "513/133/431/488/128/493"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"513/133/431/488/128/493", ⟨2020, 4, 2, by decide +kernel⟩, ⟨["528/133/445/522/1"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2020, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "528/133/445/522/1/516/95"), (some "513/133/431/488/128/493"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"513/133/431/488/128/493", ⟨2020, 4, 2, by decide +kernel⟩, ⟨["528/133/445/522/1"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2020, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "528/133/445/522/1/516/106"), (some "513/133/431/488/128/493"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"513/133/431/488/128/493", ⟨2020, 4, 2, by decide +kernel⟩, ⟨["528/133/445/522/1"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2020, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "528/133/445/522/1/516/117"), (some "513/133/431/488/128/493"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"513/133/431/488/128/493", ⟨2020, 4, 2, by decide +kernel⟩, ⟨["528/133/445/522/1"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2020, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "528/133/445/522/14/516/0"), (some "513/133/431/488/128/495"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/14/516/128"), (some "513/133/431/488/128/495"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/14/516/245"), (some "513/133/431/488/128/497"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/445/522/14/516/356"), (some "513/133/431/488/128/497"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/14/516/417"), (some "513/133/431/488/128/497"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/14/516/434"), (some "513/133/431/488/128/497"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/14/516/445"), (some "513/133/431/488/128/497"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/14/516/461"), (some "513/133/431/488/128/497"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/14/516/473"), (some "513/133/431/488/128/497"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/14/516/1"), (some "513/133/431/488/128/497"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/14/516/117"), (some "513/133/431/488/128/497"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/14/516/129"), (some "513/133/431/488/128/499"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/14/516/157"), (some "513/133/431/488/128/501"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/0"), (some "529/133/343/520/128"), (some ⟨2020, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/128"), (some "529/133/343/520/128"), (some ⟨2020, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
