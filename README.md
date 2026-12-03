
# Consent About AI use

An experimental FHIR implementation guide showing how Element Labeling of data can be done and how a `Consent` can permit or deny access to that data. This also includes example of use of a rule based on a region outside a given Location, and use of consent limits.

## Scope

Other scenarios have shown Resource level labeling of data, with the assistance of a Security Labeling Service (SLS). However there are some use-cases where Resource level labeling is too gross:

- Patient resource can contain more specifically sensitive information such as a specific address (staying at a protective services address), or specific name (such as historic name that should not be disclosed)
- Composition resource that can have some sections that are specifically sensitive, such a mental health procedure or abortion procedure.

For these there is an extension in the FHIR extension registry `http://hl7.org/fhir/StructureDefinition/element-securityLabel` that can be used to identify these elements.

Element Level labeling is not something that can be automated such as the Resource level labeling applied by a Security Labeling Service (SLS). As the elements to be labeled are labeled specifically with a given human need. This does not mean it can never be automated, but rather to indicate that it is more likely to be something applied manually by either the patient, their caregiver, or another authorized individual.

Consent can then indicate that these element level labeled data must be redacted in specific situations. In this case the Consent is setting a rule against allowing the sensitive data outside of the state `http://hl7.org/fhir/StructureDefinition/consent-notLocation`. There is an alternative that uses `http://hl7.org/fhir/StructureDefinition/consent-provision-limit` to have a rule that requires redaction of the sensitive topics.

## CI build

CI build - http://build.fhir.org/ig/JohnMoehrke/ElementLabeling/

## Blog article

### FHIR Element Labeling: Protect the Sensitive Details, Not the Whole Record

