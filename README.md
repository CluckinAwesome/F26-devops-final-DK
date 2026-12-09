- How to build and run the Docker container

- How to configure the Ansible inventory and any required collections
The only thing that should need changing is the IP address listed uner [worker]
- How to execute the Ansible playbook
Simply run the command below
ansible-playbook -i inventory.ini deploy.yml
- How to verify the deployed applications using 'curl'
### Test 1: Verify the Application Is Running
```bash
curl -i http://localhost:3000/
```
Expected result:
- An HTTP `200 OK` response.
- HTML containing the application's frontend.
### Test 2: Create a Shortened URL
```bash
curl -i -X POST http://localhost:3000/api/shorten \
-H 'Content-Type: application/json' \
-d '{"url":"https://example.com"}'
```
Example response body:
```json
{
"originalUrl": "https://example.com/",
"shortUrl": "http://localhost:3000/a3f291",
"existing": false
}
```
Expected result: HTTP `201 Created` when submitting a URL that has not been
shortened previously. Your generated identifier and base URL may differ from the
example.
### Test 3: Verify Duplicate Prevention
Execute the same request again:
```bash
curl -i -X POST http://localhost:3000/api/shorten \
-H 'Content-Type: application/json' \
-d '{"url":"https://example.com"}'
```
Expected result:
- HTTP `200 OK`.
- The same shortened URL returned by the previous request.
- The `existing` property is `true`.
### Test 4: Verify Redirection
Using the identifier generated in Test 2, execute the following command. Replace
`a3f291` with your actual identifier.
```bash
curl -i http://localhost:3000/a3f291
```
Expected response headers:
```http
HTTP/1.1 302 Found
Location: https://example.com/
```
The `Location` header identifies the website to which the application redirects
users. You do not need to follow the redirect to verify it.
### Test 5: Verify Invalid Input Handling
```bash
curl -i -X POST http://localhost:3000/api/shorten \
-H 'Content-Type: application/json' \
-d '{"url":"not-a-url"}'
```
Expected result: HTTP `400 Bad Request` and a JSON error message.