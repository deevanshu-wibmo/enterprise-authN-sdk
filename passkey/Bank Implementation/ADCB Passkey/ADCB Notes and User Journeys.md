# ADCB Passkey - Notes & User Journeys

Combined from the earlier `notes.md` and `user_journeys.md`.

---

# PART 1: NOTES

## Design Decisions (Confirmed with Bank)

| Decision | Details |
|---|---|
| Inline Registration | No inline registration for ADCB. Registration only happens via dedicated app entry point, never mid-transaction. |
| No Passkey Mention for Unregistered Customers | Customers who haven't registered for passkeys see only SecurePass at checkout; no passkey registration prompt. |

---

## Wibmo Recommendations (Not Yet Aligned with Bank)

| Recommendation | Details | Rationale |
|---|---|---|
| Registration Network Pattern | One network at a time (Mastercard OR Issuer/ACS per flow). Avoid mixing schemes in one flow. | Mixing schemes forces 2 separate registration processes = poor UX. Bank owns final UI design; Wibmo highlights the tradeoff. |

---

## Clarifications Received

| Clarification | Details |
|---|---|
| Multi-Device Instances | Customer runs ADCB app on multiple physical devices at once (bank-confirmed). Each device registers independently with its own Binding ID — already covered by FSD 5.3. No fixed device count ceiling from bank yet. |
| New-Device Re-Registration Nudges | Bank will call Wibmo APIs for nudging. Future discussion point: Ensure Wibmo passkey capabilities support this. |
| Caller trust on the registration API | The registration session is created server-to-server by the bank backend with Wibmo, and the app is given only a session reference. This is how Wibmo trusts that a registration request is legitimate. Added 11 Dec; the same approach applies to the SBIC SDK path. Parameters and session expiry TBD. |
| Provider routing | ACS decides which passkey provider handles a registration request through a single API; the bank does not route. ADCB has Mastercard and the Wibmo passkey opted in. The create API rejects a request whose cards resolve to different providers (for example Mastercard + Visa); Visa + other-network cards is accepted and handled by the Wibmo passkey. Added 11 Dec; the A1 and A6 descriptions of bank-side routing in Part 2 predate this. |

---

## Open Items for ADCB

| Item | Description | Status | Action |
|---|---|---|---|
| Blocked Re-Registration UX | What does customer see attempting to register on a device that already has a Binding ID? Silent blocking vs. explicit message. | Open | Confirm with bank |
| Per-Device Deregistration Scope | FSD 8.1 passes a specific Binding ID during deregistration, which suggests only that device's binding is affected. This is **not yet confirmed** — need to verify with Mastercard/bank whether the dereg call truly isolates just that Binding ID, or has broader impact on other bindings for the same card. | Open | Confirm with Mastercard/bank |
| Registration Interrupted Mid-Flow | Customer closes browser/app after Mastercard session starts (steps 4-8 of registration) but before binding completes. What is the state recovery? | Open | Clarify with bank/Mastercard |
| No Eligible Cards for Passkey | If customer opens passkey feature but has no Mastercard-eligible cards. Does feature appear as empty state, or hidden entirely? | Open | Confirm with bank |
| De-Register All Bindings (Multi-Device) | If a card has 3 devices with active bindings, does customer deregister all at once (batch) or repeat action per device? | Open | **Resolution path identified**: tracked in Passkey Enhancements as "Batch/Multi-Device Deregistration API" — extension of Device-Specific Deregistration allowing multiple Binding IDs in one call. |
| Stale/Reused ACS Session URL | If customer reopens a bookmarked or cached Wibmo ACS URL from a previous registration, is session validated? Security implications? | Open | Confirm with Wibmo/Mastercard |
| Device Cap Hit (Registration Beyond Limit) | Customer attempts registration when card has already hit bank's configured device cap. | Open | **Dependent on Device Cap Validation API** (tracked in Passkey Enhancements). UX decision (hard block vs. deregister-first prompt) still owned by bank. |
| Registration API caller trust | Define session creation parameters, session expiry, and how the card is identified when the bank backend creates the registration session server-to-server. | Open | Define API contract with bank |

