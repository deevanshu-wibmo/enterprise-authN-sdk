# Passkey Program: Project Summary

**Last updated**: 17 December 2026, 22:30 IST
**Owner**: Akhil Sukumaran (Wibmo / PayU)
**Purpose of this file**: let anyone (including a fresh AI session) read this once and pick the work back up. It lists every document, what it is for, how we got here, what has been decided, and what is still open.

---

## 1. The project in one paragraph

Wibmo's ACS already supports passkey authentication on three routes: Mastercard passkey, Visa passkey and Wibmo's own issuer passkey (RuPay, backed by Tridentity). Adoption is low. Banks told us two things: nobody verifies that the person registering a passkey is the real cardholder, and banks have no controls over passkey lifecycle (devices, blocking, validity, visibility). Three banks drove the new requirements: **ADCB** (Mastercard, in-app), **SBIC** (Visa, Mastercard and RuPay, SDK-orchestrated, in-app and inline) and **ICICI** (already live; portal, lifecycle and audit asks). We are turning those bank-specific asks into **platform-level capabilities for every bank**, targeted for **Q4 (January to March, FY 2026-27)**. The work so far has been: gather and structure requirements, build a feature log, and build presentations (a long draft deck and a short management deck, "v2").

---

## 2. Where we are right now (17 Dec 2026)

| Area | State |
|---|---|
| Requirements mapping | ADCB mapped (waiting on Mastercard API docs). SBIC notes and journeys written; SBIC FSD received (11 Dec) and summarised. ICICI asks captured in the log (rows 12, 15, 16, 19, 20, 35 to 37). |
| Feature log (Excel) | 37 features, classified by flow. Row 38 (device name) is **drafted but not added**, awaiting the user's answers. |
| Tracker (`Passkey Enhancements.md`) | **Out of date** (last edited 11 Dec). The Excel log is now the working source of truth; the md has not received any rows from the log work. |
| v2 management deck | Slides 1 to 6 built (title, where we are, traction, what we are building, how it fits together, thank you) plus an appendix (old draft deck, added by the user). Detailed 4a, 4b, 4c slides **not built**. |
| Walkthrough docs | Visa, Mastercard and Wibmo passkey flows documented from a walkthrough with Jaskeerat (17 Dec). |
| Visa issuer-led (VPP) | Visa issuer guide and deck converted to markdown, plus a solution note. |
| **SBIC PRD (current focus)** | Being written section by section in `Bank Implementation/SBIC/SBIC Passkey PRD.md` (markdown; the user converts it to Word). Section 1 locked (10% complete). See section 8A. |
| Open Questions sheet | Now Q01 to Q49 (Q36 to Q49 added 17 Dec from the SBIC call and the FSD review). |

---

## 3. How we got here (process, in order)

1. **Orientation (early Dec):** read ADCB and SBIC material, built the tracker (`Passkey Enhancements.md`) of cross-project capabilities.
2. **SBIC deep dive:** reviewed the 4 Dec scope call, reviewed notes, wrote user journeys (R1, R2, R4, C1 to C3 and others), recorded decisions. Notes and journeys are combined into one document per bank to make them easier to maintain.
3. **Structured feature log (about 10 Dec):** moved from the free-text tracker to `Passkey Enhancement Log.xlsx` with priority, theme, bank, where, network support and notes. Merged related items (for example three deregistration rows into one). Added an Open Questions sheet.
4. **Registration solutions and screens (11 to 12 Dec):** designed Solution 1 (registration inside the bank app) and Solution 2 (registration started at checkout, finished in the bank app). Built HTML screen mockups and put them into the long draft deck as tentative designs.
5. **Draft deck (v1.0, 12 Dec):** 16 slides built with python-pptx from the NBBL template; later redesigned slides 13 to 15 into a block layout.
6. **Feedback and v2 deck (13 Dec):** management feedback asked for a shorter deck: where we are, traction, what we are building, how it fits together. We agreed the content slide by slide, then built it. A condensed (one-slide) version of "how it fits together" exists; a detailed three-slide version (4a, 4b, 4c) is still planned.
7. **Log expansion (14 to 17 Dec):** added international controls, EMI, reporting, bank-app-installed check, amount limits, ICICI audit items, and a **Flow** classification (Registration, Payment, Both).
8. **Walkthroughs and Visa study (17 Dec):** documented how each network's flow works end to end and how the Visa issuer-led route works.

---

## 4. Document inventory

Root: `Work/Notes and resources/Product/Passkey/`

### Core working documents
| File | What it is / what it serves | Status |
|---|---|---|
| `summary.md` | This file. | Current |
| `Bank Implementation/Passkey Enhancement Log.xlsx` | **Main requirements log.** Sheets: *Enhancement Log* (37 rows; columns No., Priority, Theme, Feature, What it is, Bank, Where, Visa, Mastercard, Wibmo Passkey, Notes, Flow), *By Flow* (same rows grouped Registration / Payment / Both), *Open Questions* (Q01 to Q35, who answers, which features they affect), *Legend*. | Current. Row 38 pending. |
| `Passkey Enhancements.md` | Older markdown tracker of platform capabilities by source project. | Stale (11 Dec). Needs a sync with the log; show wording to the user before editing. |
| `Relevant links passkey.txt` | Links: KT sessions (Wibmo passkey; Mastercard and Visa passkey), in-house passkey Jira (AI-15597) and technical doc, passkey adoption sheet. | Reference |

