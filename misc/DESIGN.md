---
version: "alpha"
name: "ফয়সালা — আইন সহজে বুঝুন"
description: "Faisala Feature Section is designed for highlighting product capabilities and value points. Key features include reusable structure, responsive behavior, and production-ready presentation. It is suitable for component libraries and responsive product interfaces."
colors:
  primary: "#1B3A2F"
  secondary: "#E1F5EE"
  tertiary: "#FAEEDA"
  neutral: "#FFFFFF"
  background: "#FFFFFF"
  surface: "#FFFDF9"
  text-primary: "#1B3A2F"
  text-secondary: "#4A4035"
  border: "#E8DFCD"
  accent: "#1B3A2F"
typography:
  display-lg:
    fontFamily: "Hind Siliguri"
    fontSize: "60px"
    fontWeight: 600
    lineHeight: "60px"
    letterSpacing: "-0.025em"
  body-md:
    fontFamily: "Hind Siliguri"
    fontSize: "12px"
    fontWeight: 400
    lineHeight: "24px"
  label-md:
    fontFamily: "Hind Siliguri"
    fontSize: "14px"
    fontWeight: 500
    lineHeight: "20px"
rounded:
  md: "16px"
spacing:
  base: "4px"
  sm: "1px"
  md: "4px"
  lg: "6.48px"
  xl: "8px"
  gap: "4px"
  card-padding: "10px"
  section-padding: "28px"
components:
  button-primary:
    backgroundColor: "{colors.neutral}"
    textColor: "{colors.primary}"
    typography: "{typography.label-md}"
    rounded: "{rounded.md}"
    padding: "12px"
  button-link:
    textColor: "{colors.primary}"
    typography: "{typography.label-md}"
    rounded: "{rounded.md}"
    padding: "12px"
  card:
    backgroundColor: "{colors.surface}"
    rounded: "0px"
    padding: "13px"
---

## Overview

Faisala is a mobile-first, legal-tech experience designed to demystify complex judicial processes for the Bengali-speaking public. The mood is authoritative yet accessible, utilizing a "trust-warmth" aesthetic that moves away from sterile corporate blue palettes toward organic, grounded tones. The design logic centers on immediate utility: breaking down intimidating legal terminology into actionable, step-by-step mobile interactions.

- **Mood:** Preserve a faisala, mobile, first, legal, tech, experience tone rather than defaulting to a generic SaaS look.

- **Composition cues:**
  - Layout: Grid
  - Content Width: Full Bleed
  - Framing: Glassy
  - Grid: Strong

## Colors

The color system uses dark mode with #1B3A2F as the main accent and #FFFFFF as the neutral foundation.

