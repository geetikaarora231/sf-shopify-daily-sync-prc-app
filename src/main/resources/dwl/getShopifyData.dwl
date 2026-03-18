%dw 2.0
output application/json
---
{
    host: p('shopifyapi.host'),
    method: p('shopifyapi.retrieve.method'),
    path: p('shopifyapi.path')
}