### Presentations (`Bank Implementation/`)
| File | What it is | Status |
|---|---|---|
| `Passkey Enhancements v2.pptx` | **Management deck (v2.0).** Slides: 1 Title; 2 Where passkey is today; 3 Traction and what banks want; 4 What we are building; 5 How it fits together (condensed); 6 Thank you; 7 blank; 8 Appendix divider; then the appendix (old draft deck slides, added by the user: **do not change**). File had 23 slides on 14 Dec. | In progress |
| `Archive/Passkey Enhancement v1.pptx`, `Passkey Enhancements v1.1.pptx`, `Passkey Enhancements v2.pptx` | Earlier versions, archived by the user. | Reference only |
| (Template) | The original NBBL-style template deck is the style reference (title green 00B050, teal 156082 headings, grey F2F2F2 cards, green accent bars, logo bottom centre). | Reference |

### Bank folders (`Bank Implementation/`)
| Folder / file | What it is |
|---|---|
| `ADCB Passkey/ADCB Notes and User Journeys.md` | Combined notes and 25+ journeys for ADCB (Mastercard in-app). |
| `ADCB Passkey/ADCB Passkey.md`, `Doubts.md`, `Mastercard-Passkeys_InApp_FSD_V1.3.docx` | Original FSD notes, open doubts, and the Mastercard in-app FSD. |
| `SBIC/SBIC Notes and User Journeys.md` | Combined notes and journeys for SBIC (the main SBIC reference). |
| `SBIC/SBIC Passkey Discussion (Internal- Anand).md`, `Recording.md`, `Shubham's notes.md` | 4 Dec internal scope call transcript and notes. |
| `SBIC/Call with SBIC.md` | Later call with SBIC (see decisions below). |
| `SBIC/SBIC Passkey PRD.md` | **The SBIC product requirements document, in progress** (sections 1 and 2 written). |
| `SBIC/Network Passkey FSD - SBI Card 11122026.docx` and `Passkey FSD Points.md` | SBIC's FSD (11 Dec) and the points extracted from it. |
| `SBIC/SBIC Passkey Solution Document - Draft.pdf`, `Subsequent Transaction Authentication - Passkey Flows.pdf`, `SBIC Passkey Scope Discussion.docx` | Draft solution doc (Dinesh), subsequent-transaction flows, scope discussion. Not all reviewed in depth. |
| `ICICI Passkey/` | `ICICI passkey requirement.md`, `Requirements - ICICI passkey.xlsx`, `ICICI Passkey Enhancements.md`, `Call with ICICI - 14.11.26.md` (empty file). ICICI is live; asks: failure notifications, passkey admin screen, dashboard, card-key mapping audit. |

### Reference and walkthroughs
| File | What it is |
|---|---|
| `Walkthrough/Passkey Flows - Visa, Mastercard, Wibmo.md` | **End-to-end flow comparison** for registration, repeat transaction, deregistration and OTP fallback on all three routes, with open items. Source: walkthrough with Jaskeerat, 17 Dec. |
| `Walkthrough/Passkey overview.md`, `passkey_overview_transcript.md`, `Call with Jaskeerat... .docx/.mp4` | Raw notes, transcript, recording of that walkthrough. |
| `Visa Passkey/Issuer VPP/Issuer VPP Solution Note.md` | How Visa's issuer-led passkey works (initialization, scope, search, create, confirm). |
| `Visa Passkey/Issuer VPP/Issuer VPP Guide.md`, `Issuer vpp ppt.md`, `Notes.md` | Visa's issuer guide and deck as markdown, plus short API notes. |
| `Visa Passkey/`, `Mastercard passkey/`, `Amex Passkey/`, `Wibmo Passkey/` | Vendor PDFs and decks (Visa implementation guides, Mastercard issuer passkey docs, Amex passkey API spec, Wibmo `ACS_Passkey_v4.pptx`, `Wibmo Passkey_v5.pptx`, `Issuer_passkeyDFD.pdf`). |
| `~/Downloads/Passkey_Adoption_Stats_tracker.xlsx` | Source for the banks-live list (names only used; the user does not want adoption numbers shown). Not in the project folder. |

---

## 5. Key decisions and facts to remember

