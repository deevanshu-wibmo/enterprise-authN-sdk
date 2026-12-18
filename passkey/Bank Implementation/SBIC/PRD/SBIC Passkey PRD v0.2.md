# SBI Card (SBIC) Passkey: Product Requirements

Passkey registration and authentication for SBI Card across Visa, Mastercard and RuPay.

Version 0.2 (draft), 18 December 2026

---

## 1. Background

### 1.1 Background

Passkey is live with several banks, but adoption is low. While we presented the passkey solution to SBIC, their key concern was **verifying the user**. Today anyone holding the card can register a passkey on their own device, and we cannot confirm they are the cardholder.

To address this, SBIC wants **registration to happen inside the SBIC mobile app**, where the customer is already signed in. This ties the person registering to the cardholder.

SBIC also wants control over how passkey is used. The bank decides which BINs are enabled, which cards are blocked, the amount limit for passkey transactions, and the risk rules that decide when a customer authenticates with a passkey or with an additional OTP.

### 1.2 What SBIC has asked for

- Passkeys on **Mastercard**, **RuPay** and **Visa** (issuer-led solution).
- Enablement by BIN, and the ability to block registration on a specific card.
- Customer consent for registration, captured either during a transaction (on the OTP page) or in the SBIC app. Registration itself always completes in the SBIC app.
- Registration and deregistration of passkeys.
- Authentication with a registered passkey on later transactions, with fallback to OTP.
- The authentication mode passed to SBIC in the CAVV, for Visa, Mastercard and RuPay.
- Passkey data in the **transaction report**, and a **separate passkey report**, with statistics in the same format as the Merchant SDK dashboard.
- Risk rules configured in Wibmo RBA.

### 1.3 Components and who owns what

| Component | Role |
|---|---|
| SBIC app | Hosts the Issuer SDK. The customer is signed in. Passes the mobile number and the card list (card hash, BIN, last four, network) to the SDK. Passes consent as true when the customer registers from the app. Shows Card Control and handles the notification deeplink. |
| Issuer SDK | Runs the device support check. On the first initialization in the app, it triggers the deregistration of all passkeys for the mobile number (3.1.1). Passes the registration request and consent to TDY BE. Opens the secure browser, reports cancellation, and calls back to the app. |
| TDY BE (Tridentity backend) | Keeps the customer record by mobile number (created silently). Creates registration requests with a request ID and tracks their status. Keeps a **copy** of the passkey state and the consent record. Calls ACS server to server. |
| ACS | **Authoritative** for the passkey state. Checks eligibility (BIN, block). Generates the registration URL (valid for 300 seconds, configurable) and expires it. Serves the registration page and talks to the networks. Shows the consent checkbox on the OTP page, and passes consent given there to TDY BE. Sends events to TDY BE. |
| Networks | Visa, Mastercard, and RuPay (Wibmo passkey through Tridentity), as described in section 3. |

**Consent.** Consent is marked YES in two ways. On the OTP page, ACS passes the consent to TDY BE, which stores it. In the app, the bank passes consent as true to the SDK, which passes it to TDY BE and then to ACS. Consent does not decide whether Register is shown. The app shows Register for every eligible card, and the tap itself gives the consent.

Every change of consent is kept as a record: the value (YES or NO), the timestamp, and the source or reason (OTP page, app, re-registration, deregistration, first initialization). Consent goes back to NO whenever the customer's passkeys are deregistered, including the deregistration at the first initialization (3.1.1).

---

## 2. Scope

### 2.1 In scope

**Networks**
- Visa (issuer-led solution), Mastercard and RuPay.

**Registration**
- Passkeys are enabled by BIN at ACS, and registration can be blocked on a specific card (5.1).
- The customer can register from the SBIC app, or give consent on the OTP page and then complete registration in the app. Registration always completes in the SBIC app, on the device where the app is installed (3.1, 3.2).
- The customer starts registration by tapping Register in the SBIC app. The app passes consent as true to the SDK, which passes it to TDY BE and then ACS. TDY BE creates the request, and ACS returns a URL valid for 300 seconds.
- The notification deeplink opens the SDK home in the SBIC app. Whether the app is confirmed as installed, and how the customer is notified, are open (open points 1 and 2).
- Consent is stored with a timestamp, and goes back to NO when the passkeys are deregistered.
- One device per card for SBIC. The limit is configurable, and is required for non-Indian banks such as ADCB (5.2).
- On an OTP-authenticated EMI transaction, the consent checkbox is still shown (open point 9).

**Authentication on later transactions**
- A registered passkey authenticates eligible transactions up to the passkey amount limit, with a step-up configured in RBA (3.3.1, 5.3). Whether the step-up is needed is open (open point 3).
- Whenever the passkey cannot be completed, the customer falls back to OTP and is prompted to register again (3.3.3).
- Passkey authentication on Visa's issuer-led solution is similar to the merchant-led solution that is implemented today. How the RBA controls apply is open (open point 24).

**Deregistration and new phone**
- The customer removes a passkey per card from Card Control in the SBIC app, with the same experience on every network (3.4).
- On the first initialization of the SDK in the app, all passkeys for the mobile number are deregistered automatically. This covers a new phone or a reinstall (3.5).

**Reporting and indicators**
- ACS passes the authentication mode to SBIC in the CAVV. For Mastercard this is to be confirmed (6.1, open point 10).
- Passkey data appears in the transaction report, and a separate passkey report is generated (6.2, 6.3).

### 2.2 Out of scope

- Registering a passkey on the ACS page itself. Consent can be given there, but registration completes in the SBIC app.
- Passkey registration or authentication in page-overlay scenarios.
- Passkey registration as part of the Issuer SDK MFA registration flow.
- Passkey registration on Issuer SDK based transactions.
- Showing EMI options for passkey transactions.
- UI handling before the Issuer SDK starts registration and after it returns the final result. The SDK team's document covers the SDK screens and the Issuer SDK MFA states.
- More than one device per card, with a per-device identifier for targeted deregistration. A future enhancement for banks such as ADCB (open point 33).
- Merchant-side integration changes.

### 2.3 Assumptions

- The customer does not need to be registered for the Issuer SDK MFA flow to register a passkey.
- SBIC provides the list of eligible BINs.
- The Issuer SDK is embedded in the SBIC app, and the app is bound to a single device.
- "First initialization" means the first time the SDK is initialized in the app. The SDK runs the deregistration only in an authenticated, signed-in session.
- The device identity is the bank's per-install ID. The SDK creates none.
- TDY BE to ACS calls are server to server and authenticated. They follow the card and mobile number checks in 4.5.
- The minimum device versions (Android 14+ and iOS 16+ in the SDK document) are to be confirmed.
- In-app journeys open the ACS page in a secure browser context that supports WebAuthn and the device biometric or PIN prompt. Which in-app browser views are supported is open for engineering (open point 17).

---

## 3. Flow walkthroughs

Read this section by journey: registration (3.1 and 3.2), authentication (3.3), deregistration (3.4) and new phone or reinstall (3.5). Section 4 summarises the requirements, and sections 5 and 6 cover bank controls and reporting.

### 3.1 Registration from the SBIC app

The customer always registers a passkey for a card from inside the SBIC app. Registration can start in two ways: from the card screen (3.1.1) or from a notification (3.1.2). The registration itself then runs by network (3.1.3 to 3.1.5). Section 3.1.6 defines the result returned to the SDK, and 3.1.7 covers cases where the checks disagree. In every route, ACS stores the browser device ID captured on the registration page with the registration, and tells TDY BE the outcome.

#### 3.1.1 Start: card list, registration request and URL

```mermaid
sequenceDiagram
    actor C as Customer
    participant App as SBIC app
    participant SDK as Issuer SDK
    participant TB as TDY BE
    participant ACS as Wibmo ACS

    C->>App: 1. Open Card Control (signed in)
    App->>SDK: 2. Initialize (mobile number, card list)
    opt First initialization in this app
        SDK->>TB: 3. First initialization (mobile number, card list)
        TB->>ACS: Get card passkey details (mobile number, card hashes)
        ACS-->>TB: States and registration IDs
        TB->>ACS: 4. Deregister registered cards (mobile number, card hash and registration ID for each)
        ACS->>ACS: Deregister by network, set consent to NO
        ACS-->>TB: Done
        TB-->>SDK: Done
    end
    SDK->>TB: 5. Get card list
    TB->>ACS: 6. Card states (card hashes, mobile number)
    ACS-->>TB: NOT_REGISTERED, REGISTERED or NOT_AVAILABLE with reason
    TB-->>SDK: Card list with states
    SDK->>SDK: 7. Device support check
    SDK-->>App: Cards and states
    App->>C: 8. Show Register or Deregister per card
    C->>App: 9. Tap Register
    App->>SDK: Register (card hash, consent = true)
    SDK->>TB: 10. Create registration request
    TB->>ACS: Request ID, mobile number, card details
    ACS->>ACS: 11. Check card, eligibility, record consent
    ACS-->>TB: Registration URL (300 seconds)
    TB-->>SDK: Registration URL
    SDK->>C: 12. Open URL in secure browser
    Note over C,ACS: Registration continues by network, see 3.1.3 to 3.1.5
```

**Steps**

**First initialization (once per install)**

1. **Customer opens Card Control.** The customer opens the SBIC app, signs in, and opens Card Control. The same happens when the customer taps the notification deeplink (3.1.2).
2. **App initializes the SDK.** The app passes the mobile number and the card list (card hash, BIN, last four, network) to the SDK.
3. **SDK triggers the deregistration.** On the first initialization of the SDK in the app, the SDK tells TDY BE, with the mobile number and the card list (card hashes). The SDK does this only in an authenticated, signed-in session. TDY BE gets each card's state and registration ID from ACS (Get card passkey details, see the reference below).
4. **ACS deregisters.** TDY BE calls the Deregister API on ACS once, with the mobile number and, for each card that is `REGISTERED`, the card hash and the registration ID (3.4.2). ACS deregisters each passkey on Wibmo's side and on the network where it can (3.4.3), sets consent to NO, and returns a result for each card. Registration is held until this succeeds. If it fails for a card, it is retried for that card, and no registration starts in the meantime. To explore: whether ACS can deregister all passkeys for a mobile number in a single request (3.4.5, open point 30). That would also cover a card that is not in the app's card list.

