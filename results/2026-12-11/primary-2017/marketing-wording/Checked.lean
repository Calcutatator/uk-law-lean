import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.ProvisionLifecycle
namespace UKLaw.CheckedMarketingWording2017
def line : String := "“marketing contact” has the meaning give by paragraph 10(2);"
def versions : List String := ["“marketing contact” has the meaning give by paragraph 10(2);", "“marketing contact” has the meaning give by paragraph 10(2);", "“marketing contact” has the meaning give by paragraph 10(2);"]
example : versions.length = 3 ∧ versions.all (· == line) = true := by decide +kernel
def definition (term verb : String) : String :=
  term ++ " has the meaning " ++ verb ++ " by paragraph 10(2);"
example : line = definition "“marketing contact”" "give" ∧
    line ≠ definition "“marketing contact”" "given" := by decide +kernel
example : "“makes a marketing contact” has the meaning given by paragraph 10(2);" = definition "“makes a marketing contact”" "given" := by decide +kernel
def whole : PlainDate := ⟨2018, 1, 1, by decide +kernel⟩
example : readStart ⟨2026, 12, 11, by decide +kernel⟩ .insidePublishedExtent [] [whole] =
    .fullyStartedBy whole := by decide +kernel
example : readStart ⟨2017, 11, 16, by decide +kernel⟩ .insidePublishedExtent [] [whole] =
    .remainderScheduled whole := by decide +kernel
end UKLaw.CheckedMarketingWording2017