**Architecture and flow**
- Registration is an **API transaction, not an NPA/DS transaction** (the DS server is not involved).
- **ACS decides the passkey provider** (Visa, Mastercard or Wibmo passkey) through a single registration API. Requests whose cards resolve to different providers are rejected.
- The SBIC single device is an **outcome of the app being device-bound**, not a Wibmo rule. Passkeys are not limited per card in general.
- **Consent rule (SBIC):** shown when the card has no active passkey, on any device; not shown when a passkey is active; shown again only after deregistration; a decline does not suppress it.
- Consent eligibility checks: device cap, card block, passkey already on the device, and now **bank app installed** (row 32).
- Pending registration counts toward the cap; the pending window is configurable and starts when the notification request is sent.
- Notification: push goes ACS backend, bank backend, Tridentity; SMS from Wibmo's gateway. **SMS can be enabled** by the bank. Channel and timing configured on the IVS portal configuration screen.
- Visa has an issuer-led route (new) as well as the existing merchant-led route; from October 2026 Visa requires issuers to offer enrollment and lifecycle management in their own channels.
- Wibmo passkey today supports RuPay; it is being extended to Visa and Jaywan (UAE). Amex is coming.

**SBIC call notes (14 Dec) and FSD**
- SBIC does not store FCM tokens; the party triggering the push stores them. SBIC can check app install through an app link.
- SBIC wants **EMI with passkey** (row 30), cannot pass the card number in some calls, and uploads files (hash available).
- Business rules to be configurable (limits per day were mentioned: 2000 max transactions per day and 3 per day; wording ambiguous, confirm). The orchestrator is needed to make rules configurable.
- CAVV changes are aligned for Visa and RuPay; Mastercard is pending.
- Passkey stats should be shared in the same format as the Merchant SDK dashboard (row 31).

**Messaging decisions (for the decks)**
- Two reasons for low adoption, "what we've heard from banks": (1) no way to verify the cardholder; (2) banks lack control over passkey lifecycle management. Suggested heading reword for (2): "Banks lack control over passkey lifecycle management".
- Banks live (names only, no figures): Visa: IDFC Credit, ICICI, HSBC, IDBI, RBL Credit. Mastercard: IDFC Credit, HSBC. RuPay (Wibmo passkey): IDFC, Utkarsh, KVB, PNB, IDBI.
- New banks for these changes: ADCB and SBIC. ICICI is already onboarded.
- "Incentive" means incentives networks give banks to integrate with their passkey solutions.
- Delivery: all in **Q4 (Jan to Mar), FY 2026-27**, no month-level dates.
- Capabilities began as bank requests but are being rolled out at platform level for every bank.

---

## 6. The feature log in detail

**File**: `Bank Implementation/Passkey Enhancement Log.xlsx`, sheet *Enhancement Log*.
**Counts (37 rows)**: priority P0 20, P1 9, P2 6, P3 2 (counts from 14 Dec; rows 33 to 37 added after, so re-count when needed). Flow: Registration 29, Payment 4, Both 4.

**Themes**: Registration, Eligibility & Consent; Integration & Entry Points; Device & Passkey Management; Lifecycle Management; Communication; Bank Controls & Configuration.

**Flow column** (added 15 Dec): every row is tagged Registration, Payment or Both so the team can see what must be built in the registration path and what in the payment path (and where, for example payment-orchestrator enforcement).
- Payment: 24 (block and unblock, stops use in transactions), 28 (international payments), 34 (payment amount limit), 37 (assertion fallback reason).
- Both: 30 (EMI), 31 (reporting), 35 (card-key mapping), 36 (mapping audit history).
- Judgement calls to revisit: row 25 (solution and BIN overview) is tagged Registration but affects both; row 31 is Both until the SDK report content is known.

**Rows added since the first 26** (all with Notes listing open items)
| No. | Feature | Priority | Flow | Bank |
|---|---|---|---|---|
| 27 | Registration on International Transactions (Allow or Block) | P2 | Registration | TBC |
| 28 | Payments on International Transactions (Allow or Block) | P2 | Payment | TBC |
| 29 | Registration for International Customers (Allow or Block) | P2 | Registration | TBC |
| 30 | EMI on Passkey (registration and subsequent transactions) | P0 | Both | SBIC |
| 31 | Passkey Reporting (aligned with SDK reporting) | P0 | Both | SBIC |
| 32 | Bank App Installed Check During Consent Eligibility | P0 | Registration | SBIC |
| 33 | Passkey Registration Amount Limit | P1 | Registration | TBC |
| 34 | Passkey Payment Amount Limit | P1 | Payment | TBC |
| 35 | Card-Key Mapping Table Enhancements (registration ACS and DS txn IDs, insertion time) | P0 | Both | ICICI |
| 36 | Card-Key Mapping Audit History | P2 | Both | ICICI |
| 37 | Assertion Fallback Reason Audit | P1 | Payment | ICICI |

Details worth remembering:
- International transaction = transaction currency differs from the bank's **domicile currency** (to be defined per bank). International customer = mobile number provided by the bank with a non-home country code (missing number treated as domestic, to confirm).
- Amount limits: min and max, **inclusive**, one range per bank in phase 1; BIN-range level and currency-based limits are **Phase 2**; same range for checkout and in-app registration; payment limit does **not** apply to EMI.
- Row 35: the **update time already exists**, only the insertion time is new.
- Network columns for rows 27 to 32, 35 to 37 are "?"; rows 33 and 34 are "✓" for all three.

**Pending (drafted, not added):** Row 38, *Passkey Device Name and Customer Rename* (P3, Registration, inspired by the Visa passkey design: readable device name from device type, specs and origin; customer can rename). Awaiting answers on where the customer renames it, whether the name syncs to the network provider, whether bank staff can edit it, and network scope.