**Every initialization**

5. **SDK asks for the card list.** The SDK asks TDY BE for the cards and their passkey states.
6. **TDY BE asks ACS.** TDY BE calls the Get card passkey details API (see the reference below) with the mobile number and the card hashes. ACS returns the state of each card from its own record. TDY BE passes the list to the SDK.
7. **SDK checks the device.** The SDK checks that the device can create passkeys (for example the OS version, and a biometric or screen lock set up). The result stays in the SDK, and nothing about the device goes to ACS. If the device cannot create passkeys, the SDK shows a message ("Your device does not support passkey registration. Please upgrade to Android 14+ or iOS 16+", versions to be confirmed, open point 18) and starts no request.
8. **App shows the right option.** The app shows Register for each `NOT_REGISTERED` card, and Deregister for each `REGISTERED` card. Registered cards show only "Registered" with a Deregister button. (Future scope, for ADCB: a list of passkeys per card with the device type and creation date, for banks that allow several devices.)

**Registering a card**

9. **Customer taps Register.** The tap is made in the SBIC app. The app passes the card hash and consent as true to the SDK.
10. **SDK creates the request.** The SDK sends the request to TDY BE. TDY BE creates a request ID (status `INITIATED`) and calls ACS with the request ID, the mobile number and the card details.
11. **ACS checks and returns the URL.** ACS checks that the card belongs to the mobile number, re-runs the eligibility and bank controls, and records the consent with the timestamp. It returns a registration URL for a page that ACS controls. The URL is single-use and valid for 300 seconds (configurable). **ACS expires the request** if it is not completed in time, and tells TDY BE.
12. **SDK opens the page.** The SDK opens the URL in a secure browser on the device. Registration continues by network, as described in 3.1.3 to 3.1.5. During registration, the script on the registration page captures the browser device ID and passes it to ACS, which stores it with the registration.

**Variations and error cases**

- **TDY BE or ACS is unavailable at initialization (steps 3 to 6):** the SDK shows a message such as "Service temporarily unavailable. Please try again later.", and shows no Register option. The customer can retry.
- **First-initialization deregistration fails (step 4):** the SDK retries, and no registration starts until it succeeds. The Register option is not shown in the meantime, and the customer sees a message such as "Please try again".
- **Card not available (step 8):** for `NOT_AVAILABLE`, the card shows no passkey option, or a message. This is SBIC's UI decision. The reason code tells TDY BE and SBIC why.
- **Device cannot create passkeys (step 7):** the SDK shows the message and starts no request. A check on the registration page is a backstop, and returns the same result (3.1.6).
- **Registration not allowed when the customer taps Register (step 11):** TDY BE calls the Generate registration URL API on ACS (step 10), and ACS re-runs the checks. If the card is no longer eligible, or is already registered, no URL is returned. The response carries the status or the reason, and the app refreshes the card list by calling Get card passkey details again.
- **Request not completed:** the customer closes the browser, or the 300 seconds pass. Registration stops, and the customer can tap Register again for a new request. ACS expires the request and tells TDY BE. A cancellation reported by the SDK is advisory.
- **Card already registered:** to register again, the customer deregisters first, then registers. The exception is re-registration after an OTP fallback (3.3.3).

##### Card passkey details reference

**Statuses**

| Status | Meaning |
|---|---|
| `NOT_AVAILABLE` | A passkey cannot be registered for this card. A reason code says why. |
| `NOT_REGISTERED` | The card has no passkey, and registration is allowed. |
| `REGISTERED` | The card has a passkey. |

**How the value is arrived at, in this order**

1. If the card does not belong to the mobile number, the status is `NOT_AVAILABLE` with `CARD_NOT_FOUND`.
2. If the BIN or network is not enabled for passkeys, the status is `NOT_AVAILABLE` with `NOT_ENABLED`.
3. If ACS has a passkey for the card, the status is `REGISTERED`. This is the same for every network, and ACS's own record decides.
4. If the bank has blocked new registrations on the card, the status is `NOT_AVAILABLE` with `BLOCKED_BY_BANK`.
5. Otherwise the status is `NOT_REGISTERED`.

**Scenarios**

| No. | Scenario | Status | Reason code |
|---|---|---|---|
| 1 | Card not found for this mobile number | `NOT_AVAILABLE` | `CARD_NOT_FOUND` |
| 2 | BIN or network not enabled | `NOT_AVAILABLE` | `NOT_ENABLED` |
| 3 | The card has a passkey (blocked or not) | `REGISTERED` | None |
| 4 | Bank has blocked new registrations, no passkey | `NOT_AVAILABLE` | `BLOCKED_BY_BANK` |
| 5 | No passkey, all checks pass | `NOT_REGISTERED` | None |

**Notes**

- The app shows Register only for `NOT_REGISTERED`, and Deregister only for `REGISTERED`.
- A blocked card that already has a passkey stays `REGISTERED`. The customer can still deregister it.
- The device check is not an ACS status. The SDK shows its own message (step 7).
- The device limit is one per card in phase one, so `REGISTERED` covers it. (Future scope, for ADCB: several devices per card, with the status for each device.)
- If a card becomes registered between the list and the tap, the request returns `FAILED` with the reason `ALREADY_REGISTERED` (3.1.6).

**Reason codes**

| Code | Meaning |
|---|---|
| `CARD_NOT_FOUND` | The card does not belong to the mobile number |
| `NOT_ENABLED` | The BIN or network is not enabled for passkeys |
| `BLOCKED_BY_BANK` | A bank control blocks new registrations |

**Get card passkey details (API)**

| | |
|---|---|
| **Called by** | TDY BE to ACS, server to server, authenticated |
| **When** | On every SDK initialization (step 6). To refresh after a registration or deregistration result. To fetch the passkey details for display. |
| **Request** | One mobile number, and an array of one or more card hashes (with BIN, last four and network for each) |
| **Response, per card** | The card hash, the status, and the reason code when the status is `NOT_AVAILABLE`. When `REGISTERED`, also: registration ID, device type, device name if captured, browser device ID, network, created date, last updated date. |

- Phase one shows only "Registered" in the SBIC UI. The details are returned and stored by TDY BE, but not displayed.
- **Ownership check (assumption).** ACS checks that each card belongs to the mobile number, using the card and mobile data it holds. A card that does not match is returned as `NOT_AVAILABLE` with `CARD_NOT_FOUND`. Engineering is to confirm how ACS knows this outside a transaction (open point 28).

#### 3.1.2 Registration started from a notification

This part of the journey is the same whether the notification follows consent on the OTP page (3.2) or an OTP fallback (3.3.3). The notification carries no card or request details. It only brings the customer to the SDK home in the SBIC app.

```mermaid
sequenceDiagram
    actor C as Customer
    participant ACS as Wibmo ACS
    participant App as SBIC app
    participant SDK as Issuer SDK

    ACS-->>C: 1. Notification (push or SMS): last four digits, deeplink
    C->>App: 2. Click the deeplink
    App->>C: 3. Sign in
    App->>SDK: 4. Open SDK home (sbicbank://issuer-sdk)
    Note over C,SDK: 5. Continues as 3.1.1: first-initialization deregistration, card list, device check, tap Register
```

**Steps**

1. **ACS sends the notification.** ACS sends it after the customer submits the transaction. It is a push or an SMS, with a message that mentions the last four digits of the card and a deeplink (`sbicbank://issuer-sdk`). Whether to send the SMS is configurable and needs the bank's sign-off. The SMS follows the usual character limit and the DLT template.
2. **Customer clicks the deeplink.** The deeplink opens the SBIC app.
3. **Customer signs in.** The customer signs in to the SBIC app as usual. This is what ties the person registering to the cardholder.
4. **App opens the SDK home.**
5. **Registration continues as in 3.1.1.** The first-initialization deregistration runs if this is the first time. The card list then shows, and the customer taps Register.

**Variations and error cases**

- **The SBIC app is not installed:** the deeplink falls back to the app store. Whether ACS checks that the app is installed before it asks for consent is open (open point 1).
- **Card selection:** the customer picks the card from the list. Open point 29: should the card be pre-selected, so the customer goes straight to registration, or should the customer choose from the list?

#### 3.1.3 Visa (issuer-led solution)

Wibmo has not yet implemented Visa's issuer-led solution. This flow is our understanding, based on Visa's issuer implementation guide, and it is tentative.

```mermaid
sequenceDiagram
    actor C as Customer
    participant B as Secure browser (ACS page)
    participant ACS as Wibmo ACS
    participant V as Visa VPP
    participant TB as TDY BE

    C->>B: 1. Registration page opens
    B->>V: 2. Initialization command (hidden iframe)
    V-->>B: 3. fido_eligible, server state token, device profiling
    B->>ACS: 4. Server state token
    ACS->>V: 5. Scope API (card ownership check)
    V-->>ACS: 6. Updated server state token
    ACS->>V: 7. Search Passkeys API
    V-->>ACS: 8. Existing passkeys, is_current_device flag
    ACS->>V: 9. Create Passkey API
    V-->>ACS: 10. Authorization request object and endpoint
    B->>V: 11. Authorization request (iframe, or popup if iframe not supported)
    V->>C: 12. Consent and device biometric prompt
    C->>V: 13. Authenticate on the device
    V-->>B: 14. Auth code (binding created)
    B->>ACS: 15. Auth code
    ACS->>V: 16. Confirm Binding API (optional)
    ACS->>ACS: 17. Store registration result
    ACS-->>TB: 18. Registration result
    Note over C,TB: 19. The SDK fetches the result from TDY BE and shows the outcome (3.1.6)
```

**Steps**

