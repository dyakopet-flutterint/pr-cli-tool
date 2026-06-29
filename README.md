# pr-open

Interactive CLI wizard for opening GitHub pull requests from the terminal.

## Features

- **Guided PR creation** — step-by-step prompts for title, description, assignees, and labels
- **Smart description** — fill in the default PR template field-by-field, load a `.md` file, or write freehand in your `$EDITOR`
- **Multi-select assignees & labels** — fuzzy-search and pick multiple with `fzf`, or enter manually
- **Review before submit** — scrollable preview of the full description and file change summary
- **Draft or real PR** — choose at the last step

## Requirements

- [`gh`](https://cli.github.com) — GitHub CLI, authenticated (`gh auth login`)
- [`fzf`](https://github.com/junegunn/fzf) — fuzzy finder (`brew install fzf`)

## Install

```bash
curl -fsSL https://github.com/dyakopet/pr-cli-tool/releases/latest/download/install.sh | bash
```

This downloads `pr-open` and the default PR template to `/usr/local/bin` and adds a shell alias.

**Or clone and install locally:**

```bash
git clone https://github.com/dyakopet/pr-cli-tool.git
cd pr-cli-tool
./install.sh
```

## Usage

From inside any GitHub-connected git repository:

```bash
pr-open
```
