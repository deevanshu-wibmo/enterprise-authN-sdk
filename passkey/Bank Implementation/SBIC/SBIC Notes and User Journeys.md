# SBIC Passkey - Notes & User Journeys

Sources: SBIC Passkey Scope Discussion (4 Dec 2026), Shubham's notes, Recording notes, review discussion (11 Dec 2026).
Compared against: `../ADCB Passkey/user_journeys.md` and `../ADCB Passkey/notes.md`
Platform capabilities: `../../Passkey Enhancements.md`

**Status legend**: Confirmed = stated in the 4 Dec discussion, Shubham's notes, or confirmed in review. Assumed = added because the flow cannot work without it, not yet discussed. Open = needs a decision or external input.

---

# PART 1: NOTES

## 1.1 Design Decisions (Confirmed)

| Decision | Details |
|---|---|
| Schemes in scope | Visa, Mastercard, and RuPay (Wibmo in-house passkey), all inside the SBI Card app through the Issuer SDK. |
| App-only registration | Passkey is created only from the SBI Card app (standalone, or inline transaction handed over to the app). No in-transaction creation on the ACS page. |
| Single device (outcome, not a Wibmo rule) | Passkeys in general are not limited per card. For SBIC the passkey ends up on one device because registration is only possible from the bank app, and the app is device- and SIM-bound so it lives on one device at a time. Wibmo does not enforce a device cap. |
| Registration is independent of the transaction | Standalone and inline are two entry points into the same registration flow. |
| Passkey creation after OTP | In the inline flow, the passkey flow starts only after the transaction OTP is verified. Push notification is fired after OTP success. (Anand's recommendation; bank agreed.) |
| Card-level state drives consent | Driven by the consent eligibility checks in 1.6 (SBIC: device cap of 1 reached means no consent). If the card has no active passkey, consent is shown on an eligible transaction on any device. If the card has an active passkey, consent is not shown on any device or browser. Consent shows again only after the bank calls deregistration. |
| Declined consent | Consent is shown again on the next transaction. |
| No replace for SBIC | If the card already has an active passkey, creating another is blocked. Replace is not offered. A new passkey is possible only after the bank calls deregistration. |
| Pending registration counts toward the cap | A PENDING registration counts toward the device cap in check 1, so consent is suppressed while it is open. The request stays open for a timeout (value TBD). The bank handles what the customer sees if they open the link after the timeout. |
| Caller trust: server-to-server session | The bank backend creates the registration session server-to-server with ACS and hands the session reference to the SDK. This is how a not-yet-onboarded user's request is trusted. |
| Pending window starts at notification send | The pending request stays open for a configurable window (for example 5 or 10 minutes) that starts when ACS sends the request to notify the customer, because that is when the customer can start. After the window it closes. The bank handles what the customer sees if they act after it closes. |
| No resend | A resend of the notification is not offered currently. A second transaction on the same card while PENDING does not trigger another notification (consent stays suppressed because pending counts toward the cap). |
| Notification sending path | Push goes ACS backend, then bank backend, then Tridentity backend, which triggers the push to the bank app. SMS goes from Wibmo's own gateway. |
| Notification configuration on the IVS portal | A passkey configuration screen on the IVS portal captures how the bank wants ACS to trigger notifications (push, SMS, or both), together with other passkey settings such as device cap, inline vs. app entry points, and passkey validity. |
| Deregistration API for the bank | Wibmo keeps a deregistration API open to the bank. The bank should offer customers a way to remove the passkey in the SBI app. |
| Re-registration after deregistration is manual | After deregistration the customer re-registers by manually re-initiating registration, on the same or a new device. It is not automatic. |
| Custom consent text for non-app-device scenario | When consent is shown on a device that is not the app device (for example a laptop), a custom consent text states that the passkey will be created on the phone with the SBI app. To be captured as a passkey enhancement. |
| Bank-triggered deregistration | Wibmo does not detect uninstall, device switch, or SIM change. SBI tells Wibmo to deregister. |
| Registration is an API transaction | Passkey registration is not an NPA transaction. The DS server is not involved. |
| Card scope of a registration | A registration can cover a single card or all of the customer's cards. ACS supports both. |
| Bank calls the SDK; SDK does the rest | Bank app invokes the Issuer SDK. The SDK works through Tridentity to the ACS backend. |
| Single ACS API with provider routing | ACS decides which passkey provider to use. The bank and SDK do not choose (see 1.4). |
| Devices on authentication | Merchant transactions authenticate by passkey on the app device only; other devices and browser mismatches fall back to OTP. |
| Platform-level build | The design must be extensible to other banks (for example multi-device variants) and to future secondary ACS, kept as a pass-through layer. |

## 1.2 Clarifications Received

| Clarification | Details |
|---|---|
| Who knows which device holds the passkey | SBI knows it. The app's device and SIM binding is how SBI detects an uninstall, device switch, or SIM change, and then calls Wibmo to deregister. Wibmo does not detect these changes itself. |
| Why passkey when the issuer SDK exists | The bank's FRM team decided. Passkey identifies only the device, not the user; app-only registration lets SBI tie the passkey to a known user. The bank is incentivised by Visa and Mastercard to adopt passkeys. |
| Mastercard deregistration | One card at a time. No multi-card deregistration. |
| Visa | Visa uses an API-based registration (not NPA). Details due on the Monday (14 Dec) call. |
| Where the passkey is stored | On mobile the passkey goes to the OS keychain by default. Browser password manager storage appears mainly on desktop. To be validated. |
| Multi-card sharing | Mastercard allows several cards to share one Binding ID in a single registration (ADCB E2). |
| ADCB model | ADCB has no inline registration, so the transaction-time consent decision does not arise there. |

## 1.3 Open Items

| Item | Description | Status | Action |
|---|---|---|---|
| Pending registration timeout | Pending counts toward the cap and the window starts when the notification request is sent (decided). Open: window value to confirm with the bank. Between consent capture and notification send (for example under a delay) the card is PENDING (decided). Open: what starts the window in bank-triggered timing mode. | Partly resolved | Confirm with bank |
| Stuck card | Active passkey becomes unusable (missed uninstall, cleared browser data, lost device) and the bank never signals. Customer stays on OTP with no reset path. | Open | Define reset path; confirm if standalone re-registration can replace |
| Existing passkey at create | When registration is started and the card already has an active passkey. | **Resolved for SBIC: blocked, no replace.** | Create API returns a distinct reason code (already active). Replace is not part of SBIC. |
| Card state definition | Definition of NONE / PENDING / ACTIVE, transitions, and Pre-Check response. | Draft in Part 3 | Review |
| Device ID and browser ID capture | Is it needed at all given the overall passkey scope? If yes, captured by the SDK where possible, otherwise as part of the passkey registration flow itself. Purpose would be internal risk profiling and mapping the three scheme browser IDs to one user. | **Open, under consideration** | Decide need first, then capture point |
| Initiation trust | **Resolved**: bank backend creates the registration session server-to-server and hands the reference to the SDK. Open: session parameters, expiry, and how card identification is passed. | Resolved, details open | Define API contract |
| Card identification | How the card is identified to Wibmo (PAN, token, or reference). | Open | Define |
| What "user registration on SDK" means | Open question from the recording notes: what does registering a user on the issuer SDK involve, and what does onboarding the customer to the SDK at the end of registration do (the notes say it is for future authentication use cases)? | **Open** | Clarify with SDK team |
| System browser | In-app flow should use the system browser components, not a WebView, so later merchant flows in the default browser match. To verify with the SDK team: what the SDK uses today for loading ACS URLs; whether passkey creation works in a WebView; what ACS keys the browser check on (cookie, fingerprint, both); iOS component choice (ASWebAuthenticationSession vs SFSafariViewController); Visa's browser rule. | Open, recommend hard requirement | Confirm with SDK team |
| Browser mismatch | Passkey registered in Chrome, merchant flow in Edge: current direction is OTP fallback with no consent offered. Journey needs defining. | Open | See A2 |
| Bank app registered check | How will ACS know from the bank that the user has the bank app registered? If there is no app, there is no point in showing consent. Need to know whether this can be checked beforehand, before consent is shown. This also covers the case of consent given but no app installed (E1). The earlier unregistered-SDK-user case (R3) is discarded as not relevant. | **Open, ask the bank** | Ask SBI |
| Post-transaction context lifetime | **Resolved direction**: the context lives for the pending window (configurable, for example 5 or 10 minutes from notification send). After that the bank handles the customer message. Window value to confirm with the bank. | Resolved, value open | Confirm with bank |
| Desktop-initiated registration | Registration cannot start on desktop on its own; passkey creation is only from the app. For a desktop transaction, consent is shown and registration continues in the app (R4, closed). A custom consent text states that the passkey will live on the phone. | Closed | Custom consent text to be captured as a passkey enhancement |
| Inline notification trigger and channel | After OTP success, ACS asks the bank to notify the customer (timing: see next item). Channel is bank-configurable on the IVS portal: push, SMS, or both. Push goes ACS backend, bank backend, Tridentity; SMS from Wibmo's gateway. Flow of the configuration and fallback order still to be worked out. | Open | Work out flow |
| Notification timing vs transaction completion | The bank wants the notification after the transaction completes so that it does not affect the transaction success rate. ACS only sees up to authentication, not authorization, so it cannot know when the transaction is complete. Options: immediate after OTP success; fixed delay after authentication completes; bank-triggered (ACS tells the bank consent is captured, and the bank notifies when it knows the transaction is complete). Needs bank confirmation and should be configurable. | **Open, to discuss and confirm with bank** | Discuss; tracked as an enhancement point |
| Transaction fails after OTP success | Consent is independent of the transaction, so registration still proceeds. A notification after a failed payment may confuse the customer, and ACS cannot see authorization. | Open | Raise with SBI |
| Notification delivery failure or no token | ACS should be able to learn that the notification failed or could not be delivered. Without that, the card stays PENDING until the window closes. | Open | Call out to the bank |
| Pending registration discovery in the app | If the customer opens the app without tapping the push, the app needs to know a registration is waiting. This has to be handled by the bank; it is not clear that ACS can do anything. | Open | Call out to the bank |
| SDK reuse for the bank web portal | The SDK is the Issuer Application SDK consumed by the bank mobile app, not the bank web portal today. Open: should the web portal use a different path (bank backend calls the ACS registration API and redirects to the ACS URL), or a web variant of the SDK? Backend pieces (single registration API, provider routing, consent eligibility) are shared either way. | Open | Decide; see net-banking row in Passkey Enhancements |
| Registration entry points per bank | Which entry points a bank allows: app only, inline on the ACS page, or both. ADCB: app only. SBIC: app only (inline hands over to the app). A future bank may allow inline creation on the ACS page. Also to be solutioned: how ACS identifies where a registration request is coming from (app SDK, inline ACS page, web portal). Not documented before. | Open | Capture as bank-level configuration (see 1.6) and solution origin identification |
| Consent eligibility policy per bank | Consent decision uses three checks (device cap, card block, device already has passkey). Not documented before. | Draft in 1.6 | Review |
| Visa API and storage behaviour | Registration API details, deregistration, and whether the browser password manager can store the passkey. | Pending Monday call | Call with Visa |
| Server callback / status to bank | Whether the bank needs a server-side callback with the Binding ID, in addition to the SDK return. | Open (needs to be built if required) | Tracked in Passkey Enhancements |
| Card reissue / renewal | Effect on passkey state is not discussed. | Open | Raise with bank |
| Concurrent consents on same card | First to complete wins, second rejected. Same race as ADCB. | Open | Align with ADCB concurrent registration handling |
| ACS vs scheme state drift | Reconciliation when ACS says active but the scheme binding is gone, or the reverse. | Open | Define |
| Lost device | Not discussed for SBIC. A lost device still holds the passkey; the bank can deregister but app-based detection does not cover it. | Gap | Confirm scope |
| Passkey visibility and expiry/webhooks | Visibility APIs and expiry-based lifecycle were not discussed for SBIC. | Not discussed | Confirm scope |

## 1.4 Provider Routing Rule (ACS decides)

There are three passkey solutions: Visa passkey, Mastercard passkey, and Wibmo passkey.
- The Mastercard passkey handles Mastercard cards. The Visa passkey handles Visa cards.
- The Wibmo passkey can handle all cards.
- **Preference order**: if the bank has opted in for a network, cards of that network go to that network's passkey. Anything outside the opted-in networks goes to the Wibmo passkey.
- **Validation in the create API**: all cards in one request must resolve to the same provider. Otherwise the request is rejected, because the registration URL differs per provider.

Examples (bank opted in for Mastercard and Wibmo passkey, for example ADCB):
- Mastercard + Visa request: rejected (different providers).
- Visa + other-network cards (for example JCB; dictated as "J1", to confirm) request: accepted and handled by the Wibmo passkey.

This single ACS API and validation applies to both ADCB and SBIC. The bank does not route.

## 1.5 Platform Dependencies (Tracked in Passkey Enhancements)

| Capability | Reason | Status |
|---|---|---|
| Network-Agnostic Registration API with Provider Routing | Single ACS API, ACS decides provider, rejects mixed-provider requests (1.4). | Added to tracker |
| Inline Consent Eligibility Check | Three checks in the ACS inline flow decide whether the consent box is shown (1.6, Part 3). | Added to tracker |
| SDK-Initiated Registration (Bank App - SDK - Tridentity - ACS Backend) | Entry path for SBIC. | Added to tracker |
| Registration Result Delivery to Bank (callback and status) | Bank may need Binding ID and status. | Added to tracker |
| Registration Request API - Built-In Validation Enforcement | Existing row; SBIC adds provider validation, and an active passkey blocks creation (no replace). | Noted on existing row; block wording pending confirmation |
| Device Cap Configuration | Not needed as a device cap for SBIC. Optionally enforce max 1 passkey per card on the Wibmo side as a safety net. | Noted on existing row |
| Card-Level Passkey Authorization | Existing row (bank enable/disable per card). Not the same as card passkey state. | Existing |

---

## 1.6 Consent Eligibility Decision (Draft, not previously documented)

Before inline consent is shown (and before the bank shows "Register for passkey"), ACS evaluates three checks. Consent is shown only if all pass:

| # | Check | Question | SBIC behaviour |
|---|---|---|---|
| 1 | Device cap | Does the bank allow more passkeys on this card? Is it within the device cap? | Cap is 1. Fails once the card has an active passkey, which is how "no consent while a passkey is active" follows. A PENDING registration counts toward the cap (decided), with a timeout. |
| 2 | Card block | Has the bank blocked passkey generation on this card? | Maps to Card-Level Passkey Authorization (bank-level setting). |
| 3 | Device already has a passkey | Is a passkey already present on the device where the registration will happen? | New use case to think through. For SBIC the registration device is the app device, not the transaction device, so this cannot be evaluated at consent time and reduces to check 1. For a bank that allows inline creation on the ACS page, the registration device is the transaction device and needs a device or browser identity at consent time. |

Each failed check returns its own reason code (feeds the error taxonomy). The same validation logic serves ACS (consent decision), the Pre-Check API (bank), and the create API.

**What is new**: until now these checks applied only in the app (before showing the register option) and at the registration request. They now also have to run in the inline transaction flow, on the ACS page, to decide whether the passkey consent box is shown. This is a new evaluation point in the authentication path.

**Considerations for the inline evaluation point**
- It runs during a live transaction, so it must be fast and must not delay or break the OTP flow.
- If the check fails or is unavailable, the safe behaviour is to not show consent (fail closed); the transaction continues unaffected.
- Checks 1 and 2 use Wibmo-held data (cap, card block, card passkey state), so no bank call is needed. Check 3 needs a device or browser identity from the transaction browser.
- It must use the same shared validation as the Pre-Check and create APIs, so the three entry points cannot drift.

**Bank-level configuration this implies**
- Device cap (SBIC: 1).
- Card-level block (per card).
- Registration entry points allowed: app only, inline on the ACS page, or both. ADCB: app only. SBIC: app only (inline hands over to the app).

---

## 1.7 Browser Consistency

**Call-out to the SDK team.** At registration ACS drops a browser identifier. At the merchant, ACS checks the checkout browser against it; a match offers the passkey, a mismatch falls back to OTP. Mastercard also requires the in-app browser to be of the same type. The browser used in the in-app registration flow therefore decides whether the check can pass. For SBIC the SDK opens the ACS URL in the in-app browser, so the SDK team owns this choice. Related open items: System browser, Browser mismatch.

**Expected outcomes (not yet verified)**

| Registration in | Merchant checkout in | Likely result |
|---|---|---|
| Chrome Custom Tab | Chrome | Match, passkey offered |
| WebView | Chrome or Safari | Mismatch, OTP |
| Chrome Custom Tab | Edge or Samsung browser | Mismatch, OTP (Chrome vs Edge case) |
| ASWebAuthenticationSession | Safari | Match |
| SFSafariViewController | Safari | Probably mismatch (does not share cookies with Safari since iOS 11) |
| Any | Merchant app's in-app browser | Mismatch, outside our control |

**To verify**
1. Which browser component is used today for loading ACS URLs in the in-app flow.
2. Whether passkey creation works in a WebView.
3. What ACS keys the browser check on: cookie, fingerprint, or both.
4. Which iOS component to use (ASWebAuthenticationSession vs. SFSafariViewController).
5. Whether Visa has the same same-browser rule.

---

# PART 2: USER JOURNEYS

## 2.1 Journey Index (planned)

| ID | Journey | Status |
|---|---|---|
| R1 | Standalone registration (SBIC) | Drafted below |
| R2 | Inline post-transaction registration | Closed |
| R3 | Inline, user not onboarded to issuer SDK | Discarded, not relevant (replaced by the bank app registered check) |
| R4 | Desktop transaction, passkey created on app device | Closed |
| R5 | Post-transaction context lifetime in bank app | Drafted (value open) |
| C1 | Consent suppressed while card has active passkey | Confirmed |
| C2 | Consent after bank-triggered deregistration | Confirmed |
| C3 | Consent declined (shown again next transaction) | Confirmed |
| A1 | Passkey authentication, same browser type | Not started |
| A2 | Browser mismatch, OTP fallback | Not started |
| L1 | Uninstall / reinstall | Drafted |
| L2 | Device switch / SIM change | Not started |
| L3 | Customer-initiated deregistration in SBI app | Drafted |
| E1 | Consent given but app not installed | Open (see bank app registered check) |
| E2 | Visa registration path (API-based, no DS involvement) | Pending Monday call |
| E3 | Internal browser-ID stitching for FRM | Under consideration (see open item) |

## R1: Standalone Registration (SBIC)

**Status**: Drafted for review

**Description**: Customer logged into the SBI Card app opens a card page, taps "Register for passkey", and the Issuer SDK handles the rest through Tridentity and the ACS backend, with the network registering the passkey on the app's device. Registration can cover a single card or all of the customer's cards.

**Journey Steps**:

| Step | Actor | Action | Key Details | Status |
|---|---|---|---|---|
| 0 | Customer | Logs into the SBI Card app | App is device- and SIM-bound, so SBI knows the user. | Confirmed |
| 1 | Customer | Opens the card page and taps "Register for passkey" | Page owned by the bank. Per card or all cards; ACS supports both. | Confirmed |
| 2 | Bank Backend / Bank App | Bank backend creates the registration session server-to-server with ACS; the app passes the session reference to the Issuer SDK | Bank calls the SDK; the SDK does the rest. Server-to-server session creation is how the call is trusted. | Confirmed |
| 3 | SDK / Tridentity / ACS Backend | SDK calls Tridentity, which calls the ACS backend; ACS returns the registration URL | Chain: SDK - Tridentity - ACS Backend. API transaction, no DS involvement. | Confirmed |
| 4 | ACS Backend | Checks card passkey state and resolves the provider | If an active passkey exists: blocked (no replace for SBIC). Provider per 1.4; mixed-provider cards rejected. | Assumed, Open |
| 5 | SDK | Opens the ACS URL in the in-app browser | Should be the system browser (Open). | Confirmed, type Open |
| 6 | ACS | Redirects to the provider's registration flow | MC: 302 temporary redirect to the Mastercard URL, then callback to ACS; later flows use an iframe. Visa: pending. RuPay or others: Wibmo passkey. | Confirmed, Visa Open |
| 7 | Customer | Registers on the provider's domain | Consent screen, device biometric, passkey created on the device. | Confirmed |
| 8 | Provider | Returns control to ACS and shares the identifier | Binding ID for Mastercard. Visa and Wibmo identifiers unknown. | Confirmed for MC |
| 9 | ACS Backend | Validates and records card state | MC mechanics reuse ADCB A1 steps 10-12. Device ID and browser ID capture is an open item. | Assumed |
| 10 | ACS | Returns control to the SDK | | Confirmed |
| 11 | SDK | Onboards the customer to the SDK for future authentication; confirms to the bank | New compared to ADCB. | Confirmed |
| 12 | Bank App | Shows the successful registration page | Bank owned. | Confirmed |

**Base Requirements**:

| Requirement | Description | Status |
|---|---|---|
| SDK-Initiated Registration | Bank backend creates the session server-to-server and hands the reference to the SDK; SDK - Tridentity - ACS Backend path then returns the registration URL. Defines parameters, session expiry, and card identification. | Open (trust approach decided) |
| Card Identification | PAN vs. token vs. reference. | Open |
| Single ACS API with Provider Routing | ACS decides provider (1.4); create API rejects requests whose cards resolve to different providers. | Tracked in Passkey Enhancements |
| Card Passkey State | NONE / PENDING / ACTIVE per card (Part 3); pre-check returns this state. | Tracked in Passkey Enhancements |
| Existing Passkey on Card | Blocked with a distinct reason code in the create API validation. No replace for SBIC. | Resolved |
| Multi-Card Registration | Single or all cards supported by ACS, subject to same-provider rule. Mastercard shares one Binding ID across cards. Visa and Wibmo passkey multi-card support unknown. | Open (Visa, Wibmo) |
| Device ID / Browser ID Capture | Needed or not; SDK if possible, else part of the registration flow. | Open, under consideration |
| System Browser Requirement | Prefer system browser components over WebView. | Open, recommend hard requirement |
| Result Delivery to Bank | SDK return, plus a server callback and status API with the Binding ID if the bank needs it. Reliability and retry apply to the callback. | Tracked in Passkey Enhancements |
| SDK Onboarding on Completion | Customer onboarded to the SDK as part of the result. | Confirmed, details Open |
| Audit Info | Required for ADCB registration; same expectation for SBIC. | Open |
| Interruption / Pending State | Customer closes the flow mid-registration. Card state, timeout, retry. Reuse ADCB A2/A8. | **Open** |

### Delta vs ADCB A1

| Area | ADCB A1 | SBIC R1 | Delta |
|---|---|---|---|
| Who calls Wibmo | Bank backend calls the registration API (card number, callbackURL) | Bank backend creates the session server-to-server; the app passes the reference to the SDK; SDK - Tridentity - ACS Backend | Smaller delta than first thought; session parameters and card identification to define |
| Network / provider routing | ACS decides via a single API (correction: not the bank). Create API rejects mixed-provider requests. ADCB has Mastercard + Wibmo passkey opted in. | Same single API and rule. Bank opts in for Visa, Mastercard, and Wibmo passkey. | Same capability; ADCB doc A1 step 2 and A6 describe bank-side routing and should be aligned |
| Schemes | Mastercard (plus Wibmo passkey for others) | Mastercard, Visa, RuPay | Visa unknown until Monday |
| Eligibility check | Pre-Check: device cap, already registered on device, card authorization | Card passkey state (Part 3) | Pre-Check semantics extended |
| Device cap | Per-bank device cap | Not a Wibmo cap; single device comes from app binding. Optional max 1 per card safety net. | Config differs |
| Device identity | Wibmo tracks Binding ID per device | Device and browser ID capture under consideration | Open |
| Browser | Custom Chrome Tabs / ASWebAuthenticationSession / SafariViewController | "In-app browser" | Confirm system browser |
| Result delivery | Server-to-server Bank Callback URL | SDK return; server callback if needed | Not yet defined |
| Post-registration | Passkey active | Also onboarded to the SDK | New |
| Card scope | Multiple Mastercard cards can share one Binding ID | Single or all cards (ACS supports both) | Visa and Wibmo multi-card unknown |
| Interruption / failure | A2, A8 | Same | Reuse; define pending state |
| Audit info | Required | Not discussed | Reuse |
| Mastercard mechanics | Sessions, Bind, PoA | Same | Reuse A1 steps 5-11 |

## R2: Inline Post-Transaction Registration

**Status**: Closed

**Description**: During a transaction the customer consents on the ACS page; registration is completed in the SBI app after a notification. Registration and transaction are independent.

| Step | Actor | Action | Key Details | Status |
|---|---|---|---|---|
| 1 | ACS | Evaluates the three consent eligibility checks and shows the consent box if all pass | Checks in 1.6. Custom consent text applies when the transaction device is not the app device. | Confirmed |
| 2 | Customer | Ticks consent and enters the transaction OTP | Passkey flow starts only after OTP is verified. | Confirmed |
| 3 | ACS | On OTP success, records the consent, creates the pending session, and sets the card to PENDING | Record: timestamp, card, transaction ID, consent text version. | Confirmed |
| 4 | ACS | Completes authentication; the merchant shows the result on its own track | Transaction and registration are independent. | Confirmed |
| 5 | ACS / Bank / Tridentity | ACS sends the request to notify the customer; the pending window timer starts at this point | Channel: push, SMS, or both (bank-configured on the IVS portal). Push: ACS backend, bank backend, Tridentity. SMS: Wibmo's gateway. Carries the session reference. | Confirmed, timing Open |
| 6 | Customer | Opens the app (from the notification or on their own) | How the app finds the pending registration is handled by the bank. | Open (bank) |
| 7 | Bank App | Calls the SDK with the session reference; R1 steps follow | | Confirmed |
| 8 | ACS | On provider confirmation the card goes from PENDING to ACTIVE | | Confirmed |
| 9 | Bank App | If the customer acts after the window closes, the bank shows its own message | | Confirmed |

**Open points**
- Notification timing relative to transaction completion (immediate, delay, or bank-triggered), needs bank confirmation.
- Notification delivery failure or no token: ACS should be able to learn about it; call out to the bank.
- Transaction fails after OTP success: raise with SBI.
- Whether the bank app is registered for the user: ask the bank (see open items).
- No resend is offered.

## R4: Desktop Transaction, Passkey Created on the App Device

**Status**: Closed

- The customer transacts on a device that is not the app device (for example a laptop). Consent shows because the card has no active passkey.
- Consent and OTP happen on that device; the passkey is not created there. The notification takes the customer to the app on their phone, and registration completes there (R2 steps 5 to 8).
- Registration cannot start from desktop on its own; creation is only from the app.
- A custom consent text states that the passkey will be created on the phone with the SBI app, not the device in use. To be captured as a passkey enhancement.

## R5: Post-Transaction Context Lifetime in the Bank App

**Status**: Drafted, value open

- The pending registration context is available for the pending window, a configurable value (for example 5 or 10 minutes) that starts when the notification request is sent.
- After the window closes the request is closed. If the customer opens the link or acts after that, the bank decides what to show.
- Open: window value to confirm with the bank.

## C1: Consent Suppressed While the Card Has an Active Passkey

**Status**: Confirmed

- If the card is ACTIVE, check 1 (device cap) fails, so the consent box is not shown.
- The transaction continues on the normal path: passkey authentication if the browser matches (A1), or OTP (A2).
- Applies on any device, including one that has no passkey.

## C2: Consent After Bank-Triggered Deregistration

**Status**: Confirmed

- The bank calls deregistration and the card goes from ACTIVE to NONE.
- Consent shows again on the next eligible transaction.

## C3: Consent Declined

**Status**: Confirmed

- Consent is shown again on the next eligible transaction. A decline does not suppress it.

## L1: Uninstall or Reinstall

**Status**: Drafted

1. The customer uninstalls the SBI app. SBI detects it at the next login on the reinstalled or new device (app device and SIM binding).
2. SBI calls Wibmo's deregistration. The card goes from ACTIVE to NONE.
3. Consent shows again on the next eligible transaction. After deregistration the customer re-registers by manually re-initiating registration, on the same or a new device. It is not automatic.

Open: the passkey may remain in the phone's keychain after uninstall; confirm with each scheme that deregistration at the provider disables it. Also the time between uninstall and SBI detecting it.

## L3: Customer-Initiated Deregistration in the SBI App

**Status**: Drafted

- Wibmo keeps a deregistration API open to the bank. The bank should offer customers a way to remove the passkey in the SBI app.
- The customer removes the passkey, SBI calls the API, and the card goes from ACTIVE to NONE.
- Mastercard deregisters one card at a time; Visa to be confirmed.

## E1: Consent Given but No App Installed

**Status**: Open

- If the customer consents but has no app, there is nothing to complete registration in.
- Need to know whether the bank can tell ACS beforehand that the user has the bank app registered, so consent is not shown to a customer without the app. See the bank app registered check in the open items.


---

# PART 3: CONSENT ELIGIBILITY AND CARD PASSKEY STATE (DRAFT FOR REVIEW)

The consent decision is defined by the three checks in 1.6. The card state below is a derived view used for tracking; it is not a separate input to the decision.

**States**

| State | Meaning | Consent shown? |
|---|---|---|
| NONE | No active or pending passkey (never registered, deregistered, or failed registration) | Yes if checks 1-3 pass |
| PENDING | Registration started or consent given but not completed | No: counts toward the cap, so consent is suppressed until completion or timeout |
| ACTIVE | Passkey registered and bound by the provider | No (SBIC cap of 1 reached) |

**Transitions**

| From | Event | To |
|---|---|---|
| NONE | Standalone registration started, or inline consent + OTP verified | PENDING |
| PENDING | Provider confirms registration (Binding ID or equivalent) | ACTIVE |
| PENDING | Pending window closes (starts at notification send), abandonment, or failure | NONE |
| ACTIVE | Bank calls deregistration | NONE |

**Pre-Check response (proposed fields)**: card reference, result of each of the three checks, resolved provider, registration allowed (boolean), reason code (for example already active, pending, card blocked, cap reached, mixed provider).

**Under discussion**: pending timeout value (pending counts toward the cap, decided), stuck-card reset path, ACS vs provider state drift, and whether ACTIVE is set before or after SDK onboarding.

---

# PART 4: CONSENT GAPS

| # | Gap | Status |
|---|---|---|
| 1 | Stuck card: passkey unusable and bank never signals | Open |
| 2 | Pending state: consent and OTP done but app never opened | **Open** (added to R2 and R5) |
| 3 | Decline: consent shown again on next transaction | **Resolved: shown again** |
| 4 | Launch: all existing cards start NONE; consent shows to everyone including desktop users. Copy must state the passkey lives on the app's device. | Open |
| 5 | Card reissue / renewal | Open |
| 6 | Concurrent consents on the same card | Open |
| 7 | Drift between ACS and provider state | Open |