**Earlier log work (rows 1 to 26)**: pre-check, inline consent, registration API with provider routing, multi-card registration, deregistration (merged), device visibility and consent record, validity and auto-expiry, notifications and templates, webhooks, card-level authorization, device cap, entry-point restriction, IVS configuration screen, block and unblock (IVS portal, SFTP, API), solution and BIN overview, edit configuration from the portal. The entry-point restriction was removed from the slide on security and control but stays in the log.

---

## 7. Bank status

**ADCB** (Mastercard, in-app). Notes and 25+ journeys done. Decisions: no inline registration; multi-device (Binding ID per device); dual-layer validation (pre-check plus registration API); per-device and batch deregistration; lost-device recovery via portal and APIs; lifecycle (validity, auto-expiry, webhooks, templates); caller trust (bank backend creates the session server to server); provider routing by ACS. **Waiting on** Mastercard docs (registration API parameters, Sessions / Bind / PoA, idempotency, error codes, callback payload). Known stale text: journeys A1 (step 2) and A6 still describe bank-side routing.

**SBIC** (Visa, Mastercard, RuPay; app-bound; Issuer Application SDK). Notes and journeys combined in one document. Journeys: closed or confirmed R1, R2, R4, C1 to C3; drafted R5, L1, L3; discarded R3; not written A1, A2, L2; pending external input E1, E2 (Visa), E3. Open items need the bank (how ACS knows the user has the app, notification timing, failed transaction after OTP, delivery failure, how the app finds a pending registration), the SDK team (system browser vs WebView, session parameters, SDK onboarding) and Visa and Mastercard (APIs, multi-card, deregistration effect on keychain). A SBIC solution document and workflow diagram were being drafted by Dinesh (due around 15 Dec).

**ICICI** (live). Asks: SMS and email on failed registration and deregistration, passkey admin screen (see passkeys for a card, deregister), dashboard, device details in the transaction report, and now card-key mapping audit items. Covered by log rows 12, 15, 16, 19, 20, 35, 36, 37. Its `Call with ICICI` note file is empty.

---

## 8. The v2 deck in detail

**Style**: block layout: teal (156082) header bar, grey (F2F2F2) panel, white blocks with a green (00B050) accent bar, green callout at the bottom, Wibmo | PayU logo bottom centre. Built with python-pptx from the template.

| Slide | Content |
|---|---|
| 1 | Title, "Passkey Enhancements", version 2.0, 13/12/2026 |
| 2 Where passkey is today | Banks live by network (names only); "What we've heard from banks": no cardholder verification, banks lack lifecycle control; callout "The gap" |
| 3 Traction and what banks want | New banks (ADCB, SBIC), new networks (Amex, Visa issuer-led, Wibmo passkey extended), what banks look for (network incentives, answers to the challenges) |
| 4 What we are building | Verify the cardholder (Solution 1 and 2 finish in the bank app after sign-in); give banks lifecycle controls (security and control, auditability); supporting coverage and experience |
| 5 How it fits together (condensed) | Four component boxes (no arrows), eight capability rows tagged Verification / Controls / Experience / Coverage, one Q4 delivery bar, callout on platform-wide rollout |
| 6 Thank you | Rebuilt without the large layout graphic |
| 7 to end | Blank, Appendix divider, appendix (old draft deck, do not touch) |

**Open wording edits (user is making them)**: slide 2 heading on lifecycle control; slide 5 row "Card controls" is being renamed (options discussed: "Passkey access control", "Passkey blocking"; the description suggested "Block or unblock a card, or only its new registrations, from the portal, SFTP or API"). The user has hand-edited titles and callouts; keep those edits.

**Not yet built**: detailed version of slide 5 as three slides: 4a architecture diagram (Solution 1 and 2 as entry paths, ACS provider routing to Visa, Mastercard, Wibmo, Amex), 4b matrix (about 10 to 12 grouped rows: capability, problem solved, requested by, networks, with a banner that capabilities are platform-wide), 4c timeline (Q4 window). The condensed slide is the management version; both versions are wanted.

**Draft deck notes (archived v1)**: 16 slides, Solution 1 screens (select cards, register, view and remove passkeys, what the bank integrates) and Solution 2 screens (desktop checkout, mobile checkout, finish in bank app), a hidden "how ACS decides" slide, security and control as a three-stage layout (Register, Active, End of life).

---

## 8A. SBIC PRD: approach and decisions (17 Dec)

**Goal for the evening of 17 Dec:** prepare a product review document for SBIC, covering the flows, requirements, bank controls and open points, for the user's team. The story across documents: deck (why and what) → Excel log (itemised requirements with source and flow) → PRD (how it works). The PRD for ADCB comes later and should reuse the common registration section.

**Sources reviewed**: SBIC FSD (`Network Passkey FSD - SBI Card 11122026.docx`, dated 17 Dec inside) and ADCB FSD (`Mastercard-Passkeys_InApp_FSD_V1.3.docx`), plus `Passkey requirements highlevel.md` (text of the v1 deck, in `Archive/`).

