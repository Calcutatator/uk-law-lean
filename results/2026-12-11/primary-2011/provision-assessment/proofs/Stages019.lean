import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"514/134/134/466/130/468", ⟨2011, 8, 31, by decide +kernel⟩, ⟨["489/134/374/501/56"], []⟩, (some [.wales]), .whole⟩]
private def authorities1 : List StartAuthority := []
private def authorities2 : List StartAuthority := [⟨"514/135/28/466/130/130/464", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/58", "489/134/374/501/60"], []⟩, none, .qualified⟩]
private def authorities3 : List StartAuthority := [⟨"514/134/134/466/130/470", ⟨2011, 8, 31, by decide +kernel⟩, ⟨["489/134/374/501/58"], []⟩, (some [.wales]), .qualified⟩]
private def authorities4 : List StartAuthority := [⟨"514/134/134/466/130/473", ⟨2011, 8, 31, by decide +kernel⟩, ⟨["489/134/374/501/60"], []⟩, (some [.wales]), .qualified⟩]
private def authorities5 : List StartAuthority := [⟨"514/134/134/466/130/475", ⟨2011, 8, 31, by decide +kernel⟩, ⟨["489/134/374/501/61"], []⟩, (some [.wales]), .whole⟩]
private def authorities6 : List StartAuthority := [⟨"514/135/28/466/130/130/468", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/63"], []⟩, none, .qualified⟩]
private def authorities7 : List StartAuthority := [⟨"514/134/134/466/130/477", ⟨2011, 8, 31, by decide +kernel⟩, ⟨["489/134/374/501/63"], []⟩, (some [.wales]), .qualified⟩]
private def authorities8 : List StartAuthority := [⟨"514/134/134/466/130/478", ⟨2011, 8, 31, by decide +kernel⟩, ⟨["489/134/374/501/64"], []⟩, (some [.wales]), .whole⟩]
private def authorities9 : List StartAuthority := [⟨"514/135/28/466/130/0/487", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/66"], []⟩, none, .whole⟩]
private def authorities10 : List StartAuthority := [⟨"514/135/28/466/130/130/470", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/67"], []⟩, none, .qualified⟩]
private def authorities11 : List StartAuthority := [⟨"514/134/134/466/130/479", ⟨2011, 8, 31, by decide +kernel⟩, ⟨["489/134/374/501/67"], []⟩, (some [.wales]), .qualified⟩]
private def authorities12 : List StartAuthority := [⟨"514/135/28/466/130/130/473", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/68"], []⟩, none, .qualified⟩]
private def authorities13 : List StartAuthority := [⟨"514/134/134/466/130/480", ⟨2011, 8, 31, by decide +kernel⟩, ⟨["489/134/374/501/68"], []⟩, (some [.wales]), .qualified⟩]
private def authorities14 : List StartAuthority := [⟨"514/135/28/466/130/130/475", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/70"], []⟩, none, .qualified⟩]
private def authorities15 : List StartAuthority := [⟨"514/134/134/466/130/485", ⟨2011, 8, 31, by decide +kernel⟩, ⟨["489/134/374/501/70"], []⟩, (some [.wales]), .qualified⟩]
private def authorities16 : List StartAuthority := [⟨"514/135/28/466/130/130/477", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/71"], []⟩, none, .qualified⟩]
private def authorities17 : List StartAuthority := [⟨"514/134/134/466/130/486", ⟨2011, 8, 31, by decide +kernel⟩, ⟨["489/134/374/501/71"], []⟩, (some [.wales]), .qualified⟩]
private def authorities18 : List StartAuthority := [⟨"514/135/28/466/130/130/478", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/72"], []⟩, none, .qualified⟩]
private def authorities19 : List StartAuthority := [⟨"514/134/134/466/130/487", ⟨2011, 8, 31, by decide +kernel⟩, ⟨["489/134/374/501/72"], []⟩, (some [.wales]), .qualified⟩]
private def authorities20 : List StartAuthority := [⟨"514/135/28/466/130/0/488", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/73"], []⟩, none, .whole⟩]
private def authorities21 : List StartAuthority := [⟨"514/135/28/466/130/130/479", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/74"], []⟩, none, .qualified⟩]
private def authorities22 : List StartAuthority := [⟨"514/134/134/466/130/488", ⟨2011, 8, 31, by decide +kernel⟩, ⟨["489/134/374/501/74"], []⟩, (some [.wales]), .qualified⟩]
private def authorities23 : List StartAuthority := [⟨"514/135/28/466/130/0/490", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/75/0"], []⟩, none, .whole⟩]
private def authorities24 : List StartAuthority := [⟨"514/135/28/466/130/130/480", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/75/130", "489/134/374/501/75/271", "489/134/374/501/75/374"], []⟩, none, .qualified⟩]
private def authorities25 : List StartAuthority := [⟨"514/134/134/466/130/490", ⟨2011, 8, 31, by decide +kernel⟩, ⟨["489/134/374/501/75/130", "489/134/374/501/75/271", "489/134/374/501/75/374"], []⟩, (some [.wales]), .qualified⟩]
private def authorities26 : List StartAuthority := [⟨"514/137/387/466/130/468", ⟨2014, 2, 28, by decide +kernel⟩, ⟨["489/134/374/501/75/392"], []⟩, none, .whole⟩]
private def authorities27 : List StartAuthority := [⟨"514/135/28/466/130/130/485", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/76"], []⟩, none, .qualified⟩]
private def authorities28 : List StartAuthority := [⟨"514/134/134/466/130/493", ⟨2011, 8, 31, by decide +kernel⟩, ⟨["489/134/374/501/76"], []⟩, (some [.wales]), .qualified⟩]
private def authorities29 : List StartAuthority := [⟨"514/135/28/466/130/130/486", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/77"], []⟩, none, .qualified⟩]
private def authorities30 : List StartAuthority := [⟨"514/134/134/466/130/494", ⟨2011, 8, 31, by decide +kernel⟩, ⟨["489/134/374/501/77"], []⟩, (some [.wales]), .qualified⟩]
private def authorities31 : List StartAuthority := [⟨"514/134/134/466/130/497", ⟨2011, 8, 31, by decide +kernel⟩, ⟨["489/134/374/501/78"], []⟩, (some [.wales]), .whole⟩]
private def authorities32 : List StartAuthority := [⟨"489/134/374/501/104/0/464", ⟨2011, 5, 11, by decide +kernel⟩, ⟨["489/134/374/501/401", "489/134/374/501/428", "489/134/374/501/431", "489/134/374/501/434", "489/134/374/501/80"], []⟩, none, .whole⟩]
private def authorities33 : List StartAuthority := [⟨"514/135/28/466/130/0/493", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/82"], []⟩, none, .whole⟩]
private def authorities34 : List StartAuthority := [⟨"514/134/134/466/130/498", ⟨2011, 8, 31, by decide +kernel⟩, ⟨["489/134/374/501/83"], []⟩, (some [.wales]), .whole⟩]
private def authorities35 : List StartAuthority := [⟨"514/134/134/466/130/499", ⟨2011, 8, 31, by decide +kernel⟩, ⟨["489/134/374/501/84", "489/134/374/501/85", "489/134/374/501/86", "489/134/374/501/87", "489/134/374/501/88", "489/134/374/501/90", "489/134/374/501/91", "489/134/374/501/94", "489/134/374/501/96", "489/134/374/501/97"], []⟩, (some [.wales]), .whole⟩]
private def authorities36 : List StartAuthority := [⟨"489/134/374/501/104/0/468", ⟨2011, 5, 11, by decide +kernel⟩, ⟨["489/134/374/501/98", "489/134/374/501/99", "489/134/374/501/100", "489/134/374/501/101", "489/134/374/501/103", "489/134/374/501/104", "489/134/374/501/105"], []⟩, none, .whole⟩]
private def authorities37 : List StartAuthority := [⟨"514/135/28/466/130/0/494", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/102/0"], []⟩, none, .whole⟩]
private def authorities38 : List StartAuthority := [⟨"514/135/28/466/130/130/487", ⟨2012, 4, 30, by decide +kernel⟩, ⟨["489/134/374/501/102/130"], []⟩, none, .qualified⟩]
private def authorities39 : List StartAuthority := [⟨"489/134/374/501/104/0/470", ⟨2011, 5, 11, by decide +kernel⟩, ⟨["489/134/374/500/374/496/463"], []⟩, none, .whole⟩]
private def authorities40 : List StartAuthority := [⟨"489/134/374/501/104/130/473", ⟨2011, 7, 10, by decide +kernel⟩, ⟨["489/134/374/500/374/496/461", "489/134/374/500/374/496/462"], []⟩, none, .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/56"), (some "514/134/134/466/130/468"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/56"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/58"), (some "514/135/28/466/130/130/464"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/58"), (some "514/134/134/466/130/470"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities3, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/58"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/60"), (some "514/135/28/466/130/130/464"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/60"), (some "514/134/134/466/130/473"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities4, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/60"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/61"), (some "514/134/134/466/130/475"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/61"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/63"), (some "514/135/28/466/130/130/468"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/63"), (some "514/134/134/466/130/477"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/63"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/64"), (some "514/134/134/466/130/478"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/64"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/66"), (some "514/135/28/466/130/0/487"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities9, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/66"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/67"), (some "514/135/28/466/130/130/470"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/67"), (some "514/134/134/466/130/479"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/67"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/68"), (some "514/135/28/466/130/130/473"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/68"), (some "514/134/134/466/130/480"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/68"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/70"), (some "514/135/28/466/130/130/475"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities14, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/70"), (some "514/134/134/466/130/485"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/70"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/71"), (some "514/135/28/466/130/130/477"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/71"), (some "514/134/134/466/130/486"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/71"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/72"), (some "514/135/28/466/130/130/478"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/72"), (some "514/134/134/466/130/487"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/72"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/73"), (some "514/135/28/466/130/0/488"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities20, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/73"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/74"), (some "514/135/28/466/130/130/479"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/74"), (some "514/134/134/466/130/488"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities22, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/74"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/75"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/75/0"), (some "514/135/28/466/130/0/490"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities23, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/75/130"), (some "514/135/28/466/130/130/480"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities24, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/75/271"), (some "514/135/28/466/130/130/480"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities24, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/75/374"), (some "514/135/28/466/130/130/480"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities24, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/75/130"), (some "514/134/134/466/130/490"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities25, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/75/271"), (some "514/134/134/466/130/490"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities25, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/75/374"), (some "514/134/134/466/130/490"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities25, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/75/392"), (some "514/137/387/466/130/468"), (some ⟨2014, 2, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities26, .wholeStartAgrees, [⟨2014, 2, 28, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/76"), (some "514/135/28/466/130/130/485"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities27, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/76"), (some "514/134/134/466/130/493"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities28, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/76"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/77"), (some "514/135/28/466/130/130/486"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities29, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/77"), (some "514/134/134/466/130/494"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities30, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/77"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/78"), (some "514/134/134/466/130/497"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities31, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/78"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/80"), (some "489/134/374/501/104/0/464"), (some ⟨2011, 5, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities32, .wholeStartAgrees, [⟨2011, 5, 11, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/82"), (some "514/135/28/466/130/0/493"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities33, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/82"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/83"), (some "514/134/134/466/130/498"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities34, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/83"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/84"), (some "514/134/134/466/130/499"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities35, .scopeUnresolved, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/84"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/85"), (some "514/134/134/466/130/499"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/85"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/86"), (some "514/134/134/466/130/499"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/86"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/87"), (some "514/134/134/466/130/499"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/87"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/88"), (some "514/134/134/466/130/499"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/88"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/90"), (some "514/134/134/466/130/499"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/90"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/91"), (some "514/134/134/466/130/499"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities35, .scopeUnresolved, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/91"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/94"), (some "514/134/134/466/130/499"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/94"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/96"), (some "514/134/134/466/130/499"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/96"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/97"), (some "514/134/134/466/130/499"), (some ⟨2011, 8, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities35, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/97"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/501/98"), (some "489/134/374/501/104/0/468"), (some ⟨2011, 5, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities36, .wholeStartAgrees, [⟨2011, 5, 11, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/99"), (some "489/134/374/501/104/0/468"), (some ⟨2011, 5, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities36, .wholeStartAgrees, [⟨2011, 5, 11, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/100"), (some "489/134/374/501/104/0/468"), (some ⟨2011, 5, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities36, .wholeStartAgrees, [⟨2011, 5, 11, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/101"), (some "489/134/374/501/104/0/468"), (some ⟨2011, 5, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities36, .wholeStartAgrees, [⟨2011, 5, 11, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/102/0"), (some "514/135/28/466/130/0/494"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities37, .wholeStartAgrees, [⟨2012, 4, 30, by decide +kernel⟩], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "489/134/374/501/102/130"), (some "514/135/28/466/130/130/487"), (some ⟨2012, 4, 30, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, authorities38, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/102/130"), (some "489/134/374/501/104/0/470"), (some ⟨2011, 5, 11, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities39, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/102/130"), (some "489/134/374/501/104/130/473"), (some ⟨2011, 7, 11, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities40, .scopeUnresolved, [], 1),
  (⟨(some "489/134/374/501/103"), (some "489/134/374/501/104/0/468"), (some ⟨2011, 5, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities36, .wholeStartAgrees, [⟨2011, 5, 11, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/104"), (some "489/134/374/501/104/0/468"), (some ⟨2011, 5, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities36, .wholeStartAgrees, [⟨2011, 5, 11, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/501/105"), (some "489/134/374/501/104/0/468"), (some ⟨2011, 5, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities36, .wholeStartAgrees, [⟨2011, 5, 11, by decide +kernel⟩], 1),
  (⟨(some "489/134/374/500/0/495/0"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/0/495/130"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/0/495/271"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/0/495/374"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/0/495/392"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1),
  (⟨(some "489/134/374/500/0/495/404"), (some "489/134/374/501/104/271"), none, (some [.england, .wales]), .qualified⟩, authorities1, .dateUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