1. **Registration page opens.** The secure browser loads the page that ACS returned in 3.1.1.
2. **Page starts Visa's session.** The page sends Visa an initialization command in a hidden frame.
3. **Visa confirms the device can use passkeys.** Visa returns whether the device is FIDO eligible, a server state token, and a device profiling event. If the device is not eligible, the customer can't create a passkey.
4. **Page hands the token to ACS.** The page passes the server state token to Wibmo ACS.
5. **ACS checks card ownership.** ACS calls Visa's Scope API to confirm the issuer owns the card.
6. **Visa returns an updated token.** ACS uses it for all later Visa calls in this session.
7. **ACS searches Visa for existing passkeys.** ACS calls Visa's Search Passkeys API for the card.
8. **Visa returns the result.** The response lists the card's existing passkeys, and flags whether one is on this device.
9. **ACS asks Visa to create the passkey.** ACS calls the Create Passkey API.
10. **Visa returns the authorization request.** It contains an object and an endpoint for the next step.
11. **Page sends the authorization request.** The page sends it to Visa in a frame, or in a popup if frames are not supported.
12. **Visa asks the customer to verify.** The customer sees Visa's consent and the device biometric or unlock prompt.
13. **Customer verifies.** The customer authenticates on the device.
14. **Visa creates the passkey.** Visa returns an authorization code to the page, which means the passkey binding is created.
15. **Page passes the code to ACS.**
16. **ACS confirms the binding (optional).** The Confirm Binding call returns the credential details from Visa.
17. **ACS stores the result.** ACS records the card, the browser device ID, the Visa credential reference, and the timestamp.
18. **ACS reports the result.** ACS tells TDY BE the registration result (see 3.1.6).
19. **Customer sees the outcome.** The SDK fetches the result from TDY BE, and the app shows the outcome.

**Variations and error cases**

- **Device not eligible (step 3):** registration stops. The result is `FAILED` with the reason `DEVICE_NOT_ELIGIBLE`.
- **Passkey already exists for the card (step 8):** registration stops. The result is `FAILED` with the reason `ALREADY_REGISTERED`.
- **Customer declines or cancels, or verification fails (steps 12 to 14):** no passkey is created. The result is `CANCELLED` if the customer declined or closed the page, or `FAILED` with the reason `ERROR` for an error.
- **Session times out:** the result is `EXPIRED`.

#### 3.1.4 Mastercard

For this route Mastercard is the passkey provider. Wibmo ACS checks the card with Mastercard, loads Mastercard's registration page in a frame, and creates the binding once Mastercard reports success.

```mermaid
sequenceDiagram
    actor C as Customer
    participant B as Secure browser (ACS page)
    participant ACS as Wibmo ACS
    participant M as Mastercard
    participant TB as TDY BE

    C->>B: 1. Registration page opens, loader script captures user agent
    B->>ACS: 2. Page request with user agent
    ACS->>M: 3. Lookup API (card, user agent)
    M-->>ACS: 4. Not registered, Mastercard URL
    ACS-->>B: 5. Page that loads the Mastercard URL in an iframe
    B->>M: 6. Load Mastercard registration
    M->>C: 7. Checks, then biometric prompt
    C->>M: 8. Authenticate on the device
    M->>ACS: 9. Callback with result (JWT)
    ACS->>ACS: 10. Validate callback
    ACS->>M: 11. Binding API (create the binding)
    M-->>ACS: 12. Binding ID
    ACS->>ACS: 13. Store card, user agent, binding ID, timestamp
    ACS-->>TB: 14. Registration result
    Note over C,TB: 15. The SDK fetches the result from TDY BE and shows the outcome (3.1.6)
```

**Steps**

1. **Registration page opens.** The secure browser loads the page from 3.1.1. A loader script on the page captures the browser's user agent.
2. **Page sends the user agent to ACS.**
3. **ACS asks Mastercard about the card.** ACS calls the Lookup API with the card and the user agent. Mastercard receives the user agent only, not a device ID.
4. **Mastercard replies.** The response says the card has no passkey for this user agent, and returns a Mastercard URL for registration.
5. **ACS returns the next page.** The page loads the Mastercard URL in a frame inside the ACS page. There is no full redirect.
6. **Page loads Mastercard's registration.**
7. **Mastercard asks the customer to verify.** Mastercard runs its own checks, then shows the device biometric or unlock prompt.
8. **Customer verifies.** The customer authenticates on the device.
9. **Mastercard calls ACS back.** The callback carries the result as a signed token (JWT).
10. **ACS validates the callback.**
11. **ACS asks Mastercard to create the binding.** The Binding API call confirms that ACS has validated the result. This is an extra step that RuPay does not have.
12. **Mastercard returns the Binding ID.**
13. **ACS stores the result.** ACS records the card, the user agent, the Binding ID, and the timestamp.
14. **ACS reports the result.** ACS tells TDY BE the registration result (see 3.1.6).
15. **Customer sees the outcome.** The SDK fetches the result from TDY BE, and the app shows the outcome.

**Variations and error cases**

- **Lookup says a passkey already exists (step 4):** registration stops. The result is `FAILED` with the reason `ALREADY_REGISTERED` (see 3.1.7, case 1).
- **Mastercard cannot register this card or device (steps 4 to 7):** the result is `FAILED` with the reason `NOT_AVAILABLE`.
- **Customer declines or cancels at the biometric prompt (step 8):** the result is `CANCELLED`.
- **Callback fails validation, or the Binding API fails (steps 10 to 12):** the result is `FAILED` with the reason `ERROR`.
- **Session times out:** the result is `EXPIRED`.

#### 3.1.5 RuPay (Wibmo passkey)

For this route Wibmo is the passkey provider, so no network is involved. Wibmo acts as the relying party, and Tridentity handles the passkey registration calls.

```mermaid
sequenceDiagram
    actor C as Customer
    participant B as Secure browser (ACS page)
    participant ACS as Wibmo ACS
    participant S as Tridentity
    participant TB as TDY BE

    C->>B: 1. Registration page opens, loader script creates device ID
    B->>ACS: 2. Page request with device ID
    ACS->>S: 3. getToken (card, device ID)
    S-->>ACS: 4. Not registered, registration URL
    ACS-->>B: 5. Registration page
    B->>S: 6. Begin registration (browser to Tridentity)
    S-->>B: 7. Registration request (challenge and passkey settings)
    B->>C: 8. WebAuthn create credential, biometric prompt
    C->>B: 9. Authenticate on the device
    B->>S: 10. Finish registration (credential and challenge)
    S->>S: 11. Validate credential against challenge
    S-->>ACS: 12. Encrypted response
    ACS->>ACS: 13. Decrypt, validate, store the registration
    ACS-->>TB: 14. Registration result
    Note over C,TB: 15. The SDK fetches the result from TDY BE and shows the outcome (3.1.6)
```

**Steps**

1. **Registration page opens.** The secure browser loads the page from 3.1.1. A loader script on the page creates the browser device ID and checks whether the browser supports passkeys (WebAuthn).
2. **Page sends the device ID to ACS.**
3. **ACS asks Tridentity about the card.** ACS calls getToken, a server-to-server call, with the card and the device ID.
4. **Tridentity replies.** The response says the card has no passkey on this device, and returns a registration URL.
5. **ACS returns the registration page.**
6. **Page starts registration.** The browser calls Tridentity directly to begin registration.
7. **Tridentity returns the registration request.** It holds a challenge (a one-time value) and the passkey settings the browser needs.
8. **Browser asks the device to create the passkey.** The device shows the biometric or unlock prompt.
9. **Customer verifies.** The customer authenticates on the device.
10. **Page finishes registration.** The browser sends the new credential and the challenge to Tridentity.
11. **Tridentity validates.** It checks the credential against the challenge and stores the public key. The private key stays on the device.
12. **Tridentity tells ACS.** It sends an encrypted response.
13. **ACS stores the result.** ACS decrypts and validates the response, then records the card, the browser device ID, the credential ID, and the timestamp.
14. **ACS reports the result.** ACS tells TDY BE the registration result (see 3.1.6).
15. **Customer sees the outcome.** The SDK fetches the result from TDY BE, and the app shows the outcome.

**Variations and error cases**

- **The browser does not support passkeys (step 1):** registration stops. The result is `FAILED` with the reason `DEVICE_NOT_ELIGIBLE`.
- **getToken says a passkey already exists for the card (step 4):** registration stops. The result is `FAILED` with the reason `ALREADY_REGISTERED`.
- **Customer declines or cancels, or the prompt times out (steps 8 and 9):** the result is `CANCELLED`. WebAuthn does not separate a cancel from a timeout, so this mapping is to be confirmed by engineering (open point 19).
- **Validation fails at finish (steps 10 to 13):** the result is `FAILED` with the reason `ERROR`.
- **Session times out:** the result is `EXPIRED`.

#### 3.1.6 Registration result returned to the SDK

The same set of results applies to every network. The request that TDY BE creates starts as `INITIATED` (3.1.1, step 10), and each result below is its final state.

| Result | Meaning | What the SDK does |
|---|---|---|
| `APPROVED` | The passkey was created and recorded. The card is now `REGISTERED` | Shows success and refreshes the card list |
| `FAILED` | Registration did not happen. A reason says why (see below) | Shows a message for the reason, and refreshes the card list. For `ERROR`, offers a retry |
| `CANCELLED` | The customer declined the biometric prompt, or closed the page, or did not complete verification | Returns to the card list, with no error |
| `EXPIRED` | The registration URL or request timed out. ACS sets this | Shows a message. The customer taps Register again, which creates a new request |

**Reasons for `FAILED`**

| Reason | Meaning |
|---|---|
| `ALREADY_REGISTERED` | The card already has a passkey |
| `NOT_ENABLED`, `BLOCKED_BY_BANK`, `CARD_NOT_FOUND` | The checks when the customer taps Register stopped it (3.1.1, step 11). No registration page opens |
| `DEVICE_NOT_ELIGIBLE` | The device or browser cannot create passkeys. For example Visa reports the device is not FIDO eligible, or the browser does not support WebAuthn |
| `NOT_AVAILABLE` | The network cannot use passkeys for this card or device |
| `ERROR` | Any other error |

**How the result reaches the SDK.** While the customer is in the secure browser, the app is in the background. When the registration page finishes, or the customer leaves it, the browser returns to the app. ACS tells TDY BE the result, and TDY BE updates the request and its copy of the card state. The SDK fetches the result from TDY BE using the request ID, and shows the outcome. In the diagrams above, the result is drawn going from ACS to TDY BE, and the SDK then fetches it. A cancellation reported by the SDK (for example when it detects the browser was closed) is advisory. ACS expires the request if it is not completed in time.

#### 3.1.7 When the checks disagree

