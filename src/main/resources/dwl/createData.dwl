%dw 2.0
output application/json
var shopifyIds = flatten((payload.data.customers.edges.node map ((item, index) -> (item.metafields.edges.node)filter ((item, index) -> item.key == "external_id")))).value map ((item, index) -> item as Number)
var createIds = vars.Ids filter ((item, index) -> !(shopifyIds contains item))
var updateData = vars.filteredRecords filter ((item, index) -> createIds contains(item.external_id__c splitBy ("."))[0] as Number)
var inputdata = {
	"externalId": updateData map ((item, index) -> (item.external_id__c splitBy ("."))[0] as Number),
	"firstName": updateData.first_name__c default "",
	"lastName": updateData.last_name__c default "",
	"email": updateData.email__c default "",
	"name": updateData.first_name__c default ""
}
var size = sizeOf(inputdata.externalId)

---
((0 to size - 1) map (index) -> {
    externalId: inputdata.externalId[index] as Number default 0 ,
    firstName: inputdata.firstName[index] default "",
    lastName: inputdata.lastName[index] default "",
    email: inputdata.email[index] default "",
    name: inputdata.name[index] default ""
}) 