%dw 2.0
output application/json
var shopifyIds = flatten((payload.data.customers.edges.node map ((item, index) -> (item.metafields.edges.node)filter ((item, index) -> item.key == "external_id")))).value map ((item, index) -> item as Number)
var existingIds = vars.Ids filter ((item, index) -> shopifyIds contains item)
---
((payload.data.customers.edges.node map ((item, index) -> {
    "shopifyId": (item.id splitBy ("/"))[4] as Number,
    "externalId": item.metafields.edges.node filter ((item2, index) -> item2.key == "external_id" and (existingIds contains  item2.value as Number))
})) filter ((item3, index) -> (item3.externalId) != [])) map ((item4, index) -> {
    "shopifyId": item4.shopifyId,
    "externalId": item4.externalId[0].value as Number
})