---

## Platform Dependencies (Tracked in Passkey Enhancements)

| Capability | Reason | Status |
|---|---|---|
| Device Cap Configuration | Wibmo needs to allow bank to set max devices per card for passkeys. | Proposed |
| Device Cap Validation API | Before showing registration, bank queries Wibmo to check if card is under device limit. | Proposed |
| Bank Portal - Passkey/Device Visibility | View all registered passkeys + device details per card. | Proposed |
| Bank Portal - Device-Specific Deregistration | Remove a specific device's binding (not all at once). | Proposed |
| Lost/Compromised Device Deregistration | Bank can deregister without customer accessing the lost device. | Proposed |
| Multi-Device Nudge Capability | Bank calls Wibmo APIs to trigger re-registration nudges on new devices. | Proposed |

---

## Notes for Future Discussions

- Wibmo recommendation on one-network-at-a-time registration pattern to be presented to bank for alignment.
- Multi-device management and nudge mechanics depend on completing device visibility APIs first.
-

---

## Browser Consistency

**Call-out to the SDK team and the ADCB app team.** At registration ACS drops a browser identifier. At the merchant, ACS checks the checkout browser against it; a match offers the passkey, a mismatch falls back to OTP. Mastercard also requires the in-app browser to be of the same type. The browser used in the in-app registration flow therefore decides whether the check can pass. For ADCB the bank app opens the in-app browser (A1 step 4 lists Custom Chrome Tabs on Android and ASWebAuthenticationSession or SafariViewController on iOS), so the bank app team owns the choice. SafariViewController is the risky option on iOS.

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

# PART 2: USER JOURNEYS & DEVELOPMENT REQUIREMENTS

## A. REGISTRATION JOURNEYS

### A1: Mastercard Passkey Registration - Happy Path

**Status**: Covered in FSD (section 4.1)

**Description**: Customer selects Mastercard card(s), registers passkey via app, completes device biometric, binding created.

**Journey Steps**:

| Step | Actor | Action | Key Details |
|---|---|---|---|
| 1 | Customer | Selects "Create Passkey for Mastercard" in ADCB app | Entry point to the registration flow |
| 2 | Customer / ADCB App | Selects one or more eligible Mastercard cards | Bank controls card selection UI; routes Mastercard cards to this flow, non-Mastercard to Issuer/ACS path; prevents network overlap |
| 3 | ADCB App / ADCB Backend | Calls Wibmo registration API | Parameters: card number, callbackURL, (other TBD); receives Wibmo registration URL in response |
| 4 | ADCB App | Opens in-app browser and loads Wibmo ACS URL | Browser type: Custom Chrome Tabs (Android) / ASWebAuthenticationSession or SafariViewController (iOS) |
| 5 | Wibmo Backend | Calls Mastercard Sessions API to create registration session | For the selected card(s); receives session response from Mastercard |
| 6 | Mastercard / Wibmo | Opens Mastercard registration experience | Wibmo displays Mastercard UI to customer; shows registration information |
| 7 | Customer | Reviews registration information and proceeds | Customer consents to passkey creation |
| 8 | Customer / Device | Authenticates using biometric, PIN, or device unlock | Device-native authentication method; passkey is created on the device by Mastercard |
| 9 | Mastercard | Creates passkey and redirects back to Wibmo | Returns: registration result + Proof of Authentication (PoA) to Wibmo |
| 10 | Wibmo Backend | Validates Proof of Authentication | Confirms authenticity of passkey creation on device |
| 11 | Wibmo Backend | Calls Mastercard Authenticators (Bind) API | Binds passkey to selected cards; receives common Binding ID for all cards in this session |
| 12 | Wibmo Backend | Updates registration status | Records: customer reference, card references, Binding ID, registration timestamp |
| 13 | Wibmo Backend | Sends registration result + control to ADCB app | Via Bank Callback URL (securely); includes: binding ID, status, card details |
| 14 | ADCB App | Receives callback result and displays message | Customer sees success confirmation |
| 15 | Customer | Informed: "Mastercard payment passkey has been created and is available for future authentication" | Passkey is now active for transactions |

