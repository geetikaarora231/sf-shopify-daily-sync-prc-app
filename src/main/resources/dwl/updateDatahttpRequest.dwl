%dw 2.0
output application/json
---
{
    host: p('shopifyapi.host'),
    method: p('shopifyapi.put.method'),
    path: p('shopifyapi.variablepath') ++ payload.shopifyId,
    body: (vars.updateData filter ((item, index) -> item.externalId == payload.externalId))[0]
}