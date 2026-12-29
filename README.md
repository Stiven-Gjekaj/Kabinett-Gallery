<div align="center">

# Kabinett Gallery

### Types and checklists for the Kabinett app, made by collectors

[![GPL-3.0 licence](https://img.shields.io/badge/gpl--3.0_licence-1f2a24?style=for-the-badge)](LICENSE)

<p align="center">
  <a href="#overview"><b>Overview</b></a> |
  <a href="#install-a-type"><b>Install a type</b></a> |
  <a href="#submit-your-own"><b>Submit your own</b></a> |
  <a href="#rules"><b>Rules</b></a> |
  <a href="https://github.com/Stiven-Gjekaj/Kabinett"><b>The app</b></a>
</p>

</div>

---

## Overview

[Kabinett](https://github.com/Stiven-Gjekaj/Kabinett) is a collection manager.
A **type** tells the app which facts an item has. A **checklist** is a list of
the items in a set, so that a collector sees which ones are missing.

Each file here is data. It cannot run code. The app reads the list
`index.json`, and it compares each download with the list.

## Install a type

Open the gallery in the app, select a type, and press the install button. The
app shows the fields, and each site that the type contacts, before you install
it.

## Submit your own

You need a free GitHub account. You do not need to write code.

1. Make the type or the checklist in the app.
2. Open its menu, and select "Publish in the gallery".
3. GitHub opens with your file. Press "Propose new file", and then "Create pull
   request".
4. A check runs in some minutes. If it finds a problem, it tells you what to
   change.
5. A person reads the submission and accepts it.

Your GitHub account then owns the file. No other account can change it. To
publish a new version, submit it again from the app. To withdraw it, delete the
file in a pull request.

## Rules

- Make the list yourself. Do not copy the database of a company or of a site.
- Do not submit pictures, logos, or prices.
- A name of a game or a brand can tell what the type is for. Do not say that
  the type is official.
- The file must hold no personal data. A checklist never tells what you own.
- The words must be correct for people of each age.
- Your file gets the licence of this repository.

If something is wrong with a file, use "Report" in the app, or open an issue.

## How it works

| File | Contents |
|---|---|
| `types/` | One JSON file for each type |
| `checklists/` | One JSON file for each checklist |
| `index.json` | The list that the app reads. A workflow writes it. |
| `owners.json` | The GitHub account that owns each file. A workflow writes it. |
| `.kabinett-commit` | The version of the validator |

The validator is the code that the app uses to open a file. You can run it on
your computer:

```bash
git clone https://github.com/Stiven-Gjekaj/Kabinett.git
```

```bash
cd Kabinett/packages/core && dart run bin/kabinett_check.dart files my-type.json
```

The [guide to the type format](https://github.com/Stiven-Gjekaj/Kabinett/blob/main/docs/type-format.md)
describes each part of a file.

## License

GPL-3.0-or-later. See [LICENSE](LICENSE).
