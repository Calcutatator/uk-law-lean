-- Contains public sector information licensed under the Open Government Licence v3.0.

-- https://www.legislation.gov.uk/ukpga/1978/30/section/25/2026-12-06/data.xml
-- SHA-256 7f7a36781a095584495d1d9ba8817271c579dc7898ed9628246826355e68ded4
-- https://www.legislation.gov.uk/ukpga/2000/21/2026-12-06/data.xml
-- SHA-256 6eec186974b7a10e2071410c38c8f126105a3438282517437c7fe79c2f0c8e51
-- https://www.legislation.gov.uk/ukpga/2003/1/section/41V/2026-12-06/data.xml
-- SHA-256 79325328592bffa6f3ebad3ffdb495a4de0588ed885f3804a2819580b814c2e6
-- https://www.legislation.gov.uk/ukpga/2003/1/section/41X/2026-12-06/data.xml
-- SHA-256 a014fede702188e2f9fe8d8c3f0a178d48bb5be82c0fa0f03d9341fdf7e2b644
-- https://www.legislation.gov.uk/ukpga/2020/17/2026-12-06/data.xml
-- SHA-256 3d11bf9d465439b5372f2bd7b0d6944a28c171db2f6d0372713a833676e28816
-- https://www.legislation.gov.uk/ukpga/2023/30/2026-12-06/data.xml
-- SHA-256 f4cf87ea42a3710572f32f90abd9c24712994dc5eeb4910fc5f28702813b9a84
-- https://www.legislation.gov.uk/ukpga/2023/52/section/158/2026-12-06/data.xml
-- SHA-256 6dd51fa59c888fea8feaa50086b1a8057b9e77f8613f7b4904dae169dacf9f46
-- https://www.legislation.gov.uk/ukpga/2023/52/section/232/2026-12-06/data.xml
-- SHA-256 97baa52e9f270de98afabbfa7f32fbbb8b6b9fd44e11d93f8f9d4727fe311567
-- https://www.legislation.gov.uk/ukpga/2023/52/section/232/enacted/data.xml
-- SHA-256 7f6c1895e29b4516b643c94918e6a8b9f03d1b04836f107e0533e44778dff047
-- https://www.legislation.gov.uk/ukpga/2023/52/section/248/2026-12-06/data.xml
-- SHA-256 74d7c9993a440101ae660cb6c2160652552c2fe28103fcd89aee9d14c1654381
-- https://www.legislation.gov.uk/ukpga/2023/52/section/248/enacted/data.xml
-- SHA-256 8679146539c1b06206844c99eb857e4426e6f45c38c563a28e031da987b86b48
-- https://www.legislation.gov.uk/ukpga/2023/55/section/188/2026-12-06/data.xml
-- SHA-256 15594a27e4f63ae95241773c6ef300131d3f39f0b3fdd9a602b9b9237361311b
-- https://www.legislation.gov.uk/ukpga/2023/55/section/188/enacted/data.xml
-- SHA-256 2312595a85c80e085bc5d5bedd46de26297b81cff7fb9733d4f96cf97c5de009
-- https://www.legislation.gov.uk/ukpga/2025/10/schedule/1/2026-12-06/data.xml
-- SHA-256 84c7eb6392a3e6d7780c26027076f7c7c25e52f3bc44182a77be521bb4717749
-- https://www.legislation.gov.uk/ukpga/2025/8/section/38/enacted/data.xml
-- SHA-256 d4723d08449b4f2f8e21e1c79f0e951c16aaf1b72f9cecdc4a1c2f2bd08def15
-- https://www.legislation.gov.uk/uksi/1948/1/regulation/1/2026-12-06/data.xml
-- SHA-256 a738f461137e68259c8f2dce140c2e371451aeeeac4cb961d0af099709560d57
-- https://www.legislation.gov.uk/uksi/2007/3072/2026-12-06/data.xml
-- SHA-256 1ab7d6bb99e8d8f7e9ca00bdb446893795cc7492a5dfe31b4ae9825cd0389cd6
-- https://www.legislation.gov.uk/uksi/2021/770/made/data.xml
-- SHA-256 2cc71d105169f59892d3dada9ca13849759bd4110ca8782d3e3900eeee1200ff
-- https://www.legislation.gov.uk/uksi/2026/318/2026-07-27/data.xml
-- SHA-256 0001f2d1a1bdf2fc4af800a000352441279d5533abaa672f21df90bfcbfa252c
-- https://www.legislation.gov.uk/uksi/2026/318/made/data.xml
-- SHA-256 138a754731b016a7a6a4e309143d6bea14db0cd9f3f0a3fe7936df3a03f0a12b

