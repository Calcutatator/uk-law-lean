import UKLaw.Interpretation.PrimaryCommencement
import UKLaw.Interpretation.AppointedCommencement

open Std.Time UKLaw.Interpretation UKLaw.Interpretation.AppointedCommencement

private def assent : PlainDate := ⟨2012, 10, 31, by decide +kernel⟩
private def scope : Provisions := ⟨["ukpga/2012/17"], ["ukpga/2012/17/section/13"]⟩
example : commencementFor .parliamentAct .established (some assent) .noProvision =
    .established (.beginningOfDay assent) := by decide +kernel
example : PrimaryCommencement.readTiming .parliamentAct assent .commencement .byAppointment =
    .delegatedAppointment := by decide +kernel
example : scope.coverage "ukpga/2012/17" = .part := by decide +kernel
example : scope.coverage "ukpga/2012/17/section/1" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/section/2" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/section/3" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/section/4" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/section/5" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/section/6" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/section/7" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/section/8" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/section/9" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/section/10" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/section/11" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/section/12" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/section/13" = .outside := by decide +kernel
example : scope.coverage "ukpga/2012/17/section/14" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/section/15" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/section/16" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/section/17" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/section/18" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/section/19" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/section/20" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/section/21" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/section/22" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/schedule/1" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/schedule/2" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/schedule/3" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/schedule/4" = .entire := by decide +kernel
example : scope.coverage "ukpga/2012/17/section/13/1" = .outside := by decide +kernel
example : scope.coverage "ukpga/2012/17/section/13/2" = .outside := by decide +kernel
example : 146 + 5 + 16 + 18 + 2 + 4 + 2 = 193 ∧ 193 + 48 + 2 = 243 := by decide +kernel
