import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/326"), (some "412/153/228/405/163/258/375"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/375", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/323", "412/153/228/405/324", "412/153/228/405/325", "412/153/228/405/326", "412/153/228/405/327", "412/153/228/405/329"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/327"), (some "412/153/228/405/163/258/375"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/375", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/323", "412/153/228/405/324", "412/153/228/405/325", "412/153/228/405/326", "412/153/228/405/327", "412/153/228/405/329"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/329"), (some "412/153/228/405/163/258/375"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/375", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/323", "412/153/228/405/324", "412/153/228/405/325", "412/153/228/405/326", "412/153/228/405/327", "412/153/228/405/329"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/330"), (some "412/153/228/405/163/0"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/332"), (some "413/153/265/401/258/382"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/332"), (some "412/153/228/405/163/241/392"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/334"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/339"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/342"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/344"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/345"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/346"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/349"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/350"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/351"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/2"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/4"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/7"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/9"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/12"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/13"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/15"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/16"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/18"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/20"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/23"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/26"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/27"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/29"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/31"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/33"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/34"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/36"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/37"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/39"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/42"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/44"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/46"), (some "412/153/228/405/163/258/380"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/380", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/46", "412/153/228/405/50"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/50"), (some "412/153/228/405/163/258/380"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/380", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/46", "412/153/228/405/50"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/52"), (some "412/153/228/405/163/258/382"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/382", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/52"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/53"), (some "412/153/228/405/163/258/384"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/384", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/53", "412/153/228/405/54", "412/153/228/405/56", "412/153/228/405/58"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/54"), (some "412/153/228/405/163/258/384"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/384", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/53", "412/153/228/405/54", "412/153/228/405/56", "412/153/228/405/58"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/56"), (some "412/153/228/405/163/258/384"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/384", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/53", "412/153/228/405/54", "412/153/228/405/56", "412/153/228/405/58"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/58"), (some "412/153/228/405/163/258/384"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/384", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/53", "412/153/228/405/54", "412/153/228/405/56", "412/153/228/405/58"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/60"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨none, (some "413/153/265/401/258/388"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "413/153/265/401/258/384"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "412/153/228/405/60/225/360/375"), (some "413/153/265/401/258/386"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/62"), (some "412/153/228/405/163/258/386"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/386", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/62", "412/153/228/405/63"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/63"), (some "412/153/228/405/163/258/386"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/386", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/62", "412/153/228/405/63"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/65"), (some "412/153/228/405/163/241/394"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/241/394", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/65"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/67"), (some "413/153/265/401/258/392"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/67"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/68"), (some "413/153/265/401/258/392"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/68"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/70"), (some "412/153/228/405/163/258/388"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/388", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/70"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/73"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/73/0"), (some "413/153/265/401/258/392"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/73/148"), (some "413/153/265/401/258/392"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/73/225"), (some "413/153/265/401/258/392"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/73/241"), (some "413/153/265/401/258/392"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/73/258"), (some "413/153/265/401/258/392"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/73/281"), (some "413/153/265/401/258/392"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/73/300"), (some "413/153/265/401/258/394"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/75"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/75/0"), (some "413/153/265/401/258/392"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/75/148"), (some "413/153/265/401/258/392"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/75/225"), (some "413/153/265/401/258/394"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/76"), (some "412/153/228/405/163/258/392"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/392", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/76"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/78"), (some "413/153/265/401/258/392"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/78"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/80"), (some "412/153/228/405/163/241/398"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/241/398", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/80", "412/153/228/405/83", "412/153/228/405/84", "412/153/228/405/85"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/83"), (some "412/153/228/405/163/241/398"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"412/153/228/405/163/241/398", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/80", "412/153/228/405/83", "412/153/228/405/84", "412/153/228/405/85"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/84"), (some "412/153/228/405/163/241/398"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/241/398", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/80", "412/153/228/405/83", "412/153/228/405/84", "412/153/228/405/85"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/85"), (some "412/153/228/405/163/241/398"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"412/153/228/405/163/241/398", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/80", "412/153/228/405/83", "412/153/228/405/84", "412/153/228/405/85"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/87"), (some "412/153/228/405/163/258/394"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/394", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/87", "412/153/228/405/88", "412/153/228/405/89", "412/153/228/405/90", "412/153/228/405/91"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/88"), (some "412/153/228/405/163/258/394"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/394", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/87", "412/153/228/405/88", "412/153/228/405/89", "412/153/228/405/90", "412/153/228/405/91"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/89"), (some "412/153/228/405/163/258/394"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/394", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/87", "412/153/228/405/88", "412/153/228/405/89", "412/153/228/405/90", "412/153/228/405/91"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/90"), (some "412/153/228/405/163/258/394"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/394", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/87", "412/153/228/405/88", "412/153/228/405/89", "412/153/228/405/90", "412/153/228/405/91"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/91"), (some "412/153/228/405/163/258/394"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/394", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/87", "412/153/228/405/88", "412/153/228/405/89", "412/153/228/405/90", "412/153/228/405/91"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/92"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/94"), (some "412/153/228/405/163/258/398"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/398", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/94", "412/153/228/405/95"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/95"), (some "412/153/228/405/163/258/398"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/398", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/94", "412/153/228/405/95"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/96"), (some "413/153/265/401/258/398"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/96"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/97"), (some "412/153/228/405/163/258/400"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/400", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/97"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/98"), (some "412/153/228/405/163/258/403"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/403", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/98"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/99"), (some "413/153/265/401/258/400"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/99"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/100"), (some "413/153/265/401/258/403"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/100"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/101"), (some "412/153/228/405/163/258/408"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/408", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/101", "412/153/228/405/102", "412/153/228/405/103", "412/153/228/405/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/102"), (some "412/153/228/405/163/258/408"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/408", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/101", "412/153/228/405/102", "412/153/228/405/103", "412/153/228/405/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/103"), (some "412/153/228/405/163/258/408"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/408", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/101", "412/153/228/405/102", "412/153/228/405/103", "412/153/228/405/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/105"), (some "412/153/228/405/163/258/408"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/408", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/101", "412/153/228/405/102", "412/153/228/405/103", "412/153/228/405/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/106/0"), (some "412/153/228/405/163/241/400"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