The card state from ACS's record is a quick answer. The registration journey is the final authority. If they disagree, the registration result tells the SDK, and ACS corrects its record.

| Case | What disagrees | What happens |
|---|---|---|
| 1 | ACS has no record, but the network says a passkey exists for the card | The network wins. ACS does not create a second passkey. It adds or repairs its own record as far as the network gives enough detail, and records an unlinked registration if it cannot link it. The result is `FAILED` with the reason `ALREADY_REGISTERED`. The next card state shows `REGISTERED` |
| 2 | ACS has a record, but the network says there is no passkey (or the customer lost it from the device) | The card shows `REGISTERED`, so the app shows Deregister. The customer deregisters, the network replies "not found", and ACS treats that as success and removes the record. Consent goes back to NO, and registration is then allowed. The SDK's device integrity check (feasibility pending, open point 31) may catch a missing passkey earlier. At authentication, a missing passkey ends in OTP fallback with the re-register offer (3.3.3) |
| 3 | The card state allows registration, but the network, browser or device says it is not eligible | The device or network wins. Registration stops with `FAILED` and the reason `DEVICE_NOT_ELIGIBLE` or `NOT_AVAILABLE`. ACS remembers nothing about the device. The SDK device check and the journey run again the next time |

### 3.2 Registration with consent on the OTP page

The customer pays on a merchant site and authenticates with an OTP. If passkeys are available for the card, the OTP page also shows a consent checkbox. After the customer consents and submits the transaction, ACS records the consent, tells TDY BE, and notifies the customer to complete registration in the SBIC app. Registration itself then follows 3.1.2.

```mermaid
sequenceDiagram
    actor C as Customer
    participant ACS as Wibmo ACS
    participant TB as TDY BE

    C->>ACS: 1. Pays on a merchant site, reaches the ACS authentication step
    ACS->>ACS: 2. Check card state, BIN enabled, amount in range
    ACS->>TB: 3. Check the SBIC app is installed (mobile number)
    TB-->>ACS: App installed or not
    Note over ACS,TB: Open point 1: is this check required, and who answers it?
    ACS-->>C: 4. OTP page with consent checkbox
    C->>ACS: 5. Select consent (the page shows the notification text)
    C->>ACS: 6. Enter the OTP and submit
    ACS->>ACS: 7. Validate the OTP, record the consent (YES, timestamp, source)
    ACS->>TB: 8. Consent (mobile number, card details, timestamp)
    ACS-->>C: 9. Transaction completes
    ACS-->>C: 10. Notification (push or SMS): last four digits, deeplink
    Note over C,TB: Registration continues as in 3.1.2
```

**Steps**

1. **Customer reaches the ACS step.** The customer pays on a merchant site and is sent to Wibmo ACS for authentication.
2. **ACS checks the card.** ACS checks that the card's state is `NOT_REGISTERED` (3.1.1, card passkey details reference), which covers the BIN being enabled, the card not being blocked, and the card having no passkey. It also checks that the transaction amount is inside the range the bank sets for registration. If any check fails, the customer sees the regular OTP page, with no consent checkbox.
3. **ACS asks about the app.** ACS calls TDY BE with the customer's mobile number. TDY BE would answer from its own record of SDK initializations in the app. **Open point 1:** whether this check is still required, and whether TDY BE or the SBIC backend answers it, is to be confirmed with the SDK team.
4. **ACS shows the OTP page.** If everything passes, the page includes the passkey consent checkbox, unchecked by default. The customer can submit the OTP without ticking it.
5. **Customer selects consent.** Once the box is selected, the page shows: "After you complete this transaction you will receive an SMS or push notification to finish registering in the {BankName} app."
6. **Customer enters the OTP and submits.**
7. **ACS validates the OTP and records the consent.** The consent record holds the value (YES), the timestamp, and the source (OTP page).
8. **ACS passes the consent to TDY BE.** The call carries the mobile number, the card hash, the last four digits, the BIN, the network, and the consent timestamp. TDY BE stores the consent, and creates the customer if the mobile number is new.
9. **Transaction completes.** The transaction is authenticated with the OTP and completes as usual, whether or not the customer goes on to register.
10. **ACS notifies the customer.** After the transaction is submitted, ACS sends a push or an SMS. The message mentions the last four digits of the card and carries a deeplink to the SDK home (3.1.2). **Open point 2:** how this is delivered. SBIC does not generate the FCM token and does not want to change its vendor, so the proposal under discussion is an SMS with a deeplink. Not concluded.

The customer then opens the SBIC app from the deeplink, and registration continues as in 3.1.2.

**Variations and error cases**

- **Consent not shown:** the regular OTP page appears when the card is not `NOT_REGISTERED` (the BIN is not enabled, the card is blocked, or the card already has a passkey), the amount is outside the registration range, or (if open point 1 stays) the app is not installed.
- **Customer does not tick consent:** the transaction completes with the OTP, and no registration starts. ACS calls TDY BE and sends the notification only when the box is ticked.
- **Customer ticked consent earlier but never registered:** the checkbox shows again on the next transaction, because it depends on the card state (`NOT_REGISTERED`) and not on past consent. Each tick records the consent again and sends a new notification. Whether to limit how often it is sent is to be decided (open point 11).
- **OTP fails:** the consent is not recorded, and no notification is sent.
- **Customer never opens the app:** no passkey is created, and the transaction is unaffected. Nothing in ACS needs to expire, because there is no request until the customer taps Register.
- **EMI transaction authenticated with OTP:** the consent checkbox is still shown. The UI is still to be concluded (open point 9).

### 3.3 Authentication on later transactions

#### 3.3.1 Deciding how to authenticate

When a customer with a registered passkey pays on a merchant site, ACS decides whether to use the passkey, the passkey plus an OTP, or the OTP alone. The diagram shows the logic. The order of the calls differs by network (see the notes below the steps).

```mermaid
flowchart TD
    S1["1. Customer reaches the ACS authentication step"] --> S2{"2. Passkeys enabled for the BIN?"}
    S2 -- No --> OTP["Regular OTP flow"]
    S2 -- Yes --> S3{"3. Amount within the passkey limit?"}
    S3 -- No --> OTP
    S3 -- Yes --> S4{"4. Passkey registered for the card?"}
    S4 -- No --> OTP
    S4 -- Yes --> S5{"5. RBA rules: step-up needed?"}
    S5 -- No --> S6["6. Passkey only (3.3.2)"]
    S5 -- Yes --> S7["7. Passkey, then OTP (3.3.2)"]
    S6 -- Passkey cannot be completed --> S8["8. Fallback to OTP and re-registration (3.3.3)"]
    S7 -- Passkey cannot be completed --> S8
    S8 --> OTP
```

**Steps**

1. **Customer reaches the ACS step.** The customer pays on a merchant site and is sent to ACS for authentication.
2. **BIN check.** ACS checks that passkeys are enabled for the card's BIN. If not, the customer authenticates with the regular OTP flow.
3. **Amount check.** ACS checks that the transaction amount is within the passkey limit, which is INR 2,000 per transaction. The limit is configurable. Above the limit, the customer authenticates with an OTP.
4. **Registration check.** ACS checks whether the card has a passkey registered. How this is checked depends on the network (Visa, Mastercard and RuPay, see 3.3.2). If there is none, the customer authenticates with an OTP, and the consent checkbox is shown if the card qualifies (see 3.2).
5. **RBA step-up check.** The risk rules configured in RBA decide whether the transaction needs an extra step. For SBIC, the first three passkey transactions of INR 2,000 or less are authenticated with the passkey alone. From the fourth transaction onwards, the customer authenticates with the passkey and an OTP. Whether this step-up is required at all is a question for SBIC (open point 3). If the customer has to enter an OTP anyway, it may be simpler to use the OTP alone than to make the customer go through both.
6. **Passkey only.** The customer authenticates with the passkey. The network flows are in 3.3.2.
7. **Passkey, then OTP.** The customer authenticates with the passkey, and then enters an OTP as a step-up.
8. **Fallback.** If the passkey cannot be completed in step 6 or 7, the customer falls back to an OTP and is offered re-registration (see 3.3.3).

**Notes**

- **Order of checks:** the diagram shows the logic, not the exact sequence of calls. For Visa, passkey authentication is handled by Visa before the transaction reaches ACS. How these checks are applied for Visa is open (open point 24).
- **Rules are configurable:** the amount limit and the step-up rules can be changed by the bank. SBIC's risk team sets the rules in RBA, with Wibmo's help for the first set.
- **SBIC-specific:** the PRD follows SBIC's FSD: INR 2,000 per transaction, and the first three transactions before the passkey plus OTP step-up. Whether the step-up is required at all is open (open point 3).
- **Different browser:** if the customer pays in a browser that does not hold the passkey, no passkey is found in step 4, and the customer uses an OTP.

#### 3.3.2 Network authentication flows (existing)

Authentication with a registered passkey follows the existing flow for each network. Nothing in these flows changes for SBIC, apart from the note below the table. What is specific to SBIC is the decision on how to authenticate (3.3.1) and the fallback (3.3.3).

| Network | How it works today | Notes for SBIC |
|---|---|---|
| Visa | Visa authenticates the passkey with the customer and sends ACS the authentication request with the FIDO extension and the Visa passkey indicator. ACS matches it against the stored registration and responds without a challenge, with an ECI of 05 and a CAVV | Wibmo has not yet implemented Visa's issuer-led solution. Authentication is expected to be similar, and this is tentative. How the amount limit and step-up apply is open (open point 24) |
| Mastercard | ACS asks Mastercard whether the card has a passkey for the browser. Mastercard runs the passkey prompt in a frame on the ACS page and calls ACS back with the result. ACS validates it and passes the result on | No change |
| RuPay (Wibmo passkey) | ACS checks whether a passkey is registered for the current device and browser. It runs the passkey prompt through Tridentity (begin and finish authentication), verifies the result, and passes it on | No change |

**Note on removed registrations.** ACS's own record decides. If ACS has removed a registration (3.4), it does not use that passkey, even if the network still reports one. This matters most for Mastercard, until its deregistration API is integrated (open point 26). The network's answer is used only when ACS has no record.

#### 3.3.3 Fallback to OTP and re-registration