I have written about giving patients control over the use of their information through [FHIR Consent](https://healthcaresecprivacy.blogspot.com/2026/11/patients-can-be-given-control-consent.html). There is another aspect of that control that deserves attention: sometimes the information that needs protection is only a small part of a resource.

A patient may be comfortable sharing their clinical summary, but not a particular section. They may need their current name shared, while a historic name or a protective-services address should not be disclosed.

Do we withhold the entire resource? Or can we protect the particular details while still sharing the information that is appropriate for the request?

This is what I am exploring in an experimental [Element Labeling Implementation Guide](https://build.fhir.org/ig/JohnMoehrke/ElementLabeling/en/index.html). It is based on FHIR R4 and is intended as a discussion starter. This is my work, not an endorsed publication of HL7 or any other organization.

#### Resource-level labels are sometimes too coarse

FHIR security labels in `meta.security` describe the resource as a whole. A Security Labeling Service can apply labels that identify behavioral health information, reproductive health information, or a confidentiality level.

Those labels are useful. But a resource is not always one indivisible piece of information.

Consider a **Composition** containing a routine clinical summary, allergies, medications, immunizations, a mental-health assessment, and a reproductive-health procedure. Applying a restricted confidentiality label to the Composition is appropriate when it contains restricted information. However, that label alone does not tell the access-control system which sections could be removed to produce a less sensitive view.

**Element labeling adds that precision. It does not replace the resource-level labels.**

#### A clinical summary with two sensitive sections

The [Composition example](https://build.fhir.org/ig/JohnMoehrke/ElementLabeling/en/Composition-ex-composition-element-labeled.json.html) includes a mix of ordinary and sensitive clinical details:

- A Problems section referencing hypertension, right-knee osteoarthritis, and depressive disorder Conditions.
- Aspirin and penicillin allergies.
- Multivitamin and lisinopril medication statements.
- MMR, COVID-19, and influenza immunizations.

It also includes two specifically labeled sections:

- **Mental Health Assessment**, labeled `BH` for behavioral health sensitivity, with references to a depression screening observation and a psychotherapy procedure.
- **Reproductive Health Procedure**, labeled `SEX` for sexuality and reproductive health information sensitivity, with references to a historical pregnancy observation and an abortion procedure.

![Clinical Summary Composition with six section boxes. Padlocks mark the Mental Health Assessment section with inline BH and the Reproductive Health Procedure section with inline SEX.](input/images/composition-element-labeling.svg)

*The section labels identify the portions that need special handling. The resource-level labels still describe the complete, unredacted Composition.*

The inline labels use the `element-securityLabel` extension. The Composition's `meta.security` includes `PROCESSINLINELABEL`, telling a recipient that inline security labels need to be processed, along with restricted confidentiality and the `BH` and `SEX` sensitivity labels.

The supporting resources are labeled separately. The depression observation and psychotherapy procedure carry `BH` and restricted confidentiality in their own `meta.security`. The pregnancy observation and abortion procedure carry `SEX` and restricted confidentiality. These resources do not need element labels: the sensitivity applies to each resource as a whole.

This distinction matters. Removing a sensitive section from a Composition is not sufficient if the same information remains accessible through the referenced resources.

The Problems section illustrates this at the entry level. It mixes ordinary Conditions with a depressive disorder Condition labeled `BH` and restricted confidentiality in its own `meta.security`. The Problems section is not labeled as a whole. The nominal view keeps hypertension and osteoarthritis, but omits the depression reference. The section narrative does not repeat the sensitive diagnosis.

#### The same problem exists in Patient

The [Patient example](https://build.fhir.org/ig/JohnMoehrke/ElementLabeling/en/Patient-ex-patient-element-labeled.json.html) illustrates finer-grained labeling of a historic name, a protected living arrangement, an identifier, and gender-related information.

![Patient with padlocks marking the historic name labeled UNRELIABLE, home address labeled LIVARG, identifier labeled IDS, and gender-related extensions labeled GENDER.](input/images/patient-element-labeling.svg)

Not every label means the same thing. The historic name is marked as unreliable; the address and identifier have their own classifications. Gender identity and recorded sex or gender are represented separately, with `GENDER` labels on the extensions.

The need for these labels may be very specific to the individual. A protective-services address is an obvious example: the reason for protecting it may not be something a labeling service can infer from the address itself.

I expect many of these decisions to involve the patient, a caregiver, or another authorized individual. Automation can assist, but the human need should drive the labeling.

#### Consent supplies the rule

A label identifies information. It does not, by itself, decide who may access it.

The guide explores a rule for treatment access from outside a specified state. The [deny example](https://build.fhir.org/ig/JohnMoehrke/ElementLabeling/en/Consent-ex-consent-out-of-state-sensitive-deny.json.html) identifies the `TREAT` purpose of use and the `BH` and `SEX` topics. The `consent-notLocation` extension scopes the provision to access outside the example Wisconsin Location.

An [alternative Consent](https://build.fhir.org/ig/JohnMoehrke/ElementLabeling/en/Consent-ex-consent-out-of-state-sensitive-redact.json.html) explores a permit with a limit: access is allowed subject to redacting the specified sensitive topics. It uses `consent-provision-limit` to express that obligation.

These are illustrative policy choices, not statements about what any state's law requires. An implementation also needs a trustworthy basis for the access location and a clear interpretation of the applicable policy.

The classification details matter too. `R` is a confidentiality level, while `BH` and `SEX` identify topics. They are not interchangeable. An access-control implementation must define how resource labels, section labels, and Consent criteria are evaluated together; a topic rule does not automatically match every restricted element.

#### Redaction is an enforcement responsibility

The guide includes [nominal Patient](https://build.fhir.org/ig/JohnMoehrke/ElementLabeling/en/Patient-ex-patient-nominal.html) and [nominal Composition](https://build.fhir.org/ig/JohnMoehrke/ElementLabeling/en/Composition-ex-composition-nominal.json.html) examples to illustrate views with the sensitive content removed.

Depending on the applicable Consent and policy, an access request can have three outcomes:

1. Deny access.
2. Provide a redacted view containing only information permitted for the request.
3. Provide the full, labeled resource to a recipient authorized to receive it and trusted to enforce the applicable restrictions.

Trust alone does not override Consent or authorize disclosure. A recipient without permission for the sensitive information must not receive it merely because it can process the labels.

The Access Control actor must do the work. That includes handling section narrative and references, independently protecting the supporting resources, and ensuring that sensitive details have not been repeated elsewhere in the response. Security metadata must describe the resulting view, and `REDACTED` can indicate that information has been withheld.

The remaining information is not public merely because the specially sensitive content has been removed. Ordinary privacy and access-control rules still apply. Nor should a consumer mistake an incomplete summary for a complete clinical record.

The Consent Author records the decision. The Data Requester identifies the purpose and the party requesting access. Access Control evaluates and enforces the applicable rules.

**The label identifies the information. Consent expresses the rule. Access control makes the rule effective.**

#### Take a look

The [CI build](https://build.fhir.org/ig/JohnMoehrke/ElementLabeling/en/index.html) and [source repository](https://github.com/JohnMoehrke/ElementLabeling) contain the examples. The CI build changes as this experiment develops; it is not a published standard or a production-ready enforcement solution.

I would welcome feedback on the labeling, the location-based Consent provisions, and how best to represent and enforce the redaction obligation.

The objective is not to make sensitive information easier to share indiscriminately. It is to avoid making the whole record unavailable when a more precise, enforceable decision would meet the patient's needs.
