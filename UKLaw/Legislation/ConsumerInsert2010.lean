import UKLaw.Core

/-! Financial Services Act 2010 Sch. 2 para. 32 and the original ordinary
definitions inserted in the Financial Services and Markets Act 2000.
A demonstration for the insertion day. Modified applications and later
versions of the definition are excluded. -/
namespace UKLaw.Legislation.ConsumerInsert2010

open Std.Time

/-- The order made before exit day is read subject to Sch. 5 para. 1 of
the European Union (Withdrawal Agreement) Act 2020. A specific override
or an unresolved exception leaves the boundary unverified here. -/
def deferredStart (madeBeforeExit onExit exceptionsExcluded : Finding)
    (completion : CivilInstant) : Option CivilInstant :=
  match madeBeforeExit, onExit, exceptionsExcluded with
  | .established, .established, .established => some completion
  | _, _, _ => none

theorem deferral_iff (a b c : Finding) (finish : CivilInstant) :
    deferredStart a b c finish = some finish ↔
      a = .established ∧ b = .established ∧ c = .established := by
  cases a <;> cases b <;> cases c <;> simp [deferredStart]

/-- Start of the omission in reg. 91(3)(a). No statement about saved cases. -/
def omissionReached (now : CivilInstant) (boundary : Option CivilInstant) : Finding :=
  match boundary with
  | none => .unverified
  | some d => if compare now d == .lt then .ruledOut else .established

theorem boundary_inclusive (now d : CivilInstant) (h : compare now d = .eq) :
    omissionReached now (some d) = .established := by
  simp [omissionReached, h]

/-- The unit of comparison is the presence of the specified text.
A missing section in the amending text says nothing about whether the
receiving text was repealed. -/
inductive Witness where
  | both | receivingOnly | amendingOnly | neither
deriving DecidableEq, Repr

def locate (amending receiving : Bool) : Witness :=
  match amending, receiving with
  | true, true => .both
  | false, true => .receivingOnly
  | true, false => .amendingOnly
  | false, false => .neither

theorem separate_documents (a b : Bool) :
    locate a b = .receivingOnly ↔ a = false ∧ b = true := by
  cases a <;> cases b <;> simp [locate]

/-- Original s.425A(7)(a) and (b). A proposed grammatical repair is not
automatically supplied when evaluating the second route. -/
def creditInstitution (authorisedDirective acceptsReading hypotheticalTest : Finding) : Finding :=
  authorisedDirective.or (match acceptsReading with
    | .established => hypotheticalTest
    | _ => .unverified)

theorem noSilentRepair (test : Finding) :
    creditInstitution .ruledOut .unverified test = .unverified := rfl

theorem independentRoute (reading test : Finding) :
    creditInstitution .established reading test = .established := rfl

/-- One person and one service. Inputs concern that same service.
The ancillary service input includes the non-regulated-activity limit. -/
structure Service where
  providerAuthorised : Finding
  regulated : Finding
  investmentFirm : Finding
  creditInstitution : Finding
  ancillary : Finding
  appointedRepresentative : Finding

def covered (s : Service) : Finding :=
  s.appointedRepresentative.or (s.providerAuthorised.and
    (s.regulated.or (s.ancillary.and (s.investmentFirm.or s.creditInstitution))))

structure Connection where
  pastPresentOrPossibleUse : Finding
  trusteeAndPastPresentOrPossibleBeneficiary : Finding
  dealsDuringProvision : Finding
  rightOrInterest : Finding
  attributableToOthersUse : Finding
  potentiallyAdverseRepresentativeOrFiduciaryUse : Finding

def connected (c : Connection) : Finding :=
  c.pastPresentOrPossibleUse.or (c.trusteeAndPastPresentOrPossibleBeneficiary.or
    (c.dealsDuringProvision.or (c.rightOrInterest.and
      (c.attributableToOthersUse.or c.potentiallyAdverseRepresentativeOrFiduciaryUse))))

/-- Original ss.425A(2)–(6). Existential over the services considered.
A negative result requires evidence that the list is exhaustive. -/
def definition (complete : Finding) (services : List (Service × Connection)) : Finding :=
  services.foldr (fun p rest => ((covered p.1).and (connected p.2)).or rest)
    (if complete == .established then .ruledOut else .unverified)

def originalA (applies complete : Finding) (services : List (Service × Connection)) : Finding :=
  match applies with
  | .established => definition complete services
  | _ => .unverified

/-- S.425B(2). The caller must assess the s.425A facts in the counterfactual
in which the regulated activities were carried on by authorised persons. -/
def originalB (applies regulatedByOthers hypotheticalA : Finding) : Finding :=
  match applies with
  | .established => regulatedByOthers.and hypotheticalA
  | _ => .unverified

theorem noImportedConclusion (complete : Finding) (services : List (Service × Connection)) :
    originalA .unverified complete services = .unverified := rfl

theorem beneficiarySuffices (c : Connection)
    (h : c.trusteeAndPastPresentOrPossibleBeneficiary = .established) :
    connected c = .established := by
  simp only [connected, h]
  cases c.pastPresentOrPossibleUse <;> rfl

theorem oneWitness (s : Service) (c : Connection) (other : List (Service × Connection))
    (complete : Finding) (hs : covered s = .established) (hc : connected c = .established) :
    originalA .established complete ((s,c)::other) = .established := by
  simp only [originalA, definition, List.foldr_cons, hs, hc]
  rfl

theorem missingHypothesis :
    originalB .established .established .unverified = .unverified := rfl

end UKLaw.Legislation.ConsumerInsert2010
