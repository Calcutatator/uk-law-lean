import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/227/405/302"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/304"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/306"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/308"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/310"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/311"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/312"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/314"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/315"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/317"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/320"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/321"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/227/405/323"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/324"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/325"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/326"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/327"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/329"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/330"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/332"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/334"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/339"), (some "412/153/227/405/133/281"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/342"), (some "412/153/227/405/133/281"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/344"), (some "412/153/227/405/133/281"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/227/405/345"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/346"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/349"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/350"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/351"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/2"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/4"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/7"), (some "412/153/227/405/133/281"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/9"), (some "412/153/227/405/133/281"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/12"), (some "412/153/227/405/133/281"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/13"), (some "412/153/227/405/133/281"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/15"), (some "412/153/227/405/133/281"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/227/405/16"), (some "412/153/227/405/133/281"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/18"), (some "412/153/227/405/133/281"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/20"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/23"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/26"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/27"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/29"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/31"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/33"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/34"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/36"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/37"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/227/405/39"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/42"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/44"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/46"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/50"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/52"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/53"), (some "412/153/227/405/133/281"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/54"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/56"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/58"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/60"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/62"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/227/405/63"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/65"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/67"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/68"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/70"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/73"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/75"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/76"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/78"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/80"), (some "412/153/227/405/133/281"), none, (some [.scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/83"), (some "412/153/227/405/133/281"), none, (some [.scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/84"), (some "412/153/227/405/133/281"), none, (some [.scotland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/227/405/85"), (some "412/153/227/405/133/281"), none, (some [.scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/87"), (some "412/153/227/405/133/281"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/88"), (some "412/153/227/405/133/281"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/89"), (some "412/153/227/405/133/281"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/90"), (some "412/153/227/405/133/281"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/91"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/92"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/94"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/95"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/96"), (some "412/153/227/405/133/281"), none, (some [.scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/97"), (some "412/153/227/405/133/281"), none, (some [.scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/98"), (some "412/153/227/405/133/281"), none, (some [.scotland]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/227/405/99"), (some "412/153/227/405/133/281"), none, (some [.scotland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/100"), (some "412/153/227/405/133/281"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/101"), (some "412/153/227/405/133/281"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/102"), (some "412/153/227/405/133/281"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/103"), (some "412/153/227/405/133/281"), none, (some [.northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/105"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/106"), none, none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/107"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/108"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/109"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/110"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/227/405/111"), (some "412/153/227/405/133/281"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
