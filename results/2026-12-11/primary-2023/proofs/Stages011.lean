import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/270/486/64/477/392"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/394"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/397"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/399"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/400"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/402"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/403"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/404"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/405"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/407"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/410"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/413"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/270/486/64/477/417"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/419"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/421"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/422"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/424"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/425"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/427"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/428"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/429"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/431"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/2"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/6"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/270/486/64/477/7"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/8"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/9"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/10"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/12"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/14"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/17"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/18"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/21"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/24"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/26"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/27"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/270/486/64/477/29"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/32"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/33"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/35"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/37"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/39"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/41"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/44"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/45"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/49"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/50"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/53"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/270/486/64/477/54"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/57"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/59"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/62"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/65"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/66"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/68"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/70"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/72"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/73"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/75"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/77"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/270/486/64/477/78"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/80"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/82"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/84"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/87"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/89"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/90"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/91"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/92"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/93"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/95"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/96"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/270/486/64/477/98"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/99"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/100"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/101"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/102"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/104"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/105"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/106"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/107"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/108"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/110"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/111"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "437/160/270/486/64/477/114"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/115"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/116"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/117"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/118"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/119"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/120"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/121"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/123"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/124"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/125"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "437/160/270/486/64/477/126"), (some "437/160/270/487/174/155"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