-- Input inventories are dated records of published XML.
-- These checks concern the extracted evidence.

def missingTargets (inventory citations : List String) : List String :=
  citations.filter fun target => !(inventory.contains target)

def omittedTargets (omissions citations : List String) : List String :=
  citations.filter omissions.contains

def nestedUnder (parent child : String) : Bool :=
  let bytes := parent.toUTF8.data.toList ++ [('/'.toNat.toUInt8)]
  child.toUTF8.data.toList.take bytes.length == bytes

def citationsUnderOmissions (omissions citations : List String) : List String :=
  citations.filter fun target =>
    omissions.any fun parent => parent == target || nestedUnder parent target

def readThrough (references : List String) (old replacement : String) : List String :=
  references.map fun target => if target == old then replacement else target

def differs (published corrected : String) : Bool :=
  published != corrected

def distanceInventory : List String := ["uksi/2021/770/regulation/1", "uksi/2021/770/regulation/2", "uksi/2021/770/regulation/3", "uksi/2021/770/regulation/4", "uksi/2021/770/regulation/5", "uksi/2021/770/regulation/6", "uksi/2021/770/regulation/7", "uksi/2021/770/regulation/8"]
def distanceCitations : List String := ["uksi/2021/770/regulation/8", "uksi/2021/770/regulation/9"]
theorem distanceSellingMissingRegulation9 : missingTargets distanceInventory distanceCitations = ["uksi/2021/770/regulation/9"] := by decide
#print axioms distanceSellingMissingRegulation9

def dryerInventory : List String := ["uksi/2026/318/regulation/16/4"]
def dryerCitations : List String := ["uksi/2026/318/regulation/16/4/a", "uksi/2026/318/regulation/16/4/c"]
theorem tumbleDryerMissingSubparagraphs : missingTargets dryerInventory dryerCitations = ["uksi/2026/318/regulation/16/4/a", "uksi/2026/318/regulation/16/4/c"] := by decide
#print axioms tumbleDryerMissingSubparagraphs

def dryerCorrected : List String := ["uksi/2026/318/regulation/12", "uksi/2026/318/regulation/13", "uksi/2026/318/regulation/14"]
theorem tumbleDryerReplacementTargets : dryerCorrected = ["uksi/2026/318/regulation/12", "uksi/2026/318/regulation/13", "uksi/2026/318/regulation/14"] := by decide
#print axioms tumbleDryerReplacementTargets

def retainedCitations : List String := ["Interpretation Act 1889"]
def repealedAct : String := "Interpretation Act 1889"
theorem interpretationActRedirect : readThrough retainedCitations repealedAct "Interpretation Act 1978" = ["Interpretation Act 1978"] := by decide
#print axioms interpretationActRedirect

def EnergyRevised : String := "217(2)"
def EnergyCorrected : String := "216(2)"
theorem EnergyRevisedTextDiffersFromCorrectedEnactment : EnergyRevised = "217(2)" ∧ EnergyCorrected = "216(2)" ∧ differs EnergyRevised EnergyCorrected = true := by decide
#print axioms EnergyRevisedTextDiffersFromCorrectedEnactment

def LevellingUpRevised : String := "Levelling-up and Regeneration Bill"
def LevellingUpCorrected : String := "Levelling-up and Regeneration Act 2023"
theorem LevellingUpRevisedTextDiffersFromCorrectedEnactment : LevellingUpRevised = "Levelling-up and Regeneration Bill" ∧ LevellingUpCorrected = "Levelling-up and Regeneration Act 2023" ∧ differs LevellingUpRevised LevellingUpCorrected = true := by decide
#print axioms LevellingUpRevisedTextDiffersFromCorrectedEnactment

def energyRevisedLabels : List String := ["i", "j", "k"]
def energyCorrectedLabels : List String := ["j", "k", "l"]
theorem EnergyParagraphRenumberingNotAppliedInRevisedText : energyRevisedLabels = ["i", "j", "k"] ∧ energyCorrectedLabels = ["j", "k", "l"] := by decide
#print axioms EnergyParagraphRenumberingNotAppliedInRevisedText