When the passkey cannot be completed, the customer authenticates with an OTP instead. After the fallback, the customer is offered the chance to register a passkey again. The old passkey is removed when the customer opts in, so the new registration is a normal one.

```mermaid
sequenceDiagram
    actor C as Customer
    participant ACS as Wibmo ACS
    participant TB as TDY BE

    C->>ACS: 1. Pays, ACS starts passkey authentication (3.3.2)
    ACS->>C: 2. Passkey prompt
    C-->>ACS: 3. Passkey cannot be completed
    ACS->>ACS: 4. Record the reason where it is known
    ACS-->>C: 5. OTP page with optional checkbox to register a new passkey
    C->>ACS: 6. Enter the OTP, optionally select consent, submit
    opt Consent given
        ACS->>ACS: 7. Validate the OTP, deregister the old passkey, record consent (YES, re-registration)
        ACS->>TB: 8. Deregistered and consent (mobile number, card details, timestamp)
    end
    ACS-->>C: 9. Transaction completes
    opt Consent given
        ACS-->>C: 10. Notification (push or SMS): last four digits, deeplink
        Note over C,TB: 11. The card is now NOT_REGISTERED. Registration continues as in 3.1.2
    end
```

**Steps**

1. **Customer pays.** ACS starts passkey authentication, using the network's existing flow (3.3.2).
2. **Customer sees the passkey prompt.**
3. **Passkey cannot be completed.** This can happen for many reasons: the customer cancels or closes the browser, the prompt times out, there is an error, or the network does not accept the result.
4. **ACS records the reason where it is known.** The recording is covered by the fallback reason audit (log No. 37, see section 9), and what can be recorded depends on what the browser reports (open point 19).
5. **ACS shows the OTP page.** The page includes an optional checkbox to register a new passkey. This box is shown because of the fallback, even though the card has a passkey. When the customer selects it, the page says: "Your existing passkey will be removed. After you complete this transaction you will receive an SMS or push notification to register a new one in the {BankName} app."
6. **Customer enters the OTP,** optionally selects the consent, and submits.
7. **If consent is given, ACS validates the OTP and deregisters the old passkey.** Consent goes back to NO and then to YES, with the source "OTP page, re-registration". If the OTP fails, nothing changes.
8. **ACS tells TDY BE** about the deregistration and the consent, with the timestamp.
9. **Transaction completes.** The transaction is authenticated with the OTP.
10. **ACS notifies the customer.** After the transaction is submitted, ACS sends a push or an SMS, with the last four digits of the card and the deeplink (3.1.2).
11. **Customer registers a new passkey in the app.** The card is now `NOT_REGISTERED`, so this is a normal registration, as in 3.1.2.

**Variations and error cases**

- **Customer does not consent:** the transaction completes with the OTP. The existing passkey stays, and may fail again next time.
- **Customer consents but never registers in the app:** the old passkey is already removed, so the customer uses OTP until they register. The card is `NOT_REGISTERED`, so the customer can register from the app at any time, and the consent checkbox shows again on later transactions.
- **Mastercard:** ACS has no way yet to remove the binding on Mastercard's side. ACS's own record is updated, but Mastercard may still report a passkey when the customer registers again. Integrating Mastercard's deregistration API is a dependency for this journey on Mastercard cards (open point 26).
- **Visa:** Visa's passkey journey runs before ACS. When the customer cancels or fails there, the request reaches ACS as a regular OTP challenge, and the same offer applies. This is tentative for the issuer-led solution.

### 3.4 Deregistration

#### 3.4.1 Passkey status and details

The app learns whether a card has a passkey from the Get card passkey details API, which is described in 3.1.1 (card passkey details reference). The SDK calls it through TDY BE when it initializes. The response gives the card's status, and, when the card is `REGISTERED`, the registration details, including the registration ID that deregistration needs.

In phase one the app shows only "Registered" and a Deregister button for each registered card. (Future scope, for ADCB: a list per card with the device type and the created date, for banks that allow several devices.)

#### 3.4.2 Deregistering passkeys

The customer removes a passkey from the card in Card Control. The journey is the same on every network. The same Deregister API also handles several cards in one request, which is how the first-initialization deregistration works (3.1.1, step 4).

```mermaid
sequenceDiagram
    actor C as Customer
    participant App as SBIC app (Issuer SDK)
    participant TB as TDY BE
    participant ACS as Wibmo ACS
    participant N as Network or Tridentity

    C->>App: 1. Tap Deregister on a registered card
    App->>C: 2. Ask the customer to confirm (SBIC's UI)
    C->>App: Confirm
    App->>TB: 3. Deregister (mobile number, card hash, registration ID)
    TB->>ACS: 4. Deregister (mobile number, card hash and registration ID for each card)
    ACS->>ACS: 5. Check each card belongs to the mobile number and each registration to its card
    ACS->>N: 6. Remove the passkey, where the network supports it (3.4.3)
    N-->>ACS: Removed
    ACS->>ACS: 7. Invalidate on Wibmo's side, mark removed, set consent to NO
    ACS-->>TB: 8. Result for each card
    TB-->>App: 9. Result
    App->>C: 10. Show the outcome and refresh the card
```

**Steps**

1. **Customer taps Deregister** on a registered card in Card Control.
2. **App asks for confirmation.** Whether to ask, and the wording, is SBIC's decision.
3. **App calls TDY BE** through the SDK, with the mobile number, the card hash, and the registration ID that came from the card details.
4. **TDY BE calls ACS.** The Deregister API takes one mobile number and one or more cards. Each card has a card hash and a registration ID, and all three are mandatory.
5. **ACS checks the request.** ACS checks that each card belongs to the mobile number, and that each registration exists, is active, and belongs to its card.
6. **ACS removes the passkey on the network side.** How this works for each network, including where the network has no removal call, is in 3.4.3.
7. **ACS invalidates the passkey on Wibmo's side.** For every network, ACS marks its own record removed, records who or what removed it and why (the customer, the IVS Portal, a card lifecycle change, fallback re-registration, or first initialization), and sets consent to NO. It updates its record only after the network side is done.
8. **ACS returns a result for each card.** The result values are in 3.4.4.
9. **TDY BE updates its copy** and returns the result to the SDK.
10. **App shows the outcome.** The app refreshes the card, which now shows Register.

**Variations and error cases**

- **Registration already removed, or not found:** ACS treats it as removed and returns success for that card (3.4.4).
- **Network call fails:** ACS keeps its record unchanged for that card, returns `FAILED`, and the customer can retry (3.4.4).
- **A card or registration does not match:** ACS refuses that card with a generic error. The other cards in the request are processed.
- **Several cards in one request:** each card is handled on its own, and the result lists each card.

**Future scope, for ADCB.** The registration ID identifies a card on one device, so a bank with several devices per card can remove one device's passkey by sending that registration ID. The open point is whether a bank-side device reference is also needed (open point 33).

#### 3.4.3 What happens on each network

When a passkey is removed, ACS removes it on the network side where it can, and always invalidates the passkey on Wibmo's side, for every network.

| Network | What happens | Notes for SBIC |
|---|---|---|
| Visa | ACS calls Visa's Delete Passkey for the registration, with a deletion reason code. ACS also invalidates the passkey on Wibmo's side and marks its record removed | Wibmo has not yet implemented Visa's issuer-led solution, so this is tentative |
| Mastercard | ACS invalidates the passkey on Wibmo's side and marks its record removed. There is no Mastercard removal call yet, so the binding stays on Mastercard's side | Integrating Mastercard's deregistration API needs to be done (open point 26). It is a dependency for re-registration on Mastercard cards |
| RuPay (Wibmo passkey) | ACS invalidates the key on Wibmo's side, in Tridentity and in the ACS record. The key stays on the phone, but it can no longer be used | Removing a single device is not available yet, only all devices for a card (open point 22) |

**Which record decides.** ACS's own record decides, at authentication and at registration. If ACS has removed a registration, it does not use that passkey, even if the network still reports one. The network's answer is used only when ACS has no record (see 3.1.7, case 1). This matters most for Mastercard, until the deregistration API is integrated.

#### 3.4.4 Deregistration result and when the records disagree

The same set of results applies to every network. The API returns one result for each card.

| Result | Meaning | What the SDK does |
|---|---|---|
| `DEREGISTERED` | The passkey was invalidated and ACS's record is updated | Shows success and refreshes the card |
| `NOT_FOUND` | The registration was already removed, or the network says it has no such passkey | Treated as success. Refreshes the card |
| `NOT_ALLOWED` | The card does not belong to this mobile number, the registration does not belong to the card, or it cannot be removed | Shows a message |
| `FAILED` | The network or Wibmo side could not complete the removal | Shows a retry option. ACS keeps its record unchanged |

**When the records disagree**

| Case | What disagrees | What happens |
|---|---|---|
| 1 | ACS has the registration, but the network says there is no passkey | ACS treats this as success, removes its record and returns `NOT_FOUND` (3.1.7 case 2) |
| 2 | The network removal succeeds, but ACS cannot update its own record | ACS retries the update. It does not use the passkey again while the update is pending, and it returns `DEREGISTERED` once the record is updated. If it cannot be completed, the result is `FAILED` and the customer can retry |
| 3 | Mastercard (no removal call yet) | ACS's record is updated and the result is `DEREGISTERED`. The binding stays on Mastercard's side, and ACS's record decides (3.4.3) |

**Customer-visible effect.** After a successful removal, the next payment on that device falls back to OTP (3.3). If the customer wants a passkey again, they register again from the app.

#### 3.4.5 Deregister all passkeys for a mobile number (to explore)

To be explored with engineering: whether ACS can deregister all passkeys for a given mobile number in a single request. It would let TDY BE clear everything at the first initialization, including a card that is not in the app's card list. The card-by-card Deregister API in 3.4.2 covers the cards the app knows about. If a call is added, it would be authenticated, take the mobile number only, be repeatable without harm, and return a result for each card.

### 3.5 New phone or reinstall

When the customer moves to a new phone, or reinstalls the SBIC app, the passkeys registered earlier must stop working and the customer must be able to register again. This needs nothing from SBIC (open point 4). A new phone or a reinstall is a first initialization of the SDK in the app, so the deregistration in 3.1.1 (steps 3 and 4) runs.

