# Remotion Pipeline Blueprint

## Purpose
Use Remotion to assemble repeatable motion-graphics, animatics, title sequences, episode previews, and selected 2D compositing workflows from code and structured scene data.

## Suggested architecture
- `src/data/`: typed episode and shot data.
- `src/components/`: reusable titles, captions, transitions, panels and overlays.
- `src/compositions/`: episode preview, opening sequence, credits and social cutdowns.
- `public/assets/`: approved images, audio and video references.
- `renders/`: generated exports, excluded from source control when large.

## Production sequence
1. Approve script and storyboard.
2. Prepare licensed or original visual/audio assets.
3. Convert shot list into structured scene data.
4. Build reusable compositions with explicit frame durations.
5. Preview at low resolution and check timing.
6. Review continuity, typography, safe areas and audio levels.
7. Render final output and verify the exported file.

## Example shot data
```json
{
  "id": "SH001",
  "scene": "SC01",
  "durationFrames": 120,
  "visual": "Wide establishing view of the city at dawn",
  "camera": "Slow horizontal pan",
  "audio": "City ambience",
  "assets": ["BG-001"],
  "notes": "Match the approved location design"
}
```

## Practical constraints
Remotion is an assembly and rendering framework, not a complete hand-drawn anime animation system. Character animation, rigging, generated footage, compositing, sound and editing may require other tools. Keep source assets and rights information documented.
