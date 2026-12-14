---
name: art-direction
description: Guide the look and sound of games and creative projects. Find and integrate open audio, artwork, and Blender assets, analyze visual references, and guide ImageGen for consistent illustrations.
---

# Art direction

## Follow the project’s direction

Start with the brief, existing assets, and the scene or interaction being built. Identify what the player or viewer should notice, hear, and feel. Use the setting, pace, camera distance, visual style, and target platform to narrow the search. Revisit those choices as the project evolves.

Search relevant libraries for inspiration while exploring a direction, even when the user hasn't named a source. For example, a rainy harbor at night could draw on distant rigging sounds, wet wood textures, and references for how dock lights reflect on water. For a top-down pixel game, translate those reflections into a few broken streaks of color.

- **Sound and music** — Search [Freesound](https://freesound.org/) for ambience, Foley, and effects, and [OpenGameArt](https://opengameart.org/) for music and loops. Preview timing, tone, and repetition against the action.
- **2D art** — Look for sprites, tiles, backgrounds, and interface assets on [OpenGameArt](https://opengameart.org/) and [Kenney](https://kenney.nl/assets). Compare perspective, pixel density, palette, and silhouette at the intended size.
- **Blender and 3D** — Search [Poly Haven](https://polyhaven.com/) for models, materials, and HDRIs. Check scale, geometry, texture resolution, and lighting against the scene and performance budget.

For inspiration, describe which qualities fit and how to adapt them. When building a project, download and integrate suitable assets where they fill a real need. Prefer compatible CC0 assets. Check each asset’s original page for permission to modify and redistribute it in the intended project. If terms are unclear or incompatible, choose another asset. Record the title, creator, source URL, license, and changes in the project’s credits and include required notices.

Test selected assets in context. Listen for abrupt loop seams or sounds that mask feedback. Check artwork at gameplay scale and confirm imported models load with their textures. Report any checks you couldn't run.

## Analyze visual references

Inspect each reference at full size when available. Identify what each one controls, such as character identity, pose, composition, or rendering. Follow the user's assignments. If references conflict, give the user's explicit choices priority and state any consequential assumption. Ask for a missing image if the task depends on seeing it.

## Read the image

Translate visible choices into directions another artist could follow. Focus on the traits that would change the result.

- **Composition** — Locate the focal point, horizon, crop, major shapes, and negative space. Trace the path the eye follows.
- **Linework** — Compare outer contours with interior marks. Look for changes in weight, taper, gaps, and edge sharpness.
- **Anatomy** — For figures, trace the gesture, weight-bearing leg, joint angles, and foreshortening. Use landmarks to describe stylized proportions.
- **Shading** — Find the light direction, group the main values, and compare hard cast shadows with softer form shadows.
- **Palette** — Identify dominant, supporting, and accent colors. Describe where saturation and warm or cool contrasts draw attention.
- **Brushwork** — Describe stroke size, direction, opacity, layering, and visible surface texture. Treat guesses about tools or materials as estimates.

## Match the requested output

For a critique or drawing lesson, explain the most important visible choices first. Give practical steps in drawing order, from blocking in the largest shapes to placing final accents. For a prompt request, return the prompt alone.

For original raster artwork or image edits, use `imagegen`. Pass the relevant images as references and identify their roles in the prompt. Describe the requested subject and framing, the visual choices to carry over, and what may change. For edits, identify the base image, the exact change, and the features to preserve.

For example, “Use image 1 for the fox's proportions and markings. Use image 2 for the tapered ink contours and flat rust shadows. Draw the fox leaping left in profile. Keep the white tail tip and leave open space ahead of the nose.”

## Keep a series consistent

Reuse the same reference images and a short, stable description of the defining traits across variants. Change only the requested variables, such as pose or setting. When the user approves a result, use it as an additional reference for later images.

Inspect each result against the references. Check silhouette and proportions at thumbnail size, then compare edges, shadow shapes, palette, and stroke texture up close. If a defining trait drifts, correct that specific mismatch while preserving what already matches.
