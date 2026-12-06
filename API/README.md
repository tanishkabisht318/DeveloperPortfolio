# Q3 — API Interaction

Run these commands from the repository root in Ubuntu/WSL. `curl` and `jq` must be installed.

```bash
sudo apt update
sudo apt install -y curl jq
chmod +x API/fetch_apis.sh
./API/fetch_apis.sh
```

The script fetches your public GitHub profile and JSONPlaceholder posts, saves the raw JSON responses, and prints the requested GitHub fields plus the number of sample posts.
