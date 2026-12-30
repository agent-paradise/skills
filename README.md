# Agent Paradise Skills

**Agent Skills for frameworks and libraries, forged from their official documentation and measured before they ship.**

By [Vicente Priego Avilés](https://github.com/vicente-priego-aviles) · [Leer en español](docs/es/README.md)

Coding agents already know the basics of popular frameworks. Where they go wrong is the small print: a flag that only exists in one command, a default that changed two releases ago, an option the docs say is ignored, a limit nobody remembers. Each skill in this repository targets exactly that small print, for one pinned version of the framework, and every fact in it was checked against that version's official documentation.

## Skills

| Skill | For | Includes the official skill | Blind evals |
|---|---|---|---|
| [`likec4-extended`](skills/likec4-extended/) | [LikeC4](https://likec4.dev) 1.61.1 (architecture as code) | yes: `likec4-dsl` from `likec4/likec4` at `v1.61.1`, plus a verified layer | official skill alone 36.8 % → with our layer 100 %; 1.1.0 against 1.0.0 on failures that still say Valid, 73.7 % → 95 % ([results](evals/likec4-extended/resultados.md)) |
| [`archunit`](skills/archunit/) | [ArchUnit](https://www.archunit.org) 1.5.x (current 1.5.1), architecture tests in Java | no official skill exists: forged from scratch | no skill 81.6 % → with the skill 93.0 % on unseen cases ([results](evals/archunit/resultados.md)) |
| [`lombok`](skills/lombok/) | [Project Lombok](https://projectlombok.org) 1.18.x (current 1.18.48) | no official skill exists: forged from scratch | no skill 89.0 % → with the skill 97.3 % on unseen cases ([results](evals/lombok/resultados.md)) |
| [`camunda-8`](skills/camunda-8/) | [Camunda](https://docs.camunda.io/docs/8.10/) 8.10: job leasing, starter upgrade, instance migration, centralized secrets | no: the official skills were measured and did not help (91.1 % without them, 87.5 % with them) | no skill 71.4 % → with the skill 94.3 % on unseen cases, **with one case worse** (93 % → 86 %) ([results](evals/camunda-8/resultados.md)) |
| [`camunda-8-bpmn`](skills/camunda-8-bpmn/) | Camunda 8.10: writing, changing and reviewing executable BPMN diagrams | no: the official `camunda-bpmn` was measured and did not raise the score | **not blind**, same score: 100 % without a skill, with the official one and with this one, on three cases; 19 % fewer tokens than the official one in a single run ([results](evals/camunda-8-bpmn/resultados.md)) |
| [`camunda-8-feel`](skills/camunda-8-feel/) | Camunda 8.10: FEEL expressions that survive missing data, lists and dates | no: the official `camunda-feel` was measured and did not raise the score | **not blind**, same score: 100 % without a skill, with the official one and with this one, on two cases; 12 % fewer tokens than the official one in a single run ([results](evals/camunda-8-feel/resultados.md)) |
| [`camunda-8-process-test`](skills/camunda-8-process-test/) | Camunda 8.10: process tests in Java or JSON that fail when the process is broken | no: the official `camunda-process-test` was measured and did not raise the score | **not blind**, same score: 100 % without a skill, with the official one and with this one, on two cases; 11 % fewer tokens than the official one in a single run ([results](evals/camunda-8-process-test/resultados.md)) |
| [`camunda-8-development`](skills/camunda-8-development/) | Camunda 8.10: choosing between connector, template, job worker and AI agent | no: the official `camunda-development` was measured and did not raise the score | same score: 100 % without a skill, with the official one and with this one, on one case; 6 % fewer tokens than the official one in a single run ([results](evals/camunda-8-development/resultados.md)) |
| [`git-conventions`](skills/git-conventions/) | Commit messages, branch names and pull requests that follow the rules of each repository, with [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/) 1.0.0 as the default | no official skill exists; partly adapted from `github/awesome-copilot` | **not blind**: no skill 92.4 % → with the skill 100 %; almost all the gain is in the repository without rules ([results](evals/git-conventions/resultados.md)) |

A skill named after a tool (`archunit`, `lombok`) covers the whole tool. A suffix means it covers one major version or one part of it (`camunda-8`, `camunda-8-bpmn`, `git-conventions`), or that it extends the official skill (`likec4-extended`).

Every skill folder is self-contained: `SKILL.md`, `references/`, `LICENSE` and `NOTICE.md`.

## Install

With the [skills CLI](https://skills.sh) (Claude Code, Cursor, Codex and other agents):

```sh
npx skills add agent-paradise/skills --list                    # see what is available
npx skills add agent-paradise/skills --skill likec4-extended      # install one skill in the current project
npx skills add agent-paradise/skills --skill lombok -g   # or for your user
```

Or copy the folder by hand, for example `skills/likec4-extended/` to `.claude/skills/likec4-extended/` in your project. The folder name must stay the same as the `name` in `SKILL.md`.

To pin a version, use the release tags (see [Versions](#versions)): `git clone --depth 1 --branch lombok-v1.1.0 https://github.com/agent-paradise/skills` and copy the skill from there. In a team, [APM](https://microsoft.github.io/apm/) does it for you and records the exact commit in a lockfile:

```sh
apm install agent-paradise/skills/skills/lombok#lombok-v1.1.0 --target claude
apm outdated                                      # is there a newer version?
```

## How a skill is made

Each skill comes out of *forja* (Spanish for "forge"), a private workshop that runs the same four phases for every framework. Most of the steps are deterministic scripts; language models only do what needs judgment (translating, writing, evaluating), and each of those steps is checked by a script or by an independent reviewer.

```mermaid
flowchart LR
  A["Official docs<br/>of one release<br/>(raw, hashed, immutable)"] --> B["Full translation<br/>(fidelity checked<br/>by script)"]
  B --> C["Wiki of concepts<br/>(each with source<br/>and version)"]
  C --> D["Skill<br/>(SKILL.md + references/)"]
  D --> E{"Blind evals<br/>pass?"}
  E -- no --> D
  E -- yes --> F["Published here<br/>with its evals"]
```

1. **Raw**: the official documentation of one release is downloaded as it is, with a manifest of URLs, commits and SHA-256 hashes. Nothing downloaded is ever executed.
2. **Docs**: every page is translated in full (the author reads in Spanish), and a script checks that no heading, code block, table or image was lost or changed.
3. **Wiki**: the concepts, each linked to its source page and version. Layers and short skills that only cover measured gaps (`camunda-8`), and the other four Camunda skills, skip this step and come straight from the raw docs.
4. **Skill**: `SKILL.md` says how to work and when to read each reference; `references/` hold the small print, each section ending with its official URL. Skills are written in English, the language agents read best.

## Official skills first

More and more projects publish their own skill. The rule here is to measure it before writing anything:

```mermaid
flowchart TD
  S["New topic"] --> Q{"Does the project<br/>publish an official skill?"}
  Q -- no --> N["Forge a skill from scratch<br/>(lombok)"]
  Q -- yes --> M["Measure it with blind evals"]
  M --> R{"≥ 90 % and<br/>no case worse<br/>than without it?"}
  R -- yes --> U["Publish it here with light changes<br/>or none, if its license allows it"]
  R -- no --> L["Write a layer only for the topics<br/>where it fails, verified against the docs"]
  L --> C["Combined skill: official, unchanged,<br/>+ the layer (likec4-extended)"]
  M -. "bad, abandoned or<br/>incompatible license" .-> N
```

The exceptions so far are the Camunda skills. The official ones did not improve the answers, so `camunda-8` is a short skill of its own with only the topics where the model failed. It was accepted even though one of its five cases scored lower than without it; the [results](evals/camunda-8/resultados.md) say why. For BPMN, FEEL, process tests and integration choices, the model already scored 100 % without any skill, so by this rule none was needed. The author wrote the other four anyway, to gather in short texts what was checked on the engine and to spend less than with the official ones. **They do not raise the score**, and they were written knowing the cases, so their results only show that nothing gets worse.

Only official skills count: those published by the framework's own organization for its users. Community skills and skills meant for the project's contributors do not.

## Anatomy of a combined skill

A combined skill is **generated by a script, never edited by hand**. The official skill is copied unchanged from a pinned tag; only its frontmatter is replaced. The forja layer goes at the end, and its references live in their own folder so names never clash.

```text
skills/likec4-extended/
├── SKILL.md              ← our frontmatter (name, description, license, version)
│                            + the official SKILL.md body, unchanged
│                            + "Forja layer" section: rules, facts often wrong,
│                              corrections to the official text, which reference to read
├── references/           ← official references, unchanged
│   └── forja/            ← the layer's references (each fact with its official URL)
├── LICENSE               ← MIT (the forja layer)
└── NOTICE.md             ← official skill and documentation licenses, with the commit used
```

When the layer and the official text disagree, the layer wins, and it says why: each correction quotes what the documentation of that release actually says. When the official skill releases a new version, the generator downloads it again, rebuilds the skill and the evals run again.

## How skills are measured

Each skill has its own cases, written from real projects: the questions a developer actually asks. The method:

```mermaid
flowchart LR
  W["Case writer<br/>(has not seen the skill)"] --> P["Prompts +<br/>reference answers"]
  P --> X["Answerer A<br/>(baseline)"]
  P --> Y["Answerer B<br/>(with the skill)"]
  X --> Z["Pairs shuffled,<br/>key kept apart"]
  Y --> Z
  Z --> V["Blind evaluator<br/>checks every claim<br/>against the docs"]
  V --> T["Score per case"]
```

- **Cases written blind**: from the second iteration on, the cases are written by an agent that has not seen the skill, so the skill cannot be tailored to them.
- **Independent answerers**: one without the skill (or with the official skill only), one with it. Each can read only its own skill folder.
- **Blind evaluator**: gets the two answers as A and B in random order, checks every doubtful claim against the translated and original docs, and scores with a [rubric](evals/likec4-extended/rubrica.md): 2 points per reference point, −2 per false claim, up to 2 points for code that works, +1 for useful extras, capped at 100 %.
- **What is published**: the cases (with their prompts and reference answers), the rubric and the results, exactly as they were measured. The raw answers are not. The cases are in Spanish because that is the language they were measured in.

`camunda-8-bpmn`, `camunda-8-feel` and `camunda-8-process-test` are checked by running the answers on Camunda 8.10.14, one run per skill. `camunda-8-development` was scored by a blind evaluator.

`git-conventions` is measured differently, because Git can be run: an agent works on a prepared repository and a script checks the state it leaves, three times with the skill and three without. The skill and its cases have the same author, so they are not blind. It sets preferences rather than facts: if your repository already states its rules, agents follow them without it. We also measured whether a skill to *operate* Git was needed. It was not: 100 % without one.

## Versions

A skill has its own version, with three numbers ([SemVer](https://semver.org/)), and each published version is a git tag:

```text
lombok-v1.0.1     a correction
lombok-v1.1.0     new content, for example a newer Lombok release
lombok-v2.0.0     read the changelog first: it drops a release, or its advice changes
```

The release of the framework it was checked against is in the table above and in the frontmatter of each `SKILL.md` (`metadata.framework-version`, next to `metadata.version` and, for combined skills, `metadata.official-skill`). Names carry at most the major version of the framework (`camunda-8`). Tags published until 2026-12-23 look like `lombok@1.18.48-2` and still work.

## Repository layout

```text
skills/<name>/        one folder per skill, ready to install
evals/<name>/         cases, rubric and results of each skill (in Spanish)
docs/es/              this README in Spanish
tools/check.py        the check that runs on every push (GitHub Actions)
CHANGELOG.md          one entry per release tag
LICENSE               MIT (the Camunda skills have their own: CC BY-SA 4.0)
```

## Contributing

[Issues](https://github.com/agent-paradise/skills/issues) are welcome: a wrong fact, a missing case or a framework you would like to see. Pull requests are not open yet.

## Former names

Until December 2026 this repository was `java-cadabra/forja` and its skills ended in `-forja`: `archunit-forja` (now `archunit`), `lombok-forja` (`lombok`), `likec4-forja` (`likec4-extended`) and `camunda-forja` (`camunda-8-10`, and now `camunda-8`). Only the names changed. The evals keep the old names in their text because they are published as they were measured, and the old tags still work.

## Licenses

- The text written for forja (forja layers, forged skills, these docs) is under the [MIT License](LICENSE), except the Camunda skills.
- **`camunda-8`, `camunda-8-bpmn`, `camunda-8-feel`, `camunda-8-process-test`, `camunda-8-development` and their evals are under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)**, because they adapt the Camunda documentation, which is CC BY-SA 3.0. If you share a modified version, it must keep a compatible share-alike license.
- Official skills and documentation excerpts keep their own licenses. Each skill's `NOTICE.md` names them, with the exact commit used. LikeC4 and its `likec4-dsl` skill are MIT (© Denis Davydkov); Lombok's documentation is MIT (© The Project Lombok Authors); ArchUnit's user guide is Apache-2.0 (© TNG Technology Consulting GmbH); the skills of `github/awesome-copilot` that `git-conventions` adapts are MIT (© GitHub, Inc.).
- forja is not affiliated with LikeC4, Project Lombok, ArchUnit, Camunda or any other project whose skills or documentation it uses.
