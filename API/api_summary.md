
# API Interaction Summary

## 1. What is a REST API?

A REST API is a way for two software applications
to communicate with each other over the internet.
It allows applications to request and exchange
data using standard HTTP methods.

## 2. HTTP Status Codes

### 200 - OK
This status code means that the request was
successful and the server returned the requested data.

### 404 - Not Found
This status code means that the requested resource
could not be found on the server.

## 3. jq Filter Used

Command:

```bash
cat API/github_profile.json | jq
'{name:.name, repos:.public_repos,
followers:.followers, joined:.created_at}'
```

Explanation:

- name: Extracts the user's GitHub name.
- repos: Extracts the number of public repositories.
- followers: Extracts the number of followers.
- joined: Extracts the account creation date.

The jq tool helps filter and extract specific
information from JSON data.
