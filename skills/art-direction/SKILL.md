---
name: art-direction
description: Analyze visual references for drawing advice, style breakdowns, or ImageGen prompts. Use when creating or editing artwork from references or keeping a character, scene, or illustration series visually consistent.
---

# Art direction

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

For raster artwork, use `imagegen`. Pass the relevant images as references and identify their roles in the prompt. Describe the requested subject and framing, the visual choices to carry over, and what may change. For edits, identify the base image, the exact change, and the features to preserve.

For example, “Use image 1 for the fox's proportions and markings. Use image 2 for the tapered ink contours and flat rust shadows. Draw the fox leaping left in profile. Keep the white tail tip and leave open space ahead of the nose.”

## Keep a series consistent

Reuse the same reference images and a short, stable description of the defining traits across variants. Change only the requested variables, such as pose or setting. When the user approves a result, use it as an additional reference for later images.

Inspect each result against the references. Check silhouette and proportions at thumbnail size, then compare edges, shadow shapes, palette, and stroke texture up close. If a defining trait drifts, correct that specific mismatch while preserving what already matches.