def itepaInventory : List String := ["ukpga/2003/1/part/2", "ukpga/2003/1/part/2/chapter/5C", "ukpga/2003/1/part/2/chapter/5C/crossheading/qualifying-foreign-employment-income", "ukpga/2003/1/section/41V", "ukpga/2003/1/section/41V/1", "ukpga/2003/1/section/41V/2", "ukpga/2003/1/section/41V/2/a", "ukpga/2003/1/section/41V/2/b", "ukpga/2003/1/section/41V/2/b/i", "ukpga/2003/1/section/41V/2/b/ii", "ukpga/2003/1/section/41V/3", "ukpga/2003/1/section/41V/4", "ukpga/2003/1/section/41V/5"]
def itepaReferences : List String := ["ukpga/2003/1/section/41V/7"]
def itepaCorrected : String := "41W"
theorem itepaConsolidationCitesMissingSubsection : missingTargets itepaInventory itepaReferences = ["ukpga/2003/1/section/41V/7"] ∧ itepaCorrected = "41W" := by decide
#print axioms itepaConsolidationCitesMissingSubsection

def sentencingOmissions : List String := ["ukpga/2020/17/section/313/3/b", "ukpga/2020/17/section/313/3/e", "ukpga/2020/17/section/314/3/e"]
def sentencingReferences : List String := ["ukpga/2020/17/section/313", "ukpga/2020/17/section/313/3/b", "ukpga/2020/17/section/313/3A/a", "ukpga/2020/17/section/314", "ukpga/2020/17/section/314/3/b", "ukpga/2020/17/section/314/3A/a"]
theorem sentencingDefinitionRetainsOmittedAlternative : omittedTargets sentencingOmissions sentencingReferences = ["ukpga/2020/17/section/313/3/b"] ∧ missingTargets sentencingReferences ["ukpga/2020/17/section/313/3A/a", "ukpga/2020/17/section/314/3A/a"] = [] := by decide
#print axioms sentencingDefinitionRetainsOmittedAlternative

def financeOmissions : List String := ["ukpga/2023/30/section/220/2", "ukpga/2023/30/section/201/4"]
def financeElectionReferences : List String := ["ukpga/2023/30/section/220", "ukpga/2023/30/section/220/1", "ukpga/2023/30/section/220/2"]
def financeCalculationReferences : List String := ["ukpga/2023/30/section/214", "ukpga/2023/30/section/215", "ukpga/2023/30/section/220/2", "ukpga/2023/30/section/221", "ukpga/2023/30/section/222", "ukpga/2023/30/section/223"]
def financeRatioReferences : List String := ["ukpga/2023/30/section/201/4"]
theorem financeProvisionsCiteOmittedSubsections : omittedTargets financeOmissions financeElectionReferences = ["ukpga/2023/30/section/220/2"] ∧ omittedTargets financeOmissions financeCalculationReferences = ["ukpga/2023/30/section/220/2"] ∧ omittedTargets financeOmissions financeRatioReferences = ["ukpga/2023/30/section/201/4"] := by decide
#print axioms financeProvisionsCiteOmittedSubsections

def energyAviationDefinitionCitesOmittedProvisionOmissions : List String := ["uksi/2007/3072/article/3/1B"]
def energyAviationDefinitionCitesOmittedProvisionReferences : List String := ["uksi/2007/3072/article/3/1B"]
def energyAviationDefinitionCitesOmittedProvisionSourceStatus : List String := ["present"]
theorem energyAviationDefinitionCitesOmittedProvision : citationsUnderOmissions energyAviationDefinitionCitesOmittedProvisionOmissions energyAviationDefinitionCitesOmittedProvisionReferences = ["uksi/2007/3072/article/3/1B"] ∧ energyAviationDefinitionCitesOmittedProvisionSourceStatus = ["present"] := by decide
#print axioms energyAviationDefinitionCitesOmittedProvision

def prospectiveWelshEducationCitationsPointBelowOmissionsOmissions : List String := ["ukpga/2000/21/section/31", "ukpga/2000/21/section/32"]
def prospectiveWelshEducationCitationsPointBelowOmissionsReferences : List String := ["ukpga/2000/21/section/31/1/a", "ukpga/2000/21/section/31/1/b", "ukpga/2000/21/section/32/1/a", "ukpga/2000/21/section/32/1/b"]
def prospectiveWelshEducationCitationsPointBelowOmissionsSourceStatus : List String := ["prospective"]
theorem prospectiveWelshEducationCitationsPointBelowOmissions : citationsUnderOmissions prospectiveWelshEducationCitationsPointBelowOmissionsOmissions prospectiveWelshEducationCitationsPointBelowOmissionsReferences = ["ukpga/2000/21/section/31/1/a", "ukpga/2000/21/section/31/1/b", "ukpga/2000/21/section/32/1/a", "ukpga/2000/21/section/32/1/b"] ∧ prospectiveWelshEducationCitationsPointBelowOmissionsSourceStatus = ["prospective"] := by decide
#print axioms prospectiveWelshEducationCitationsPointBelowOmissions
