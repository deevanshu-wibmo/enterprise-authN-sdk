---
name: flow-visualization-patterns
description: Established patterns for building interactive authentication flow slides
metadata:
  type: feedback
---

**Pattern: Interactive Flow Slides**

Each authentication flow visualization follows this structure (see slide-06.html and slide-07.html as reference):

1. **Canvas & World System**
   - 1920×1080 logical canvas
   - Viewport scaling via `--s` CSS variable
   - Background: dot grid + radial gradient accent
   - Theme: light/dark with CSS custom properties

2. **Actor Positioning**
   - Actors position with absolute + transform
   - Layout modes define [x, y, scale, opacity] per scene
   - Transitions: 1-2s cubic-bezier for smooth movement
   - Z-index layers: actors (10-30), packets (60), HUD (40), poster (90)

**Why:** Established in slide-06 and slide-07, works well for banking presentations.

**How to apply:** When creating a new flow slide:
1. Define MODES object with actor positions per scene
2. Create BEATS array with timing and state changes
3. Write PACKET_EVENTS for data transfer animation
4. Implement applyLayout() and applyBeat() functions
5. Use same control system (play/pause/prev/next/replay)

**Pattern: Beat-Based Timeline**

```javascript
var BEATS = [
  {
    scene: 0,           // Scene number for rail navigation
    mode: 'intro',      // Layout mode name
    dur: 2400,          // Duration in milliseconds
    // ... actor states, active flags, etc.
    title: 'Step title',
    desc: 'Detailed explanation of what happens'
  }
];
```

**Why:** Declarative timeline makes it easy to adjust timing and states. Keeps animation logic separate from state changes.

**How to apply:** When defining beats, group by logical scenes. Adjust `dur` based on complexity (simple steps: 2-3s, complex: 4-6s). Write business-focused captions, not technical jargon.

**Pattern: Packet Animation**

Packets visualize data transfer between actors:
- Smooth motion with easing (cubic-bezier)
- Label with business-meaningful text
- Color coding: brand (green) for registration, travel (blue) for authentication
- Timing: delay + duration + hold period

**Why:** Visual representation of information flow helps non-technical stakeholders understand the journey.

**How to apply:** Define packet events per scene with from/to anchors, timing, and labels. Use anchor functions to calculate positions dynamically based on current mode.

**Pattern: Theme Sync**

```javascript
window.addEventListener('message', function (e) {
  if (e.data && e.data.type === 'set-theme') {
    applyTheme(e.data.theme);
  }
});
```

**Why:** Slides are iframes in parent deck. Theme must sync across all slides.

**How to apply:** Always include theme sync code. Post 'request-theme' message on load. Listen for 'set-theme' from parent. Use CSS custom properties so theme changes cascade.
