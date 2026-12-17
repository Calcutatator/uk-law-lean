import UKLaw.Legislation.SocialHousing2013

open Std.Time UKLaw UKLaw.Legislation.SocialHousing2013

example : royalAssent = ⟨2013, 1, 31, by decide +kernel⟩ ∧
    made .england = ⟨2013, 10, 14, by decide +kernel⟩ ∧
    appointedDay .england = ⟨2013, 10, 15, by decide +kernel⟩ ∧
    made .wales = ⟨2013, 11, 4, by decide +kernel⟩ ∧
    appointedDay .wales = ⟨2013, 11, 5, by decide +kernel⟩ ∧
    knowledgeMonths = 6 ∧
    outerYears = 3 := by decide +kernel

private def enacted : List (Appointed × String) := [
  (.section 0, "section/1"),
  (.section 1, "section/2"),
  (.section 2, "section/3"),
  (.section 3, "section/4"),
  (.section 4, "section/5"),
  (.section 5, "section/6"),
  (.section 6, "section/7"),
  (.section 7, "section/8"),
  (.section 8, "section/9"),
  (.section 9, "section/10"),
  (.section 10, "section/11"),
  (.paragraph 0, "schedule/paragraph/1"),
  (.paragraph 1, "schedule/paragraph/2"),
  (.paragraph 2, "schedule/paragraph/3"),
  (.paragraph 3, "schedule/paragraph/4"),
  (.paragraph 4, "schedule/paragraph/5"),
  (.paragraph 5, "schedule/paragraph/6"),
  (.paragraph 6, "schedule/paragraph/7"),
  (.paragraph 7, "schedule/paragraph/8"),
  (.paragraph 8, "schedule/paragraph/9"),
  (.paragraph 9, "schedule/paragraph/10"),
  (.paragraph 10, "schedule/paragraph/11"),
  (.paragraph 11, "schedule/paragraph/12"),
  (.paragraph 12, "schedule/paragraph/13"),
  (.paragraph 13, "schedule/paragraph/14"),
  (.paragraph 14, "schedule/paragraph/15"),
  (.paragraph 15, "schedule/paragraph/16"),
  (.paragraph 16, "schedule/paragraph/17"),
  (.paragraph 17, "schedule/paragraph/18"),
  (.paragraph 18, "schedule/paragraph/19"),
  (.paragraph 19, "schedule/paragraph/20"),
  (.paragraph 20, "schedule/paragraph/21"),
  (.paragraph 21, "schedule/paragraph/22"),
  (.paragraph 22, "schedule/paragraph/23"),
  (.paragraph 23, "schedule/paragraph/24"),
  (.paragraph 24, "schedule/paragraph/25"),
  (.paragraph 25, "schedule/paragraph/26"),
  (.paragraph 26, "schedule/paragraph/27"),
  (.paragraph 27, "schedule/paragraph/28"),
  (.paragraph 28, "schedule/paragraph/29"),
  (.paragraph 29, "schedule/paragraph/30"),
  (.paragraph 30, "schedule/paragraph/31")
]

example : enacted.length = 42 ∧ enacted.all (fun (p, label) => p.citation == label) = true := by
  decide +kernel

example : extent .scotland .ordinary = .ruledOut ∧ extent .scotland (.amendment .established) = .established ∧
    extent .wales (.amendment .unverified) = .unverified ∧ extent .england .ordinary = .established := by decide +kernel

private def first : PlainDate := ⟨2013, 10, 15, by decide +kernel⟩
private def second : PlainDate := ⟨2013, 11, 5, by decide +kernel⟩

example : timing .england .section1_1 (.single first) first .absent (some first) = .withinBoth ∧
    timing .wales .section1_1 (.single first) first .absent (some first) = .beforeCommencement ∧
    timing .wales .section2_1 (.continuous first second) second .absent (some second) = .spansCommencement ∧
    timing .wales .section2_1 (.single second) second .absent none = .needsKnowledge := by decide +kernel

example : Charge.section1_2.specialTimeLimit = .ruledOut ∧ Charge.section2_2.specialTimeLimit = .ruledOut ∧
    (Charge.associated .attemptOrConspire .established).specialTimeLimit = .established ∧
    (Charge.associated .aidAbetCounselProcure .ruledOut).specialTimeLimit = .ruledOut ∧
    (Charge.associated .seriousCrimeAct2007Part2 .unverified).specialTimeLimit = .unverified ∧
    localAuthorityPower (.associated .attemptOrConspire .ruledOut) .established .ruledOut .ruledOut =
      .established := by decide +kernel

example : timing .england .section1_2 (.single first) first (.signed first) none = .outsideSpecialLimit ∧
    timing .england (.associated .attemptOrConspire .unverified) (.single first) first (.signed first) none =
      .needsClassification ∧
    timing .england (.associated .attemptOrConspire .established) (.single first) first (.signed first) none =
      .withinBoth ∧
    timing .england .section1_1 (.single first) first (.purportsSigned first true) none = .needsKnowledge := by
  decide +kernel

private def evidenceDay : PlainDate := ⟨2014, 8, 31, by decide +kernel⟩
private def feb : PlainDate := ⟨2015, 2, 28, by decide +kernel⟩

example : periods first feb (some evidenceDay) = .withinBoth ∧
    periods first (feb.addDays 1) (some evidenceDay) = .outsideKnowledgeWindow ∧
    periods first (first.addMonthsClip 6) (some first) = .outsideKnowledgeWindow ∧
    periods first ((first.addMonthsClip 6).addDays (-1)) (some first) = .withinBoth := by decide +kernel

example : timing .england .section1_1 (.single first) feb (.purportsSigned evidenceDay false) (some first) =
      .withinBoth ∧
    timing .england .section1_1 (.single first) feb (.purportsSigned evidenceDay true) (some first) =
      .outsideKnowledgeWindow ∧
    knowledge (.signed first) (some evidenceDay) = some first := by decide +kernel

private def threeYears : PlainDate := ⟨2016, 10, 15, by decide +kernel⟩
private def next : PlainDate := ⟨2016, 10, 16, by decide +kernel⟩

example : timing .england .section1_1 (.single first) threeYears (.signed threeYears) none = .withinBoth ∧
    timing .england .section1_1 (.single first) next (.signed threeYears) none = .pastThreeYears ∧
    timing .england .section1_1 (.continuous first second) next (.signed threeYears) none = .withinBoth ∧
    timing .england .section1_1 (.continuous second first) next .absent none = .invalidChronology ∧
    periods ⟨2016, 2, 29, by decide +kernel⟩ ⟨2019, 2, 28, by decide +kernel⟩ none = .needsAnniversary := by
  decide +kernel