**What happens**
1. The customer installs the SBIC app, signs in, and opens Card Control.
2. This is the first initialization of the SDK in the app. TDY BE gets the card states from ACS and deregisters every registered card (3.1.1, 3.4.2).
3. ACS invalidates each passkey on Wibmo's side and on the network where it can (3.4.3), and sets consent to NO.
4. The cards show `NOT_REGISTERED`, and the customer registers again as in 3.1.1.

**Variations and error cases**
- **Customer reinstalls on the same phone:** the passkey stays on the phone, but ACS no longer recognises it, so it can no longer be used. The customer registers again.
- **Customer keeps the old phone and installs the app on a new one:** the passkey on the old phone is invalidated in the same way.
- **Deregistration fails or is delayed:** registration is held until it succeeds (3.1.1). Until then the customer authenticates with an OTP if the passkey cannot be used.
- **Mastercard:** ACS invalidates the passkey on Wibmo's side, but the binding stays on Mastercard's side until its deregistration API is integrated. This is a dependency for registering again on Mastercard cards (open point 26).
- **Customer clears the app's data or restores a backup:** the SDK treats it as a new install, and the passkeys are deregistered even if the device still holds them (open point 32).
- **Card not in the app's card list:** the card is not deregistered by the card-by-card call. A call that deregisters all passkeys for a mobile number would cover it (3.4.5, to explore).

**Events and records.** ACS keeps TDY BE's copy in step by sending it events (section 4.4). No events are sent to SBIC (open point 5). The SBIC app is told the result of each registration through the SDK callback. The passkey report covers SBIC's reporting needs (section 6).

---

## 4. Requirements

This section lists what the solution must do. The detail is in section 3. Bank controls, rules and limits are in section 5, and reporting is in section 6.

### 4.1 Registration

#### 4.1.1 Eligibility and entry points

- Passkeys are enabled by BIN and network, and registration can be blocked on a specific card.
- ACS gives each card a state: `NOT_AVAILABLE` (with a reason), `NOT_REGISTERED` or `REGISTERED` (3.1.1).
- Registration is available only on a device that can create passkeys (the SDK checks), and only while the card has no passkey. The limit is one device per card for SBIC, and it is configurable.
- The customer starts registration by tapping Register in the SBIC app, or from a notification whose deeplink opens the SDK home.
- The app passes consent as true when the customer taps Register.

#### 4.1.2 Consent and notification

- The OTP page shows the consent checkbox whenever the card is `NOT_REGISTERED` and the amount is inside the registration range the bank sets. It shows again on later transactions until the customer registers. Whether the app must also be confirmed as installed is open (open point 1).
- When the box is selected, the page says the customer will get an SMS or push notification to finish registering in the {BankName} app.
- ACS records the consent, passes it to TDY BE, and sends the notification after the transaction is submitted. The message has the last four digits of the card and a deeplink. How it is delivered is open (3.2).
- Each consent change is a record: the value, the timestamp, and the source (OTP page, app, re-registration, deregistration, first initialization). Consent goes back to NO on deregistration.
- The registration request is created when the customer taps Register. It expires after 300 seconds (configurable), set by ACS. Only one request is active per card, and a newer one replaces an older one.

#### 4.1.3 Registration in the SBIC app

- Registration completes only in the SBIC app, after the customer has signed in.
- The registration page is controlled by ACS and opens in a secure browser. It works the same way on every network, and Visa is tentative (3.1.3 to 3.1.5).
- ACS does not trust the card sent by the SDK. It checks that the card belongs to the mobile number and re-runs the eligibility checks when the request is made (3.1.1).
- The SDK receives a standard result on every network: `APPROVED`, `FAILED` (with a reason), `CANCELLED` or `EXPIRED`, fetched from TDY BE (3.1.6).
- ACS is authoritative for the passkey state. TDY BE keeps a copy. If the card state and the registration journey disagree, the registration journey is the final authority (3.1.7).
- ACS stores each registration with a registration ID and the browser device ID captured during registration.

#### 4.1.4 First initialization

- On the first initialization of the SDK in the app, all registered passkeys for the mobile number are deregistered. It runs only in an authenticated, signed-in session, and registration waits until it succeeds (3.1.1, 3.5).

### 4.2 Authentication on later transactions

#### 4.2.1 Choosing the authentication method

- A transaction is authenticated with a passkey only if the BIN is enabled, the amount is within the passkey limit, and the card has a registered passkey. Otherwise the customer authenticates with an OTP.
- The passkey limit is INR 2,000 per transaction for SBIC, and it is configurable.
- Risk rules in Wibmo RBA decide whether a passkey is used alone or with an OTP as a step-up. For SBIC, the first three passkey transactions use the passkey alone. Whether the step-up is needed at all is to be confirmed with SBIC (3.3.1).

#### 4.2.2 Network authentication

- Authentication with a registered passkey follows the existing flow for each network: Visa (tentative for the issuer-led solution), Mastercard and RuPay (3.3.2).
- ACS's own record decides. A registration that ACS has removed is not used, even if the network still reports a passkey.
- The authentication mode is passed to SBIC in the CAVV (section 6).

#### 4.2.3 Fallback and re-registration

- Whenever the passkey cannot be completed, the customer authenticates with an OTP instead.
- After a fallback, the OTP page offers an optional checkbox to register a new passkey, and the text says the existing passkey will be removed. If the customer opts in, ACS removes the old passkey once the OTP is validated, and the new registration is a normal one (3.3.3).
- ACS records the reason for the fallback where it is known.

### 4.3 Managing passkeys

#### 4.3.1 Passkey status

- The app shows "Registered" and a Deregister button for each registered card, from the card details (3.4.1). (Future scope, for ADCB: a list with the device type and the created date.)

#### 4.3.2 Deregistration

- The customer taps Deregister on a card. The API takes a mobile number and one or more cards, each with a card hash and a registration ID, all mandatory (3.4.2).
- ACS removes the passkey on the network side where the network supports it, always invalidates it on Wibmo's side, and sets consent to NO (3.4.3). The experience is the same on every network.
- A new phone or a reinstall needs no action from SBIC (3.5).

### 4.4 Interfaces and events

#### 4.4.1 APIs between TDY BE and ACS

| API | Called by | Purpose | Section |
|---|---|---|---|
| Get card passkey details | TDY BE to ACS | The state of each card, and the registration details when `REGISTERED`, for one mobile number and several cards | 3.1.1, 3.4.1 |
| Generate registration URL | TDY BE to ACS | Checks the card and returns the single-use URL, valid for 300 seconds | 3.1.1 |
| Deregister | TDY BE to ACS | Removes passkeys for one mobile number and several cards (card hash and registration ID for each) | 3.4.2 |
| Deregister all for a mobile number (to explore) | TDY BE to ACS | Removes every passkey for a mobile number | 3.4.5 |
| App installed check | ACS to TDY BE (or the SBIC backend, open point 1) | Tells ACS whether the SBIC app is installed | 3.2 |

The calls between the SDK and TDY BE (get the card list, create a registration request, report a cancellation, get the request result) are in the SDK team's document. The TDY BE to ACS interface is to be confirmed (open point 20).

#### 4.4.2 Events from ACS to TDY BE

- ACS sends TDY BE an event for consent given on the OTP page, for a registration result, and for every deregistration (by the customer, the IVS portal, a card lifecycle change, fallback re-registration, or first initialization), with the reason.
- Each event has an event ID and a timestamp. ACS retries until TDY BE acknowledges it. TDY BE ignores duplicates and older events.
- TDY BE can always reconcile by calling Get card passkey details, because ACS is authoritative.
- **No events are sent to SBIC.** The SBIC app gets the registration result through the SDK callback.

### 4.5 Security and audit

These rules are described in the flows. They are collected here so that they can be reviewed together.

**Security**

- The registration URL is single-use and valid for 300 seconds. ACS expires it (3.1.1).
- Registration happens only after the customer has signed in to the SBIC app.
- ACS does not trust the card sent by the SDK or TDY BE. It checks that the card belongs to the mobile number, and re-runs eligibility when the request is made (3.1.1).
- TDY BE to ACS calls are server to server and authenticated. ACS checks that every card belongs to the calling bank.
- The first-initialization deregistration runs only in an authenticated, signed-in session, so it cannot be triggered for another mobile number (3.1.1).
- Deregistration needs the mobile number, a card hash and a registration ID, and ACS checks each against the others (3.4.2).
- The private key stays on the customer's device. It is never sent to Wibmo or the network.
- ACS's own record decides whether a passkey is used, including when the network still reports a passkey that ACS has removed (3.4.3).

**Audit**

- ACS records the reason for a fallback to OTP, where it is known (3.3.3).
- ACS keeps each consent record (value, timestamp, source), and a history of status changes and key updates for every registration (6.4).
- Each deregistration records who or what removed the passkey, and why (3.4.2).
- Every event has an event ID and a timestamp, so that TDY BE and Wibmo can trace and reconcile it (4.4.2).

---

## 5. Bank controls, rules and limits

SBIC controls how passkeys are enabled, registered and used. Wibmo sets these values on SBIC's behalf, and the IVS Portal shows them (5.4).

### 5.1 Enablement and blocking

- **By BIN.** Passkeys are enabled by BIN at ACS. SBIC provides the list of eligible BINs.
- **By network.** Visa (issuer-led solution, tentative), Mastercard and RuPay are enabled separately.
- **Blocking registration on a card.** SBIC can block new registrations on an individual card. It is a feature on the IVS Portal, and later the block can also be set through an API or a risk rule:
  - SBIC enters a card number.
  - ACS checks that the card belongs to SBIC's BIN range.
  - ACS blocks registration on it, and SBIC can lift the block.
  - A blocked card returns `BLOCKED_BY_BANK` (3.1.1). The customer can still deregister existing passkeys, and existing passkeys stay usable for payments.
  - If a passkey is already registered on the card, SBIC uses the existing registered-passkeys view on the IVS Portal to find it and remove it. ACS then sets consent to NO and sends TDY BE a deregistration event (reason: removed by the bank).

### 5.2 Registration controls

