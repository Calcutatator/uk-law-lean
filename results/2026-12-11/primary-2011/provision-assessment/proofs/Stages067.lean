import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := [⟨"508/135/408/466/404/468", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/131/501/84/0", "507/134/131/501/84/130", "507/134/131/501/84/271/464", "507/134/131/501/84/374", "507/134/131/501/84/392"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities1 : List StartAuthority := [⟨"514/135/444/466/271/468", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/131/501/84/271/468", "507/134/131/501/84/271/470"], []⟩, (some [.wales]), .whole⟩]
private def authorities2 : List StartAuthority := [⟨"508/135/408/466/404/470", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/131/501/85", "507/134/131/501/86", "507/134/131/501/87", "507/134/131/501/88"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities3 : List StartAuthority := []
private def authorities4 : List StartAuthority := [⟨"508/136/432/466/271", ⟨2013, 10, 1, by decide +kernel⟩, ⟨["507/134/131/501/90", "507/134/131/500/69"], []⟩, none, .whole⟩]
private def authorities5 : List StartAuthority := [⟨"508/135/400/466/374/0/499", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/131/501/102"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities6 : List StartAuthority := [⟨"508/135/408/466/404/473", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/131/501/104", "507/134/131/501/105"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities7 : List StartAuthority := [⟨"508/136/423/466/130/464", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["507/134/131/501/107/0"], []⟩, (some [.england]), .qualified⟩]
private def authorities8 : List StartAuthority := [⟨"508/136/423/466/130/468", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["507/134/131/501/107/130", "507/134/131/501/107/271"], []⟩, (some [.england]), .whole⟩]
private def authorities9 : List StartAuthority := [⟨"508/136/423/466/130/470", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["507/134/131/501/108"], []⟩, (some [.england]), .whole⟩]
private def authorities10 : List StartAuthority := [⟨"508/136/423/466/130/473", ⟨2013, 4, 1, by decide +kernel⟩, ⟨["507/134/131/501/109"], []⟩, (some [.england]), .whole⟩]
private def authorities11 : List StartAuthority := [⟨"508/135/408/466/433/470", ⟨2012, 4, 6, by decide +kernel⟩, ⟨["507/134/131/501/111"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities12 : List StartAuthority := [⟨"508/135/408/466/404/475", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/131/501/112", "507/134/131/501/113", "507/134/131/501/114"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities13 : List StartAuthority := [⟨"508/135/400/466/374/0/509", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/131/501/114/0", "507/134/131/501/114/130"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities14 : List StartAuthority := [⟨"508/135/3/466/271/464", ⟨2012, 5, 3, by decide +kernel⟩, ⟨["507/134/131/501/115"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities15 : List StartAuthority := [⟨"508/135/408/466/404/477", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/131/501/116"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities16 : List StartAuthority := [⟨"508/135/400/466/374/0/515", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/131/501/118"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities17 : List StartAuthority := [⟨"508/135/408/466/374/464", ⟨2012, 3, 31, by decide +kernel⟩, ⟨["507/134/131/501/119/0"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities18 : List StartAuthority := [⟨"508/135/400/466/374/0/522", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/131/501/119/130", "507/134/131/501/119/271", "507/134/131/501/119/374", "507/134/131/501/119/392"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities19 : List StartAuthority := [⟨"508/135/3/466/271/468", ⟨2012, 5, 3, by decide +kernel⟩, ⟨["507/134/131/501/120"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities20 : List StartAuthority := [⟨"508/135/400/466/374/0/523", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/131/501/121", "507/134/131/501/122"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities21 : List StartAuthority := [⟨"508/135/400/466/374/0/465", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/131/500/117/495/271"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities22 : List StartAuthority := [⟨"508/135/408/466/404/478", ⟨2012, 4, 1, by decide +kernel⟩, ⟨["507/134/131/501/123/0"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities23 : List StartAuthority := [⟨"508/135/408/466/374/468", ⟨2012, 3, 31, by decide +kernel⟩, ⟨["507/134/131/501/123/130"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities24 : List StartAuthority := [⟨"508/135/400/466/374/0/469", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/131/501/125/271/475", "507/134/131/501/125/271/477", "507/134/131/501/125/392"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities25 : List StartAuthority := [⟨"508/135/400/466/374/0/471", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/131/501/169", "507/134/131/501/170"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities26 : List StartAuthority := [⟨"508/135/3/466/271/470", ⟨2012, 5, 3, by decide +kernel⟩, ⟨["507/134/131/501/171", "507/134/131/501/172", "507/134/131/501/173", "507/134/131/501/174", "507/134/131/501/176"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities27 : List StartAuthority := [⟨"508/135/400/466/374/0/474", ⟨2012, 1, 15, by decide +kernel⟩, ⟨["507/134/131/501/178"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities28 : List StartAuthority := [⟨"508/135/3/466/271/473", ⟨2012, 5, 3, by decide +kernel⟩, ⟨["507/134/131/501/179"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities29 : List StartAuthority := [⟨"508/135/408/466/433/473", ⟨2012, 4, 6, by decide +kernel⟩, ⟨["507/134/131/501/180"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities30 : List StartAuthority := [⟨"508/135/408/466/271/464", ⟨2012, 3, 30, by decide +kernel⟩, ⟨["507/134/131/501/182"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities31 : List StartAuthority := [⟨"508/135/3/466/130/468", ⟨2012, 4, 4, by decide +kernel⟩, ⟨["507/134/131/500/0"], []⟩, (some [.england, .wales]), .whole⟩]
private def authorities32 : List StartAuthority := [⟨"508/135/3/466/374/468", ⟨2012, 5, 4, by decide +kernel⟩, ⟨["507/134/131/500/130", "507/134/131/500/271"], []⟩, (some [.england, .wales]), .remainder⟩]
private def authorities33 : List StartAuthority := [⟨"508/134/255/466/130/475", ⟨2011, 12, 3, by decide +kernel⟩, ⟨["507/134/131/501/153", "507/134/131/500/130"], []⟩, none, .qualified⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "508/135/408/466/404/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities0, .targetUnresolved, [], 1),
  (⟨(some "507/134/131/501/84/271/468"), (some "514/135/444/466/271/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/84/271/470"), (some "514/135/444/466/271/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities1, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/85"), (some "508/135/408/466/404/470"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/86"), (some "508/135/408/466/404/470"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/87"), (some "508/135/408/466/404/470"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/87"), (some "508/135/400/466/374/0/498"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/88"), (some "508/135/408/466/404/470"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities2, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/90"), (some "508/136/432/466/271"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities4, .wholeStartAgrees, [⟨2013, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "507/134/131/501/102"), (some "508/135/400/466/374/0/499"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities5, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/104"), (some "508/135/408/466/404/473"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/104"), (some "508/135/400/466/374/0/503"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/501/105"), (some "508/135/408/466/404/473"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities6, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/107/0"), (some "508/136/423/466/130/464"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities7, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/107/130"), (some "508/136/423/466/130/468"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/107/271"), (some "508/136/423/466/130/468"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities8, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/108"), (some "508/136/423/466/130/470"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities9, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/109"), (some "508/136/423/466/130/473"), (some ⟨2013, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities10, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/111"), (some "508/135/408/466/433/470"), (some ⟨2012, 4, 6, by decide +kernel⟩), none, .qualified⟩, authorities11, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/112"), (some "508/135/408/466/404/475"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/113"), (some "508/135/408/466/404/475"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/113"), (some "508/135/400/466/374/0/504"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/114/0"), (some "508/135/400/466/374/0/509"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities13, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/114/130"), (some "508/135/400/466/374/0/509"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities13, .scopeUnresolved, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/501/114/271"), (some "508/135/408/466/404/475"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/114/374"), (some "508/135/408/466/404/475"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities12, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/114/271"), (some "508/135/400/466/374/0/513"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/114/374"), (some "508/135/400/466/374/0/513"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/115"), (some "508/135/3/466/271/464"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities14, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/116"), (some "508/135/408/466/404/477"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities15, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/118"), (some "508/135/400/466/374/0/515"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities16, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/119/0"), (some "508/135/408/466/374/464"), (some ⟨2012, 3, 31, by decide +kernel⟩), none, .whole⟩, authorities17, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/119/130"), (some "508/135/400/466/374/0/522"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/119/271"), (some "508/135/400/466/374/0/522"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/119/374"), (some "508/135/400/466/374/0/522"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities18, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/119/392"), (some "508/135/400/466/374/0/522"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities18, .scopeUnresolved, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/501/120"), (some "508/135/3/466/271/468"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities19, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/121"), (some "508/135/400/466/374/0/523"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities20, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/122"), (some "508/135/400/466/374/0/523"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities20, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/123"), (some "508/135/400/466/374/0/465"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities21, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/123/0"), (some "508/135/408/466/404/478"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities22, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/123/130"), (some "508/135/408/466/374/468"), (some ⟨2012, 3, 31, by decide +kernel⟩), none, .whole⟩, authorities23, .scopeUnresolved, [], 1),
  (⟨none, (some "508/135/400/466/374/0/469"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities24, .targetUnresolved, [], 1),
  (⟨(some "507/134/131/501/169"), (some "508/135/400/466/374/0/471"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities25, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/170"), (some "508/135/400/466/374/0/471"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities25, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/171"), (some "508/135/3/466/271/470"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities26, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/172"), (some "508/135/3/466/271/470"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities26, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/173"), (some "508/135/3/466/271/470"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities26, .scopeUnresolved, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/501/174"), (some "508/135/3/466/271/470"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities26, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/176"), (some "508/135/3/466/271/470"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities26, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/178"), (some "508/135/400/466/374/0/474"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities27, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/179"), (some "508/135/3/466/271/473"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities28, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/180"), (some "508/135/408/466/433/473"), (some ⟨2012, 4, 6, by decide +kernel⟩), none, .qualified⟩, authorities29, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/182"), (some "508/135/408/466/271/464"), (some ⟨2012, 3, 30, by decide +kernel⟩), none, .qualified⟩, authorities30, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/501/186"), none, (some ⟨2012, 11, 22, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/186"), none, (some ⟨2012, 8, 3, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/186"), (some "508/135/65/466/130/480"), (some ⟨2012, 6, 7, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/186"), (some "508/135/65/466/392/473"), (some ⟨2012, 7, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/186"), (some "508/135/3/466/130/473"), (some ⟨2012, 4, 4, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/186"), (some "508/135/3/466/271/477"), (some ⟨2012, 5, 3, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/501/186"), (some "508/135/3/466/374/470"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/186"), (some "514/135/444/466/130/479/480"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/186"), (some "514/135/444/466/271/470"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/186"), (some "508/135/408/466/130/473"), (some ⟨2012, 3, 9, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/186"), (some "508/135/408/466/374/473"), (some ⟨2012, 3, 31, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/186"), (some "508/135/408/466/392/470"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/186"), (some "508/135/408/466/404/485"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/186"), (some "508/135/408/466/419/468"), (some ⟨2012, 4, 1, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/186"), (some "508/135/408/466/433/475"), (some ⟨2012, 4, 6, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/186"), none, (some ⟨2012, 2, 18, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/186"), (some "508/135/400/466/271/470"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/501/186"), (some "508/135/400/466/374/0/476"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/501/186"), (some "508/135/400/466/392/0/470"), (some ⟨2012, 1, 31, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/0/495/0"), (some "508/135/3/466/130/468"), (some ⟨2012, 4, 4, by decide +kernel⟩), none, .qualified⟩, authorities31, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/0/495/130"), (some "508/135/3/466/130/468"), (some ⟨2012, 4, 4, by decide +kernel⟩), none, .qualified⟩, authorities31, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/0/495/271"), (some "508/135/3/466/130/468"), (some ⟨2012, 4, 4, by decide +kernel⟩), none, .qualified⟩, authorities31, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/0/495/374"), (some "508/135/3/466/130/468"), (some ⟨2012, 4, 4, by decide +kernel⟩), none, .qualified⟩, authorities31, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/130/495/0"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/130/495/130"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/130/495/0"), (some "508/135/408/466/130/464"), (some ⟨2012, 3, 9, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/130/495/130"), (some "508/135/408/466/130/464"), (some ⟨2012, 3, 9, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/130/495/0"), (some "508/135/400/466/374/0/468"), (some ⟨2012, 1, 15, by decide +kernel⟩), none, .qualified⟩, authorities3, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/131/500/130/495/0"), (some "508/134/255/466/130/475"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities33, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/130/495/130"), (some "508/134/255/466/130/475"), (some ⟨2011, 12, 3, by decide +kernel⟩), none, .qualified⟩, authorities33, .scopeUnresolved, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/131/500/271/495/0"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/130"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/271"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/374"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/392"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/404"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/419"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/433"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/447"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/1"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/17"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities32, .scopeUnresolved, [], 1),
  (⟨(some "507/134/131/500/271/495/30"), (some "508/135/3/466/374/468"), (some ⟨2012, 5, 4, by decide +kernel⟩), none, .qualified⟩, authorities32, .scopeUnresolved, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