- **Primary (#1B3A2F):** Main accent and emphasis color.
- **Secondary (#E1F5EE):** Supporting accent for secondary emphasis.
- **Tertiary (#FAEEDA):** Reserved accent for supporting contrast moments.
- **Neutral (#FFFFFF):** Neutral foundation for backgrounds, surfaces, and supporting chrome.

- **Usage:** Background: #FFFFFF; Surface: #FFFDF9; Text Primary: #1B3A2F; Text Secondary: #4A4035; Border: #E8DFCD; Accent: #1B3A2F

- **Gradients:** bg-gradient-to-b from-transparent to-transparent via-[#D8CEB5]

## Typography

Typography relies on Hind Siliguri across display, body, and utility text.

- **Display (`display-lg`):** Hind Siliguri, 60px, weight 600, line-height 60px, letter-spacing -0.025em.
- **Body (`body-md`):** Hind Siliguri, 12px, weight 400, line-height 24px.
- **Labels (`label-md`):** Hind Siliguri, 14px, weight 500, line-height 20px.

## Layout

*   **Grid Logic:** A fluid, mobile-centric grid that scales from single-column vertical stacks on mobile to 1.05fr-to-1fr side-by-side content/device layouts on large screens.
*   **Spacing Cadence:** Vertical rhythm is maintained through standard margin/padding steps (10-14, 24, 32px), creating a breathable, sparse composition that minimizes cognitive load.
*   **Section Rhythm:** Distinct segments are defined by container-width constraints (max-w-7xl) and "border-frame" motifs—using hairline gradients (1px) to subtly delineate content blocks without heavy dropshadows.

Treat the page as a grid / full bleed composition, and keep that framing stable when adding or remixing sections.

- **Layout type:** Grid
- **Content width:** Full Bleed
- **Base unit:** 4px
- **Scale:** 1px, 4px, 6.48px, 8px, 10.8px, 12px, 16px, 20px
- **Section padding:** 28px, 40px, 48px, 56px
- **Card padding:** 10px, 12px, 14px, 16px
- **Gaps:** 4px, 8px, 12px, 16px

## Elevation & Depth

*   **Surface Recipe:** Surfaces default to a high-opacity fill (`#FFFDF9`) atop a primary background (`#F7F4EE`), relying on subtle contrast rather than deep shadows to distinguish layers.
*   **Border Feel:** Uses 1px gradients (`#D8CEB5`, `#E8DFCD`) instead of solid colors, giving components a tactile, crafted quality.
*   **Shadow Character:** Deep, soft-focus shadows (`rgba(27,58,47,0.14)`) are used sparingly under primary mobile-device mockups to simulate physical layering.
*   **Blur:** Backdrop-blur is applied to floating status badges and overlay elements to maintain depth-hierarchy when scanning over dense content.

*   **Radius Hierarchy:** Extensive use of "squircle-adjacent" geometry. Standard cards use 2xl (16px) to 3xl (24px) corner radii.
*   **Silhouette Discipline:** Containers prioritize rounded corners throughout, creating a friendly, approachable form that contrasts with the serious legal content.
*   **Icon Geometry:** Solar-style linear icons are used exclusively, maintaining thin, consistent strokes to match the elegant UI typeface.

*   **Actionable Cards:** Reusable containers featuring thin border-gradients and subtle inner shadows to group core features or user benefits.
*   **Mobile Mockup Frames:** Encapsulated phone interfaces using nested rounded corners, internal status bars, and fixed bottom-navigation patterns.
*   **Input/Interaction:** Circular buttons for primary actions and pill-shaped badges for filtering, ensuring a high-touch, mobile-friendly interface.
*   **Chat Bubbles:** Distinctive rounded-corner styles (`rounded-[1.25rem]`) with varying tail-radii (rounded-bl-md vs rounded-br-md) to denote sender vs. system identity.

Surfaces should read as glass first, with borders, shadows, and blur only reinforcing that material choice.

- **Surface style:** Glass
- **Borders:** 1px #E8DFCD; 1px #D8CEB5; 1px #FFFFFF; 1px #ECE3CF
- **Shadows:** rgba(0, 0, 0, 0) 0px 0px 0px 0px, rgba(0, 0, 0, 0) 0px 0px 0px 0px, rgba(27, 58, 47, 0.14) 0px 25px 80px 0px; rgba(0, 0, 0, 0) 0px 0px 0px 0px, rgba(0, 0, 0, 0) 0px 0px 0px 0px, rgba(201, 168, 76, 0.22) 0px 10px 30px 0px; rgba(0, 0, 0, 0) 0px 0px 0px 0px, rgba(0, 0, 0, 0) 0px 0px 0px 0px, rgba(27, 58, 47, 0.18) 0px 8px 30px 0px
- **Blur:** 8px

### Techniques
- **Gradient border shell:** Use a thin gradient border shell around the main card. Wrap the surface in an outer shell with 1px padding and a 16px radius. Drive the shell with linear-gradient(135deg, rgba(201, 168, 76, 0.55), rgba(27, 58, 47, 0.12)) so the edge reads like premium depth instead of a flat stroke. Keep the actual stroke understated so the gradient shell remains the hero edge treatment. Inset the real content surface inside the wrapper with a slightly smaller radius so the gradient only appears as a hairline frame.

## Shapes

Shapes rely on a tight radius system anchored by 2px and scaled across cards, buttons, and supporting surfaces. Icon geometry should stay compatible with that soft-to-controlled silhouette.

Use the radius family intentionally: larger surfaces can open up, but controls and badges should stay within the same rounded DNA instead of inventing sharper or pill-only exceptions.

- **Corner radii:** 2px, 12px, 16px, 24px, 32px, 9999px
- **Icon treatment:** Linear
- **Icon sets:** Solar

## Components

Anchor interactions to the detected button styles. Reuse the existing card surface recipe for content blocks.

### Buttons
- **Primary:** background #FFFFFF, text #1B3A2F, radius 16px, padding 12px, border 1px solid rgb(229, 231, 235).
- **Links:** text #1B3A2F, radius 16px, padding 12px, border 0px solid rgb(229, 231, 235).

### Cards and Surfaces
- **Card surface:** background #FFFDF9, border 0px solid rgb(229, 231, 235), radius 0px, padding 13px, shadow none.
- **Card surface:** background #FFFDF9, border 0px solid rgb(229, 231, 235), radius 24px, padding 20px, shadow none.
- **Card surface:** border 1px solid rgba(255, 255, 255, 0.1), radius 16px, padding 16px, shadow none, blur 8px.

### Iconography
- **Treatment:** Linear.
- **Sets:** Solar.

## Do's and Don'ts

Use these constraints to keep future generations aligned with the current system instead of drifting into adjacent styles.

### Do
- Do use the primary palette as the main accent for emphasis and action states.
- Do keep spacing aligned to the detected 4px rhythm.
- Do reuse the Glass surface treatment consistently across cards and controls.
- Do keep corner radii within the detected 2px, 12px, 16px, 24px, 32px, 9999px family.

### Don't
- Don't introduce extra accent colors outside the core palette roles unless the page needs a new semantic state.
- Don't mix unrelated shadow or blur recipes that break the current depth system.
- Don't exceed the detected minimal motion intensity without a deliberate reason.

## Motion

*   **Reveal:** Text within the `.reveal-text` class is animated via GSAP `power3.out` with a 0.05s stagger. Words are wrapped in a masked `overflow:hidden` span, with an initial vertical offset (`y: 110%`) and low opacity, transitioning to zero offset and full opacity on scroll (trigger start: 'top 82%'). *   **State Changes:** Hover states and scroll reveal should feel smooth and deliberate, favoring ease-outs over mechanical linear transitions. *   **Interaction:** UI components (buttons/cards) should feel responsive to touch with rapid opacity adjustments, reflecting a clean, direct-feedback user interface.

**Motion Level:** minimal

**Easings:** ease

**Scroll Patterns:** gsap-scrolltrigger
