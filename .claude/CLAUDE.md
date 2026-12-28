# Enterprise Authentication Suite - Bank Presentation

## Project Overview
World-class HTML presentation deck for banks showcasing Flash Pay and enterprise authentication solutions. Interactive flow visualizations built with vanilla JavaScript, CSS animations, and design tokens for professional banking presentations.

## Current Status
- **Slides 1-5:** Introduction, challenges, Flash Pay overview
- **Slide 6:** QR-Based Internet Banking Authentication (complete)
- **Slide 7:** Network Passkey Registration & Authentication (complete)
- **Slides 8-10:** Closing slides
- **Next:** Add more authentication flows (slides 11-15)

## Key Principles

### Design Standards
1. **No AI Slop:** Every flow must be meticulously crafted with attention to detail
2. **World-Class Quality:** Banking-grade presentation suitable for C-level executives
3. **Consistency:** Use established design tokens, color palette, and animation timing
4. **Accessibility:** Proper ARIA labels, keyboard navigation, reduced motion support

### Technical Standards
1. **Vanilla JavaScript:** No frameworks, clean and performant code
2. **Design Tokens:** Use CSS custom properties for colors, spacing, typography
3. **Responsive Scaling:** 1920×1080 logical canvas with viewport scaling
4. **Theme Support:** Light/dark mode with proper color transitions
5. **Animation Quality:** Smooth, professional transitions (cubic-bezier timing)

### Flow Visualization Standards
1. **Actors:** Position with transform, use opacity for state
2. **Packets:** Information layer showing data transfer with labels
3. **State Management:** Beat-based timeline with scene progression
4. **Controls:** Play/pause, previous/next, replay, scene rail navigation
5. **Caption System:** Title + description updating per beat
6. **Timing:** Use PLAYBACK_RATE for speed control (0.5 = 50% speed)

## Color Palette
```css
--brand: #00AB88 (teal primary)
--brand-soft: rgba(0,171,136,.10)
--brand-line: rgba(0,171,136,.32)

--travel: #2563EB (blue for auth/network)
--travel-soft: rgba(37,99,235,.10)
--travel-line: rgba(37,99,235,.32)

Light mode: white surfaces, #17212B ink
Dark mode: #0A100F bg, #121A18 surface, #EDF3F0 ink
```

## File Structure
```
enterprise-authentication-suite-ppt/
├── index.html              # Main deck container
├── assets/
│   └── shared.css         # Shared styles
└── slides/
    ├── slide-01.html      # Introduction
    ├── slide-06.html      # QR Internet Banking (complete)
    ├── slide-07.html      # Network Passkey (complete)
    └── slide-XX.html      # Future flows
```

## Flows to Build (Priority Order)

### 1. User Opt-In & Registration Flow (ACS-driven)
**Source:** PowerPoint slide 7 + PRD
**Actors:** Merchant, Shopper, ACS, Rule Engine, 3DS Network, Bank
**Key beats:**
- Consent capture on OTP screen
- Biometric SDK invocation
- Device/SIM binding
- Registration completion

### 2. User Repeat Payment Flow (Authentication)
**Source:** PowerPoint slide 8 + PRD
**Actors:** Merchant, Shopper, ACS, Rule Engine, 3DS Network, Bank
**Key beats:**
- Device intactness check
- Biometric authentication
- OOB validation
- Fallback to OTP

### 3. Mastercard Passkey Flow
**Source:** Passkey Flows documentation
**Actors:** Browser, ACS, Mastercard
**Key beats:**
- Lookup API check
- Iframe-based biometric
- Binding API
- Callback validation

### 4. Wibmo Passkey Flow (Tridentity)
**Source:** Passkey Flows documentation
**Actors:** Browser, ACS, Tridentity
**Key beats:**
- getToken API
- Begin/finish registration
- Challenge-response
- Credential storage

### 5. Visa Payment Passkey Flow
**Source:** Passkey Flows documentation
**Actors:** Merchant, ACS, Visa
**Key beats:**
- AReq with attestation
- NPA transaction
- Assertion matching
- Frictionless flow

## Development Workflow

### Creating a New Flow
1. **Read documentation** for the specific flow
2. **Define actors** and their positions (MODES object)
3. **Write beat table** with timing, states, and descriptions
4. **Define packet events** for data transfer visualization
5. **Implement state classes** for visual transitions
6. **Test interactions** (play/pause, navigation, theme toggle)
7. **QA checklist:**
   - [ ] Works in light and dark mode
   - [ ] Keyboard navigation functional
   - [ ] Reduced motion support
   - [ ] No console errors
   - [ ] Timing feels natural
   - [ ] Text is readable
   - [ ] States transition smoothly

### Code Quality Checklist
- [ ] No hard-coded colors (use CSS custom properties)
- [ ] IIFE closure pattern for encapsulation
- [ ] Theme sync with parent deck via postMessage
- [ ] World fit calculation for responsive scaling
- [ ] Proper ARIA labels and semantic HTML
- [ ] Clean, commented beat table and packet events
- [ ] Consistent naming: `el` prefix for elements, camelCase

## Anti-Patterns to Avoid
1. ❌ Hard-coded hex colors in JavaScript
2. ❌ Direct DOM manipulation without state tracking
3. ❌ Magic numbers (use named constants)
4. ❌ Inconsistent timing (follow established patterns)
5. ❌ Missing accessibility features
6. ❌ Generic or unclear caption text
7. ❌ Overlapping elements without z-index management
8. ❌ Packet animations without proper cleanup

## Resources
- **PRD:** prd-core-requirements_discussed_with_akhil.md
- **Flow Docs:** passkey/Walkthrough/Passkey Flows - Visa, Mastercard, Wibmo.md
- **PowerPoint:** Flash Pay - Biomertric Authentication for Cards 2.pptx
- **Reference Slides:** slide-06.html and slide-07.html for established patterns

## Notes
- Presentation is for bank executives - clarity over complexity
- Each flow should tell a story with clear beginning, middle, end
- Captions should explain WHY, not just WHAT
- Packet labels should be business-meaningful, not technical jargon
- Animation timing: registration flows ~25-30s, auth flows ~15-20s
