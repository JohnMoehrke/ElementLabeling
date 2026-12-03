// Actors for this IG. An Actor is an abstract technical system that has requirements imposed upon it.

Instance: AccessControl
InstanceOf: ActorDefinition
Title: "Access Control"
Description: "The abstract technical system given the responsibility to enforce the Consents recorded according to this guide."
Usage: #definition
* url = "http://johnmoehrke.github.io/ElementLabeling/ActorDefinition/AccessControl"
* name = "AccessControl"
* title = "Access Control"
* status = #active
* experimental = false
* type = #system
* description = "The Access Control actor is the abstract technical system given the responsibility to enforce the Consents recorded according to this guide. It makes and enforces access control decisions using the Consent provisions, including the PurposeOfUse declared by the requesting system and any limits placed upon a permit."
* capabilities = Canonical(AccessControlCapability)

Instance: DataRequester
InstanceOf: ActorDefinition
Title: "Data Requester"
Description: "The system that directly requests and accesses data."
Usage: #definition
* url = "http://johnmoehrke.github.io/ElementLabeling/ActorDefinition/DataRequester"
* name = "DataRequester"
* title = "Data Requester"
* status = #active
* experimental = false
* type = #system
* description = "The Data Requester actor is the system that directly requests and accesses data. It declares the applicable PurposeOfUse code when accessing data, and its accesses are attributed to a given organization."
* capabilities = Canonical(DataRequesterCapability)

Instance: ConsentAuthor
InstanceOf: ActorDefinition
Title: "Consent Author"
Description: "The technical system that records the patient's decisions about Consent resources including Element Labeling rules."
Usage: #definition
* url = "http://johnmoehrke.github.io/ElementLabeling/ActorDefinition/ConsentAuthor"
* name = "ConsentAuthor"
* title = "Consent Author"
* status = #active
* experimental = false
* type = #system
* description = "The Consent Author actor is the technical system that records the patient's decisions as Consent resources including element level rules."
* capabilities = Canonical(ConsentAuthorCapability)

// CapabilityStatements for the Actors

Instance: AccessControlCapability
InstanceOf: CapabilityStatement
Title: "Access Control Actor CapabilityStatement"
Description: "CapabilityStatement for the Access Control actor, which reads and evaluates Consents with Element Labeling rules in order to enforce them."
Usage: #definition
* url = "http://johnmoehrke.github.io/ElementLabeling/CapabilityStatement/AccessControlCapability"
* name = "AccessControlCapability"
* title = "Access Control Actor CapabilityStatement"
* status = #active
* experimental = false
* date = "2026-11-16"
* description = "The Access Control actor reads and evaluates Consents with Element Labeling rules in order to enforce them. It enforces the provisions, including the PurposeOfUse declared by the Data Requester, any specific agent, and any limits placed upon a permit."
* kind = #requirements
* fhirVersion = #4.0.1
* format[+] = #json
* format[+] = #xml
* rest[+].mode = #client
* rest[=].documentation = "The Access Control actor retrieves the Consents applicable to the patient and the requesting system."
* rest[=].resource[+].type = #Consent
* rest[=].resource[=].interaction[+].code = #read
* rest[=].resource[=].interaction[+].code = #search-type

Instance: ConsentAuthorCapability
InstanceOf: CapabilityStatement
Title: "Consent Author Actor CapabilityStatement"
Description: "CapabilityStatement for the Consent Author actor, which records the patient's decisions as Consents."
Usage: #definition
* url = "http://johnmoehrke.github.io/ElementLabeling/CapabilityStatement/ConsentAuthorCapability"
* name = "ConsentAuthorCapability"
* title = "Consent Author Actor CapabilityStatement"
* status = #active
* experimental = false
* date = "2026-11-16"
* description = "The Consent Author actor records the patient's decisions as Consents including element level rules."
* kind = #requirements
* fhirVersion = #4.0.1
* format[+] = #json
* format[+] = #xml
* rest[+].mode = #client
* rest[=].documentation = "The Consent Author actor creates and updates Consents including element level rules."
* rest[=].resource[+].type = #Consent
* rest[=].resource[=].interaction[+].code = #create
* rest[=].resource[=].interaction[+].code = #update
* rest[=].resource[=].interaction[+].code = #read

Instance: DataRequesterCapability
InstanceOf: CapabilityStatement
Title: "Data Requester Actor CapabilityStatement"
Description: "CapabilityStatement for the Data Requester actor, the system that directly requests and accesses data."
Usage: #definition
* url = "http://johnmoehrke.github.io/ElementLabeling/CapabilityStatement/DataRequesterCapability"
* name = "DataRequesterCapability"
* title = "Data Requester Actor CapabilityStatement"
* status = #active
* experimental = false
* date = "2026-11-16"
* description = "The Data Requester actor is the system that directly requests and accesses data. The kinds of data accessed are not constrained by this guide. When accessing data, it declares the applicable PurposeOfUse code, and its accesses are attributed to the given organization or individual."
* kind = #requirements
* fhirVersion = #4.0.1
* format[+] = #json
* format[+] = #xml
* rest[+].mode = #client
* rest[=].documentation = "The Data Requester actor accesses data of any kind, declaring the applicable PurposeOfUse code with each access."

Instance: AgentCapability
InstanceOf: CapabilityStatement
Title: "Agent Actor CapabilityStatement"
Description: "CapabilityStatement for the Agent actor, the agent (gateway) that accesses data on behalf of an Organization."
Usage: #definition
* url = "http://johnmoehrke.github.io/ElementLabeling/CapabilityStatement/AgentCapability"
* name = "AgentCapability"
* title = "Agent Actor CapabilityStatement"
* status = #active
* experimental = false
* date = "2026-11-16"
* description = "The Agent actor is the agent (gateway) that accesses data on behalf of an Organization. The kinds of data accessed are not constrained by this guide. When accessing data, it declares the applicable PurposeOfUse code of the Organization it is acting for."
* kind = #requirements
* fhirVersion = #4.0.1
* format[+] = #json
* format[+] = #xml
* rest[+].mode = #client
* rest[=].documentation = "The Agent actor accesses data of any kind on behalf of an Organization, declaring the applicable PurposeOfUse code with each access."

/*
CodeSystem: RequirementsCategoryCs
Title: "Requirements Category CodeSystem"
Description: "CodeSystem for categorizing requirements in the Element Labeling guide."
* ^experimental = false
* ^status = #active
* ^caseSensitive = true
* #EnforcementPoint "Enforcement Point"

Instance: requirements-category-vs
InstanceOf: ValueSet
Title: "Requirements Category ValueSet"
Description: "ValueSet for categorizing requirements in the Element Labeling guide."
Usage: #definition
* name = "requirements-category-vs"
* status = #active
* experimental = false
* date = "2026-11-16"
* compose.include.system = Canonical(RequirementsCategoryCs)
*/