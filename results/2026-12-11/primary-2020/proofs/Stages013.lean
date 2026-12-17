import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/445/522/27/516/245"), (some "529/133/343/520/128"), (some ⟨2020, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/356"), (some "529/133/343/520/128"), (some ⟨2020, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/417"), (some "529/133/343/520/128"), (some ⟨2020, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/434"), (some "529/133/343/520/128"), (some ⟨2020, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/445"), (some "529/133/343/520/128"), (some ⟨2020, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/461"), (some "529/133/343/520/128"), (some ⟨2020, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/473"), (some "529/133/343/520/128"), (some ⟨2020, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/1"), (some "529/133/343/520/128"), (some ⟨2020, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/14"), (some "529/133/343/520/128"), (some ⟨2020, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/27"), (some "529/133/343/520/128"), (some ⟨2020, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/43"), (some "529/133/343/520/128"), (some ⟨2020, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/54"), (some "529/133/343/520/128"), (some ⟨2020, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/445/522/27/516/65"), (some "529/133/343/520/128"), (some ⟨2020, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/77"), (some "529/133/343/520/128"), (some ⟨2020, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/95"), (some "529/133/343/520/128"), (some ⟨2020, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/106"), (some "529/133/343/520/128"), (some ⟨2020, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/117"), (some "535/133/319/520/245"), (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/129"), (some "535/133/319/520/245"), (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/146"), (some "535/133/319/520/245"), (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/157"), (some "535/133/319/520/245"), (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/168"), (some "535/133/319/520/245"), (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/179"), (some "535/133/319/520/245"), (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/190"), (some "535/133/319/520/245"), (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/201"), (some "535/133/319/520/245"), (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/445/522/27/516/212"), (some "535/133/319/520/245"), (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/223"), (some "535/133/319/520/245"), (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/234"), (some "535/133/319/520/245"), (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/246"), (some "535/133/319/520/245"), (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/257"), (some "535/133/319/520/245"), (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/268"), (some "535/133/319/520/245"), (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/279"), (some "535/133/319/520/245"), (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/290"), (some "535/133/319/520/245"), (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/27/516/301"), (some "535/133/319/520/245"), (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/0"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/128"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/245"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/445/522/43/516/356"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/417"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/434"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/445"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/461"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/473"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/1"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/14"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/27"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/43"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/54"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/65"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/445/522/43/516/77"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/95"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/106"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/117"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/129"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/146"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/157"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/168"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/179"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/190"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/201"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/212"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/445/522/43/516/223"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/234"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/522/43/516/246"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/523/65"), (some "529/133/343/520/128"), (some ⟨2020, 3, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/523/65"), (some "535/133/319/520/245"), (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/523/77"), (some "524/133/30/520/128/485"), (some ⟨2020, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/30/520/128/485", ⟨2020, 4, 5, by decide +kernel⟩, ⟨["528/133/445/523/77"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "528/133/445/523/95"), (some "524/133/30/520/128/491"), (some ⟨2020, 4, 5, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/30/520/128/491", ⟨2020, 4, 5, by decide +kernel⟩, ⟨["528/133/445/523/95"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 4, 5, by decide +kernel⟩], 1),
  (⟨(some "528/133/445/523/106"), (some "529/133/314/520/128/485"), (some ⟨2020, 3, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/445/523/1"), (some "535/133/319/520/128/485"), (some ⟨2020, 3, 27, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"535/133/319/520/128/485", ⟨2020, 3, 27, by decide +kernel⟩, ⟨["528/133/445/523/1"], ["528/133/445/523/1/128", "528/133/445/523/1/245", "528/133/445/523/1/356"]⟩, (some [.wales]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "528/133/445/523/1/245"), (some "513/133/431/488/128/485"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"513/133/431/488/128/485", ⟨2020, 4, 2, by decide +kernel⟩, ⟨["528/133/445/523/1/245"], []⟩, (some [.northernIreland]), .whole⟩], .wholeStartAgrees, [⟨2020, 4, 2, by decide +kernel⟩], 1),
  (⟨(some "528/133/445/523/1/356"), (some "513/133/431/488/128/491"), (some ⟨2020, 4, 2, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/523/0"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/473/523/128"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/523/245"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/523/356"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/523/417"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/0"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/128"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/245"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/356"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/417"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/434"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/445"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/461"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/473/522/0/516/473"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/1"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/14"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/27"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/43"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/54"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/65"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/77"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/95"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/106"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/117"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/129"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
