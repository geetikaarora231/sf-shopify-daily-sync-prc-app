%dw 2.0
output application/json

---
{
    host: p('sfapi.host'),
    method: p('sfapi.retrieve.method'),
    path: p('sfapi.path'),
    queryParams: {
        query: p('sfapi.get.query')
    }
    
}