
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

Blog article - https://healthcaresecprivacy.blogspot.com/2026/12/fhir-element-labeling-protect-sensitive.html

## Issues with requirements

see the documentation [IG guidance conformance statements](https://build.fhir.org/ig/FHIR/ig-guidance/en/conformance-statements.html#identifying-conformance-statements). I have added requirements and actors, but couldn't get the category stuff working. I wanted to have categories for recipient-enforcement.