**Base Requirements** (to be detailed):

| Requirement | Description | Status |
|---|---|---|
| Registration Eligibility Pre-Check | Bank decides whether to show "Create Passkey" option. Wibmo must expose an API covering: (1) is a passkey already generated for this card on this device? (2) can more passkeys be created for this card on this device, based on device count/cap? (3) is passkey creation authorized for this card — beyond BIN-level enablement (card-level blocking capability not confirmed to exist on platform today). | Open — tracked as platform capability in Passkey Enhancements |
| Concurrent Registration Conflict (Same Card, Multiple Devices) | What happens if two registration attempts occur at the same time for the same card on two different devices? Race condition on Binding ID creation needs definition. Also tracked in Passkey Enhancements as a cross-project capability. | Open |
| Partial Failure Recovery (PoA Valid, Bind API Fails) | If PoA validation succeeds (step 10) but the Mastercard Bind API call fails (step 11), what is the recovery state? Is the device-level passkey orphaned (created but never bound/usable)? Does Wibmo retry the Bind call, or must the customer redo registration entirely? | Parked — for future discussion |
| Data Retention / Masking Policy (Card Number at Wibmo) | Once Wibmo stores registration status with card references (step 12), what is the retention and masking policy for the card number shared by the bank? Ties to the existing FSD "Bank Clarification" on sharing card numbers with Wibmo/Mastercard. | Parked — for future discussion |
| Callback Reliability (Bank Callback URL) | What is the retry/timeout behavior if Wibmo calls the Bank Callback URL (step 13) and ADCB's endpoint is down or slow? Is there a dead-letter/retry queue, or is the registration considered lost from the bank's side even though Wibmo completed it? | Open |
| Audit Trail for Registration | FSD's de-registration flow requires `auditInfo` as a parameter (section 8.1). Registration currently has no equivalent. **Confirmed as required** — registration must also carry audit info for compliance/traceability. Parameters to be defined. | **Required — confirmed** |
| Caller Trust (Step 3) | The bank backend creates the registration session server-to-server with Wibmo and gives the app only a session reference, so Wibmo can trust that the request is legitimate. Same approach as the SBIC SDK path. | Open — API contract to define |
| **[ACTION ITEM]** Wibmo Registration API Parameters (Step 3) | Define the full parameter list for the Wibmo registration API call. FSD says "card number, callbackURL etc." — the "etc." is undefined. Need to confirm: what other parameters are required/optional? | **Open — Waiting for clarification** |
| **[ACTION ITEM]** Mastercard API Review (Steps 4-11) | Full review of Mastercard APIs: Sessions API (session creation, response format), Bind API (binding passkey, Binding ID format), PoA format (Proof of Authentication validation). | **Open — Needs MC API documentation** |
| **[ACTION ITEM]** Bank Callback Response Data (Step 13) | Define the exact payload/data structure that Wibmo sends back to the bank via the Bank Callback URL. What all data does the bank need to store/process? | **Open — Needs confirmation** |

---

### A2: Mastercard Passkey Registration - Failure Flow

**Status**: Covered in FSD (section 4.2)

**Description**: Registration fails (customer inaction, auth method unavailable, Mastercard API error). Customer sees error + retry option.

---

### A3: Registration Blocked - Already Registered on Device

**Status**: Design pattern resolved — implementation details open

**Description**: Customer attempts registration on a device that already has a Binding ID for that card. What UX does bank show? (Silent block / explicit message / "already registered" screen?)

