# API Interaction Summary

## GitHub profile request

I requested my public profile from `https://api.github.com/users/Katana-Oracle` and saved the JSON response in `github_profile.json`. The request returned HTTP **200**. The profile response currently has no display name set (`name` is `null`).

## JSONPlaceholder request

I fetched posts from `https://jsonplaceholder.typicode.com/posts` and saved the response in `sample_posts.json`. The response contains **100** posts.

## What is a REST API?

A REST API lets programs request resources over HTTP using URLs and methods such as GET. The server returns data, often as JSON, along with an HTTP status code describing the result.

## HTTP status codes observed

- **200** means the request succeeded. I observed this for my GitHub profile request.
- **404** means the requested resource or endpoint could not be found. I observed this when requesting an invalid GitHub API endpoint.

## jq filters used

The command `jq '{name, repos: .public_repos, followers, following, joined: .created_at}' github_profile.json` creates a smaller JSON object from the profile response. It selects `name`, `followers`, and `following`, and renames `public_repos` to `repos` and `created_at` to `joined`.

The command `jq 'length' sample_posts.json` counts the entries in the top-level posts array. It returned **100**.
