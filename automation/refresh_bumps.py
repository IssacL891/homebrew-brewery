"""Refresh app-created bump branches that are waiting for native auto-merge."""

import os
from pathlib import Path
import sys

from automation.publish import GitHub, PublishError


def refresh_queued_bumps(api: GitHub) -> list[str]:
    errors = []
    for pull in reversed(api.list_open()):
        head = pull["head"]
        if (
            pull["draft"]
            or (pull.get("user") or {}).get("login") != api.app_login
            or ((pull.get("auto_merge") or {}).get("enabled_by") or {}).get("login") != api.app_login
            or (head.get("repo") or {}).get("full_name") != api.repository
            or not head["ref"].startswith(("brewery-bump/cask/", "brewery-bump/formula/"))
        ):
            continue

        number = pull["number"]
        try:
            if api.refresh_pr_branch(number, head["sha"]):
                print(f"Requested a branch update for PR #{number} so GitHub can validate it again.")
        except PublishError as exc:
            errors.append(str(exc))
    return errors


def main() -> int:
    try:
        api = GitHub(Path.cwd(), os.environ["GITHUB_REPOSITORY"], os.environ["BREWERY_APP_BOT"])
        errors = refresh_queued_bumps(api)
    except PublishError as exc:
        errors = [str(exc)]
    for error in errors:
        print(error, file=sys.stderr)
    return int(bool(errors))


if __name__ == "__main__":
    sys.exit(main())
