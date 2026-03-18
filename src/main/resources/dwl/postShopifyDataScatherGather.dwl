%dw 2.0
output application/json
---
{
    host: p('shopifyapi.host'),
    method: p('shopifyapi.post.method'),
    path: p('shopifyapi.path'),
    body: payload
}