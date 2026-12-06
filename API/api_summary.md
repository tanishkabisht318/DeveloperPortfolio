# API Summary

## 1. What is a REST API?

A REST API (Representational State Transfer Application Programming Interface) allows different software applications to communicate with each other over HTTP.

It uses methods such as GET, POST, PUT and DELETE to exchange data.

## 2. HTTP Status Codes

- 200 OK: The request was successful.
- 201 Created: A new resource was successfully created.
- 404 Not Found: The requested resource could not be found.
- 500 Internal Server Error: The server encountered an unexpected problem.

## 3. Tools Used

### curl
curl is a command-line tool used to send HTTP requests and retrieve data from APIs.

### jq
jq is a command-line JSON processor used to filter, format and extract information from JSON files.

## 4. jq Filter Used

```bash
jq '{name: .name, repos: .public_repos, followers: .followers, joined: .created_at}' github_profile.json