- **Registration amount range.** SBIC sets a minimum and maximum transaction amount, both inclusive. The consent checkbox on the OTP page is shown only when the transaction amount is inside the range. The range does not apply to registration inside the app, which has no transaction amount, and it does not affect the card states. There is one range per bank. A range per BIN range can come later.
- **Device limit.** The maximum number of devices a card can have a passkey on. It is one for SBIC, because the SBIC app is bound to a single device. The limit is configurable. (Future scope, for ADCB: several devices per card, using the registration ID to target a device.)
- **EMI.** On an OTP-authenticated EMI transaction, the consent checkbox is still shown. The UI and the configured limits it depends on are open (open point 9).

### 5.3 Authentication controls

- **Passkey amount limit.** Passkey-authenticated transactions are limited to INR 2,000 per transaction for SBIC. The limit is configurable. Above it, the customer authenticates with an OTP. It is separate from the registration range, so SBIC can set different values for each.
- **Step-up rule.** The first three passkey transactions of INR 2,000 or less are authenticated with the passkey alone. From the fourth, authentication is passkey plus OTP. It is configured in Wibmo RBA. Whether it is needed at all is open (open point 3).
- **Blocking passkey use on a card.** This is a separate control from blocking registration (5.1). SBIC stops a card's passkey from being used to authenticate transactions, without removing it, and the customer falls back to OTP. SBIC staff do this on the IVS Portal by entering the card number, and ACS checks that the card belongs to SBIC's BIN range. Later, it can also be done through an API or a risk rule. There is no SFTP option. Whether SBIC needs this control at all is to be confirmed (open point 7).
- **EMI.** EMI transactions are never authenticated with a passkey. They use an OTP.

### 5.4 Operations and passkey management (IVS Portal)

- **Configuration screen.** One IVS Portal screen shows SBIC's passkey settings: the device limit, the amount ranges, and the SMS settings. It also gives an overview of which passkey solution is enabled for each network, and whether it applies to all cards, selected BINs or excludes blocked cards.
- **Editing.** The screen shows SBIC's settings. Wibmo changes the values on request. Editing from the portal comes later.
- **Blocking registration.** The IVS Portal feature in 5.1.
- **Registered passkeys.** The existing IVS Portal view lets SBIC find the passkeys registered for a card and remove them.
- **Communication templates.** For each event, SBIC chooses whether an SMS is sent at all. For the events it sends, SBIC configures the template. The events are successful and unsuccessful registration and deregistration. Deregistration templates can differ by reason: customer-initiated, bank-initiated, card lifecycle change, and a new phone or reinstall (first initialization). The notification that carries the last four digits of the card and the deeplink is configured here too. The template variables, such as device name and date, are to be confirmed.

### 5.5 Summary of controls

| Control | SBIC value | Configurable | Where it is set |
|---|---|---|---|
| BIN enablement | The BIN list SBIC provides | Yes | ACS, shown on the IVS Portal |
| Block registration on a card | Card by card | Yes | IVS Portal. API or risk rule later |
| Registration amount range | To be provided by SBIC | Yes | IVS Portal |
| Device limit | One (phase one) | Yes | IVS Portal |
| Passkey amount limit | INR 2,000 per transaction | Yes | IVS Portal |
| Step-up rule | First three passkey only, then passkey plus OTP (to be confirmed) | Yes | Wibmo RBA |
| Block passkey use on a card | Card by card, if SBIC needs it | Yes | IVS Portal. API or risk rule later |
| SMS on or off, and templates | To be provided by SBIC | Yes | IVS Portal, communication hub |

---

## 6. Reporting and authentication indicator

### 6.1 Authentication indicator in the CAVV

ACS passes the authentication mode to SBIC in the CAVV for each network. SBIC reads it on its side. These are the values from SBIC's FSD.

**Visa** (CAVV, field D126, sub-element 09)

| Authentication | Value |
|---|---|
| OTP with SMS | 2 |
| OTP with email | 5 |
| Issuer SDK | 9 |
| Flashpay | 7 |
| Issuer passkey | 95 |
| Visa passkey | 90 |
| Step-up OTP | 92 |
| Step-up email | 93 |

**RuPay** (NPCI flag in position two of the CAVV, DE48 Tag 100)

| Authentication | Value |
|---|---|
| OTP with SMS | 02 |
| OTP with email | 05 |
| Issuer SDK | 09 |
| Flashpay | 95 |
| Issuer passkey (RuPay passkey) | 07 |
| Step-up OTP | 92 |
| Step-up email | 93 |

**Mastercard.** The authentication indicator (AAV) needs a discussion between SBIC, Mastercard and Wibmo (open point 10).

**Notes**
- On a passkey plus OTP step-up (3.3.1), the step-up value applies.
- For Visa, the FSD lists both an issuer passkey value and a Visa passkey value. Which one applies to the issuer-led solution is to be confirmed (open point 12).

### 6.2 Transaction report

SBIC wants the standard transaction report to carry a passkey-authentication indicator. **This is yet to be finalized.** The values the indicator can hold, and where it sits in the report, are not yet clear (open point 13).

### 6.3 Passkey report and statistics

- SBIC wants a separate passkey report, with passkey statistics in the same format as the Merchant SDK dashboard.
- The format, the events it covers, the delivery channel (portal, SFTP or API) and how often it runs are to be confirmed (open point 14).
- Deregistrations from the first initialization appear in the report with their reason.
- The FSD lists "additional reports or dashboards beyond the standard passkey indicator in the transaction report" as out of scope. So the scope of this report needs agreeing with SBIC.

### 6.4 Registration data kept for analysis

- When a passkey is registered, ACS stores the ACS and DS transaction IDs received at registration in the card-key mapping record, and adds an insertion time to each mapping record. This lets SBIC and Wibmo trace a later transaction back to the registration that created the passkey.
- For in-app registration, which is an API transaction, the DS transaction ID is likely to be empty. This is to be confirmed.
- ACS also keeps an audit history of status changes and key updates in the mapping record.
- ACS keeps a record of each consent change: the value (YES or NO), the timestamp, the card, the consent text, and the source (the OTP page, the app, re-registration, deregistration or first initialization). The NO entries are kept, so the history shows when consent was given and withdrawn.
- ACS stores the registration ID and the browser device ID with each registration.
- How long the history and the consent record are kept, and whether SBIC can see them, are open (open point 27).

---

## 7. Open points

The open points are grouped by who needs to act. The numbers are the ones used in the references throughout this document.

### 7.1 For SBIC to decide or provide

| No. | Open point | Owner | Related section |
|---|---|---|---|
| 1 | Is the check that the SBIC app is installed still a hard requirement for showing consent? Or can registration be triggered on any device, whether or not the app is present? If it stays, who answers it: TDY BE, from its record of SDK initializations, or the SBIC backend? To be confirmed with the SDK team. | SBIC, SDK team | 2.1, 3.2 |
| 2 | How the customer is notified to complete registration in the SBIC app. SBIC does not generate the FCM token and does not want to change its vendor. Proposal under discussion: Wibmo sends an SMS with a deeplink to the SDK home, with the last four digits of the card in the message. Not concluded. | SBIC | 2.1, 3.2 |
| 3 | Is the step-up from the fourth transaction (passkey plus OTP) required at all? If the customer has to enter an OTP anyway, it may be simpler and more secure to authenticate with the OTP alone, instead of making the customer go through both a passkey and an OTP every time. Ask SBIC. | SBIC | 2.1, 3.3.1 |
| 4 | Confirm with SBIC that a new phone or a reinstall needs no action from SBIC, because the first initialization of the SDK deregisters the old passkeys (3.5). | SBIC | 2.1, 3.5 |
| 5 | Confirm with SBIC that no server-side events are needed in phase one. The SBIC app gets the registration result through the SDK callback, and ACS sends its events to TDY BE only. If SBIC wants events for its own records, they are added later (4.4.2). | SBIC | 3.5, 4.4.2 |
| 6 | SBIC to provide the registration amount range (minimum and maximum) that decides when the consent checkbox is shown. | SBIC | 5.2 |
| 7 | Whether SBIC needs the separate control to block passkey use on a card. The channel is decided: the IVS Portal first, and an API later as required. | SBIC | 5.3 |
| 8 | SBIC's FSD asks for controlled enablement of specific cards in UAT and production. Rollout is by BIN only, with dedicated test BINs for UAT, and registration can be blocked on individual cards. Confirm with SBIC. | SBIC | 5.1 |
| 29 | When the customer opens the SDK home from the notification deeplink, should the app go to card selection, or open with the card pre-selected and go straight to registration? A pre-selected card would need the card in the deeplink, which raises security and complexity questions. | SBIC, SDK team | 3.1.2 |

### 7.2 SBIC together with Wibmo

| No. | Open point | Owner | Related section |
|---|---|---|---|
| 9 | UI for the consent checkbox on OTP-authenticated EMI transactions, and the configured limits it depends on (currently as proposed in the FSD). | SBIC and Wibmo product | 2.1 |
| 10 | Authentication indicator for Mastercard (AAV): needs a discussion between SBIC, Mastercard and Wibmo. | SBIC, Mastercard, Wibmo | 2.1 |
| 11 | How often a notification can be sent for the same card when the customer ticks consent on several transactions, and whether there is a limit (for example one per day). | SBIC and Wibmo product | 3.2 |
| 12 | Which Visa authentication value applies to the issuer-led solution: issuer passkey (95) or Visa passkey (90). | SBIC, Wibmo product | 6.1 |
| 13 | The passkey-authentication indicator in the standard transaction report: the values it holds and where it sits in the report. Yet to be finalized. | SBIC, Wibmo product | 6.2 |
| 14 | The separate passkey report: the format, the events covered, the delivery channel and the frequency. The scope against the FSD's out-of-scope note on additional reports. | SBIC, Wibmo product | 6.3 |
| 15 | Values still to be set: how long ACS retries an event to TDY BE and how often (4.4.2). The registration URL validity is 300 seconds and is configurable. | Engineering and SBIC | 3.1.1, 4.4.2 |
| 16 | Card lifecycle. What happens to a passkey when the card is blocked, replaced, expires or is closed, or when the customer uninstalls the app. This is expected to follow the existing handling. Confirm with SBIC. | SBIC and Wibmo product | 3.4 |

### 7.3 For engineering

