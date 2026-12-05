# API Summary

**Name:** Samdarshi Anand | **Roll No:** 2601060008 | **Batch:** 2026-29

## What is a REST API?

A REST API is a way for two programs to talk to each other over the internet using normal web addresses (URLs). My program sends a request to a URL, and the server sends back data, usually in JSON format. For example, I asked GitHub's API for my profile and it sent my details back as JSON.

## HTTP status codes observed

- **200**: the request worked, and the server sent the data I asked for. I got this for my own GitHub username.
- **404**: the thing I asked for was not found. I got this when I asked for a GitHub user that does not exist.

## jq filter used

    jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'

- jq reads JSON and lets me pick out only the parts I want.
- The curly braces build a new, smaller JSON object from the fields inside.
- name:.name takes the name field and keeps the label name.
- repos:.public_repos takes public_repos and labels it repos.
- followers:.followers takes the follower count.
- joined:.created_at takes the account creation date and labels it joined.
