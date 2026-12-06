#!/usr/bin/env bash
# Author: Tanishka Bisht
# Purpose: Fetch public GitHub profile data and JSONPlaceholder sample posts.

set -euo pipefail

mkdir -p API

github_username="tanishkabisht318"

echo "Fetching GitHub profile for ${github_username}..."
curl --fail --silent --show-error \
  "https://api.github.com/users/${github_username}" \
  -o API/github_profile.json

echo "GitHub profile fields:"
jq '{name: .name, repos: .public_repos, followers: .followers, joined: .created_at}' \
  API/github_profile.json

echo
echo "Fetching JSONPlaceholder posts..."
curl --fail --silent --show-error \
  "https://jsonplaceholder.typicode.com/posts" \
  -o API/sample_posts.json

echo "Number of sample posts:"
jq 'length' API/sample_posts.json

echo
echo "API data saved successfully."