| No. | Open point | Owner | Related section |
|---|---|---|---|
| 17 | Which in-app browser views are supported for the passkey journey. Passkeys need a secure system browser context that supports WebAuthn, not an embedded web view. | Engineering, SDK team | 2.3 |
| 18 | How the Issuer SDK checks that the device can create passkeys (for example the OS version, and a biometric or screen lock set up), and the minimum versions to show in the message. The SDK document says Android 14+ and iOS 16+, which looks restrictive for Android. The SDK does not start a request on a device that cannot create passkeys, and nothing about the device goes to ACS. | Engineering, SDK team | 3.1.1 |
| 19 | WebAuthn returns a single error for a customer cancel, a decline, a timeout and a missing passkey, so ACS cannot tell them apart. We map these to the `CANCELLED` result. Engineering to confirm whether the cases can be separated, and the mapping. | Engineering | 3.1.5, 3.1.6 |
| 20 | The TDY BE to ACS interface. Confirm the APIs (Get card passkey details, Generate registration URL, Deregister with several cards), the request ID, ACS expiring the request after 300 seconds and telling TDY BE, and how TDY BE to ACS calls are authenticated. | Engineering, SDK team | 3.1.1, 4.4.1 |
| 21 | Which device details the registration script can capture and pass to ACS to store, for the future list of passkeys per card (ADCB). The browser's user agent gives the operating system and browser, but not reliably the phone model or a name the customer would recognise. Phase one shows only "Registered". | Engineering | 3.4.1 |
| 22 | RuPay deregistration of a single device. Tridentity today removes all devices for a card. It needs to support removing one device by registration ID for banks that allow several devices. Phase one removes the single passkey. | Wibmo engineering | 3.4.3 |
| 23 | Confirm the browser device ID stays stable for a device, because registration always opens from the app in the same secure browser, and Wibmo passkey authentication recognises the browser by it. What happens if the customer clears browser data. | Engineering | 3.1.5, 3.3.2 |
| 28 | How ACS knows that a card belongs to a mobile number outside a transaction. Options: (a) SBIC sends the card hash and mobile number in an authenticated, signed-in session, and ACS trusts SBIC for ownership; (b) ACS calls an SBIC API to confirm. If ACS already holds the card and mobile data, ACS checks it directly. | Engineering | 3.1.1, 4.5 |
| 30 | Whether ACS can deregister all passkeys for a mobile number in a single request. It would also cover a card that is not in the app's card list at the first initialization. | Engineering | 3.4.5 |
| 31 | The SDK's passkey integrity check, which finds out whether a registered passkey still exists on the device. Feasibility is pending. | SDK team | 3.1.7 |
| 32 | How "first initialization" is detected, and what happens when the customer clears the app's data or restores a backup. Clearing the data is treated as a new install, and the passkeys are deregistered even if the device still holds them. The customer registers again. Also, customers who registered a passkey before the SBIC app flow goes live lose it at their first initialization. Confirm both are acceptable. | SDK team | 3.1.1, 3.5 |

### 7.4 For Wibmo product, engineering and the networks

| No. | Open point | Owner | Related section |
|---|---|---|---|
| 24 | How the checks in 3.3.1 (amount limit and RBA step-up) are applied for Visa on the issuer-led solution, because Visa handles passkey authentication before the transaction reaches ACS. | Wibmo product and engineering | 2.1, 3.3.1 |
| 25 | Wibmo has not yet implemented Visa's issuer-led solution. The Visa registration flow in 3.1.3 is our tentative understanding, based on Visa's issuer implementation guide. The build, and the details of Visa's calls, need confirming. | Wibmo product and engineering, Visa | 3.1.3 |
| 26 | Mastercard deregistration. Wibmo needs to integrate Mastercard's deregistration API, so that removing a passkey also removes the binding on Mastercard's side. Until then, ACS invalidates the passkey on Wibmo's side and its own record decides (3.4.3). **This is a dependency for re-registration on Mastercard cards** (3.3.3, the first-initialization deregistration in 3.1.1, and deregister then register again): Mastercard may still hold the old binding, so its Lookup can report that a passkey exists (3.1.7, case 1) and registration can fail. Engineering to also confirm whether Mastercard's Binding API can create a new binding over an existing one for the same card and browser. | Wibmo product and engineering, Mastercard | 3.1.1, 3.3.3, 3.4.3 |
| 27 | The retention period for the registration audit history and the consent record, and whether SBIC can see them. | Wibmo product | 6.4 |
| 33 | Multi-device banks such as ADCB. The registration ID identifies a card on one device and is proposed for deregistering a specific device. Confirm whether a bank-side device reference is also needed, and whether a device identifier is needed before the passkey options are shown (to say "registered on this device" or "device limit reached"). | Wibmo product, ADCB | 3.4.2, 8.3 |

---

## 8. ADCB callouts and variants

This section shows how ADCB differs from SBIC. The separate ADCB PRD reuses the common flows in this document and covers the differences in detail.

### 8.1 What carries over from this PRD

The card passkey details (3.1.1, 3.4.1), the registration result (3.1.6), deregistration (3.4), the bank controls (section 5) and the reporting (section 6) apply to ADCB too. ADCB has no Issuer SDK and no TDY BE, so the bank backend calls the same ACS interfaces (4.4.1) directly. Where ADCB differs, the differences are in 8.2 and 8.3.

### 8.2 Variants: SBIC and ADCB

| Area | SBIC | ADCB |
|---|---|---|
| Networks | Visa (issuer-led, tentative), Mastercard and RuPay | Mastercard in-app. Visa and Jaywan through the Wibmo passkey solution |
| Registration entry | Consent on the OTP page, or start from the app. Registration always completes in the SBIC app | No inline registration. Registration starts and completes in the bank app |
| Who starts registration | The customer, from the app or from a notification | The bank backend creates the registration session server to server |
| Device limit | One, configurable | More than one, configurable by the bank |
| Card states | One state per card (3.1.1) | Several devices per card: the card details list each registration (future scope) |
| Device identity | None before registration. After registration, the registration ID identifies a card on a device | The bank maintains the device binding. Mastercard has a binding ID per device. Wibmo passkey: as SBIC |
| Cards per registration request | One | One or several, with one consent covering all of them. All the cards in one request must belong to the same passkey solution provider |
| Deregistration | Per card, by mobile number, card hash and registration ID, in batches. A new phone or a reinstall deregisters automatically (3.5) | Per device by registration ID, and in batches of several cards and devices in one request |

### 8.3 What ADCB needs on top

- **Multi-device handling.** The device limit is above one. The card details list a registration for each device, and the customer can view and remove each device's passkey (3.1.1, 3.4.1). With Mastercard, each device has its own binding ID. A device identifier before the passkey options are shown would let ACS say "registered on this device" or "device limit reached" (open point 33).
- **Multi-card registration.** One registration request can cover several cards, with one consent. All the cards in the request must belong to the same passkey solution provider. If they don't, ACS rejects the request. Each card gets its own result (log No. 05).
- **Device-specific and batch deregistration.** One deregistration request can remove one or several cards and one or several devices, with a result for each (log No. 13).

---

## 9. Appendix: log items covered in this PRD

This table maps the items in the Passkey Enhancement Log to the sections of this PRD where they are covered. Items that are not covered are listed after the table.

| Log No. | Item | Where it is covered |
|---|---|---|
| 01 | Passkey status check API | 3.1.1, 4.4.1 (Get card passkey details) |
| 02 | Inline consent eligibility check | 3.2, 4.1.2 |
| 03 | Registration request API, built-in validation | 3.1.1, 3.1.2, 3.3.3 (Generate registration URL) |
| 04 | Network-agnostic registration API with provider routing | 3.1.1 to 3.1.5 |
| 05 | Multi-card registration | 8.3 (ADCB) |
| 06 | Scenario-specific consent text | 3.2, 3.3.3 |
| 09 | Registration result delivery to the bank | 3.1.6, 4.4.2 (to TDY BE, and the SDK callback to the app) |
| 10 | Issuer application SDK-orchestrated registration | 3.1.1, 3.1.2 |
| 12 | Passkey and device visibility on the IVS Portal | 5.4 (the existing registered-passkeys view) |
| 13 | Deregistration API | 3.4.2, 8.3 |
| 17 | Registration notification | 3.2, 3.1.2 (open point 2) |
| 18 | Deregistration webhooks | 4.4.2 (events go to TDY BE, none to SBIC in phase one, open point 5) |
| 19 | Communication hub for passkey | 5.4 |
| 20 | Card-level passkey authorization | 5.1 (block registration only) |
| 21 | Device cap configuration | 2.1, 5.2 |
| 23 | IVS Portal passkey configuration screen | 5.4 |
| 24 | Passkey block and unblock | 5.3 (a separate control, portal first, open point 7) |
| 25 | Passkey solution and BIN coverage overview | 5.4 |
| 26 | Edit passkey configuration from the portal | 5.4 (a later step) |
| 30 | EMI on passkey | 2.1, 3.2, 5.2, 5.3 (open point 9) |
| 31 | Passkey reporting | 6.3 (open point 14) |
| 32 | Bank app installed check during consent | 3.2, 4.4.1 (open point 1) |
| 33 | Passkey registration amount limit | 3.2, 5.2 |
| 34 | Passkey payment amount limit | 3.3.1, 5.3 |
| 35 | Card-key mapping table enhancements | 6.4 |
| 36 | Card-key mapping audit history | 6.4 (open point 27) |
| 37 | Assertion fallback reason audit | 3.3.3 |
| 38 | View passkeys API | 3.4.1 (Get card passkey details). The list per card is future scope |

**Not covered in this PRD**

| Log No. | Item | Reason |
|---|---|---|
| 07 | Pending registration handling | Removed from the ADCB callouts for now |
| 08 | Concurrent registration conflict handling | Not part of SBIC's ask |
| 11 | Issuer passkey registration on the net-banking portal | Not part of SBIC's ask |
| 14 | Lost or compromised device deregistration path | Not part of SBIC's ask |
| 15, 16 | Passkey validity configuration, automatic expiry | Raised by ICICI, not by SBIC |
| 22 | Registration entry-point restriction | Removed for now |
| 27, 28, 29 | International transactions and customers | Not part of SBIC's ask |
