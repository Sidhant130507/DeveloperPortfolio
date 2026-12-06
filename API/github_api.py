#!/usr/bin/env python3
"""Fetch a public GitHub user profile and optionally save its JSON response."""
import argparse
import json
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen

def main():
    parser = argparse.ArgumentParser(description="Fetch a public GitHub user profile.")
    parser.add_argument("username", help="GitHub username, for example octocat")
    parser.add_argument("--save", help="Optional path for saving the raw JSON response")
    args = parser.parse_args()

    url = f"https://api.github.com/users/{args.username}"
    request = Request(url, headers={
        "Accept": "application/vnd.github+json",
        "User-Agent": "DeveloperPortfolio-Student-Project"
    })

    try:
        with urlopen(request, timeout=15) as response:
            raw = response.read().decode("utf-8")
        profile = json.loads(raw)
    except HTTPError as error:
        print(f"GitHub API error: HTTP {error.code} — {error.reason}")
        return 1
    except (URLError, TimeoutError) as error:
        print(f"Network/request error: {error}")
        return 1
    except json.JSONDecodeError:
        print("The API returned data that was not valid JSON.")
        return 1

    print("===== GITHUB PUBLIC PROFILE =====")
    print(f"Name: {profile.get('name') or 'Not provided'}")
    print(f"Username: {profile.get('login')}")
    print(f"Public repositories: {profile.get('public_repos')}")
    print(f"Followers: {profile.get('followers')}")
    print(f"Following: {profile.get('following')}")
    print(f"Profile URL: {profile.get('html_url')}")

    if args.save:
        with open(args.save, "w", encoding="utf-8") as output:
            json.dump(profile, output, indent=2)
            output.write("\n")
        print(f"Raw JSON saved to: {args.save}")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
