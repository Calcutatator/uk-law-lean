import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/290/11"), (some "300/110/133/255/108/258"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/12"), (some "300/110/133/255/108/258"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/14"), (some "300/110/133/255/108/258"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/15"), (some "300/110/133/255/108/258"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/16"), (some "300/110/133/255/108/258"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/20"), (some "300/110/133/255/108/258"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/22"), (some "300/110/133/255/108/258"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/23"), (some "300/110/133/255/108/258"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/24"), (some "300/110/133/255/108/258"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/26"), (some "300/110/133/255/108/258"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/27"), (some "300/110/133/255/108/258"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/28"), (some "300/110/133/255/134/258"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/290/30"), (some "300/110/133/255/134/258"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/33"), (some "300/110/133/255/134/258"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/34"), (some "300/110/133/255/108/260"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/36"), (some "300/110/133/255/108/260"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/52"), (some "300/110/133/255/108/262"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/54"), (some "300/110/133/255/108/262"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/56"), (some "300/110/133/255/108/262"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/57"), (some "300/110/133/255/108/262"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/58"), (some "300/110/133/255/108/262"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/59"), (some "300/110/133/255/108/262"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/60"), (some "300/110/133/255/108/262"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "300/110/133/255/108/262"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 2)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/290/64/108"), (some "300/110/133/255/108/262"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/64/134"), (some "300/110/133/255/108/262"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/67/0/253"), (some "300/110/133/255/108/262"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/67/108"), (some "300/110/133/255/108/262"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/69/0"), (some "300/110/133/255/108/262"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/69/108"), (some "300/110/133/255/108/262"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/69/134"), (some "300/110/133/255/108/262"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/70/0"), (some "300/110/133/255/108/262"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "300/110/133/255/108/262"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .targetUnresolved, [], 2),
  (⟨(some "256/110/0/290/73/207/258"), (some "300/110/133/255/108/262"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/76"), (some "300/110/133/255/108/262"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/77"), (some "300/110/133/255/108/262"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/290/87/154/258"), (some "300/110/133/255/108/264"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/87/154/260"), (some "300/110/133/255/108/264"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/87/174"), (some "300/110/133/255/108/264"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/90/0"), (some "300/110/120/255/108/269"), (some ⟨2021, 3, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/90/108"), (some "300/110/120/255/187/282"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/90/134"), (some "300/110/120/255/187/282"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/91"), (some "300/110/120/255/187/285"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/92"), (some "300/110/120/255/134/253"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/93"), (some "300/110/120/255/134/258"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/290/96"), (some "300/110/133/255/108/266"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/0/283/108/154"), (some "300/110/133/255/108/268"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/0/283/108/174"), (some "300/110/133/255/108/268"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/0/283/187/108/258"), (some "300/110/133/255/108/268"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "300/110/42/255/108/258"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.wales]), .qualified⟩, [⟨"300/110/42/255/108/258", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["256/110/0/289/108/283/0/134", "256/110/0/289/108/283/0/154", "256/110/0/289/108/283/0/174", "256/110/0/289/108/283/0/207", "256/110/0/289/108/283/0/237", "256/110/0/289/108/283/174", "256/110/0/289/108/283/53"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "256/110/0/289/108/283/0/237"), (some "300/110/42/255/108/258"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"300/110/42/255/108/258", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["256/110/0/289/108/283/0/134", "256/110/0/289/108/283/0/154", "256/110/0/289/108/283/0/174", "256/110/0/289/108/283/0/207", "256/110/0/289/108/283/0/237", "256/110/0/289/108/283/174", "256/110/0/289/108/283/53"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "256/110/0/289/108/283/174"), (some "300/110/42/255/108/258"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"300/110/42/255/108/258", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["256/110/0/289/108/283/0/134", "256/110/0/289/108/283/0/154", "256/110/0/289/108/283/0/174", "256/110/0/289/108/283/0/207", "256/110/0/289/108/283/0/237", "256/110/0/289/108/283/174", "256/110/0/289/108/283/53"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "256/110/0/289/108/283/53"), (some "300/110/42/255/108/258"), (some ⟨2021, 11, 17, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"300/110/42/255/108/258", ⟨2021, 11, 17, by decide +kernel⟩, ⟨["256/110/0/289/108/283/0/134", "256/110/0/289/108/283/0/154", "256/110/0/289/108/283/0/174", "256/110/0/289/108/283/0/207", "256/110/0/289/108/283/0/237", "256/110/0/289/108/283/174", "256/110/0/289/108/283/53"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 11, 17, by decide +kernel⟩], 1),
  (⟨(some "256/110/0/289/134/283/0"), (some "300/110/120/255/154/260"), (some ⟨2021, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/134/283/108"), (some "300/110/120/255/154/260"), (some ⟨2021, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/134/283/134"), (some "300/110/120/255/154/260"), (some ⟨2021, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/134/283/154"), (some "300/110/120/255/154/260"), (some ⟨2021, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/134/283/174"), (some "300/110/120/255/154/260"), (some ⟨2021, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/134/283/187"), (some "300/110/120/255/154/260"), (some ⟨2021, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/134/283/207"), (some "300/110/120/255/154/260"), (some ⟨2021, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/134/283/225"), (some "300/110/120/255/154/260"), (some ⟨2021, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/134/283/237"), (some "300/110/120/255/187/286"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/134/283/1"), (some "300/110/120/255/187/286"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/134/283/19"), (some "300/110/120/255/187/286"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/134/283/35"), (some "300/110/120/255/187/286"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/134/283/53"), (some "300/110/120/255/187/286"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/134/283/66"), (some "300/110/120/255/187/286"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/134/283/78"), (some "300/110/120/255/187/286"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/154/283/0"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/154/283/108"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/154/283/134"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/154/283/154"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/154/283/174"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/154/283/187"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/154/283/207"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/154/283/225"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/154/283/237"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/154/283/1"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/154/283/19"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/154/283/35"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/154/283/53"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/154/283/66"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/154/283/78"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/154/283/88"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/154/283/97/0"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/154/283/97/108"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/154/283/97/134"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/154/283/105"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/154/283/106"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/154/283/109"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/154/283/117"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/154/283/118"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/154/283/119"), (some "300/110/146/255/108/260"), (some ⟨2021, 5, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/174/283/0"), (some "300/110/120/255/187/288"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/174/283/108"), (some "300/110/120/255/187/288"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/174/283/134"), (some "300/110/120/255/187/288"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
