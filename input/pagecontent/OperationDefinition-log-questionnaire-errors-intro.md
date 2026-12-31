<link rel="stylesheet" type="text/css" href="formatting.css" />
<!--- Text entered into this file will appear at the top of the profiles page before the Formal Views of the profile content. -->
### Usage
§oper-1^dtr-client,dtr-server^exchange:This operation **SHALL** be supported by payers and DTR applications.§  It allows submission of issues encountered when working with these DTR-provided artifacts.  The operation will pass the Questionnaire and an OperationOutcome detailing the issue(s) including where the error occurred.    

§oper-2^dtr-client^exchange:The input OperationOutcome resource **SHOULD** include information on the DTR application identity and version, date-time with time-zone offset, as well as the provider endpoint during which the error occurred, and it **SHALL NOT** contain information about the response or information retrieved from FHIR APIs that could potentially include PHI.§  §oper-3^dtr-client^exchange:The Questionnaire reference **SHOULD** be version-specific.§

§§oper-21^dtr-client^exchange:NOTE:  The alignment and correlation of `questionnaire` and `operationOutcome` occurences SHALL meet the following expectations:^ 

**NOTE:**  The alignment and correlation of `questionnaire` and `operationOutcome` occurences **SHALL** meet the following expectations:
* The number of `questionnaire` and `operationOutcome` repetitions will be the same.
* The first `questionnaire` will correspond to the first `operationOutcome`, the second `questionnaire` to the second `operationOutcome`, and so on.
* Systems cannot expect any specific relative ordering between `questionnaire` and `operationOutcome` - It could be all questionnaires first, then all operation outcomes, vice versa, or intermingled.

§§  
