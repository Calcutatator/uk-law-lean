import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/473/522/128/516/452"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/455"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/456"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/457"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/458"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/460"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/462"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/463"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/464"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/465"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/467"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/468"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/473/522/128/516/469"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/470"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/471"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/472"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/474"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/475"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/476"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/477"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/478"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/479"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/480"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/481"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/473/522/128/516/482"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/483"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/2"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/3"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/4"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/5"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/6"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/7"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/9"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/11"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/12"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/13"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/473/522/128/516/15"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/16"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/17"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/18"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/19"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/20"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/21"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/22"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/24"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/26"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/28"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/30"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/473/522/128/516/31"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/32"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/34"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/35"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/37"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/39"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/41"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/42"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/44"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/45"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/46"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/47"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/473/522/128/516/48"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/49"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/50"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/51"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/52"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/53"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/55"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/56"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/523/0"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/523/128"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/523/245"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/523/356"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/14/523/417"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/523/434/0"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/0"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/128"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/245"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/356"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/417"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/434"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/445"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/461"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/473"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/1"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/14/522/516/14"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/27"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/43"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/54"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/65"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/77"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/95"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/106"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/117"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/129"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/146"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/14/522/516/157"), (some "529/135/227/520/128"), (some ⟨2022, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
