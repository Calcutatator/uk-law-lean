import UKLawTests
import Lean

/- Inspect the environment by defining module, including private and generated declarations.
   The report distinguishes compiler-generated declarations from legal coverage. -/
open Lean in
set_option maxHeartbeats 0 in
run_cmd do
  let env ← getEnv
  let allowed : List Name := [`propext, `Classical.choice, `Quot.sound]
  let mut count := 0
  for mod in env.header.moduleNames, data in env.header.moduleData do
    if !(`UKLaw).isPrefixOf mod && mod != `UKLawTests then continue
    let mut theorems := 0
    let mut uses := #[0, 0, 0]
    for decl in data.constants do
      if decl.isUnsafe then
        throwError "Unsafe declaration {decl.name} in {mod}"
      if decl.isTheorem then theorems := theorems + 1
      let axs ← collectAxioms decl.name
      for ax in axs do
        unless allowed.contains ax do
          throwError "Unexpected axiom {ax} in {mod}, declaration {decl.name}"
      for a in allowed, i in [0:3] do
        if axs.contains a then uses := uses.modify i (· + 1)
    count := count + 1
    IO.println s!"UKLAW {mod} {data.constants.size} {theorems} {uses[0]!} {uses[1]!} {uses[2]!}"
  if count == 0 then throwError "No imported UKLaw modules found"
