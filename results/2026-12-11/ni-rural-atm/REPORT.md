# Northern Ireland rural ATM rates exemption

Article 42 treats a qualifying ATM property as wholly exempt in the NAV list for a rating year ending before the date set by the order. The model checks separately rated property used solely to provide ATM services on behalf of a bank or building society and situated in a designated ward. It checks all **164 wards in 10 districts** listed in S.R. 2020/160. The audit verified the original designation XML and its complete changes search, which returned no later recorded effects. The dated XML endpoint for the designation order did not return a document. [Article 42](https://www.legislation.gov.uk/nisi/1977/2157/article/42/2026-12-11) · [Designation schedule](https://www.legislation.gov.uk/nisr/2020/160/schedule/made/data.xml) · [Source receipts](sources.json)

The orders take effect on the day after the relevant Assembly resolution. Lean checks the following dates from the Assembly minutes and verifies that the **2026–27 rating year ending 31 March 2027** falls before the current cutoff under S.R. 2026/22. The property still has to satisfy the article 42 conditions. [Lean proofs](Checked.lean) · [2026 order](https://www.legislation.gov.uk/nisr/2026/22/article/2)

| Assembly resolution | Order takes effect | Rating year must end before |
| --- | --- | --- |
| [14 May 2024](https://www.niassembly.gov.uk/assembly-business/minutes-of-proceedings/session-2023-2024/tuesday-14-may-2024/) | 15 May 2024 | 1 April 2025 |
| [10 March 2025](https://www.niassembly.gov.uk/assembly-business/minutes-of-proceedings/session-2024-2025/monday-10-march-2025/) | 11 March 2025 | 1 April 2026 |
| [10 March 2026](https://www.niassembly.gov.uk/assembly-business/minutes-of-proceedings/2025-26/tuesday-10-march-2026/) | 11 March 2026 | 1 April 2027 |

The 2024 explanatory memorandum names the 2023 order at paragraph 2.4. The signed revocation clause identifies the 2022 order, S.R. 2022/76. The model uses the signed clause and checks the published conditions from 14 May 2024. The treatment of earlier liabilities and the assessment of individual premises remain open. [Signed article 3](https://www.legislation.gov.uk/nisr/2024/88/article/3/made) · [Explanatory memorandum, p. 1](https://www.legislation.gov.uk/nisr/2024/88/pdfs/nisrem_20240088_en_001.pdf#page=1) · [Lean rule](../../../UKLaw/Legislation/RuralATMRates.lean)
