---
name: enterprise-authn-suite-context
description: Enterprise authentication suite HTML presentation for banks - Flash Pay, passkeys, and authentication flows
metadata:
  type: project
---

This project is a world-class HTML presentation deck for banks showcasing enterprise authentication solutions, specifically Flash Pay (biometric card authentication) and various passkey implementations (Network, Visa, Mastercard, Wibmo).

**Primary deliverable:** Interactive HTML slides with animated authentication flows for bank executives.

**Current progress:** 
- Slides 1-5: Introduction complete
- Slide 6: QR-Based Internet Banking flow (complete)
- Slide 7: Network Passkey Registration & Authentication (complete)
- Slides 8-10: Closing slides
- Next: Building slides 11-15 with additional authentication flows

**Key technology stack:**
- Vanilla JavaScript (no frameworks)
- CSS custom properties for theming
- Responsive canvas (1920×1080 logical, viewport-scaled)
- Light/dark theme support
- Beat-based animation timeline

**Flow visualization pattern:**
Each interactive flow slide contains:
- Actors (positioned elements: phones, servers, cards)
- Beat table (timing + state changes)
- Packet events (animated data transfer)
- HUD (caption, controls, scene rail)
- Theme sync with parent deck

**Documentation sources:**
- PRD: prd-core-requirements_discussed_with_akhil.md
- Flow specs: passkey/Walkthrough/Passkey Flows - Visa, Mastercard, Wibmo.md
- PowerPoint reference: Flash Pay - Biomertric Authentication for Cards 2.pptx

**Why:** Presenting to bank executives and technical teams. Must be polished, professional, and clear enough for non-technical stakeholders while detailed enough for technical reviewers.

**How to apply:** When building new flows, follow the established patterns in slide-06.html and slide-07.html. Use design tokens consistently. Focus on clarity and storytelling over technical complexity.
