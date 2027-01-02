# Production Engine

## Operating model
The production engine treats each anime, manga, or comic as an independent project with shared studio standards and isolated canon.

## Project lifecycle
`CONCEPT → DEVELOPMENT → PRE-PRODUCTION → PRODUCTION → REVIEW → RELEASE → ARCHIVE`

A project may move backwards when a review finds a material issue. Record the reason in its change log.

## Core records
- Project: identity, format, status, owners, source-of-truth documents.
- Character: stable identity, appearance, arc, relationships, abilities and constraints.
- Episode/chapter: story beats, scenes, dependencies, script status and approvals.
- Storyboard shot: scene, shot number, framing, movement, timing, dialogue and asset references.
- Asset: type, project, version, source, usage rights, visual consistency notes and status.
- Continuity event: dated canon fact with source and affected records.

## Project isolation
Every record must carry a `project_id`. Never merge characters, assets, or continuity across projects because names or themes are similar.

## Status vocabulary
`IDEA`, `DRAFT`, `IN_REVIEW`, `APPROVED`, `IN_PRODUCTION`, `BLOCKED`, `COMPLETE`, `ARCHIVED`.

## Approval gates
- Story lock: premise, outline, script and canon checked.
- Design lock: model sheets and visual identifiers approved.
- Board lock: shot intent, staging, timing and continuity checked.
- Picture lock: edit and animation approved.
- Release lock: export, credits, rights and playback verified.

## Minimum viable workflow
1. Create a project and assign a unique ID.
2. Create its Story Bible and Continuity Ledger.
3. Add characters and locations before scripting scenes that depend on them.
4. Break an episode into scenes, then shots.
5. Link each shot to required assets.
6. Track blockers and approvals.
7. Run continuity and asset checks before marking complete.
8. Archive immutable release versions.

## Data and persistence
The templates and JSON examples in this repository are portable source records. Git provides version history. Cross-device live editing, authentication, uploads, and multi-user sync require a separately configured backend. Do not treat browser-local storage as cloud persistence.
