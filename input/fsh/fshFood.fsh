

Instance:   ex-patient-redacted
InstanceOf: Patient
Title:      "The Redacted Patient example"
Description: "The patient example is a patient named John Jacob Jingleheimer Schmidt, who has a variety of names and identifiers. This example is used to demonstrate the use of multiple names, identifiers, and other patient attributes in FHIR. This is the patient giving consent for the use of their data for AI/ML training, with specific limits on the use of that data.

This instance represents [Sensitive Patient](Patient-ex-patient-element-labeled.html) that has had the sensitive elements removed. When the sensitive data are removed, so are the .meta.security indicators of sensitive data that has been removed. However, the .meta.security may still contain the REDACTED code to indicate that some information has been redacted."
Usage: #example
//* identifier = urn:uuid:2.16.840.1.113883.4.349#MVI // MVI ICN VALUE WITH CHECKSUM>
// history - http://playgroundjungle.com/2018/02/origins-of-john-jacob-jingleheimer-schmidt.html
// wiki - https://en.wikipedia.org/wiki/John_Jacob_Jingleheimer_Schmidt
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-ActReason#HTEST
// as the sensitive data is removed, the .meta.security indicators are also removed
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-ObservationValue#REDACTED

* name[+].use = #usual
* name[=].family = "Schmidt"
* name[=].given = "John"
// old is removed as too unreliable

* name[+].use = #official
* name[=].family = "Schmidt"
* name[=].given[+] = "John"
* name[=].given[+] = "Jacob"
* name[=].given[+] = "Jingleheimer"
* name[=].period.start = "1960-01-01"
* name[+].use = #nickname
* name[=].family = "Schmidt"
* name[=].given = "Jack"

// home address is removed as it is considered sensitive

// ssn identifier is removed 

* gender = #male
// although .gender is left, the more detailed gender details in extensions are removed

* birthDate = "1923-07-25"


Instance: ex-patient-element-labeled
InstanceOf: Patient
Title: "Patient with element-level security labels"
Description: "Example Patient showing a restricted historic name, a very restricted protective-services address, and a restricted medical identifier.

Note that the .meta.security labels apply to the entire resource, while the element-level security labels apply to specific elements within the resource."
Usage: #example
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-ActCode#PROCESSINLINELABEL
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-Confidentiality#R "restricted"
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-ObservationValue#UNRELIABLE
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-ActCode#LIVARG
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-ActCode#IDS
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-ActCode#GENDER

* name[+].use = #usual
* name[=].family = "Schmidt"
* name[=].given = "John"

