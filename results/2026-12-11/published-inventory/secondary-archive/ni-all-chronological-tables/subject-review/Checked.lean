import UKLaw.Interpretation.HistoricalRuleIdentity
import Std.Time.Date.PlainDate

open Std.Time UKLaw.Interpretation.HistoricalRuleIdentity UKLaw.Interpretation.HistoricalRuleTables


private def rule2000_120 : SubjectAssessment :=
  assess ⟨2000, "120", ["Control of Substances Hazardous to Health Regs."]⟩ 2000 ⟨"120", "Arable Area Payments (Amdt.) Regs.", false, ["- rev. with savings 2005 No. 92"]⟩

example : rule2000_120 = .unverifiedHeading := by decide +kernel


private def rule2007_247 : SubjectAssessment :=
  assess ⟨2007, "247", ["Offshore Installations (Safety Case) Regs."]⟩ 2007 ⟨"247", "Art. 15 am. - 2010 No. 394; SI 2019/811", false, ["Offshore Installations (Safety Case) Regs.", "Regs. am. - 2016 No. 406", "Reg. 2 am. - 2016 No. 406; SI 2019/202", "Reg. 4 am. - 2016 No. 406", "Regs. 6, 7 am. - 2016 No. 406", "Reg. 14 am. - 2016 No. 406", "Reg. 27 rev. - 2016 No. 406", "Sch. 1 rev. - 2016 No. 406", "Sch. 2 am. - 2016 No. 406", "Sch. 10 am. - 2016 No. 406"]⟩

example : rule2007_247 = .titleAmongNotes := by decide +kernel


private def rule2015_129 : SubjectAssessment :=
  assess ⟨2015, "129", ["Plant Health (Wood and Bark) (Amdt.) O."]⟩ 2015 ⟨"129", "Reg. 109 am. - 2023 SI/1267", false, ["Plant Health (Wood and Bark) (Amdt.) O.", "- rev. 2019 No. 230"]⟩

example : rule2015_129 = .titleAmongNotes := by decide +kernel


private def rule2016_228 : SubjectAssessment :=
  assess ⟨2016, "228", ["Personal Independence Payment (Supplementary Provisions and Consequential Amendments) Regs."]⟩ 2016 ⟨"228", "Social Security (Disability Living Allowance, Attendance Allowance and Carer's Allowance) (Amdt.) Regs.", false, []⟩

example : rule2016_228 = .unverifiedHeading := by decide +kernel


private def rule2016_229 : SubjectAssessment :=
  assess ⟨2016, "229", ["Social Security (Disability Living Allowance, Attendance Allowance and Carer's Allowance) (Amdt.)"]⟩ 2016 ⟨"229", "Social Security (Disability Living Allowance, Attendance Allowance and Carer's Allowance) (Amdt.)", false, []⟩

example : rule2016_229 = .verifiedHeading .noClassifiedEnding := by decide +kernel


private def rule2020_23 : SubjectAssessment :=
  assess ⟨2020, "23", ["Public Health Notifiable Diseases O."]⟩ 2020 ⟨"23", "Public Health Notifiable Diseases O.", true, ["- rev. 2021 No. 160"]⟩

example : rule2020_23 = .verifiedHeading .revocationRecorded := by decide +kernel


private def rule2020_24 : SubjectAssessment :=
  assess ⟨2020, "24", ["Food Information (Amdt.) Regs."]⟩ 2020 ⟨"24", "Public Health Notifiable Diseases Regs.", false, []⟩

example : rule2020_24 = .unverifiedHeading := by decide +kernel


private def rule2020_328 : SubjectAssessment :=
  assess ⟨2020, "328", ["Horses (Free Access to Competitions) (Amdt.) Regs."]⟩ 2020 ⟨"328", "Withdrawn", true, []⟩

example : rule2020_328 = .unverifiedHeading := by decide +kernel


private def rule2021_226 : SubjectAssessment :=
  assess ⟨2021, "226", ["Urban Clearways (Amdt.) O. - Local"]⟩ 2021 ⟨"226", "Urban Clearways (Amdt.) O. - Local", false, []⟩

example : rule2021_226 = .verifiedHeading .noClassifiedEnding := by decide +kernel


private def rule2021_227 : SubjectAssessment :=
  assess ⟨2021, "227", ["Prohibition of Waiting (Schools) (Amdt.) O. - Local"]⟩ 2021 ⟨"227", "Urban Clearways (Amdt.) O. - Local", false, []⟩

example : rule2021_227 = .unverifiedHeading := by decide +kernel


example : attributedReading rule2000_120 = none ∧ attributedReading rule2015_129 = none ∧
    attributedReading rule2020_23 = some .revocationRecorded := by decide +kernel

private def actualHealthRevocation : PlainDate := ⟨2003, 2, 28, by decide +kernel⟩

example : compare actualHealthRevocation (PlainDate.ofYearMonthDayClip 2005 1 1) = .lt := by decide +kernel

example : (25, 3) ≠ (26, 3) := by decide +kernel
