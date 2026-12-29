/**************************************************************************************************************/
Instance: DTRLogQuestionnaireErrors
InstanceOf: OperationDefinition
Description: "The operation will pass a Questionnaire reference and an OperationOutcome detailing the issue(s) including where the error occurred back to the originating Payer."
Title: "DTR Log Questionnaire Errors"
Usage: #definition

* id = "log-questionnaire-errors"
* url = "http://hl7.org/fhir/us/davinci-dtr/OperationDefinition/log-questionnaire-errors"
* name = "LogQuestionnaireErrors"
* title = "Log errors resulting from a specific Questionnaire and/or CQL to the originating Payer"
* status = #active
* kind = #operation
* description = "This operation allows a client to report errors to the payer."
* code = #log-questionnaire-errors

* resource = #Questionnaire
* system = false
* type = true
* instance = false

* inputProfile = "http://hl7.org/fhir/us/davinci-dtr/StructureDefinition/dtr-log-errors-input-parameters"

// -------------------------- Input --------------------------

* parameter[+].name = #questionnaire
* parameter[=].use = #in
* parameter[=].min = 1
* parameter[=].max = "*"
* parameter[=].documentation = "The Questionnaire generating the errors (The reference SHOULD be version-specific)"
* parameter[=].type = #canonical
* parameter[=].targetProfile = "http://hl7.org/fhir/StructureDefinition/Questionnaire"

* parameter[+].name = #operationOutcome
* parameter[=].use = #in
* parameter[=].min = 1
* parameter[=].max = "*"
* parameter[=].documentation = "Operation Outcome associated with the Questionnaire/CQL"
* parameter[=].type = #OperationOutcome
