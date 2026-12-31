"""Print a Markdown changelog for one datapack from conventional commits.

Usage: changelog.py <datapack_name> <git_revision_range>

Includes commits with no scope or with a scope matching the datapack name.
Commits that don't follow the conventional commit format are left out.
"""

import re
import subprocess
import sys

HEADER = re.compile(
    r"^(?P<type>[A-Za-z]+)(?:\((?P<scope>[^()]*)\))?(?P<breaking>!)?: +(?P<subject>.+)$"
)
BREAKING_FOOTER = re.compile(r"^BREAKING[ -]CHANGE: ", re.MULTILINE)

BREAKING = "Breaking Changes"
HEADINGS = {
    "feat": "Features",
    "fix": "Bug Fixes",
    "perf": "Performance",
    "refactor": "Refactoring",
    "docs": "Documentation",
    "style": "Style",
    "test": "Tests",
    "build": "Build",
    "ci": "CI",
    "chore": "Chores",
    "revert": "Reverts",
}


def main():
    datapack, revision_range = sys.argv[1:]
    log = subprocess.run(
        ["git", "log", "-z", "--format=%h%n%B", revision_range],
        check=True, capture_output=True, encoding="utf-8",
    ).stdout

    # Known sections come first in the order above; other types follow.
    sections = {heading: [] for heading in [BREAKING, *HEADINGS.values()]}
    for entry in filter(None, log.split("\0")):
        commit, _, message = entry.partition("\n")
        header, _, body = message.partition("\n")
        match = HEADER.match(header.strip())
        if not match:
            continue
        scopes = [s.strip() for s in (match["scope"] or "").split(",") if s.strip()]
        if scopes and datapack not in scopes:
            continue

        commit_type = match["type"].lower()
        if match["breaking"] or BREAKING_FOOTER.search(body):
            heading = BREAKING
        else:
            heading = HEADINGS.get(commit_type, commit_type.capitalize())
        sections.setdefault(heading, []).append(f"- {match['subject']} ({commit})")

    text = "\n\n".join(
        f"## {heading}\n\n" + "\n".join(items)
        for heading, items in sections.items() if items
    )
    print(text or "No notable changes.")


if __name__ == "__main__":
    main()
