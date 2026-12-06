# Q3 — CO3: API Response JSON and Python Script

## Objective
Use Python to send an HTTP GET request to the public GitHub REST API, read JSON data, and display selected fields.

## Run the script

Requires Python 3 and an internet connection.

```bash
python3 API/github_api.py octocat
```

To save the response JSON:

```bash
python3 API/github_api.py octocat --save API/github-user-response.json
```

Replace `octocat` with a GitHub username. The saved response is fetched live; do not edit it to pretend it belongs to your own account.

## Concepts
- REST API: a common way for applications to exchange information.
- GET: an HTTP method used to retrieve data.
- JSON: a structured data-interchange format.
- Status code: a number indicating the result of an HTTP request.

## Evidence
Save screenshots of the script running and the JSON file in `Screenshots/`.