**Working method**
- Written in **markdown**; the user converts it to Word.
- **Section by section, in this order for each section:** (1) lock the structure (subsections) first; (2) draft the content in chat for the user to review; (3) once locked, push it into `SBIC/SBIC Passkey PRD.md` in a Word-ready format. Only locked content goes in the file.
- If a diagram would show a section better, call it out so we can work on the diagram together.
- Tell the user the percentage of the PRD completed after each locked section (9 sections now, so about 11% each).
- `SBIC/SBIC Passkey PRD - scratch draft.md` holds early unreviewed drafts of sections 1 and 2 as reference only (not locked).
- **No requirement IDs.** Keep requirements broad. (The log numbers are still used in the log, not in the PRD.)

**Agreed PRD structure (9 sections; the Solution overview section was removed on 17 Dec as redundant)**
1. Background (**LOCKED and in the PRD file, 10%**). Two subsections: 1.1 Background (user verification concern, in-app registration, bank controls), 1.2 What SBIC has asked for. The device limit is not a bank ask (implementation decision), so it moves to section 6. Visa is described as using the issuer solution. CAVV authentication mode applies to Visa, Mastercard and RuPay (note: the FSD lists Mastercard CAVV/AAV as pending alignment, check in section 2 and 7).
2. Scope (**LOCKED and in the PRD file, 20%**): 2.1 In scope, 2.2 Out of scope (short list: ACS-page registration, page overlay, Issuer SDK MFA flow, Issuer SDK based transactions, EMI options, UI before/after Issuer SDK, merchant-side), 2.3 Assumptions. Key points: Visa (issuer-led solution); device limit one (SBIC app bound to one device), configurable, needed for non-Indian banks such as ADCB; amount limit INR 2,000 to be configurable; step-up rule (3 then passkey + OTP) configured in RBA; fallback to OTP also offers re-registration; device change needs the bank to call the deregistration API for all cards.
3. Flow walkthroughs (**structure locked; ALL OF 3.1 (3.1.1 to 3.1.6) IS NOW LOCKED AND IN THE PRD FILE; next is 3.2. Details: 3.1.1 (with loader and device eligibility check, DEVICE_NOT_ELIGIBLE) and 3.1.2 Visa (tentative, not yet implemented by Wibmo) LOCKED and in the PRD file; 3.1.3 Mastercard and 3.1.4 RuPay in draft; 3.1.5 registration results (CREATED, ALREADY_EXISTS, NOT_AVAILABLE, NOT_ALLOWED, CANCELLED, EXPIRED, FAILED) and 3.1.6 conflict handling (network wins on existence; device/network wins on eligibility; ACS remembers DEVICE_NOT_ELIGIBLE) are LOCKED but held in the scratch file to push after 3.1.4. Earlier note: four diagrams (common start, Visa issuer-led, Mastercard, RuPay/Wibmo passkey) agreed, walkthrough steps drafted for 3.1.1 only, status-check API being designed (statuses NOT_AVAILABLE / NOT_REGISTERED / REGISTERED_THIS_DEVICE / REGISTERED_OTHER_DEVICE plus canRegister, canManage, reasonCode, list of registrations; card hash plus mobile number as identifier; all networks use ACS's own record; device identification is an open question);  solution overview section was dropped as redundant with scope**): registration from the SBIC app (reusable for ADCB), registration with consent on the OTP page (incl. EMI variant), authentication on later transactions (limit, RBA, fallback with re-registration), deregistration, device change. Diagram candidates: sequence diagrams for registration, consent-led registration, authentication and device change.
4. Requirements (broad), grouped into registration flow and payment flow (check later for overlap with scope)
5. Bank controls, rules and limits (BIN enablement, device limit, INR 2,000 configurable limit, three-transaction rule in RBA)
6. Reporting and the authentication indicator (CAVV, transaction report, separate passkey report)
7. Open points: 8 items so far, running list already in the PRD file (currently numbered section 8, renumber to 7 at the end and fix the 'see section 8' references in sections 1 and 2): app-installed check at consent; notification delivery (FCM vs SMS deep link); step-up rule confirmation and OTP-alone question; EMI consent UI and limits; in-app browsers (engineering); Mastercard AAV; RBA controls for Visa issuer-led; device-change deregistration confirmation. Not yet synced to the Excel Open Questions sheet (Q47 to Q49 cover items 3, 8, 2).
8. ADCB callouts: what ADCB needs on top, plus a variants table (SBIC vs ADCB)
9. Appendix: mapping from the FSD to the log

Progress: 2 of 9 sections locked (about 22%).

**Removed from the plan**: a "document control" section and a "systems and glossary" section (the glossary was an internal conversation and should not be in the document).

**Decisions recorded**
- **ADCB networks:** keep Visa and Jaywan (issuer and ACS passkeys) in scope in the ADCB callouts, alongside Mastercard network passkeys.
- **SBIC devices:** one device, the mobile device that has the SBIC app. The **device limit is configurable by the bank**; today it is one. The SBIC FSD's out-of-scope bullets about "two devices per card" should be updated. The PRD must also explain **how passkeys are updated when the customer changes device**.
- **EMI:** SBIC passkey transactions are limited to INR 2,000 and EMI starts at about INR 2,500, so passkey authentication on an EMI transaction will not occur. If an EMI transaction is authenticated with OTP, passkey registration can still happen, so the **consent checkbox must still be shown**. Log row 30 (EMI on passkey, P0) should be reworded to reflect this (wording not yet confirmed or changed).
- **Amount limit and step-up:** rows 33 and 34 are now sourced to **SBIC**. After the first three passkey transactions of INR 2,000 or less, the FSD says the fourth transaction onwards uses **passkey plus OTP** (step-up), not OTP alone. This three-transaction rule is very SBIC-specific and stays in the SBIC FSD and PRD, not in the log. Open question for the bank (Q47): if OTP is needed anyway, would OTP alone be simpler and more secure?
- **Notification and FCM tokens:** open with the bank. SBIC does not generate the FCM token and does not want changes to its vendor. The proposal under discussion is to send a **deep link by SMS** instead of a push. Not concluded (Q49).
- **In-app browsers:** the ADCB FSD lists Android Custom Tabs and iOS ASWebAuthenticationSession and SafariViewController as supported, and generic Android WebView and iOS WKWebView as not supported (Mastercard). **Keep as open for engineering to answer** (Q40 owner changed to Engineering).
- **Two meanings of "Tridentity backend":** in the SBIC FSD and the SBIC call, it means the Issuer SDK that resides in the bank app (it checks eligibility and renders the returned URL). In the overall passkey understanding, Tridentity (TDY) is Wibmo's separate backend that handles WebAuthn begin and finish calls, `getToken` and notifications. Keep these apart in any internal explanation; do not put this in the PRD.

**Other findings from the FSD review (candidates for the log, show wording first)**
- Authentication mode indicator in the CAVV (Visa and RuPay codes, for example Visa passkey 90, issuer passkey 95, RuPay passkey 07).
- Passkey indicator in the standard transaction report.
- Risk rules on the RBA portal for passkey step-up.

---

## 9. Working conventions (follow these)

- **Before changing `Passkey Enhancements.md` or adding to the Excel log, show the proposed wording and wait for confirmation.** The user has also said "give me the draft first" and "add these points" in sequence; when in doubt, draft first.
- **Close the pptx and xlsx before edits.** Edits made while a file is open in PowerPoint or Excel have been lost or shown as stale before. Always check the file on disk. The log and deck paths changed once (the log moved into `Bank Implementation/`); confirm paths before writing.
- **Do not change the appendix slides** in the v2 deck.
- Build slides **one at a time**: agree content first, then build, then preview.
- Previews are rendered through Quick Look, which substitutes fonts; the user checks final fonts in PowerPoint.
- Keep wording plain and short; the user prefers draft text to review before it goes into any file.
- Name corrections to remember: "Wibmo" (not "Vibmo"), "Jaywan", "BINs", "blocked cards".

**Tooling note (volatile)**: the slides were built with python-pptx and openpyxl in a temporary virtual environment at `/tmp/pptxenv`, with helper scripts in `/tmp/pp/build/`. Those can disappear; on 17 Dec the pptx module was no longer available there. To edit decks again, recreate a venv and `pip install python-pptx openpyxl` (needs network access). Layout rule used for all new slides: slide size 13.33 x 7.5 in, title at the top left, content area from about y = 1.45 in to 5.85 in, callout at y = 6.0 in.

---

## 10. Next steps

0. **SBIC PRD (top priority):** continue from section 3 (solution overview) onward, in order, reporting % complete after each section. Section 1 is locked; section 2 structure is being locked next. Then build the ADCB callouts and variants table (section 9), and the FSD-to-log mapping (section 10).
1. **Row 38 (device name and rename):** get the four answers, then add it to the log (P3, Registration).
2. **v2 deck:** finish the wording edits, then build 4a, 4b and 4c. Review the whole deck order with the user.
3. **Sync the tracker:** bring `Passkey Enhancements.md` in line with log rows 12 to 38 (show wording first), or retire it in favour of the log.
4. **Consolidated question list** by owner (bank, SDK team, Visa and Mastercard, internal). Open Questions Q01 to Q35 in the log are the base; add the new ones from rows 27 to 37 (domicile currency, mobile number rule, EMI details, SDK report format, DS ID for in-app, retention).
5. **SBIC:** confirm the business-rule limits (per-day transaction caps), the notification trigger (Tridentity or bank backend), and EMI flow; review the solution document and workflow diagram from Dinesh.
6. **ADCB:** obtain Mastercard API documentation; rewrite journeys A1 and A6 for ACS-side routing.
7. **ICICI:** review its files against the log; the `Call with ICICI` note is empty.
8. **Walkthrough follow-ups:** the open items in `Passkey Flows - Visa, Mastercard, Wibmo.md` (Visa NPA wording, the Visa "Information" extension, the Visa no-match case, Wibmo finish-authentication credential ID, Visa consent and OTP, the Issuer SDK variant which was deprioritised).
9. **Record undecided items** once discussed: stuck-card reset path, ACS vs provider state drift, lost-device scope, card reissue and renewal.
10. **Revisit adoption numbers** only if the user decides to show them (currently placeholders and left out on purpose).

---

## 11. How to resume quickly

1. Read this file, then open `Bank Implementation/Passkey Enhancement Log.xlsx` (sheet *By Flow* for a fast overview, *Open Questions* for what is blocked).
2. For the management story, open `Bank Implementation/Passkey Enhancements v2.pptx` (slides 2 to 5).
3. For flow detail, read `Walkthrough/Passkey Flows - Visa, Mastercard, Wibmo.md`; for bank detail, the combined notes and journeys files in each bank folder.
4. Ask the user which of the next steps above to take, and remind them to close the Excel and PowerPoint files first.


## Log changes on 18 Dec (00:40)
- Row 01 renamed Passkey Status Check API and extended; row 10 rewritten (SDK calls ACS directly); row 20 now SBIC and ICICI, P1; row 13 bank ADCB and SBIC; row 33 reworded (range applies only to registration during a transaction, not to in-app registration or the status check). Backups in /tmp/pp/log_backup_*.xlsx.
- Pending registrations (row 07): no new status for now; counts toward the cap via DEVICE_LIMIT_REACHED; add REGISTRATION_IN_PROGRESS if ADCB confirms the window.
- Decision: same-device re-registration requires deregistering first; canManage stays true while registrations exist; card status removed from the status check.

- 18 Dec 00:59: 3.1 fully locked. RuPay flow names Tridentity as the passkey service (user instruction). Result delivery to the SDK: browser returns to app, SDK fetches result from ACS with a session reference (in 3.1.5). Progress: sections 1 and 2 locked, section 3 has 3.1 of 3.1 to 3.5 done (about 24% of the PRD).
- 18 Dec 01:10: 3.2 (consent on OTP page) LOCKED and in the PRD (app-installed check is a call to the SBIC backend; log row 02 reworded). Progress: 3.1 and 3.2 done, about 27% of the PRD. Next: 3.3 structure. Decisions: single Wibmo ACS lane; consent text always says the passkey is created on the phone with the SBIC app; consent-time check is card-level device limit only (not 'this device'); amount range is part of the consent decision; log row 02 wording may need updating.
- 18 Dec 01:15: 3.3.1 (deciding how to authenticate) in chat: FSD rule adopted (INR 2,000 per transaction, first three passkey-only then passkey + OTP); step-up necessity is an open question for SBIC (point 3); Visa check handling is open (point 7); amount check before registration check. Not yet locked.
- 18 Dec 01:20: 3.3 structure and 3.3.1 LOCKED and in the PRD. FSD rule confirmed (INR 2,000 per transaction, first three passkey-only, then passkey + OTP); open point 13 closed; open point 3 (is step-up needed at all) and 7 (Visa checks) remain. Next: 3.3.2 Visa.
- 18 Dec 01:25: 3.3 restructured to 3.3.1 (locked), 3.3.2 Network authentication flows (existing, table, LOCKED and in the PRD), 3.3.3 Fallback and re-registration (in draft). Old 3.3.3 to 3.3.5 dropped since network authentication flows are existing and unchanged for SBIC.
- 18 Dec 01:30: 3.3.3 drafted with flag-and-replace re-registration (old registration stays active until the new succeeds); awaiting lock.
- 18 Dec 01:45: Registration request design LOCKED: ACS asks Tridentity to create a request (card hash, last four, mobile number, type, reference, expiry); notification carries reference, type and last four; SDK returns type and reference in status check and registration request; ACS verifies the reference and matching card/mobile and ignores the SDK-sent type; shared 3.1.7 added (sign in, loader and device checks, status check, registration); 3.2 revised; 3.3.3 pushed. Open point 16 added (notification payload and card identification). Log rows 01, 03, 07, 17 updated. Candidate new log row for re-registration after OTP fallback was DROPPED by the user (do not add).
- 18 Dec 01:40: User is considering a reference-only notification design (ACS holds card hash, last four, mobile number, type, expiry against the reference; SDK passes only the reference plus mobile number and device details). Under discussion, not yet adopted.
- 18 Dec 02:00: Reference-only registration request ADOPTED: ACS holds card hash, last four, mobile number, type, expiry against the reference; notification payload carries only the reference; SDK sends reference + signed-in mobile number + device lookup key + device check result; ACS ignores any type/card from the SDK. All in-progress sections (3.1.7, 3.2, 3.3.3, 3.1.1 tweak) are LOCKED. Whole-document consistency review done: 1.2 aligned (issuer-led, Wibmo RBA), 2.1 consent conditions aligned to 3.2, 3.1 intro lists 3.1.5 to 3.1.7, open point 14 closed (approach confirmed), open point 16 became 13 (list now 1 to 13, no gaps). Log rows 01, 03, 17 aligned.
- 18 Dec 02:10: Deregistration structure agreed: 3.4.1 View passkeys (new View passkeys API, returns the card's registrations with device type, created date, this-device flag, can deregister), 3.4.2 Deregistering, 3.4.3 Network handling, 3.4.4 Result and disagreements; 3.5 Device change (3.5.1 bank-called deregistration merged here, 3.5.2 if bank does not deregister). Option B applied: status check no longer returns the registrations list; canManage renamed canView; Manage passkeys renamed View passkeys in PRD 3.1.1 and log row 01. SBIC owns the deregistration confirmation UI. New log item for View passkeys API and open point on device details still to add.
- 18 Dec 02:20: 3.4.1 View passkeys LOCKED and pushed; open point 14 (device details) added.
- 18 Dec 02:30: Log row 38 View Passkeys API added (By Flow too). Device details captured by registration script and stored by ACS (3.1.1 step 11, 3.4.1, open point 14).
- 18 Dec 02:40: Device details captured by the registration page script for all networks; SDK-supplied device name kept as a suggestion (open point 14, log row 38). 3.4.2 drafted, awaiting review.
- 18 Dec 02:50: 3.4.2 LOCKED and pushed. Found: Mastercard has no deregistration API; RuPay deregistration is per card (all devices) today, per-device is 'coming soon'; Visa Delete Passkey by UUID or all for PAN with reason code (tentative).
- 18 Dec 03:00: 3.4.3 LOCKED and pushed (ACS record decides; Wibmo-side invalidation on all networks). Open points 15 (Mastercard deregistration API integration) and 16 (RuPay single device removal) added.
- 18 Dec 03:10: 3.4.4 LOCKED and pushed; note on removed registrations added under 3.3.2. Section 3.4 complete. Starting 3.5 Device change.
- 18 Dec 03:30: 3.5 Device change LOCKED and pushed (3.5.1 events and SBIC record, 3.5.2 bank-called deregistration by card hash + device ID, 3.5.3 recovery). Callback events (Registered, Replaced, Deregistered) with event ID and timestamp; ACS retries; View passkeys API server to server for reconciliation. Open points 17 (SBIC to store/consume) and 18 (device ID stability) added. 2.1, 3.1.5, 3.1.7, 3.3.3, open point 8 updated. Log rows 09, 13, 18 pending wording approval.
- 18 Dec 03:40: Log rows 09, 13, 18, 38 updated (backup /tmp/pp/log_backup_m.xlsx).
- 18 Dec 03:50: Section 4 Requirements LOCKED and pushed (broad statements pointing to section 3; 4.4 interfaces included). Next: section 5 structure.
- 18 Dec 04:00: Section 5 structure agreed with new 5.4 Operations and passkey management (IVS Portal config screen, templates). Log row 21 tagged ADCB, SBIC; row 23 tagged SBIC.
- 18 Dec 04:20: Section 5 LOCKED and pushed (block-only, no controlled enablement, no entry-point control, separate block-passkey-use control via portal then API, SMS on/off per event). Open points 19, 20, 21 added. 1.2, 3.1.1, 4.1.1 aligned. Log updates for rows 19, 20, 22 and new row for block passkey use still to be shown. Next: section 6.
- 18 Dec 04:30: Section 6 LOCKED and pushed (6.2 transaction report marked yet to be finalized). Open points 22 to 25 added. Open points section renumbered to 7, references updated, table checked 1 to 25 with all cross-references correct. Next: section 8 ADCB callouts.
- 18 Dec 04:45: Section 8 ADCB callouts LOCKED and pushed (callout level; no pending-registration handling; Visa and Jaywan via Wibmo passkey solution; same-provider rule). Next: section 9 Appendix mapping log rows covered by the PRD.
- 18 Dec 05:00: Section 9 Appendix pushed. Log rows 19, 20, 22, 24 updated (backup /tmp/pp/log_backup_o.xlsx). All nine sections drafted; final read-through next.
- 18 Dec 05:30: PRD restructured: ADCB callouts now section 7, Open points section 8 (grouped by owner, renumbered 1 to 26), Appendix 9. 3.1 reordered (3.1.2 notification, 3.1.3 Visa, 3.1.4 Mastercard, 3.1.5 RuPay, 3.1.6 result, 3.1.7 disagree). 3.1.1 split with Status check reference. 2.1 shortened. Reading guide added. Open point 15 (values to be set) added; consent record added to 6.4. Pending: 4.5 Responsibilities, 4.6 Security and audit, 4.4.1 two APIs, 2.4 phase one wording (awaiting user answers). Backup /tmp/pp/PRD_backup_before_restructure.md
- 18 Dec 05:50: 4.4.1 two APIs added; 4.5 Security and audit added (no Responsibilities section, per user); phase-one wording removed in 5.1, 5.3, 5.5, open point 8 and log rows 20, 24 (portal now, API or risk rule later). 5.4 Editing bullet left pending (user asked for explanation).
- 18 Dec 06:10: Second full read-through. Small fixes: 1.1 wording (blocked cards), 3.1.2 diagram canView, log references normalised to log No. Proposed additions pending user: assumptions (Issuer SDK in app, device-bound app), card lifecycle open point, success measures.
