
<div markdown="1" class="dragon">

This is an experimental IG. The content is fully from the perspective of the author, and is not endorsed by HL7 or any other organization. It is intended to be a discussion starter, and to solicit feedback from the community.
<br/>
</div>

An experimental FHIR implementation guide showing how Element Labeling of data can be done and how a `Consent` can permit or deny access to that data. This also includes example of use of a rule based on a region outside a given Location, and use of consent limits.

<div markdown="1" class="stu-note">

<br/>
This IG is founded on HL7 FHIR Revision {{site.data.fhir.version}} found at [{{site.data.fhir.path}}]({{site.data.fhir.path}})
<br/>
</div>

### Scope

Other scenarios have shown Resource level labeling of data, with the assistance of a Security Labeling Service (SLS). However there are some use-cases where Resource level labeling is too gross:

- Patient resource can contain more specifically sensitive information such as a specific address (staying at a protective services address), or specific name (such as historic name that should not be disclosed)
- Composition resource that can have some sections that are specifically sensitive, such a mental health procedure or abortion procedure.

For these there is an extension in the FHIR extension registry `http://hl7.org/fhir/StructureDefinition/element-securityLabel` that can be used to identify these elements.

Element Level labeling is not something that can be automated such as the Resource level labeling applied by a Security Labeling Service (SLS). As the elements to be labeled are labeled specifically with a given human need. This does not mean it can never be automated, but rather to indicate that it is more likely to be something applied manually by either the patient, their caregiver, or another authorized individual.

Consent can then indicate that these element level labeled data must be redacted in specific situations. In this case the Consent is setting a rule against allowing the sensitive data outside of the state `http://hl7.org/fhir/StructureDefinition/consent-notLocation`. There is an alternative that uses `http://hl7.org/fhir/StructureDefinition/consent-provision-limit` to have a rule that requires redaction of the sensitive topics.

### Actors

The technical actors involved in element labeling and consent enforcement are defined by this guide:

- [Data Requester](ActorDefinition-DataRequester.html): The system that directly requests and accesses data.
  It declares the applicable PurposeOfUse code for an access, and attributes the access to a specific
  organization or individual.
- [Consent Author](ActorDefinition-ConsentAuthor.html): The technical system that records the data
  subject's decisions as Consent resources, including element-level permit and deny rules.
- [Access Control](ActorDefinition-AccessControl.html): The abstract technical system responsible for
  enforcing applicable Consents. It retrieves and evaluates Consent provisions, including the declared
  PurposeOfUse, requesting actor, and element-security-label limits.

The actors interact in three primary responsibilities:

1. The [Consent Author](ActorDefinition-ConsentAuthor.html) creates and updates element-level Consent
   decisions.
2. The [Data Requester](ActorDefinition-DataRequester.html) requests the data and declares the PurposeOfUse
   and organization or individual on whose behalf the access occurs.
3. The [Access Control](ActorDefinition-AccessControl.html) reads the applicable Consents and permits,
   denies, or redacts access based on the inline element labels and Consent provisions.

The actor responsibilities are summarized by the
[Data Requester CapabilityStatement](CapabilityStatement-DataRequesterCapability.html),
[Consent Author CapabilityStatement](CapabilityStatement-ConsentAuthorCapability.html), and
[Access Control CapabilityStatement](CapabilityStatement-AccessControlCapability.html).

### Use-cases

Use-cases in this guide demonstrate that a resource can contain mixed-sensitivity data and that the
access decision can be made against an element's inline security label rather than against the whole
resource.

#### Labeled data within a Patient

The [Patient with element-level security labels](Patient-ex-patient-element-labeled.html) example
shows how a historic name, protective-services address, medical identifier, gender identity, and recorded
sex or gender can be individually labeled. The resource uses `meta.security` with
`PROCESSINLINELABEL`, restricted confidentiality, and resource-level sensitivity codes. The
`element-securityLabel` extension marks the historic name as unreliable, the address as a living
arrangement or protected location, the identifier as an identity identifier, and the gender-related
extensions with the `GENDER` code. The official name remains unlabeled, illustrating that element
labeling does not require all data in a Patient to be affected.

The gender identity and recorded sex or gender examples are intentionally separate:

- The gender identity extension identifies the individual's personal gender identity.
- The recorded sex or gender extension records the male sex assigned at birth, its 1923-07-25 effective
  period, acquisition information, Wisconsin jurisdiction, source field, and a clarifying comment.

If an actor that does not have the appropriate permissions for the sensitive data within the Patient attempts to access the resource, the element-level security labels COULD be used to redact that data leaving a [nominal](Patient-ex-patient-nominal.html) view of the resource.

#### Labeled sections within a Composition

The [Composition with element-level security labels](Composition-ex-composition-element-labeled.html)
example applies the same approach to a clinical summary. It includes both ordinary summary sections and
specially labeled sensitive sections:

- Allergies link to an active aspirin allergy and an active penicillin allergy.
- Medications link to multivitamin and lisinopril medication statements.
- Immunizations link to MMR, COVID-19, and seasonal influenza records.
- The mental-health assessment section is labeled restricted and links to a PHQ-9 depression observation
  and an outpatient psychotherapy procedure. These supporting resources use resource-level `BH`
  and restricted confidentiality labels, but do not add element-level labels.
- The reproductive-health section is labeled `SEX` and links to a historical pregnancy observation and
  an abortion procedure. These supporting resources use resource-level `SEX` and restricted
  confidentiality labels, but do not add element-level labels.

The overall Composition carries `PROCESSINLINELABEL`, restricted confidentiality, `SEX`, and `BH`
resource-level security metadata. It demonstrates that ordinary sections can remain available while
access control evaluates the separately labeled sensitive sections and supporting resources.

If an actor that does not have the appropriate permissions for the sensitive sections within the Composition attempts to access the resource, the element-level security labels COULD be used to redact those sections, leaving a [nominal](Composition-ex-composition-nominal.html) view of the Composition.

#### Deny for out of state

The [Deny out of state access to sensitive elements](Consent-ex-consent-out-of-state-sensitive-deny.html)
Consent is a deny example for the `TREAT` purpose of use from out-of-state locations. It blocks `R` and `V` elements, so
treatment access from out-of-state cannot expose sensitive names, addresses, identifiers, or sections. This
demonstrates how element-level labels are evaluated when a Consent prohibits access for a specific
purpose.

An alternative [Redact sensitive elements for access from out of state](Consent-ex-consent-out-of-state-sensitive-redact.html) Consent allows out-of-state access once the sensitive elements have been redacted, ensuring that only non-sensitive information is accessible to actors without the appropriate permissions.

### Conclusion

The above examples are showing simply how element-level labeling and consent management can be applied in practice, highlighting the need for fine-grained control over sensitive data elements within FHIR resources. Note that use of element level labeling is only useful when there are enforcement mechanisms in place to respect and act upon these labels correctly by redacting them when necessary.

### Requirements

§§§
