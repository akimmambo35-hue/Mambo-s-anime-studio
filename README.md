# MAMBO ANIME STUDIO

A cross-platform creative production workspace for anime, manga, comics, story development, visual direction, and continuity management.

## Start here
1. Read [Studio Handbook](docs/STUDIO_HANDBOOK.md).
2. Set up a project using [Story Bible](templates/STORY_BIBLE.md).
3. Plan a season with [Season Planner](templates/SEASON_PLANNER.md).
4. Track canon using [Continuity Ledger](templates/CONTINUITY_LEDGER.md).
5. Use the [AI Studio Operating Prompt](prompts/MASTER_STUDIO_PROMPT.md) in ChatGPT or Claude.

## Repository map
- `skills/`: specialist workflows for writing, worldbuilding, character design, continuity, manga, storyboards, art direction, and animation.
- `docs/`: production standards and operating handbook.
- `templates/`: reusable planning and production documents.
- `prompts/`: cross-platform assistant prompts.
- `examples/`: sample project structures and production data.
- `MAMBO_ANIME_STUDIO_v1.zip`, `MAMBO_ANIME_STUDIO_v2.zip`: packaged skill-system releases.
- `MAMBO_ANIME_STUDIO_WEBSITE_v1.zip`: website package.

## Core rule
**Canon first. Creativity second.** New material must respect approved character facts, chronology, world rules, and prior events unless a change is explicitly approved and recorded.

## Compatibility
Designed for ChatGPT, Claude, GitHub-based workflows, and production tools such as Remotion. Tool availability and account permissions vary by platform.

## Contribution workflow
1. Work in a feature branch.
2. Make focused changes.
3. Update relevant continuity records and documentation.
4. Check links, filenames, and template completeness.
5. Open a pull request with a concise summary and test notes.

## Status
Foundation repository and packaged v1/v2 resources. The website package is a front-end prototype; AI generation, cloud persistence, and cross-device sync require separate connected services and backend configuration.


## Production Engine
- [Production Engine](docs/PRODUCTION_ENGINE.md)
- [Remotion Pipeline Blueprint](docs/REMOTION_PIPELINE.md)
- [Quality Gate Checklist](docs/QUALITY_GATE_CHECKLIST.md)
- [Project Registry](templates/PROJECT_REGISTRY.json)
- [Episode Production Card](templates/EPISODE_PRODUCTION_CARD.md)
- [Storyboard Shot List](templates/STORYBOARD_SHOTLIST.csv)
- [Asset Register](templates/ASSET_REGISTER.csv)
- [Production Manager Prompt](prompts/PRODUCTION_MANAGER_PROMPT.md)

## Cloud workspace foundation
- [Cloud workspace setup](docs/CLOUD_WORKSPACE_SETUP.md)
- [Supabase database migration](supabase/migrations/0001_studio_schema.sql)

Cloud sync is prepared but not activated. Connect Supabase and configure the project before enabling cross-device storage. Never commit service-role keys.
