# kora_metaldetecting agent guide

`kora_metaldetecting` is a Kora metal detecting activity: players buy a detector from a shop ped, search suitable ground with a `kora_lib` skillbar minigame, wash clumps and sell finds, with progression through `kora_skills`. Layout: `fxmanifest.lua`, `shared/config.lua` (config and validation), `server/main.lua` (authority: detecting, loot, purchase, sale, wash, shop ped), `client/main.lua` (detector loop, wash), `client/catalog.lua` (`/metaldetectcatalog`), `client/shop.lua` (shop app and ped target) `.workspace/qa/` (kora_qa feature files) and `.workspace/docs/` (docs).

## Documentation

User-facing documentation lives in `.workspace/docs/` (Markdown, published via the Kora Docusaurus site, kora_docs_next). Read `.workspace/docs/index.md` first; it has the overview, features and a documentation map. Docs layout: `index.md` (hub), `installation.md` (install steps, dependencies, required items/skill, config option reference, requirements), `how-to-use.md` (detect/find/wash/shop flow and server verification), `commands.md` (`/metaldetectcatalog`), and topic pages `configuration.md`, `items.md`, `events.md` (callbacks, net events, listened events), `ui.md`, `database.md`, `troubleshooting.md`. The resource has no exports, so there is no `api/` section. Change the page that matches the topic; do not create duplicates.

When you add, change, or remove a feature, config option, command, export, event, item, permission, or database table/column, update the matching page in `.workspace/docs/` in the same change. Keep docs accurate to the code; do not document behaviour that does not exist.

Docs rules: plain Markdown with `title`/`sidebar_position` front matter (no `id`/`slug`), relative links only between docs pages, assets inside `.workspace/docs/`, fenced code blocks with a language, and no raw `<`, `>`, `{`, `}` outside code (pages are parsed as MDX). The release version comes from `fxmanifest.lua`'s `version` field.

## Shared contribution standards

Read [CONTRIBUTING.md](.github/CONTRIBUTING.md) before editing. Humans and agents follow
the same Kora standards and self-contained local Lua checks. Preserve the domain
constraints above and in module guides; record policy conflicts explicitly.

Copyright © 2026 Kora Framework (new contribution guidance).

Release notes live in `.workspace/CHANGELOG.md` and `.workspace/patchnotes.md`; the version check is `server/kora_versioncheck.lua`.
