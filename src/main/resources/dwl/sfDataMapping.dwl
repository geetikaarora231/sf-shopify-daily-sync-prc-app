%dw 2.0
output application/csv
---
vars.sfData map ((item, index) -> {
    "Name": item.firstName,
    "first_name__c": item.firstName,
    "last_name__c": item.lastName,
    "external_id__c": (item.metafields.edges.node filter ((item, index) -> item.key == "external_id"))[0].value as Number,
   "email__c": item.email
})