**Resolved Design Pattern**: Dual-layer validation —
1. Bank may proactively call the Registration Eligibility Pre-Check API before showing "Create Passkey" option.
2. If bank invokes the actual Registration Request API without checking first, ACS must perform this validation internally at the initial call and respond with a relevant error message/code.

**Still Open**:
- Exact error code/message taxonomy ACS returns for this block reason (needs to be distinct from device-cap and authorization-disabled errors).
- Pre-Check API and Registration Request API validation logic must share a single source of truth to avoid drift between the two entry points.
- Recommendation to bank: pre-check should still be the primary path — server-side enforcement at the registration call is a safety net, not a UX substitute (blocking mid-flow after card selection is a worse experience than blocking at entry).

---

### A4: Registration Blocked - Device Cap Hit

**Status**: Design pattern resolved — implementation details open

**Description**: Customer attempts registration but card already has passkeys on max number of devices (bank's configured limit). Bank shows options: deregister existing device first, or block entirely?

**Resolved Design Pattern**: Same dual-layer validation as A3 —
1. Bank may proactively call the Registration Eligibility Pre-Check API.
2. If skipped, ACS validates device cap at the Registration Request API call itself and returns an error.

**Still Open**:
- Error code taxonomy (see A3).
- UX decision of whether bank offers "deregister existing device first" as a recovery path, or blocks entirely — still owned by bank.
- Race condition: cap check at pre-check time vs. actual registration time (ties to Concurrent Registration Conflict Handling item).

---

### A5: Re-Registration on New Device

**Status**: Open

**Description**: Customer gets new phone, tries to register passkey again. How is customer nudged/aware? What is the flow?

---

### A6: Issuer/ACS Passkey Registration

**Status**: Out of Scope (focus is Mastercard; Issuer path is simpler)

**Description**: For Visa/Rupay cards, registration via Issuer/ACS path. (Note: separate from Mastercard, no common registration per FSD 5.1).

---

### A7: Decline Registration Explicitly

**Status**: Implicit

**Description**: Customer opens registration but decides not to. Normal exit, no error.

---

### A8: Registration Interrupted Mid-Flow

**Status**: Open

**Description**: Customer closes browser/app after Mastercard session starts (steps 4-8 of FSD 4.1) but before binding completes. What is the state recovery?

---

### A9: No Eligible Cards for Passkey

**Status**: Bank's decision — not a Wibmo/ACS call

**Description**: Customer opens passkey feature but has no Mastercard-eligible cards. Does feature appear as empty state, or hidden entirely? Confirmed: this is entirely a bank-owned UX decision, not something Wibmo dictates or needs to build for.

---

## B. AUTHENTICATION JOURNEYS

### B1: Passkey Authentication - Happy Path

**Status**: Covered in FSD (section 6)

**Description**: Customer at e-commerce checkout with registered passkey. ACS offers Passkey or Bank App auth. Customer chooses Passkey, authenticates with biometric, transaction completes.

---

### B2: Passkey Authentication - Fallback (Customer Cancels)

**Status**: Covered in FSD (section 7)

**Description**: Customer chooses Passkey, but then cancels mid-authentication. Falls back to ADCB SecurePass. Transaction proceeds via app.

---

### B3: Passkey Authentication - Fallback (Timeout/Error)

**Status**: Covered in FSD (section 7)

**Description**: Mastercard passkey flow times out or returns error. Falls back to ADCB SecurePass.

---

### B4: Passkey Authentication - Browser Closed

**Status**: Partial (FSD 7, note 2: "transaction will not go through" — but no recovery journey)

**Description**: Customer closes browser during passkey authentication. What happens to transaction?

---

### B5: Unregistered Customer at Checkout

**Status**: Implicit (covered by "no inline registration")

**Description**: Customer reaches checkout, has never registered for passkey. Only SecurePass shown; zero passkey mention.

---

### B6: First-Time Passkey Prompt at Transaction

**Status**: Out of Scope (ADCB has no inline registration)

**Description**: (If inline registration were supported) customer sees "Register now?" during checkout.

---

## C. DE-REGISTRATION JOURNEYS

### C1: De-Registration via ADCB App - Happy Path

**Status**: Covered in FSD (section 8.1)

**Description**: Customer selects card in app, taps "De-register Passkey", binding is removed.

**Journey Steps**:

| Step | Actor | Action | Key Details |
|---|---|---|---|
| 1 | Customer | Opens ADCB app, selects the card, taps "De-register Passkey" | Entry point to deregistration flow |
| 2 | ADCB App | Calls Wibmo with deregistration parameters | Parameters: card number, Binding ID, binding status (DELETED), certifiedMfaMethodId, audit info, Wibmo-specific params (TBD) |
| 3 | Wibmo Backend | Validates the request and prepares Mastercard request | Validates: Binding ID format, audit info, card/binding match, etc. |
| 4 | Wibmo Backend | Calls Mastercard Binding Update API | Endpoint: POST /{id}/bindings/statusupdate; sets binding status to DELETED |
| 5 | Mastercard | Processes the request | Returns: Binding ID confirmation (or error) |
| 6 | Wibmo Backend | Sends deregistration result back to ADCB app | Communicates success or failure |
| 7 | ADCB App | Displays result message to customer | Success: "For the card selected, Passkeys have been removed"; Failure: error message with retry option |
| 8 | ADCB App | Purges the Binding ID from bank's system | On successful deregistration, bank removes stored Binding ID reference |

**Base Requirements** (to be detailed):

| Requirement | Description | Status |
|---|---|---|
| **[CRITICAL]** Device Scope Ambiguity at Entry (Step 1) | FSD says "customer selects card and taps De-register" but doesn't show a device picker. If the card has multiple Binding IDs (3 devices registered), does the UI explicitly ask which device(s) to deregister, or does "De-register" implicitly mean "this device only"? This ambiguity directly conflicts with C5/C6 unless clarified. **Needs to be checked with bank.** | Open — **High Priority** |
| Binding ID Ownership Validation (Step 3) | Wibmo must validate that the Binding ID passed by the bank actually belongs to the card+customer combination claimed. If bank system has a bug and passes mismatched Binding ID, Wibmo should reject it, not trust blindly. **Confirmed: Wibmo keeps this info on their side, so this validation should be enforced.** | Confirmed — Wibmo-side requirement |
| Deregistration API Parameters | Define full parameter list for Wibmo deregistration call. FSD specifies: card number, Binding ID, binding status, certifiedMfaMethodId, audit info — confirm all required/optional and formats. Also confirm "Wibmo-specific params" (TBD). | Open |
| CertifiedMfaMethodId Definition | What is certifiedMfaMethodId and how is it set/validated during deregistration? FSD calls it out as a Mastercard API clarification needed. | Open — Needs Mastercard clarification |
| Audit Info for Deregistration | Audit info is required (confirmed from A1). Define the audit info schema/fields required for deregistration (initiated by customer via app, not bank staff). | Open |
| Mastercard Binding Update API Behavior | Confirm Mastercard API response format, error codes, idempotency behavior. **Note: De-registration is already enabled for other banks, so edge cases like already-deleted Binding ID should already be handled by Mastercard.** | Open — Needs MC API documentation (but likely already solved) |
| Binding ID Purge Logic | When/how does the bank purge the stored Binding ID? Synchronously after Wibmo callback, or asynchronously? What if purge fails? | Open |
| Re-Registration After Deregistration | Can the customer immediately re-register for the same card on the same device after deregistration, or is there a cool-off period? | Open |

---

### C2: De-Registration via ADCB App - Failure Flow

**Status**: Covered in FSD (section 8.2)

**Description**: De-registration fails (Mastercard API error, etc.). Customer sees error + retry option.

---

### C3: De-Registration via Bank Portal (Staff-Initiated)

**Status**: Proposed (capability in Enhancements)

**Description**: Bank support staff views customer's passkeys (via bank portal), selects a binding, deregisters it. No customer action needed.

**Journey Steps**:

| Step | Actor | Action | Key Details |
|---|---|---|---|
| 1 | Bank Support Staff | Logs into Wibmo bank portal / admin interface | Access: search customer by card number or customer ID |
| 2 | Bank Support Staff | Views all registered passkeys for a customer's card | Displays: list of Binding IDs, devices, registration dates |
| 3 | Bank Support Staff | Selects a specific Binding ID and clicks "De-register" | Selects one device's binding (not all at once) |
| 4 | Wibmo Backend | Calls Mastercard Binding Update API to deregister the selected Binding ID | Same as C1 step 4 |
| 5 | Wibmo Backend | Confirms deregistration result | Success or failure |
| 6 | Bank Portal | Displays confirmation to staff | "Passkey deregistered for [device ID]" or error message |
| 7 | Bank Support Staff | Optionally purges the Binding ID from bank's system (or Wibmo does it automatically) | Manual or automated cleanup |

**Base Requirements**:

| Requirement | Description | Status |
|---|---|---|
| Bank Portal - Passkey Visibility API | Required before this journey can work. Must expose: card number lookup → list all Binding IDs for that card + device details. | Tracked in Passkey Enhancements as "Bank Portal - Passkey/Device Visibility" |
| Bank Portal - Device-Specific Deregistration API | Required for step 3-4. API accepts: card number, Binding ID, initiator (staff ID), audit info. | Tracked in Passkey Enhancements as "Bank Portal - Device-Specific Deregistration" |
| Staff Audit Trail | Deregistration initiated by bank staff (not customer) must be audited with staff ID, timestamp, reason (optional). Audit info schema differs from customer-initiated deregistration (C1). | Open |
| Approval Workflow (Optional) | Does bank staff action require manager approval, or is it self-approved? | Bank-decided; not a Wibmo requirement |

---

### C4: De-Registration on Lost/Compromised Device

**Status**: Proposed (capability in Enhancements)

**Description**: Customer's device is lost/stolen. Customer contacts bank or uses portal to deregister without accessing the lost device.

**Journey Steps**:

| Step | Actor | Action | Key Details |
|---|---|---|---|
| 1 | Customer | Realizes device is lost/compromised | Customer initiates recovery process |
| 2 | Customer | Contacts bank support (phone, email, in-app message) OR logs into bank portal/self-service | Two entry points: human support or self-service |
| 3a | Bank Support (Human) | Verifies customer identity and retrieves card number | KYC check: security questions, OTP, etc. |
| 3b | Customer (Self-Service) | Logs into bank portal using backup authentication | Secondary auth: may be different from lost device |
| 4 | Bank Portal / Support System | Views customer's passkeys via Visibility API | Shows all Binding IDs for the customer's card, including the one on the lost device |
| 5 | Bank / Customer | Selects the Binding ID associated with lost device and initiates deregistration | Staff initiates on behalf of customer (C3-style), or customer confirms via self-service |
| 6 | Wibmo Backend | Calls Mastercard Binding Update API for the selected Binding ID | Same deregistration flow as C1/C3 |
| 7 | Bank/Customer | Receives confirmation that passkey is deregistered | Passkey on lost device is now inactive/unusable |

**Base Requirements**:

| Requirement | Description | Status |
|---|---|---|
| Bank Portal - Passkey Visibility | Required to show customer's registered devices/bindings. | Same as C3 |
| Device-Specific Deregistration API | Required to remove only the lost device's binding (not all). | Same as C3 |
| Self-Service Portal for Customer | Bank may expose a customer-facing portal where they can view/deregister their own passkeys. Requires secondary authentication (since they may not have access to the lost device). | Open — bank's decision on UX; Wibmo provides APIs |
| Lost Device Recovery Protocol | Documented procedure: how does customer initiate (call, app, portal)? What identity verification is required? SLA for deregistration? | Open — bank-owned process |

---

### C5: Selective De-Registration (Multi-Device Card)

**Status**: Confirmed (per-Binding-ID operation by design)

**Description**: Customer has passkey for same card on 2 devices. Deregisters only one device's binding; other remains active.

**Confirmed Design**: Deregistration operates at the **Binding ID level**, not the card level. Each device has its own Binding ID, so deregistering one device's binding does not affect other devices' bindings for the same card. FSD 8.1 explicitly passes the Binding ID as a parameter, confirming per-device granularity.

---

### C5: Selective De-Registration (Multi-Device Card)

**Status**: Confirmed (per-Binding-ID operation by design)

**Description**: Customer has passkey for same card on 2 devices. Deregisters only one device's binding; other remains active. (Note: FSD 8.1 operates on individual Binding IDs, but scope needs confirmation with Mastercard.)

---

### C6: De-Register All Bindings for a Card

**Status**: Open — routed to Enhancements as Batch/Multi-Device Deregistration API

**Description**: Customer removes passkey for a card entirely (all devices). Sequential calls or batch?

**Journey Scenarios**:

**Scenario A: Sequential De-Registration (Per-Device)**
| Step | Actor | Action |
|---|---|---|
| 1 | Customer | Opens ADCB app, taps "De-register Passkey" for a card that has 3 active Binding IDs (3 devices) |
| 2 | ADCB App | Shows a list: Device 1, Device 2, Device 3; asks customer to select which to deregister |
| 3 | Customer | Selects "All devices" or manually selects each device one by one |
| 4-N | ADCB App / Wibmo | For each selected device: calls Mastercard Binding Update API with that Binding ID, deregisters, confirms |
| Final | ADCB App | Shows "All passkeys for this card have been removed" |

**Scenario B: Batch De-Registration (All at Once)**
| Step | Actor | Action |
|---|---|---|
| 1 | Customer | Opens ADCB app, taps "De-register Passkey" for a card that has 3 active Binding IDs |
| 2 | ADCB App | Shows option: "Remove passkey for this card on all devices?" |
| 3 | Customer | Confirms "Yes, remove all" |
| 4 | ADCB App | Calls Wibmo Batch Deregistration API (passes all 3 Binding IDs in one request) |
| 5 | Wibmo Backend | Calls Mastercard Binding Update API for each Binding ID (may be sequential or parallel internally) |
| 6 | Wibmo Backend | Returns consolidated result (all succeeded, some failed, all failed) |
| 7 | ADCB App | Shows final result message |

**Base Requirements**:

| Requirement | Description | Status |
|---|---|---|
| Batch/Multi-Device Deregistration API | Wibmo needs to support deregistering multiple Binding IDs for the same card in a single API call. Accepts: list of Binding IDs (or card number + "deregister all" flag). | Tracked in Passkey Enhancements as "Batch/Multi-Device Deregistration API" |
| Binding IDs Retrieval | Before calling the batch API, ADCB app must know which Binding IDs exist for a card on this device. This requires querying Wibmo (or bank's local store) for the list. | Depends on Bank Portal - Passkey Visibility API |
| Partial Failure Handling | If 2 of 3 Binding ID deregistrations succeed but 1 fails, what is the response? Does Wibmo report per-ID status, or fail the entire batch? | Open |
| All-at-Once vs. Sequential UX | Should the app show "Deregistering on 3 devices..." with per-device progress, or just "In progress...". | Bank-owned UX decision |

**Open Design Decision**: Scenario A (sequential, customer picks) or Scenario B (batch, all at once)? Or support both?

---

## D. DEVICE MANAGEMENT JOURNEYS

### D1: View Registered Passkeys (Bank Portal)

**Status**: Proposed (capability in Enhancements)

**Description**: Bank staff/support looks up customer by card number, sees all devices that have passkeys registered for that card.

---

### D2: View Registered Passkeys (Customer in App)

**Status**: Open

**Description**: Customer opens "My Passkeys" section in app, sees which devices have passkeys and registration date.

---

### D3: Device Cap Enforcement

**Status**: Proposed (capability in Enhancements)

**Description**: Customer tries to register on 4th device, but cap is 3. Wibmo API validates, bank shows appropriate message.

---

### D4: New Device - Nudge to Re-Register

**Status**: Proposed (capability in Enhancements)

**Description**: Customer gets new phone, opens ADCB app. Gets nudge (email/SMS/in-app) to register passkey.

---

### D5: Device Upgrade Path

**Status**: Open

**Description**: Customer adds passkey to new device, decides to deregister old device in one flow. Separate journeys or combined?

---

## E. MULTI-CARD/MULTI-SCHEME JOURNEYS

### E1: Mixed Wallet - Mastercard + Visa Registration

**Status**: Open (Wibmo recommendation: one network at a time)

**Description**: Customer has Mastercard and Visa cards. Must register them separately (no common registration per FSD 5.1). What is the sequential UX?

---

### E2: Multiple Mastercard Cards - Batch Registration

**Status**: Covered in FSD (section 5.2)

**Description**: Customer has 2 Mastercard cards, registers both in one flow. One Binding ID shared per FSD 5.2.

---

### E3: Add Card to Existing Binding (Same Device)

**Status**: Covered in FSD (section 5.2)

**Description**: Customer already has passkey for Card A on Device 1. Later adds Card B on same Device 1. Does it use same Binding ID or new? (FSD 5.2: "Binding ID remains the same")

---

## F. ERROR / EDGE CASE JOURNEYS

### F1: Binding ID Mismatch

**Status**: Open

**Description**: Bank's stored Binding ID doesn't match Mastercard's record. How is this detected and resolved?

---

### F2: Multiple App Instances Active Simultaneously

**Status**: Confirmed (bank-confirmed capability)

**Description**: Customer runs ADCB app on multiple physical devices at once. Each device registers independently with its own Binding ID (FSD 5.3).

---

### F3: Device ID Cannot Be Identified Accurately

**Status**: Open (noted as a challenge in Enhancements)

**Description**: Wibmo tries to identify device ID for visibility/management, but fails. Fallback?

---

### F4: Binding Exists but Customer Forgot

**Status**: Same as A3

**Description**: Customer tries to register, binding already exists on device (similar to A3 but from customer perspective).

---

### F5: Mastercard API Deprecation / Version Change

**Status**: Out of Scope (ongoing platform maintenance)

**Description**: Mastercard changes registration/deregistration API. How is Wibmo/bank impact managed?

---

### F6: Stale/Reused ACS Session URL

**Status**: Open

**Description**: Customer reopens a bookmarked or cached Wibmo ACS URL from a previous registration attempt. Session validity/security unclear.

---

## G. FUTURE / CROSS-PROJECT JOURNEYS

### G1: Bank App-Initiated Registration (SBIC Model)

**Status**: Out of Scope for ADCB (SBIC specific)

**Description**: Passkey generation initiated from bank app, stored only on that device. (SBIC specific — not ADCB).

---

### G2: Issuer/ACS Passkey Registration

**Status**: Out of Scope (Issuer path; focus on Mastercard for now)

**Description**: Visa/Rupay registration path (separate from Mastercard).

---

## Summary by Status

| Status | Count | Category Examples |
|---|---|---|
| Covered in FSD | 7 | A1, A2, B1-B3, C1, C2, E2, E3 |
| Proposed (new capabilities) | 6 | C3, C4, D1, D3, D4, Batch Dereg |
| Open | 15 | A3-A5, A8-A9, B4, C6, D2, D5, E1, F1, F3, F6 |
| Confirmed | 2 | C5, F2 |
| Implicit | 2 | A7, B5 |
| Out of Scope | 4 | A6, B6, F5, G1-G2 |

---

## Next Steps

Deep-dive into each journey category to identify base requirements, dependencies, and blockers.

**Starting with: A1 - Mastercard Passkey Registration - Happy Path**
