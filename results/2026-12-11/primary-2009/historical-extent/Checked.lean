import UKLaw.Interpretation.ProvisionVersions
open UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionVersions
namespace UKLaw.EnactedExtent2009

-- Input is a reviewed subject. Inherited amendments outside the reviewed groups stay held.
inductive Subject
  | banking | corporation | local | localWider | wholeEW | wholeUK | held
  | prosecution | pace | health | skills | skillsBoth | skillsNI | skillsScotland
  | council | welfare | coroners | coronersWider | coronersGB | coronersNI | injunctions

def scope : Subject → Option (List Territory)
  | .held => none
  | .banking | .corporation | .localWider | .wholeUK | .prosecution | .skillsBoth | .council =>
    some territories
  | .local | .wholeEW | .health | .skills | .coroners | .injunctions => some [.england, .wales]
  | .pace | .skillsNI | .coronersWider => some [.england, .wales, .northernIreland]
  | .skillsScotland | .welfare | .coronersGB => some [.england, .wales, .scotland]
  | .coronersNI => some [.northernIreland]

def groups : List (Subject × Option (List Territory) × Nat) := [
  (.banking, some [.england, .wales, .scotland, .northernIreland], 134),
  (.coroners, some [.england, .wales], 97),
  (.coronersGB, some [.england, .wales, .scotland], 4),
  (.coronersNI, some [.northernIreland], 2),
  (.coronersWider, some [.england, .wales, .northernIreland], 59),
  (.corporation, some [.england, .wales, .scotland, .northernIreland], 1537),
  (.council, some [.england, .wales, .scotland, .northernIreland], 13),
  (.health, some [.england, .wales], 6),
  (.held, none, 3478),
  (.injunctions, some [.england, .wales], 3),
  (.local, some [.england, .wales], 638),
  (.localWider, some [.england, .wales, .scotland, .northernIreland], 4),
  (.pace, some [.england, .wales, .northernIreland], 48),
  (.prosecution, some [.england, .wales, .scotland, .northernIreland], 25),
  (.skills, some [.england, .wales], 1331),
  (.skillsBoth, some [.england, .wales, .scotland, .northernIreland], 24),
  (.skillsNI, some [.england, .wales, .northernIreland], 12),
  (.skillsScotland, some [.england, .wales, .scotland], 6),
  (.welfare, some [.england, .wales, .scotland], 12),
  (.wholeEW, some [.england, .wales], 11),
  (.wholeUK, some [.england, .wales, .scotland, .northernIreland], 439)
]
example : groups.all (fun (s, t, n) => decide (scope s = t ∧ n > 0)) = true := by decide +kernel
example : (groups.map (fun x => x.2.2)).sum = 7883 := by decide +kernel
example : (groups.map (fun (_, a, n) => if a.isSome then n else 0)).sum = 4405 := by decide +kernel
example : (groups.map (fun (_, a, n) => (a.getD []).length * n)).sum = 13301 := by decide +kernel

def contrasts : List (List Territory × List Territory × List Territory × Nat) := [
  ([.england, .wales, .northernIreland], [.england, .wales], [.northernIreland], 445),
  ([.england, .wales, .scotland], [.england, .wales], [.scotland], 34),
  ([.england, .wales, .scotland, .northernIreland], [.england, .wales], [.scotland, .northernIreland], 81),
  ([.england, .wales, .scotland, .northernIreland], [.england, .wales, .scotland], [.northernIreland], 126)
]
example : contrasts.all (fun (a, b, d, _) =>
  territories.filter (fun t => a.contains t != b.contains t) == d) = true := by decide +kernel
example : (contrasts.map (fun (_, _, _, n) => n)).sum = 686 := by decide +kernel
example : (contrasts.map (fun (_, _, d, n) => d.length * n)).sum = 767 := by decide +kernel
end UKLaw.EnactedExtent2009
