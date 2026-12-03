
# Consent About AI use

An experimental FHIR implementation guide showing how Element Labeling of data can be done and how a `Consent` can permit or deny access to that data. This also includes example of use of `consent-notLocation` extension.

## Scope

Other scenarios have shown Resource level labeling of data, with the assistance of a Security Labeling Service (SLS). However there are some use-cases where Resource level labeling is too gross:

- Patient resource can contain more specifically sensitive information such as a specific address (staying at a protective services address), or specific name (such as historic name that should not be disclosed)
- Composition resource that can have some sections that are specifically sensitive, such a mental health procedure or abortion procedure.

For these there is an extension in the FHIR extension registry `http://hl7.org/fhir/StructureDefinition/element-securityLabel` that can be used to identify these elements.

Consent can then indicate that these element level labeled data must be redacted in specific situations. In this case the Consent is setting a rule against allowing the sensitive data outside of the state `http://hl7.org/fhir/StructureDefinition/consent-notLocation`

## CI build

CI build - http://build.fhir.org/ig/JohnMoehrke/ElementLabeling/
