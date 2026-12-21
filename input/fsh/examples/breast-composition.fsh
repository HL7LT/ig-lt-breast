Instance: composition-breast-diagnostic-example
InstanceOf: BreastCompositionLtBreast
Usage: #example
Title: "Composition: Breast Diagnostic Process (example)"
Description: "Imaging composition summarizing the breast cancer ADP diagnostic process with all required sections."

* identifier.system = "http://example.org/documents"
* identifier.value = "BREAST-ADP-2026-0001"

* status = #final
* date = "2026-01-10T10:00:00+02:00"
* title = "Breast Cancer Prevention Program – Diagnostic Process Summary"

* subject = Reference(example-patient-female)
* author = Reference(PractitionerRole/example-practitioner-role)
* custodian = Reference(Organization/example-organization)

// Required extension
* extension[diagnosticreport-reference].valueReference = Reference(DiagnosticReport/diagnosticreport-breast-imaging-example)

// Required events
* event[imagingstudy].detail.concept = $dcm#MG "Mammography"
* event[imagingstudy].detail.reference = Reference(imagingstudy-mammography-example)
* event[procedure].detail.concept = $sct#71651007 "Mammography (procedure)"
* event[procedure].detail.reference = Reference(procedure-mammography-example)

// -----------------
// Sections

// Imaging Study
* section[imagingstudy].title = "Imaging Study"
* section[imagingstudy].code = $loinc#18726-0
* section[imagingstudy].text.status = #generated
* section[imagingstudy].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'>Screening mammography performed.</div>"
* section[imagingstudy].entry[imagingstudy][+] = Reference(imagingstudy-mammography-example)


// Order
* section[order].title = "Order"
* section[order].code = $loinc#55115-0 "Requested imaging studies information Document"
* section[order].text.status = #generated
* section[order].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'>Screening mammography ordered.</div>"
* section[order].entry[order][+] = Reference(servicerequest-breast-screening-example)


// History
* section[history].title = "History"
* section[history].code = $loinc#11329-0 "History general Narrative - Reported"
* section[history].text.status = #generated
* section[history].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'>Asymptomatic screening participant.</div>"
// This guide defines the instance as observation-history-disease-example, alongside
// observation-history-injury-example and observation-history-surgery-example. The
// reference used a "breast-" prefix that matches no instance here.
* section[history].entry[+] = Reference(Observation/observation-history-disease-example)

// Procedure
* section[procedure].title = "Procedure"
* section[procedure].code = $loinc#55111-9 "Current imaging procedure descriptions Document"
* section[procedure].text.status = #generated
* section[procedure].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'>Bilateral digital mammography performed.</div>"
* section[procedure].entry[procedure][+] = Reference(procedure-mammography-example)


// Comparison
* section[comparison].title = "Comparison"
* section[comparison].code = $loinc#18834-2 "Radiology Comparison study (narrative)"
* section[comparison].text.status = #generated
* section[comparison].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'>Compared with prior mammogram from 2024.</div>"
* section[comparison].entry[comparedstudy][+] = Reference(imagingstudy-mammography-previous-example)


// Findings
* section[findings].title = "Findings"
* section[findings].code = $loinc#59776-5 "Findings"
* section[findings].text.status = #generated
* section[findings].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'>Suspicious lesion in left breast.</div>"
* section[findings].entry[breastObservation][+] = Reference(observation-breast-scar-example)
* section[findings].entry[breastObservation][+] = Reference(observation-breast-skin-formation-example)


// Impression (BI-RADS here)
* section[impression].title = "Impression"
* section[impression].code = $loinc#19005-8 "Radiology Imaging study [Impression] (narrative)"
* section[impression].text.status = #generated
* section[impression].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'>BI-RADS 4: Suspicious abnormality.</div>"
* section[impression].entry[birads][+] = Reference(observation-birads-cat4-example)


// Recommendation
* section[recommendation].title = "Recommendation"
* section[recommendation].code = $loinc#18783-1 "Radiology Study recommendation (narrative)"
* section[recommendation].text.status = #generated
* section[recommendation].text.div = "<div xmlns='http://www.w3.org/1999/xhtml'>Core needle biopsy recommended.</div>"
* section[recommendation].entry[careplan][+] = Reference(careplan-breast-followup-example)