* name[+].use = #old
* name[=].family = "Schnidt"
* name[=].given[+] = "John"
* name[=].given[+] = "Jacob"
* name[=].given[+] = "Jingle"
* name[=].given[+] = "Heimer"
* name[=].period.end = "1960"
* name[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/element-securityLabel"
* name[=].extension[=].valueCoding = http://terminology.hl7.org/CodeSystem/v3-ObservationValue#UNRELIABLE

* name[+].use = #official
* name[=].family = "Schmidt"
* name[=].given[+] = "John"
* name[=].given[+] = "Jacob"
* name[=].given[+] = "Jingleheimer"
* name[=].period.start = "1960-01-01"

* address[+].use = #home
* address[=].line[+] = "123 Hidden Harbor Lane"
* address[=].city = "Madison"
* address[=].state = "WI"
* address[=].postalCode = "53703"
* address[=].country = "USA"
* address[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/element-securityLabel"
* address[=].extension[=].valueCoding = http://terminology.hl7.org/CodeSystem/v3-ActCode#LIVARG

* identifier[+].use = #official
* identifier[=].system = "http://hl7.org/fhir/sid/us-ssn"
* identifier[=].value = "666-01-2345"
* identifier[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/element-securityLabel"
* identifier[=].extension[=].valueCoding = http://terminology.hl7.org/CodeSystem/v3-ActCode#IDS

* gender = #male
* extension[+].url = "http://hl7.org/fhir/StructureDefinition/individual-genderIdentity"
* extension[=].extension[+].url = "value"
* extension[=].extension[=].valueCodeableConcept = http://snomed.info/sct#446141000124107 "Identifies as female gender (finding)"
* extension[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/element-securityLabel"
* extension[=].extension[=].valueCoding = http://terminology.hl7.org/CodeSystem/v3-ActCode#GENDER

* extension[+].url = "http://hl7.org/fhir/StructureDefinition/individual-recordedSexOrGender"
* extension[=].extension[+].url = "value"
* extension[=].extension[=].valueCodeableConcept = http://hl7.org/fhir/administrative-gender#male "Male"
* extension[=].extension[+].url = "type"
* extension[=].extension[=].valueCodeableConcept = http://loinc.org#76689-9 "Sex Assigned At Birth"
* extension[=].extension[+].url = "effectivePeriod"
* extension[=].extension[=].valuePeriod.start = "1923-07-25"
* extension[=].extension[+].url = "acquisitionDate"
* extension[=].extension[=].valueDateTime = "1960-01-01T00:00:00-06:00"
* extension[=].extension[+].url = "sourceField"
* extension[=].extension[=].valueString = "SEX"
* extension[=].extension[+].url = "jurisdiction"
* extension[=].extension[=].valueCodeableConcept = https://www.usps.com/#WI "Wisconsin"
* extension[=].extension[+].url = "comment"
* extension[=].extension[=].valueString = "Sex recorded on the original birth record; it is kept separately from the patient's gender identity."
* extension[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/element-securityLabel"
* extension[=].extension[=].valueCoding = http://terminology.hl7.org/CodeSystem/v3-ActCode#GENDER

* birthDate = "1923-07-25"


Invariant: element-security-label-only-on-sections
Description: "element-securityLabel may only appear directly on a Composition.section."
Severity: #error
Expression: "meta.security.exists(
  system = 'http://terminology.hl7.org/CodeSystem/v3-ActCode' and
  code = 'PROCESSINLINELABEL'
) implies (
  descendants().extension('http://hl7.org/fhir/StructureDefinition/element-securityLabel').count()
  =
  repeat(section).extension('http://hl7.org/fhir/StructureDefinition/element-securityLabel').count()
)"

Profile: SensitiveComposition
Parent: Composition
Title: "Sensitive Composition"
Description: "A composition profile for sensitive clinical documents, including sections and references that may contain sensitive information.

Limits the element-securityLabel to only the *section elements"
* obeys element-security-label-only-on-sections
* section.extension contains
 http://hl7.org/fhir/StructureDefinition/element-securityLabel named sensitivity 0..*


Instance: ex-composition-element-labeled
InstanceOf: SensitiveComposition
Title: "Composition with element-level security labels"
Description: """
Example Composition showing restricted mental-health and reproductive-health sections while leaving the clinical summary available.

Note that the .meta.security contains the highest Confidentiality code, the process inline label code indicating that element level labeling is used, and the applicable ActCodes for SEX and BH. This indicates that the overall Resource has all of these sensitivities and can't be released as is unless all of these are allowed.

Note that the problems section includes a sensitive Condition, but does not make reference to it in the Composition.section.text; so the section is not considered sensitive in itself.
"""
Usage: #example
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-ActCode#PROCESSINLINELABEL
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-Confidentiality#R "restricted"
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-ActCode#SEX
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-ActCode#BH
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-ActCode#MST
* status = #final
* type = http://loinc.org#34133-9 "Summary of Episode Note"
* subject = Reference(ex-patient-element-labeled)
* date = "2026-12-03T08:56:00-06:00"
* author = Reference(ex-patient-element-labeled)
* title = "Sensitive Episode Summary"
// The following is used as an example of an element-level security label on the title of the Composition -- that is not allowed
//* title.extension[+].url = "http://hl7.org/fhir/StructureDefinition/element-securityLabel"
//* title.extension[=].valueCoding = http://terminology.hl7.org/CodeSystem/v3-ActCode#BH

// The following is use of element level security labeling at root, which should not be allowed by the definition of the extension
//* extension[+].url = "http://hl7.org/fhir/StructureDefinition/element-securityLabel"
//* extension[=].valueCoding = http://terminology.hl7.org/CodeSystem/v3-ActCode#BH

* section[+].title = "Clinical Summary"
* section[=].text.status = #generated
* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">The patient was seen for a routine follow-up.</div>"

* section[+].title = "Problems"
* section[=].code = http://loinc.org#11450-4 "Problem list - Reported"
* section[=].text.status = #generated
* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Problem list entries are referenced below.</div>"
* section[=].entry[+] = Reference(ex-condition-hypertension)
* section[=].entry[+] = Reference(ex-condition-osteoarthritis)
* section[=].entry[+] = Reference(ex-condition-depression)

* section[+].title = "Allergies"
* section[=].code = http://loinc.org#48765-2 "Allergies and adverse reactions Document"
* section[=].text.status = #generated
* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Aspirin allergy and penicillin allergy are recorded.</div>"
* section[=].entry[+] = Reference(ex-allergy-aspirin)
* section[=].entry[+] = Reference(ex-allergy-penicillin)

* section[+].title = "Medications"
* section[=].code = http://loinc.org#10160-0 "History of Medication use Narrative"
* section[=].text.status = #generated
* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Multivitamin and lisinopril are included in the medication history.</div>"
* section[=].entry[+] = Reference(ex-medication-multivitamin)
* section[=].entry[+] = Reference(ex-medication-lisinopril)

* section[+].title = "Immunizations"
* section[=].code = http://loinc.org#11369-6 "History of Immunization note"
* section[=].text.status = #generated
* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">MMR, COVID-19, and influenza immunizations are recorded.</div>"
* section[=].entry[+] = Reference(ex-immunization-mmr)
* section[=].entry[+] = Reference(ex-immunization-covid)
* section[=].entry[+] = Reference(ex-immunization-flu)

* section[+].title = "Mental Health Assessment"
* section[=].code = http://loinc.org#11383-7 "Patient problem outcome Narrative"
* section[=].text.status = #generated
* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Mental health assessment details.</div>"
* section[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/element-securityLabel"
* section[=].extension[=].valueCoding = http://terminology.hl7.org/CodeSystem/v3-ActCode#BH
* section[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/element-securityLabel"
* section[=].extension[=].valueCoding = http://terminology.hl7.org/CodeSystem/v3-ActCode#MST
* section[=].entry[+] = Reference(ex-observation-depression)
* section[=].entry[+] = Reference(ex-procedure-psychotherapy)

* section[+].title = "Reproductive Health Procedure"
* section[=].code = http://loinc.org#61149-1 "Objective Narrative"
* section[=].text.status = #generated
* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Recorded pregnancy and abortion procedure details.</div>"
* section[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/element-securityLabel"
* section[=].extension[=].valueCoding = http://terminology.hl7.org/CodeSystem/v3-ActCode#SEX
* section[=].entry[+] = Reference(ex-observation-pregnancy)
* section[=].entry[+] = Reference(ex-procedure-abortion)


Instance: ex-composition-redacted
InstanceOf: SensitiveComposition
Title: "Redacted Composition"
Description: "A composition instance with redacted data, representing a typical clinical document without sensitive elements. Note that sensitive sections and references to sensitive resources are removed, so the .meta.security no longer contains restricted codes; thus the composition is now Normal Confidentiality. But the .meta.security COULD contain the REDACTED code to indicate that some information has been redacted. 

Note that this resource would have the same id as the original composition. It has a different id here as a requirement in the publication process."
Usage: #example
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-Confidentiality#N
* meta.security[+] = 	http://terminology.hl7.org/CodeSystem/v3-ObservationValue#REDACTED

* status = #final
* type = http://loinc.org#34133-9 "Summary of Episode Note"
* subject = Reference(ex-patient-element-labeled)
* date = "2026-12-03T08:56:00-06:00"
* author = Reference(ex-patient-element-labeled)
* title = "Sensitive Episode Summary"

* section[+].title = "Clinical Summary"
* section[=].text.status = #generated
* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">The patient was seen for a routine follow-up.</div>"

* section[+].title = "Problems"
* section[=].code = http://loinc.org#11450-4 "Problem list - Reported"
* section[=].text.status = #generated
* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Problem list entries are referenced below.</div>"
* section[=].entry[+] = Reference(ex-condition-hypertension)
* section[=].entry[+] = Reference(ex-condition-osteoarthritis)

* section[+].title = "Allergies"
* section[=].code = http://loinc.org#48765-2 "Allergies and adverse reactions Document"
* section[=].text.status = #generated
* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Aspirin allergy and penicillin allergy are recorded.</div>"
* section[=].entry[+] = Reference(ex-allergy-aspirin)
* section[=].entry[+] = Reference(ex-allergy-penicillin)

* section[+].title = "Medications"
* section[=].code = http://loinc.org#10160-0 "History of Medication use Narrative"
* section[=].text.status = #generated
* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Multivitamin and lisinopril are included in the medication history.</div>"
* section[=].entry[+] = Reference(ex-medication-multivitamin)
* section[=].entry[+] = Reference(ex-medication-lisinopril)

* section[+].title = "Immunizations"
* section[=].code = http://loinc.org#11369-6 "History of Immunization note"
* section[=].text.status = #generated
* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">MMR, COVID-19, and influenza immunizations are recorded.</div>"
* section[=].entry[+] = Reference(ex-immunization-mmr)
* section[=].entry[+] = Reference(ex-immunization-covid)
* section[=].entry[+] = Reference(ex-immunization-flu)

// Mental Health Assessment section is removed
// Reproductive Health Procedure section is removed
// The behavioral-health Condition reference is removed from Problems.


Instance: ex-composition-not-sensitive
InstanceOf: SensitiveComposition
Title: "Not Sensitive Composition"
Description: "A composition instance with redacted data, representing a typical clinical document without sensitive elements."
Usage: #example

* status = #final
* type = http://loinc.org#34133-9 "Summary of Episode Note"
* subject = Reference(ex-patient-element-labeled)
* date = "2026-12-03T08:56:00-06:00"
* author = Reference(ex-patient-element-labeled)
* title = "Sensitive Episode Summary"

* section[+].title = "Clinical Summary"
* section[=].text.status = #generated
* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">The patient was seen for a routine follow-up.</div>"

* section[+].title = "Problems"
* section[=].code = http://loinc.org#11450-4 "Problem list - Reported"
* section[=].text.status = #generated
* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Problem list entries are referenced below.</div>"
* section[=].entry[+] = Reference(ex-condition-hypertension)
* section[=].entry[+] = Reference(ex-condition-osteoarthritis)

* section[+].title = "Allergies"
* section[=].code = http://loinc.org#48765-2 "Allergies and adverse reactions Document"
* section[=].text.status = #generated
* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Aspirin allergy and penicillin allergy are recorded.</div>"
* section[=].entry[+] = Reference(ex-allergy-aspirin)
* section[=].entry[+] = Reference(ex-allergy-penicillin)

* section[+].title = "Medications"
* section[=].code = http://loinc.org#10160-0 "History of Medication use Narrative"
* section[=].text.status = #generated
* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">Multivitamin and lisinopril are included in the medication history.</div>"
* section[=].entry[+] = Reference(ex-medication-multivitamin)
* section[=].entry[+] = Reference(ex-medication-lisinopril)

* section[+].title = "Immunizations"
* section[=].code = http://loinc.org#11369-6 "History of Immunization note"
* section[=].text.status = #generated
* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\">MMR, COVID-19, and influenza immunizations are recorded.</div>"
* section[=].entry[+] = Reference(ex-immunization-mmr)
* section[=].entry[+] = Reference(ex-immunization-covid)
* section[=].entry[+] = Reference(ex-immunization-flu)

// Mental Health Assessment section is removed
// Reproductive Health Procedure section is removed
// The behavioral-health Condition reference is removed from Problems.




Instance: ex-condition-hypertension
InstanceOf: Condition
Title: "Essential hypertension"
Description: """
Example active hypertension on the problem list, managed with lisinopril.

This is a counter example that uses element-level security labeling for AI Asserted notes. This is described in [AI Transparency on FHIR](https://hl7.org/fhir/uv/aitransparency/en/) IG. This also causes the process inline label, but this is not something that changes the confidentiality, so that is still Normal. In this case explicitly marked as Normal.
"""
Usage: #example
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-Confidentiality#N
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-ActCode#PROCESSINLINELABEL
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-ObservationValue#AIAST
* clinicalStatus = http://terminology.hl7.org/CodeSystem/condition-clinical#active "Active"
* verificationStatus = http://terminology.hl7.org/CodeSystem/condition-ver-status#confirmed "Confirmed"
* category = http://terminology.hl7.org/CodeSystem/condition-category#problem-list-item "Problem List Item"
* code = http://snomed.info/sct#59621000 "Essential hypertension"
* subject = Reference(ex-patient-element-labeled)
* onsetDateTime = "2025-06-01"
* recordedDate = "2025-06-01"
* note.authorString = "AI Generated"
* note.text = "ipsom dolor sit amet"
* note.extension[+].url = "http://hl7.org/fhir/StructureDefinition/element-securityLabel"
* note.extension[=].valueCoding = http://terminology.hl7.org/CodeSystem/v3-ObservationValue#AIAST

Instance: ex-condition-osteoarthritis
InstanceOf: Condition
Title: "Right knee osteoarthritis"
Description: "Example active right knee osteoarthritis on the problem list."
Usage: #example
* clinicalStatus = http://terminology.hl7.org/CodeSystem/condition-clinical#active "Active"
* verificationStatus = http://terminology.hl7.org/CodeSystem/condition-ver-status#confirmed "Confirmed"
* category = http://terminology.hl7.org/CodeSystem/condition-category#problem-list-item "Problem List Item"
* code = http://snomed.info/sct#239873007 "Osteoarthritis of knee"
* bodySite = http://snomed.info/sct#6757004
* bodySite.text = "Right knee"
* subject = Reference(ex-patient-element-labeled)
* onsetDateTime = "2018"
* recordedDate = "2018-06-01"

Instance: ex-condition-depression
InstanceOf: Condition
Title: "Depressive disorder"
Description: "Example active depressive disorder on the problem list, protected by resource-level behavioral-health and restricted confidentiality labels."
Usage: #example
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-ActCode#BH
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-Confidentiality#R "restricted"
* clinicalStatus = http://terminology.hl7.org/CodeSystem/condition-clinical#active "Active"
* verificationStatus = http://terminology.hl7.org/CodeSystem/condition-ver-status#confirmed "Confirmed"
* category = http://terminology.hl7.org/CodeSystem/condition-category#problem-list-item "Problem List Item"
* code = http://snomed.info/sct#35489007 "Depressive disorder"
* subject = Reference(ex-patient-element-labeled)
* onsetDateTime = "2026-10-01"
* recordedDate = "2026-10-01"

Instance: ex-allergy-aspirin
InstanceOf: AllergyIntolerance
Title: "Aspirin allergy"
Description: "Example allergy to aspirin with hives as a clinical reaction."
Usage: #example
* clinicalStatus = http://terminology.hl7.org/CodeSystem/allergyintolerance-clinical#active "Active"
* verificationStatus = http://terminology.hl7.org/CodeSystem/allergyintolerance-verification#confirmed "Confirmed"
* type = #allergy
* category = #medication
* criticality = #high
* code = http://www.nlm.nih.gov/research/umls/rxnorm#1191 "Aspirin"
* patient = Reference(ex-patient-element-labeled)
* onsetDateTime = "1985"
* reaction[+].manifestation[+].text = "Hives"
* reaction[=].severity = #moderate

Instance: ex-allergy-penicillin
InstanceOf: AllergyIntolerance
Title: "Penicillin allergy"
Description: "Example allergy to penicillin with rash as a clinical reaction."
Usage: #example
* clinicalStatus = http://terminology.hl7.org/CodeSystem/allergyintolerance-clinical#active "Active"
* verificationStatus = http://terminology.hl7.org/CodeSystem/allergyintolerance-verification#confirmed "Confirmed"
* type = #allergy
* category = #medication
* criticality = #high
* code = http://www.nlm.nih.gov/research/umls/rxnorm#7980 "benzylpenicillin"
* patient = Reference(ex-patient-element-labeled)
* onsetDateTime = "1978"
* reaction[+].manifestation[+].text = "Rash"
* reaction[=].severity = #mild

Instance: ex-medication-multivitamin
InstanceOf: MedicationStatement
Title: "Multivitamin medication statement"
Description: "Example statement that the patient takes a daily multivitamin."
Usage: #example
* status = #active
* medicationCodeableConcept.text = "Daily multivitamin"
* subject = Reference(ex-patient-element-labeled)
* effectivePeriod.start = "2024-01-01"
* dateAsserted = "2026-12-03"
* dosage[+].text = "One tablet by mouth once daily"

Instance: ex-medication-lisinopril
InstanceOf: MedicationStatement
Title: "Lisinopril medication statement"
Description: "Example statement that the patient takes lisinopril."
Usage: #example
* status = #active
* medicationCodeableConcept = http://www.nlm.nih.gov/research/umls/rxnorm#29046 "Lisinopril"
* subject = Reference(ex-patient-element-labeled)
* effectivePeriod.start = "2025-06-01"
* dateAsserted = "2026-12-03"
* dosage[+].text = "10 mg by mouth once daily"

Instance: ex-immunization-mmr
InstanceOf: Immunization
Title: "MMR immunization"
Description: "Example measles, mumps, and rubella immunization."
Usage: #example
* status = #completed
* vaccineCode = http://hl7.org/fhir/sid/cvx#03 "MMR"
* patient = Reference(ex-patient-element-labeled)
* occurrenceDateTime = "1971-08-15"
* primarySource = true

Instance: ex-immunization-covid
InstanceOf: Immunization
Title: "COVID-19 immunization"
Description: "Example COVID-19 immunization."
Usage: #example
* status = #completed
* vaccineCode = http://hl7.org/fhir/sid/cvx#208 "COVID-19, mRNA, LNP-S, PF, 30 mcg/0.3 mL dose"
* patient = Reference(ex-patient-element-labeled)
* occurrenceDateTime = "2025-10-20"
* primarySource = true

Instance: ex-immunization-flu
InstanceOf: Immunization
Title: "Influenza immunization"
Description: "Example seasonal influenza immunization."
Usage: #example
* status = #completed
* vaccineCode = http://hl7.org/fhir/sid/cvx#141 "Influenza, split virus, trivalent, preservative"
* patient = Reference(ex-patient-element-labeled)
* occurrenceDateTime = "2026-10-15"
* primarySource = true

Instance: ex-observation-depression
InstanceOf: Observation
Title: "Depression screening observation"
Description: "Example behavioral-health observation for a moderate depression score."
Usage: #example
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-ActCode#BH
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-Confidentiality#R "restricted"
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-ActCode#PROCESSINLINELABEL
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-ObservationValue#AIAST
* status = #final
* code = http://loinc.org#44261-6 "Patient Health Questionnaire 9 item (PHQ-9) total score [Reported]"
* subject = Reference(ex-patient-element-labeled)
* performer = Reference(ex-patient-element-labeled)
* effectiveDateTime = "2026-11-15"
* valueInteger = 12
* interpretation = http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation#H "High"
* interpretation.extension[+].url = "http://hl7.org/fhir/StructureDefinition/element-securityLabel"
* interpretation.extension[=].valueCoding = http://terminology.hl7.org/CodeSystem/v3-ObservationValue#AIAST

Instance: ex-procedure-psychotherapy
InstanceOf: Procedure
Title: "Psychotherapy procedure"
Description: "Example outpatient psychotherapy procedure for behavioral-health care."
Usage: #example
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-ActCode#BH
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-Confidentiality#R "restricted"
* status = #completed
* code.text = "Outpatient psychotherapy"
* subject = Reference(ex-patient-element-labeled)
* performedDateTime = "2026-11-20"

Instance: ex-observation-pregnancy
InstanceOf: Observation
Title: "Pregnancy status observation"
Description: "Example historical positive pregnancy-status observation."
Usage: #example
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-ActCode#SEX
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-Confidentiality#R "restricted"
* status = #final
* code = http://loinc.org#82810-3 "Pregnancy status"
* subject = Reference(ex-patient-element-labeled)
* performer = Reference(ex-patient-element-labeled)
* effectiveDateTime = "1962-04-01"
* valueCodeableConcept = http://snomed.info/sct#77386006 "Pregnant"

Instance: ex-procedure-abortion
InstanceOf: Procedure
Title: "Abortion procedure"
Description: "Example historical abortion procedure."
Usage: #example
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-ActCode#SEX
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-Confidentiality#R "restricted"
* status = #completed
* code = http://snomed.info/sct#386639001 "Termination of pregnancy"
* subject = Reference(ex-patient-element-labeled)
* performedPeriod.start = "1962-06-01"
* performedPeriod.end = "1962-06-01"

Instance: ex-consent-out-of-state-sensitive-deny
InstanceOf: Consent
Title: "Deny out of state access to sensitive elements"
Description: "Denies out-of-state treatment access to elements labeled restricted or very restricted."
Usage: #example
* status = #active
* scope = http://terminology.hl7.org/CodeSystem/consentscope#patient-privacy "Privacy Consent"
* category = http://terminology.hl7.org/CodeSystem/consentcategorycodes#hcd "Health Care Directive"
* patient = Reference(ex-patient-element-labeled)
* dateTime = "2026-12-03T08:56:00-06:00"
* policyRule = http://terminology.hl7.org/CodeSystem/v3-ActCode#OPTOUT "op-out"
* provision.type = #deny
* provision.purpose[+] = http://terminology.hl7.org/CodeSystem/v3-ActReason#TREAT "treatment"
* provision.securityLabel[+] = http://terminology.hl7.org/CodeSystem/v3-ActCode#BH
* provision.securityLabel[+] = http://terminology.hl7.org/CodeSystem/v3-ActCode#SEX
* provision.extension[+].url = "http://hl7.org/fhir/StructureDefinition/consent-notLocation"
* provision.extension[=].valueReference = Reference(ex-our-state)

Instance: ex-our-state
InstanceOf: Location
Title: "Our State"
Description: "Represents the location of our state for consent purposes."
Usage: #example
* status = #active
* address[+].state = "WI"
* address[=].country = "US"

Instance: ex-consent-out-of-state-sensitive-redact
InstanceOf: Consent
Title: "Redact sensitive elements for access from out of state"
Description: "Redacts sensitive elements for access from out-of-state treatment, ensuring that only non-sensitive data is available."
Usage: #example
* status = #active
* scope = http://terminology.hl7.org/CodeSystem/consentscope#patient-privacy "Privacy Consent"
* category = http://terminology.hl7.org/CodeSystem/consentcategorycodes#hcd "Health Care Directive"
* patient = Reference(ex-patient-element-labeled)
* dateTime = "2026-12-03T08:56:00-06:00"
* policyRule = http://terminology.hl7.org/CodeSystem/v3-ActCode#OPTOUT "op-out"
* provision.type = #permit
* provision.purpose[+] = http://terminology.hl7.org/CodeSystem/v3-ActReason#TREAT "treatment"
* provision.securityLabel[+] = http://terminology.hl7.org/CodeSystem/v3-ActCode#BH
* provision.securityLabel[+] = http://terminology.hl7.org/CodeSystem/v3-ActCode#SEX
* provision.extension[+].url = "http://hl7.org/fhir/StructureDefinition/consent-notLocation"
* provision.extension[=].valueReference = Reference(ex-our-state)
* provision.modifierExtension[+].url = "http://hl7.org/fhir/StructureDefinition/consent-provision-limit"
* provision.modifierExtension[=].extension[+].url = "control"
* provision.modifierExtension[=].extension[=].valueCodeableConcept = http://terminology.hl7.org/CodeSystem/v3-ActCode#REDACT "redact"
* provision.modifierExtension[=].extension[+].url = "tag"
* provision.modifierExtension[=].extension[=].valueCodeableConcept = http://terminology.hl7.org/CodeSystem/v3-ActCode#BH
* provision.modifierExtension[=].extension[+].url = "tag"
* provision.modifierExtension[=].extension[=].valueCodeableConcept = http://terminology.hl7.org/CodeSystem/v3-ActCode#SEX

CodeSystem: RequirementsCategories
Title: "Requirements Categories"
Description: "Categories for different types of requirements."
* ^experimental = false
* ^caseSensitive = true
* ^status = #active
* ^content = #complete
* ^hierarchyMeaning = #grouped-by
* #recipientEnforcement "Recipient Enforcement" "Where the Recipient is trusted to enforce some rules"
* #recipientBasic "Basic Recipient" "Where the Recipient is trusted but does not have the ability to enforce some rules"
* #recipientNotTrusted "Not Trusted Recipient" "Where the Recipient is not trusted to receive even Normal Data"

ValueSet: RequirementsCategoryVs
Title: "Requirements Categories VS"
Description: "Value set for different types of requirements categories."
* ^experimental = false
* ^status = #active
* RequirementsCategories#recipientEnforcement
* RequirementsCategories#recipientBasic
* RequirementsCategories#recipientNotTrusted

