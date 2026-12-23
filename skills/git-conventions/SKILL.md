---
name: git-conventions
description: "Commit messages, branch names and pull requests that follow the repository's own conventions, with sensible defaults (Conventional Commits, one logical change per commit) when it has none. Use it when committing, naming or creating a branch, writing or opening a pull request, or answering its review."
license: "MIT (see LICENSE); partly adapted from github/awesome-copilot, MIT, Copyright GitHub, Inc. (see NOTICE.md)"
metadata:
  framework-version: "1.0.0"
  forja-revision: "1"
  forja-version: "1.0.0-1"
---

# Git conventions

You already know Git. This skill is about **how this repository wants its history written**.

## 1. Find the rules first
The first source that settles a point wins; keep looking for the points it leaves open.

1. What the user has just asked for.
2. The instructions for agents (`CLAUDE.md`, `AGENTS.md`) and any configuration file they point to.
3. `CONTRIBUTING.md`, commitlint configuration (`commitlint.config.*`, `.commitlintrc*`, `package.json`), `.gitmessage`, `.github/pull_request_template.md`, commit hooks.
4. Practice: `git log --format=%s -20` and `git branch -a`. A pattern that most entries share is a rule: format, language, emoji, scopes, verb form. Messages like "changes" or "fix stuff" are not a pattern.
5. The defaults below.

## 2. Commits
- **One logical change per commit.** If the pending work mixes a fix with an unrelated edit, make several commits. Code, its tests and the document that describes it go together.
- **Look before staging**: `git status --short` and `git diff`. Add by path, never `git add -A` blindly. Leave out credentials, `.env` files, local settings and debugging leftovers, and tell the user what you left out.
- **Never**: `--no-verify`, amending or rewriting what is already pushed, changing the Git configuration, or pushing without being asked.
- If a merge, rebase, cherry-pick or revert is in progress and the user did not mention it, stop and say so.

**Default message**: `<type>(<scope>): <description>` ([Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/)).
- Types: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `build`, `ci`, `chore`, `revert`.
- Scope: the module or area, if there is an obvious one.
- Description: in the language of the project, starting with a verb (imperative in English, infinitive in Spanish), lowercase, no final period. First line of 72 characters at most.
- Body: why, when the diff does not make it obvious.
- Breaking change: `!` before the colon, and a `BREAKING CHANGE: …` footer when it needs explaining.
- Issue: `Refs: #57` in the footer; `Closes: #57` in the commit that finishes it. Jira: `Refs: ABC-12`. Only with an issue number you were given or can see in the branch name.
- **No assistant signature**: do not add `Co-Authored-By` lines for an AI assistant, or "Generated with …" lines, to commits or pull requests, even if your tool adds them by default. Only the user or the rules of the repository can ask for them. `Co-Authored-By` for people who took part is fine.
- Emoji: only if the repository uses them. Table in `references/gitmoji.md`.

## 3. Branches
- Create one only when the user asks for it, or when the rules forbid committing to the current branch.
- Start from the up-to-date integration branch: `git fetch`, then `git switch -c <branch> --no-track origin/<base>`. The base is the one the rules name (`develop`, for example); otherwise, the default branch of the remote.
- **Default name**: `<type>/<issue>-<slug>`, or `<type>/<slug>` without an issue. Slug: lowercase ASCII words joined with hyphens, 50 characters at most.

## 4. Pull requests
Read `references/pull-requests.md` before writing one or answering a review.
