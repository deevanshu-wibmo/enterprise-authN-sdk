# SBI Card (SBIC) Passkey: Product Requirements

Passkey registration and authentication for SBI Card across Visa, Mastercard and RuPay.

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

---

## 2. Scope

### 2.1 In scope

**Networks**
- Visa (issuer-led solution), Mastercard and RuPay.

**Registration**
- Passkeys are enabled by BIN at ACS, and registration can be blocked on a specific card (5.1).
- The customer can register from the SBIC app, or give consent on the OTP page and then complete registration in the app. Registration always completes in the SBIC app, on the device where the app is installed (3.1, 3.2).
- Whether the SBIC app must be confirmed as installed, and how the customer is notified, are open (open points 1 and 2).
- One device per card for SBIC. The limit is configurable, and is required for non-Indian banks such as ADCB (5.2).
- On an OTP-authenticated EMI transaction, the consent checkbox is still shown (open point 9).

**Authentication on later transactions**
- A registered passkey authenticates eligible transactions up to the passkey amount limit, with a step-up configured in RBA (3.3.1, 5.3). Whether the step-up is needed is open (open point 3).
- Whenever the passkey cannot be completed, the customer falls back to OTP and is prompted to register again (3.3.3).
- Passkey authentication on Visa's issuer-led solution is similar to the merchant-led solution that is implemented today. How the RBA controls apply is open (open point 24).

**Deregistration and device change**
- The customer views and removes passkeys from the SBIC app, with the same experience on every network (3.4).
- On a device change, SBIC deregisters the old device through Wibmo's API and stores the identifiers ACS sends it (3.5).

**Reporting and indicators**
- ACS passes the authentication mode to SBIC in the CAVV. For Mastercard this is to be confirmed (6.1, open point 10).
- Passkey data appears in the transaction report, and a separate passkey report is generated (6.2, 6.3).

### 2.2 Out of scope

- Registering a passkey on the ACS page itself. Consent can be given there, but registration completes in the SBIC app.
- Passkey registration or authentication in page-overlay scenarios.
- Passkey registration as part of the Issuer SDK MFA registration flow.
- Passkey registration on Issuer SDK based transactions.
- Showing EMI options for passkey transactions.
- UI handling before the Issuer SDK starts registration and after it returns the final result.
- Merchant-side integration changes.

### 2.3 Assumptions

- The customer does not need to be registered for the Issuer SDK MFA flow to register a passkey.
- SBIC provides the list of eligible BINs.
- In-app journeys open the ACS page in a secure browser context that supports WebAuthn and the device biometric or PIN prompt. Which in-app browser views are supported is open for engineering (open point 17).

---

## 3. Flow walkthroughs

Read this section by journey: registration (3.1 and 3.2), authentication (3.3), deregistration (3.4) and device change (3.5). Section 4 summarises the requirements, and sections 5 and 6 cover bank controls and reporting.

### 3.1 Registration from the SBIC app

The customer registers a passkey for a card from inside the SBIC app. Registration can start in two ways: from the card screen (3.1.1) or from a notification (3.1.2). The registration itself then runs by network (3.1.3 to 3.1.5). Section 3.1.6 defines the result returned to the SDK, and 3.1.7 covers cases where the checks disagree. In every route, ACS also stores the device details captured on the registration page, and sends SBIC a Registered event (3.5.1).

#### 3.1.1 Start: passkey status check and registration URL

```mermaid
sequenceDiagram
    autonumber
    actor C as Customer
    participant App as SBIC app (Issuer SDK)
    participant ACS as Wibmo ACS

    C->>App: Select the card
    App->>App: Show loader, check device can create passkeys, get device lookup key
    App->>ACS: Check passkey status (card hash, mobile number, device lookup key, device check result)
    ACS->>ACS: Look up the card's passkey registrations and bank controls
    ACS-->>App: Status, canRegister, canView, reason code
    App->>C: Show Create passkey or View passkeys
    C->>App: Tap Create passkey
    App->>ACS: Request registration (same inputs)
    ACS->>ACS: Re-run the status check and bank controls
    ACS-->>App: Registration URL
    App->>C: Open URL in secure browser (page controlled by ACS)
    Note over C,ACS: Registration continues by network, see 3.1.3 to 3.1.5
```

**Steps**

1. **Customer selects the card.** The customer opens the SBIC app, signs in, and selects the card. The card screen shows the passkey option immediately.
2. **Loader and device checks.** The SDK shows a loader and does two things. It checks that the device can create passkeys (for example the OS version, and a biometric or screen lock set up), and it gets the device lookup key.
3. **App checks the passkey status.** The Issuer SDK sends the card hash, the mobile number, the device lookup key and the device check result to Wibmo ACS. When the customer starts from the app manually like this, ACS treats the request as a registration.
4. **ACS looks up the card.** ACS checks that passkeys are enabled for the card, finds the card's registered passkeys, compares them with the device lookup key, takes the device check result into account, and applies the bank controls such as the device limit.
5. **ACS returns the status.** The response holds the status, whether the customer can register (`canRegister`), whether the card has passkeys to view (`canView`), and a reason code when registration is not allowed. The registrations themselves are not returned here. The app gets them from the View passkeys API (3.4.1).
6. **App shows the right option.** The app shows Create passkey when registration is allowed, and View passkeys when the card has registrations. View passkeys leads to the list and to deregistration (3.4).
7. **Customer taps Create passkey.**
8. **App requests registration.** The Issuer SDK asks ACS to start registration, with the same inputs.
9. **ACS re-runs the check.** ACS repeats the status check and the bank controls. If registration is not allowed, no URL is returned, and the response carries the status and the reason code.
10. **ACS returns the registration URL.** The URL is for a registration page that ACS controls. It is single-use and valid for a short time.
11. **App opens the page.** The app opens the URL in a secure browser on the device. Registration continues by network, as described in 3.1.3 to 3.1.5. During registration, the script on the registration page captures the device details, such as the device type and, if available, a device name. It passes them to ACS, which stores them with the registration. These are what View passkeys shows later (3.4.1).

**Variations and error cases**

- **Passkeys not available (step 5):** the card screen shows no passkey option, or a message. This is SBIC's UI decision.
- **Registration not allowed (steps 5 and 9):** the reason code says why. The customer can still use View passkeys when `canView` is true, for example to deregister the old device (see 3.5.3).
- **Registered on this device:** to register again, the customer must deregister first, then register. The exception is re-registration after an OTP fallback (3.3.3).
- **Device found not eligible during registration:** ACS remembers this against the device lookup key for a period (to be set), so the next status check returns `canRegister` false with `DEVICE_NOT_ELIGIBLE` straight away.

##### Status check reference

**Statuses**

| Status | Meaning |
|---|---|
| `NOT_AVAILABLE` | Passkeys are not enabled for this card |
| `NOT_REGISTERED` | The card has no passkey |
| `REGISTERED_THIS_DEVICE` | The card has a passkey on this device and none elsewhere |
| `REGISTERED_OTHER_DEVICES` | The card has passkeys on one or more other devices, none on this one |
| `REGISTERED_THIS_AND_OTHER_DEVICES` | The card has a passkey on this device and on at least one other |

**How the values are arrived at**

1. If the BIN or network is not enabled for passkeys, the status is `NOT_AVAILABLE`.
2. Otherwise ACS looks up the card's registrations in its own record (the same for every network) and compares them with the device lookup key. This gives one of the other four statuses.
3. `canView` is true when the card has at least one registration.
4. `canRegister` is true only if none of these blocks it: the bank has blocked new registrations, the device cannot create passkeys, this device already has a passkey for the card, or the card has reached the device limit.
5. `reasonCode` is the first blocker found, in the order above. It is empty when `canRegister` is true.

**Scenarios**

The device limit is one for SBIC. Scenarios marked ADCB apply to banks that allow more than one device.

| No. | Scenario | Status | `canRegister` | `canView` | `reasonCode` |
|---|---|---|---|---|---|
| 1 | BIN or network not enabled | `NOT_AVAILABLE` | No | No | `NOT_ENABLED` |
| 2 | Bank has blocked new registrations, no passkeys | `NOT_REGISTERED` | No | No | `BLOCKED_BY_BANK` |
| 3 | Device cannot create passkeys, no passkeys | `NOT_REGISTERED` | No | No | `DEVICE_NOT_ELIGIBLE` |
| 4 | No passkeys, all checks pass | `NOT_REGISTERED` | Yes | No | None |
| 5 | Passkey on this device only | `REGISTERED_THIS_DEVICE` | No | Yes | `ALREADY_REGISTERED_THIS_DEVICE` |
| 6 | Passkey on another device, limit reached (SBIC) | `REGISTERED_OTHER_DEVICES` | No | Yes | `DEVICE_LIMIT_REACHED` |
| 7 | Passkeys on other devices, below the limit (ADCB) | `REGISTERED_OTHER_DEVICES` | Yes | Yes | None |
| 8 | Passkeys on other devices, limit reached (ADCB) | `REGISTERED_OTHER_DEVICES` | No | Yes | `DEVICE_LIMIT_REACHED` |
| 9 | Passkeys on this and other devices (ADCB) | `REGISTERED_THIS_AND_OTHER_DEVICES` | No | Yes | `ALREADY_REGISTERED_THIS_DEVICE` |

If the bank has blocked new registrations, or the device cannot create passkeys, while the card already has passkeys, the status follows the registrations, `canRegister` is false with the matching reason, and `canView` stays true.

**Reason codes**

| Code | Meaning |
|---|---|
| `NOT_ENABLED` | The BIN or network is not enabled for passkeys |
| `BLOCKED_BY_BANK` | A bank control blocks new registrations |
| `DEVICE_NOT_ELIGIBLE` | The device cannot create passkeys |
| `ALREADY_REGISTERED_THIS_DEVICE` | This device already has a passkey for the card. To register again, the customer deregisters first, except after an OTP fallback (see 3.3.3) |
| `DEVICE_LIMIT_REACHED` | The card has the maximum number of devices the bank allows |

#### 3.1.2 Registration started from a notification

This part of the journey is the same whether the notification follows consent on the OTP page (3.2) or an OTP fallback (3.3.3). ACS holds the details of the request against the reference, including whether it is a registration or a re-registration. So the notification and the SDK only need to pass the reference.

```mermaid
sequenceDiagram
    autonumber
    actor C as Customer
    participant App as SBIC app (Issuer SDK)
    participant ACS as Wibmo ACS

    C->>App: Open the SBIC app from the notification (reference)
    C->>App: Sign in to the SBIC app
    App->>App: Show loader, check device can create passkeys, get device lookup key
    alt Device cannot create passkeys
        App->>ACS: Report the device is not eligible (reference)
        App->>C: Show a message and stop
    else Device can create passkeys
        App->>ACS: Passkey status check (reference, mobile number, device lookup key, device check result)
        ACS->>ACS: Find the request by the reference, check it is active and the mobile number matches, apply the status logic
        ACS-->>App: Status, canRegister, canView, reason code, last four digits of the card
        App->>ACS: Request registration (same inputs)
        ACS-->>App: Registration URL
        App->>C: Open URL in secure browser
        Note over C,ACS: Registration continues as in 3.1.3 to 3.1.5
    end
```

**Steps**

1. **Customer opens the app from the notification.** The notification carries only the reference.
2. **Customer signs in.** The customer signs in to the SBIC app as usual. This is what ties the person registering to the cardholder.
3. **App runs the loader and device checks.** The SDK checks that the device can create passkeys and gets the device lookup key. This is the first check, and the same as in 3.1.1.
4. **Device not eligible.** The SDK reports it to ACS with the reference, which closes the request.
5. **Customer sees a message.** The flow stops. Nothing else happens.
6. **Device eligible: status check.** The SDK sends the reference, the mobile number from the signed-in session, the device lookup key and the device check result.
7. **ACS finds the request and decides.** ACS holds the card, the type (registration or re-registration) and the expiry against the reference. It checks that the request is active and has not been used, and that the mobile number matches the one on the request. It does not rely on anything the SDK says about the card or the type. It then applies the status logic. For a valid re-registration, registration is allowed even though the device already has a registration.
8. **ACS returns the status.** The response includes the last four digits of the card, so the app can show which card the request is for.
9. **App requests registration** with the same inputs.
10. **ACS returns the registration URL.**
11. **App opens the page.** Registration continues by network (3.1.3 to 3.1.5). On success, ACS stores the new registration and sends SBIC a Registered event (3.5.1). For a re-registration, it also invalidates the old one and sends a Replaced event (see 3.3.3).

**Variations and error cases**

- **Reference unknown, expired or already used:** ACS returns the `EXPIRED` result (3.1.6). The customer can register from the card screen in the app (3.1.1).
- **Mobile number does not match the request:** ACS refuses the request, and the SDK shows a message.
- **Newer request for the same card:** only one request is active per card, so a newer request replaces an older one.

#### 3.1.3 Visa (issuer-led solution)

Wibmo has not yet implemented Visa's issuer-led solution. This flow is our understanding, based on Visa's issuer implementation guide, and it is tentative.

```mermaid
sequenceDiagram
    autonumber
    actor C as Customer
    participant B as Secure browser (ACS page)
    participant ACS as Wibmo ACS
    participant V as Visa VPP
    participant App as SBIC app (Issuer SDK)

    C->>B: Registration page opens
    B->>V: Initialization command (hidden iframe)
    V-->>B: fido_eligible, server state token, device profiling
    B->>ACS: Server state token
    ACS->>V: Scope API (card ownership check)
    V-->>ACS: Updated server state token
    ACS->>V: Search Passkeys API
    V-->>ACS: Existing passkeys, is_current_device flag
    ACS->>V: Create Passkey API
    V-->>ACS: Authorization request object and endpoint
    B->>V: Authorization request (iframe, or popup if iframe not supported)
    V->>C: Consent and device biometric prompt
    C->>V: Authenticate on the device
    V-->>B: Auth code (binding created)
    B->>ACS: Auth code
    ACS->>V: Confirm Binding API (optional)
    ACS->>ACS: Store registration result
    ACS-->>App: Registration result
    App->>C: Show success or failure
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
17. **ACS stores the result.** ACS records the card, the device lookup key and the browser device identifier, the Visa credential reference, and the timestamp.
18. **ACS returns the result to the app.** ACS sends the Issuer SDK the registration result (see 3.1.6).
19. **Customer sees the outcome.** The app shows the outcome.

**Variations and error cases**

- **Device not eligible (step 3):** registration stops. The result is `NOT_AVAILABLE` with `DEVICE_NOT_ELIGIBLE`.
- **Passkey already on this device (step 8):** registration stops. The result is `ALREADY_EXISTS`.
- **Customer cancels or verification fails (steps 12 to 14):** no passkey is created. The result is `CANCELLED`, or `FAILED` for an error.
- **Session times out:** the result is `EXPIRED`.

#### 3.1.4 Mastercard

For this route Mastercard is the passkey provider. Wibmo ACS checks the card with Mastercard, loads Mastercard's registration page in a frame, and creates the binding once Mastercard reports success.

```mermaid
sequenceDiagram
    autonumber
    actor C as Customer
    participant B as Secure browser (ACS page)
    participant ACS as Wibmo ACS
    participant M as Mastercard
    participant App as SBIC app (Issuer SDK)

    C->>B: Registration page opens, loader script captures user agent
    B->>ACS: Page request with user agent
    ACS->>M: Lookup API (card, user agent)
    M-->>ACS: Not registered, Mastercard URL
    ACS-->>B: Page that loads the Mastercard URL in an iframe
    B->>M: Load Mastercard registration
    M->>C: Checks, then biometric prompt
    C->>M: Authenticate on the device
    M->>ACS: Callback with result (JWT)
    ACS->>ACS: Validate callback
    ACS->>M: Binding API (create the binding)
    M-->>ACS: Binding ID
    ACS->>ACS: Store card, device lookup key, user agent, binding ID, timestamp
    ACS-->>App: Registration result
    App->>C: Show the outcome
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
13. **ACS stores the result.** ACS records the card, the device lookup key, the user agent, the Binding ID, and the timestamp.
14. **ACS returns the result to the app.** ACS sends the Issuer SDK the registration result (see 3.1.6).
15. **Customer sees the outcome.**

**Variations and error cases**

- **Lookup says a passkey already exists (step 4):** registration stops. The result is `ALREADY_EXISTS` (see 3.1.7, case 1).
- **Mastercard cannot register this card or device (steps 4 to 7):** the result is `NOT_AVAILABLE`.
- **Customer cancels at the biometric prompt (step 8):** the result is `CANCELLED`.
- **Callback fails validation, or the Binding API fails (steps 10 to 12):** the result is `FAILED`.
- **Session times out:** the result is `EXPIRED`.

#### 3.1.5 RuPay (Wibmo passkey)

For this route Wibmo is the passkey provider, so no network is involved. Wibmo acts as the relying party, and Tridentity handles the passkey registration calls.

```mermaid
sequenceDiagram
    autonumber
    actor C as Customer
    participant B as Secure browser (ACS page)
    participant ACS as Wibmo ACS
    participant S as Tridentity
    participant App as SBIC app (Issuer SDK)

    C->>B: Registration page opens, loader script creates device ID
    B->>ACS: Page request with device ID
    ACS->>S: getToken (card, device ID)
    S-->>ACS: Not registered, registration URL
    ACS-->>B: Registration page
    B->>S: Begin registration (browser to Tridentity)
    S-->>B: Registration request (challenge and passkey settings)
    B->>C: WebAuthn create credential, biometric prompt
    C->>B: Authenticate on the device
    B->>S: Finish registration (credential and challenge)
    S->>S: Validate credential against challenge
    S-->>ACS: Encrypted response
    ACS->>ACS: Decrypt, validate, store the registration
    ACS-->>App: Registration result
    App->>C: Show the outcome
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
13. **ACS stores the result.** ACS decrypts and validates the response, then records the card, the device lookup key, the browser device ID, the credential ID, and the timestamp.
14. **ACS returns the result to the app.** ACS sends the Issuer SDK the registration result (see 3.1.6).
15. **Customer sees the outcome.**

**Variations and error cases**

- **The browser does not support passkeys (step 1):** registration stops. The result is `NOT_AVAILABLE` with `DEVICE_NOT_ELIGIBLE`.
- **getToken says a passkey already exists on this device (step 4):** registration stops. The result is `ALREADY_EXISTS`.
- **Customer cancels, or the prompt times out (steps 8 and 9):** the result is `CANCELLED`. WebAuthn does not separate a cancel from a timeout, so this mapping is to be confirmed by engineering (open point 19).
- **Validation fails at finish (steps 10 to 13):** the result is `FAILED`.
- **Session times out:** the result is `EXPIRED`.

#### 3.1.6 Registration result returned to the SDK

The same set of results applies to every network. It is also what the bank receives on the registration callback.

| Result | Meaning | What the SDK does |
|---|---|---|
| `CREATED` | The passkey was created and recorded | Shows success and refreshes the status |
| `ALREADY_EXISTS` | A passkey already exists on this device for the card | Shows a message and offers View passkeys |
| `NOT_AVAILABLE` | The card, device or network cannot use passkeys. A reason code says which (`NOT_ENABLED`, `DEVICE_NOT_ELIGIBLE`) | Shows a message |
| `NOT_ALLOWED` | A bank control blocks it (`BLOCKED_BY_BANK`, `DEVICE_LIMIT_REACHED`) | Shows a message and offers View passkeys where relevant |
| `CANCELLED` | The customer cancelled or did not complete verification | Returns to the card screen, with no error |
| `EXPIRED` | The registration URL or session timed out | Restarts from the status check |
| `FAILED` | Any other error | Shows a retry option |

`NOT_AVAILABLE` in the registration result appears when the status check allowed registration but the registration journey then found that the card, device or network cannot use passkeys. For example, Visa reports the device is not FIDO eligible, the browser does not support WebAuthn, or the network rejects the card. Because the status check already catches `NOT_ENABLED`, in practice this result is mostly `DEVICE_NOT_ELIGIBLE`.

**How the result reaches the SDK.** While the customer is in the secure browser, the app is in the background. When the registration page finishes, or the customer leaves it, the browser returns to the app. The SDK then fetches the result from ACS using a session ID, and shows the outcome. In the diagrams above the result is drawn going straight from ACS to the app, for simplicity. ACS also sends the result to the bank's callback, as an event with the registration ID and device ID (3.5.1).

#### 3.1.7 When the checks disagree

The status check is a quick answer from ACS's own record. The registration journey is the final authority. If they disagree, the registration result tells the SDK, and ACS corrects its record.

| Case | What disagrees | What happens |
|---|---|---|
| 1 | ACS has no record, but the network says a passkey exists on this device | The network wins. ACS does not create a second passkey. It adds or repairs its own record as far as the network gives enough detail, and shows the passkey in View passkeys as an unlinked registration if it cannot link it. It returns `ALREADY_EXISTS`. The next status check shows `REGISTERED_THIS_DEVICE` |
| 2 | ACS has a record, but the network says there is no passkey (or the customer lost it from the device) | The status check only sees ACS's record, so the app shows View passkeys. The customer deregisters, the network replies "not found", and ACS treats that as success and removes the record. Registration is then allowed. At authentication, a missing passkey ends in OTP fallback with the re-register offer, and the new registration replaces the stale record |
| 3 | The status check allows registration, but the network, browser or device says the device is not eligible | The device or network wins. Registration stops with `NOT_AVAILABLE` and `DEVICE_NOT_ELIGIBLE`. ACS remembers this against the device lookup key for a period (to be set), so the next status check returns `canRegister` false straight away |

### 3.2 Registration with consent on the OTP page

The customer pays on a merchant site and authenticates with an OTP. If passkeys are available for the card, the OTP page also shows a consent checkbox. After the customer consents and the OTP succeeds, the customer is notified to complete registration in the SBIC app. Registration itself then follows 3.1.2.

```mermaid
sequenceDiagram
    autonumber
    actor C as Customer
    participant ACS as Wibmo ACS
    participant SB as SBIC backend
    participant T as Tridentity
    participant App as SBIC app (Issuer SDK)

    C->>ACS: Pays on a merchant site, reaches the ACS authentication step
    ACS->>ACS: Check BIN enabled, amount in range, card below the device limit
    ACS->>SB: Check the SBIC app is installed (mobile number)
    SB-->>ACS: App installed or not
    Note over ACS,SB: Open point 1: is this check still required?
    ACS-->>C: OTP page with consent checkbox and text (passkey is created on the phone with the SBIC app)
    C->>ACS: Enter OTP, select consent, submit
    ACS->>ACS: Validate the OTP, record the consent
    ACS->>T: Request registration on the app (card hash, last four digits, mobile number, type: registration)
    T->>C: Notification with the request reference
    Note over T,C: Open point 2: how the notification is delivered
    ACS-->>C: Transaction completes
    C->>App: Open the SBIC app from the notification
    Note over C,App: Registration continues as in 3.1.2
```

**Steps**

1. **Customer reaches the ACS step.** The customer pays on a merchant site and is sent to Wibmo ACS for authentication.
2. **ACS checks the card.** ACS checks that passkeys are enabled for the BIN, that the transaction amount is inside the range the bank sets for registration, and that the card is below the device limit. If any check fails, the customer sees the regular OTP page, with no consent checkbox.
3. **ACS asks the SBIC backend about the app.** ACS calls the SBIC backend with the customer's mobile number. **Open point 1:** this check may no longer be required, and registration could be triggered whether or not the app is present.
4. **SBIC backend replies.** It says whether the SBIC app is installed.
5. **ACS shows the OTP page.** If everything passes, the page includes the passkey consent checkbox. The consent text says that registration will start on the phone where the SBIC app is installed, and that the passkey will be created there.
6. **Customer enters the OTP and selects consent.** The customer submits the page.
7. **ACS validates the OTP and records the consent.**
8. **ACS requests registration on the app.** ACS asks Tridentity to create a registration request. The request holds the card hash, the last four digits, the mobile number, the type (registration), a reference and an expiry.
9. **Tridentity notifies the customer.** The notification payload carries only the reference. The message text says which card it is for, using the last four digits. **Open point 2:** how this is delivered. SBIC does not generate the FCM token and does not want to change its vendor. The proposal under discussion is an SMS with a deep link. Not concluded.
10. **Transaction completes.** The transaction is authenticated with the OTP and completes as usual, whether or not the customer goes on to register.
11. **Customer opens the SBIC app.** The customer opens the app from the notification. Registration continues as in 3.1.2.

**Variations and error cases**

- **Consent not shown:** the regular OTP page appears when the BIN is not enabled, the amount is outside the registration range, the card is at the device limit, or (if open point 1 stays) the app is not installed.
- **Customer does not tick consent:** the transaction completes with the OTP, and no registration starts.
- **OTP fails:** the consent is not recorded, and no notification is sent.
- **Customer never opens the app:** no passkey is created, and the transaction is unaffected. The request expires after a period that is still to be decided (open point 11).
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

When the passkey cannot be completed, the customer authenticates with an OTP instead. After the fallback, the customer is offered the chance to register a passkey again.

```mermaid
sequenceDiagram
    autonumber
    actor C as Customer
    participant ACS as Wibmo ACS
    participant T as Tridentity
    participant App as SBIC app (Issuer SDK)

    C->>ACS: Pays, ACS starts passkey authentication (3.3.2)
    ACS->>C: Passkey prompt
    C-->>ACS: Passkey cannot be completed
    ACS->>ACS: Record the reason where it is known
    ACS-->>C: OTP page with optional consent checkbox to register a new passkey
    C->>ACS: Enter OTP, optionally select consent, submit
    ACS->>ACS: Validate the OTP, record the consent if given
    ACS->>T: Request re-registration on the app (card hash, last four digits, mobile number, type: re-registration)
    T->>C: Notification with the request reference
    ACS-->>C: Transaction completes
    C->>App: Open the SBIC app and re-register the passkey (3.1.2)
    alt Registration succeeds
        ACS->>ACS: Invalidate the old registration and store the new one
    else Registration fails or is not completed
        ACS->>ACS: Keep the old registration active
    end
```

**Steps**

1. **Customer pays.** ACS starts passkey authentication, using the network's existing flow (3.3.2).
2. **Customer sees the passkey prompt.**
3. **Passkey cannot be completed.** This can happen for many reasons: the customer cancels or closes the browser, the prompt times out, there is an error, or the network does not accept the result.
4. **ACS records the reason where it is known.** The recording is covered by the fallback reason audit (log No. 37, see section 9), and what can be recorded depends on what the browser reports (open point 19).
5. **ACS shows the OTP page.** The page includes an optional consent checkbox to register a new passkey. The consent text says that registration will start on the phone where the SBIC app is installed.
6. **Customer enters the OTP.** The customer can select the consent or leave it.
7. **ACS validates the OTP and records the consent, if given.**
8. **ACS requests re-registration on the app.** ACS asks Tridentity to create a registration request of type re-registration, with the card hash, the last four digits, the mobile number, a reference and an expiry. The old registration stays active.
9. **Tridentity notifies the customer.** The notification works as in 3.2, and its payload carries only the reference (see open point 2 for how it is delivered).
10. **Transaction completes.** The transaction is authenticated with the OTP.
11. **Customer opens the SBIC app and re-registers.** The journey follows 3.1.2. ACS allows registration even though the device already has one, because the reference matches an active re-registration request.
12. **If registration succeeds,** ACS invalidates the old registration and stores the new one. ACS sends SBIC a Replaced event with the new registration ID and the one it replaced (3.5.1).
13. **If registration fails, or the customer does not complete it,** ACS keeps the old registration active.

**Variations and error cases**

- **Customer does not consent:** the transaction completes with the OTP. The existing registration stays, and the passkey may fail again next time.
- **Customer consents but never completes registration in the app:** the request expires, the old registration stays active, and nothing is lost.
- **Visa:** Visa's passkey journey runs before ACS. When the customer cancels or fails there, the request reaches ACS as a regular OTP challenge, and the same offer applies. This is tentative for the issuer-led solution.

### 3.4 Deregistration

#### 3.4.1 View passkeys

When the customer taps View passkeys on a card, the app asks ACS for the passkeys registered for that card. The Issuer SDK sends the request, and ACS returns the details the app needs to show the list and to offer deregistration. This is what makes managing several devices possible for banks such as ADCB.

```mermaid
sequenceDiagram
    autonumber
    actor C as Customer
    participant App as SBIC app (Issuer SDK)
    participant ACS as Wibmo ACS

    C->>App: Tap View passkeys on a card
    App->>ACS: View passkeys (card hash, mobile number, device lookup key)
    ACS->>ACS: Look up the card's registrations
    ACS-->>App: Registrations (ID, device type, created date, this device, can deregister)
    App->>C: Show the list, with a Remove option on each registration
```

**Steps**

1. **Customer taps View passkeys.** The option appears when the status check returns `canView` as true (3.1.1).
2. **App asks ACS for the passkeys.** The Issuer SDK sends the card hash and the mobile number. It can also send the device lookup key. This is optional, and ACS uses it only to flag the current device.
3. **ACS looks up the registrations.** ACS reads its own record for the card.
4. **ACS returns the registrations.** The device details come from what the registration script captured and ACS stored (3.1.1). Each registration has:
   - a registration ID;
   - the device type (for example the operating system and browser);
   - the date the passkey was created;
   - a flag that says whether it is the current device, set when the SDK sent the device lookup key;
   - whether it can be deregistered.
5. **App shows the list.** Each registration has a Remove option. What the screen looks like is SBIC's decision.

**Variations and error cases**

- **No registrations:** the list is empty, and the app returns to the card screen, which shows Create passkey.
- **Device lookup key not sent:** the list is returned without the current-device flag.

#### 3.4.2 Deregistering a passkey

The customer removes a passkey from the View passkeys list. The journey is the same on every network. The customer can remove any registration on the list, including one on another device, so the old device can be cleared from the new one.

```mermaid
sequenceDiagram
    autonumber
    actor C as Customer
    participant App as SBIC app (Issuer SDK)
    participant ACS as Wibmo ACS
    participant N as Network or Tridentity

    C->>App: Tap Remove on a registration in the list
    App->>C: Ask the customer to confirm (SBIC's UI)
    C->>App: Confirm
    App->>ACS: Deregister (registration ID, card hash, mobile number)
    ACS->>ACS: Check the registration belongs to this card and mobile number
    ACS->>N: Remove the passkey, where the network supports it (3.4.3)
    N-->>ACS: Removed
    ACS->>ACS: Mark the registration as removed
    ACS-->>App: Deregistration result
    App->>C: Show the outcome and refresh the list
```

**Steps**

1. **Customer taps Remove.** The customer picks a registration from the list in 3.4.1.
2. **App asks for confirmation.** Whether to ask, and the wording, is SBIC's decision.
3. **Customer confirms.**
4. **App calls ACS.** The Issuer SDK sends the registration ID, the card hash and the mobile number.
5. **ACS checks the request.** ACS checks that the registration exists, is active, and belongs to the card and mobile number sent.
6. **ACS removes the passkey on the network side.** How this works for each network, including where the network has no removal call, is in 3.4.3.
7. **Network confirms.**
8. **ACS marks the registration as removed.** ACS updates its own record only after the network side is done.
9. **ACS returns the result.** The result values are in 3.4.4.
10. **App shows the outcome.** The app refreshes the list. If it was the card's last registration, the card screen shows Create passkey again.

**Variations and error cases**

- **Removing a registration on another device:** it works the same way. The passkey stays in that device's own authenticator, but it can no longer be used, because ACS and the network no longer recognise it.
- **Registration already removed, or not found:** ACS treats it as removed and returns success (3.4.4).
- **Network call fails:** ACS keeps its record unchanged, returns `FAILED`, and the customer can retry (3.4.4).
- **Registration does not belong to the card or mobile number:** ACS refuses the request.

#### 3.4.3 What happens on each network

When the customer removes a passkey, ACS removes it on the network side where it can, and always invalidates the passkey on Wibmo's side.

| Network | What happens | Notes for SBIC |
|---|---|---|
| Visa | ACS calls Visa's Delete Passkey for the registration, with a deletion reason code. ACS also invalidates the passkey on Wibmo's side and marks its record removed | Wibmo has not yet implemented Visa's issuer-led solution, so this is tentative |
| Mastercard | ACS invalidates the passkey on Wibmo's side and marks its record removed. There is no Mastercard removal call yet, so the binding stays on Mastercard's side | Integrating Mastercard's deregistration API needs to be done (open point 26) |
| RuPay (Wibmo passkey) | ACS invalidates the key on Wibmo's side, in Tridentity and in the ACS record. The key stays on the phone, but it can no longer be used | Removing a single device is not available yet, only all devices for a card (open point 22) |

**Which record decides.** ACS's own record decides, at authentication and at registration. If ACS has removed a registration, it does not use that passkey, even if the network still reports one. The network's answer is used only when ACS has no record (see 3.1.7, case 1). This matters most for Mastercard, until the deregistration API is integrated.

#### 3.4.4 Deregistration result and when the records disagree

The same set of results applies to every network. It is also what the bank receives if it is called back on deregistration.

| Result | Meaning | What the SDK does |
|---|---|---|
| `DEREGISTERED` | The passkey was invalidated and ACS's record is updated | Shows success and refreshes the list |
| `NOT_FOUND` | The registration was already removed, or the network says it has no such passkey | Treated as success. Refreshes the list |
| `NOT_ALLOWED` | The registration does not belong to this card or mobile number, or it cannot be removed | Shows a message |
| `FAILED` | The network or Wibmo side could not complete the removal | Shows a retry option. ACS keeps its record unchanged |

**When the records disagree**

| Case | What disagrees | What happens |
|---|---|---|
| 1 | ACS has the registration, but the network says there is no passkey | ACS treats this as success, removes its record and returns `NOT_FOUND` (3.1.7 case 2) |
| 2 | The network removal succeeds, but ACS cannot update its own record | ACS retries the update. It does not use the passkey again while the update is pending, and it returns `DEREGISTERED` once the record is updated. If it cannot be completed, the result is `FAILED` and the customer can retry |
| 3 | Mastercard (no removal call yet) | ACS's record is updated and the result is `DEREGISTERED`. The binding stays on Mastercard's side, and ACS's record decides (3.4.3) |

**Customer-visible effect.** After a successful removal, the next payment on that device falls back to OTP (3.3). If the customer wants a passkey again, they register again from the app.

### 3.5 Device change

#### 3.5.1 Keeping SBIC's record in step

For SBIC to deregister the right device later, it needs to know which device holds each passkey. ACS tells SBIC about every change on the callback it already sends to the bank (3.1.6). SBIC stores what it receives, per card.

**Events**

| Event | When | What it carries |
|---|---|---|
| Registered | A passkey is created | Card hash, registration ID, device ID |
| Replaced | A re-registration succeeds (3.3.3) | Card hash, the new registration ID and device ID, and the registration ID it replaced |
| Deregistered | A passkey is removed by the customer (3.4.2), by the bank (3.5.2) or by expiry | Card hash, registration ID, device ID, and who removed it |

Every event also carries an **event ID** and a **timestamp**.

**What SBIC does**
- SBIC stores the registration ID and device ID for each card, and **overwrites them on every event**.
- SBIC ignores an event it has already seen (same event ID), and an event older than what it holds (earlier timestamp).

**What ACS does**
- ACS retries a callback until SBIC acknowledges it. The retry period is still to be set.
- If SBIC suspects it has missed an event, it can call the **View passkeys API server to server** with a card hash. The list shows the current registration IDs and device IDs, so SBIC can reconcile.

**Assumption.** The device ID comes from the script in the browser used for registration. Registration always opens from the app in the same secure browser, so the device ID is expected to stay stable for the device. Engineering is to confirm this, including what happens if the customer clears browser data (open point 23).

**Dependency on SBIC.** SBIC has to store these identifiers and consume the callbacks. We have not yet confirmed this with SBIC (open point 5).

#### 3.5.2 Bank-called deregistration

When a customer moves to a new phone, the passkeys on the old device are no longer needed. With the device limit at one, they would also block registration on the new device. SBIC knows when its app moves to a new device, so it calls Wibmo's deregistration API for the customer's cards on the old device. This is the same API as in 3.4.2, called by the bank instead of the customer.

```mermaid
sequenceDiagram
    autonumber
    actor C as Customer
    participant SB as SBIC backend
    participant ACS as Wibmo ACS
    participant N as Network or Tridentity

    C->>SB: Moves the SBIC app to a new device
    SB->>SB: Read the stored card hashes and device IDs of the old device
    SB->>ACS: Deregister (card hash and device ID, for each card)
    ACS->>ACS: Check the cards belong to SBIC and find the registrations
    ACS->>N: Remove the passkeys, one per card, where supported (3.4.3)
    N-->>ACS: Removed
    ACS->>ACS: Invalidate on Wibmo's side and mark the registrations removed
    ACS-->>SB: Result for each card
    ACS-->>SB: Deregistered event for each card (3.5.1)
    SB->>SB: Invalidate the passkeys on its side
    Note over C,SB: The customer can now register on the new device (3.1)
```

**Steps**

1. **Customer moves the SBIC app to a new device.** SBIC's own device binding detects the change.
2. **SBIC reads its stored identifiers.** SBIC takes the card hashes and device IDs it stored for the old device (3.5.1).
3. **SBIC calls Wibmo's deregistration API.** The request carries a card hash and a device ID for each card. A call with only a card hash is not accepted.
4. **ACS checks the request.** ACS checks that the cards belong to SBIC, and finds the registration for each card and device.
5. **ACS removes the passkeys on the network side.** For each card, ACS removes the passkey where the network supports it (3.4.3).
6. **Network confirms.**
7. **ACS invalidates the passkeys on Wibmo's side and marks the registrations as removed.**
8. **ACS returns a result for each card.** The results are those in 3.4.4. A card with no passkey on that device returns `NOT_FOUND`, which counts as success.
9. **ACS sends a Deregistered event for each card** to SBIC's callback, if SBIC has configured one (3.5.1).
10. **SBIC invalidates the passkeys on its side.** SBIC does this after the results, and retries any card that returned `FAILED`.

**Variations and error cases**

- **SBIC does not have the device ID for a card:** SBIC calls the View passkeys API server to server (3.5.1) to get the current device IDs, and then deregisters by card hash and device ID.
- **Some cards fail:** SBIC retries those cards. Until they succeed, those cards still hold a registration on the old device, and the customer can recover as in 3.5.3.
- **Customer no longer has the old device:** this works without the customer, because the bank calls the API. It is the main reason for the bank-called path.
- **Customer reinstalls the app on the same phone:** SBIC creates a new device binding, and the passkey stays on the phone. The status check reports a registration on another device and blocks registration. The same device-change path deregisters it, and the customer registers again.
- **Security:** the API needs bank authentication. ACS checks that every card belongs to the calling bank.

#### 3.5.3 If the bank does not deregister

If SBIC does not call the API, or the call fails for a card, the customer can still recover from the new device.

1. **Status check on the new device.** The card returns `REGISTERED_OTHER_DEVICES`, `canRegister` as false, reason code `DEVICE_LIMIT_REACHED`, and `canView` as true (3.1.1).
2. **Customer opens View passkeys.** The list shows the registration on the old device (3.4.1).
3. **Customer removes it.** The removal follows 3.4.2.
4. **Customer registers on the new device.** The journey follows 3.1.

Until then, passkey payments on the new device are not possible, because the passkey stays with the old device. The customer uses OTP.

---

## 4. Requirements

This section lists what the solution must do. The detail is in section 3. Bank controls, rules and limits are in section 5, and reporting is in section 6.

### 4.1 Registration

#### 4.1.1 Eligibility and entry points

- Passkeys are enabled by BIN, and registration can be blocked on a specific card.
- Registration is available only on a device that can create passkeys, and only while the card is below the device limit. The limit is one for SBIC and is configurable.
- The customer can start registration from the card screen in the SBIC app, or from a notification after giving consent on the OTP page.
- The passkey status check tells the app whether the customer can register and whether there are passkeys to view. It returns a reason code when registration is not allowed (3.1.1).

#### 4.1.2 Consent and notification

- The OTP page shows the consent checkbox only when the BIN is enabled, the amount is inside the registration range the bank sets, and the card is below the device limit. Whether the SBIC app must also be confirmed as installed is open.
- The consent text says that registration will start on the phone where the SBIC app is installed.
- After consent and a successful OTP, the customer is notified to complete registration in the SBIC app. The notification carries only a reference. How it is delivered is open (3.2).
- A registration request is single-use and expires. Only one request is active per card, and a newer one replaces an older one.

#### 4.1.3 Registration in the SBIC app

- Registration completes only in the SBIC app, after the customer has signed in.
- The registration page is controlled by ACS and opens in a secure browser. It works the same way on every network, and Visa is tentative (3.1.3 to 3.1.5).
- ACS does not rely on the card or the request type sent by the SDK. It checks the request against its own record and the signed-in customer's mobile number (3.1.2).
- The SDK receives a standard registration result on every network (3.1.6).
- If the status check and the registration journey disagree, the registration journey is the final authority (3.1.7).
- ACS stores each registration together with the device details captured during registration.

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
- After a fallback, the customer is offered the option to register a new passkey. The old registration stays active until the new one succeeds (3.3.3).
- ACS records the reason for the fallback where it is known.

### 4.3 Managing passkeys

#### 4.3.1 Viewing passkeys

- The customer can view the passkeys registered for a card from the SBIC app. For each registration, the list shows a registration ID, the device type, the date the passkey was created, whether it is the current device, and whether it can be deregistered (3.4.1).

#### 4.3.2 Deregistration

- The customer can remove any registration from the list, including one on another device. The experience is the same on every network (3.4.2).
- ACS removes the passkey on the network side where the network supports it, and always invalidates it on Wibmo's side (3.4.3).
- On a device change, SBIC deregisters the old device by calling the API with a card hash and a device ID for each card. A call with only a card hash is not accepted (3.5.2).
- If SBIC does not deregister, the customer can remove the old registration from View passkeys and then register on the new device (3.5.3).

### 4.4 Interfaces and events

#### 4.4.1 APIs

| API | Called by | Purpose | Section |
|---|---|---|---|
| Passkey status check | SBIC app, through the Issuer SDK | Tells the app whether the customer can register or view passkeys | 3.1.1 |
| Registration request | SBIC app, through the Issuer SDK | Returns the single-use registration URL | 3.1.1, 3.1.2 |
| Report device not eligible | SBIC app, through the Issuer SDK | Tells ACS the device cannot create passkeys, so ACS closes the request | 3.1.2 |
| Get registration result | SBIC app, through the Issuer SDK | Returns the outcome of a registration, using the session ID, when the customer returns from the secure browser | 3.1.6 |
| View passkeys | SBIC app through the Issuer SDK, or SBIC backend server to server | Returns the registrations for a card | 3.4.1, 3.5.1 |
| Deregistration | SBIC app (customer) or SBIC backend (device change) | Removes a registration | 3.4.2, 3.5.2 |
| App installed check | Wibmo ACS, to the SBIC backend | Tells ACS whether the SBIC app is installed. Open point 1 | 3.2 |

#### 4.4.2 Callbacks to the bank

- ACS sends SBIC an event for every registration (Registered), replacement (Replaced) and deregistration (Deregistered). Each event has an event ID and a timestamp, and carries the card hash, the registration ID and the device ID (3.5.1).
- ACS retries each event until SBIC acknowledges it. SBIC stores the identifiers, overwrites them on every event, and ignores duplicates and older events.
- SBIC can reconcile its record by calling View passkeys server to server.

### 4.5 Security and audit

These rules are described in the flows. They are collected here so that they can be reviewed together.

**Security**

- The registration request reference is opaque, single-use and short-lived. Only one request is active per card (3.1.2).
- ACS does not trust the card or the request type sent by the SDK. It checks the reference against its own record and the signed-in customer's mobile number (3.1.2).
- Registration happens only after the customer has signed in to the SBIC app (3.1.2).
- The registration URL is single-use and valid for a short time (3.1.1).
- A re-registration is honoured only for an active request that ACS created (3.3.3).
- The private key stays on the customer's device. It is never sent to Wibmo or the network.
- ACS's own record decides whether a passkey is used, including when the network still reports a passkey that ACS has removed (3.4.3).
- Bank-called APIs are authenticated, and ACS checks that every card belongs to the calling bank. Deregistration needs a card hash and a device ID (3.5.2).

**Audit**

- ACS records the reason for a fallback to OTP, where it is known (3.3.3).
- ACS records each consent, and keeps a history of status changes and key updates for every registration (6.4).
- Each deregistration event records who removed the passkey: the customer, the bank or expiry (3.5.1).
- Every callback event has an event ID and a timestamp, so that SBIC and Wibmo can trace and reconcile it (3.5.1).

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
  - A blocked card returns `BLOCKED_BY_BANK` (3.1.1). The customer can still view and remove existing passkeys, and existing passkeys stay usable for payments.
  - If a passkey is already registered on the card, SBIC uses the existing registered-passkeys view on the IVS Portal to find it and remove it.

### 5.2 Registration controls

- **Registration amount range.** SBIC sets a minimum and maximum transaction amount, both inclusive. The consent checkbox on the OTP page is shown only when the transaction amount is inside the range. The range does not apply to registration inside the app, which has no transaction amount, and it does not affect the status check. There is one range per bank. A range per BIN range can come later.
- **Device limit.** The maximum number of devices a card can have a passkey on. It is one for SBIC, because the SBIC app is bound to a single device. The limit is configurable.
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
- **Communication templates.** For each event, SBIC chooses whether an SMS is sent at all. For the events it sends, SBIC configures the template. The events are successful and unsuccessful registration and deregistration. Deregistration templates can differ by reason: customer-initiated, bank-initiated, expiry, app uninstalled, and a new device. The SMS that carries the registration link is configured here too. The template variables, such as device name and date, are to be confirmed.

### 5.5 Summary of controls

| Control | SBIC value | Configurable | Where it is set |
|---|---|---|---|
| BIN enablement | The BIN list SBIC provides | Yes | ACS, shown on the IVS Portal |
| Block registration on a card | Card by card | Yes | IVS Portal. API or risk rule later |
| Registration amount range | To be provided by SBIC | Yes | IVS Portal |
| Device limit | One | Yes | IVS Portal |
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
- The FSD lists "additional reports or dashboards beyond the standard passkey indicator in the transaction report" as out of scope. So the scope of this report needs agreeing with SBIC.

### 6.4 Registration data kept for analysis

- When a passkey is registered, ACS stores the ACS and DS transaction IDs received at registration in the card-key mapping record, and adds an insertion time to each mapping record. This lets SBIC and Wibmo trace a later transaction back to the registration that created the passkey.
- For in-app registration, which is an API transaction, the DS transaction ID is likely to be empty. This is to be confirmed.
- ACS also keeps an audit history of status changes and key updates in the mapping record.
- ACS keeps a record of each consent: when it was given, for which card, which consent text, and where it was given (the OTP page or the app).
- How long the history and the consent record are kept, and whether SBIC can see them, are open (open point 27).

---

## 7. ADCB callouts and variants

This section shows how ADCB differs from SBIC. The separate ADCB PRD reuses the common flows in this document and covers the differences in detail.

### 7.1 What carries over from this PRD

The status check and View passkeys (3.1.1, 3.4.1), the registration result (3.1.6), deregistration and device change (3.4, 3.5), the callbacks to the bank (3.5.1), the bank controls (section 5) and the reporting (section 6) apply to ADCB too. Where ADCB differs, the differences are in 7.2 and 7.3.

### 7.2 Variants: SBIC and ADCB

| Area | SBIC | ADCB |
|---|---|---|
| Networks | Visa (issuer-led, tentative), Mastercard and RuPay | Mastercard in-app. Visa and Jaywan through the Wibmo passkey solution |
| Registration entry | Consent on the OTP page, or start from the app. Registration always completes in the SBIC app | No inline registration. Registration starts and completes in the bank app |
| Who starts registration | The customer, from the app or from a notification | The bank backend creates the registration session server to server |
| Device limit | One, configurable | More than one, configurable by the bank |
| Status check | Scenarios 1 to 6 (3.1.1) | Also scenarios 7 to 9, where a card has passkeys on several devices |
| Device identity on the network side | A device lookup key from the SDK, linked to the browser device ID at registration | Mastercard: a binding ID per device. Wibmo passkey: as SBIC |
| Cards per registration request | One | One or several, with one consent covering all of them. All the cards in one request must belong to the same passkey solution provider |
| Deregistration | The customer from View passkeys. SBIC at device change, by card hash and device ID | Per device, and in batches of several cards and devices in one request |

### 7.3 What ADCB needs on top

- **Multi-device handling.** The device limit is above one. The status check returns the statuses for several devices, and the customer can view and remove each device's passkey (3.1.1, 3.4.1). With Mastercard, each device has its own binding ID.
- **Multi-card registration.** One registration request can cover several cards, with one consent. All the cards in the request must belong to the same passkey solution provider. If they don't, ACS rejects the request. Each card gets its own result (log No. 05).
- **Device-specific and batch deregistration.** One deregistration request can remove one or several cards and one or several devices, with a result for each (log No. 13).

---

## 8. Open points

The open points are grouped by who needs to act. The numbers are the ones used in the references throughout this document.

### 8.1 For SBIC to decide or provide

| No. | Open point | Owner | Related section |
|---|---|---|---|
| 1 | Is the check that the SBIC app is installed on the transacting device still a hard requirement for showing consent? Or can registration be triggered on any device, whether or not the app is present? | SBIC | 2.1, 3.2 |
| 2 | How the customer is notified to complete registration in the SBIC app. SBIC does not generate the FCM token and does not want to change its vendor. Proposal under discussion: Wibmo sends a deep link by SMS. Not concluded. | SBIC | 2.1, 3.2 |
| 3 | Is the step-up from the fourth transaction (passkey plus OTP) required at all? If the customer has to enter an OTP anyway, it may be simpler and more secure to authenticate with the OTP alone, instead of making the customer go through both a passkey and an OTP every time. Ask SBIC. | SBIC | 2.1, 3.3.1 |
| 4 | Device change: confirm with SBIC that it calls the deregistration API with the card hash and device ID for each card on the old device, using the identifiers it stores from the callback events, and then invalidates the passkeys on its side. | SBIC | 2.1, 3.5 |
| 5 | SBIC to confirm it will store the registration ID and device ID from each callback event, overwrite them on every event, and use them when it calls the deregistration API. Also confirm the callback acknowledgement and retry behaviour. | SBIC | 3.5.1 |
| 6 | SBIC to provide the registration amount range (minimum and maximum) that decides when the consent checkbox is shown. | SBIC | 5.2 |
| 7 | Whether SBIC needs the separate control to block passkey use on a card. The channel is decided: the IVS Portal first, and an API later as required. | SBIC | 5.3 |
| 8 | SBIC's FSD asks for controlled enablement of specific cards in UAT and production. Rollout is by BIN only, with dedicated test BINs for UAT, and registration can be blocked on individual cards. Confirm with SBIC. | SBIC | 5.1 |

### 8.2 SBIC together with Wibmo

| No. | Open point | Owner | Related section |
|---|---|---|---|
| 9 | UI for the consent checkbox on OTP-authenticated EMI transactions, and the configured limits it depends on (currently as proposed in the FSD). | SBIC and Wibmo product | 2.1 |
| 10 | Authentication indicator for Mastercard (AAV): needs a discussion between SBIC, Mastercard and Wibmo. | SBIC, Mastercard, Wibmo | 2.1 |
| 11 | How long the customer's consent stays valid for registration after the notification is sent, that is, the timeout when the customer never opens the SBIC app. | SBIC and Wibmo product | 3.2 |
| 12 | Which Visa authentication value applies to the issuer-led solution: issuer passkey (95) or Visa passkey (90). | SBIC, Wibmo product | 6.1 |
| 13 | The passkey-authentication indicator in the standard transaction report: the values it holds and where it sits in the report. Yet to be finalized. | SBIC, Wibmo product | 6.2 |
| 14 | The separate passkey report: the format, the events covered, the delivery channel and the frequency. The scope against the FSD's out-of-scope note on additional reports. | SBIC, Wibmo product | 6.3 |
| 15 | Values still to be set: how long ACS remembers that a device is not eligible (3.1.1, 3.1.7), how long ACS retries a callback and how often (3.5.1), and how long a registration URL stays valid (3.1.1). The registration request expiry is covered in open point 11. | Engineering and SBIC | 3.1.1, 3.1.7, 3.5.1 |
| 16 | Card lifecycle. What happens to a passkey when the card is blocked, replaced, expires or is closed, or when the customer uninstalls the app. This is expected to follow the existing handling. Confirm with SBIC. | SBIC and Wibmo product | 3.4 |

### 8.3 For engineering

| No. | Open point | Owner | Related section |
|---|---|---|---|
| 17 | Which in-app browser views are supported for the passkey journey. | Engineering | 2.3 |
| 18 | How the Issuer SDK identifies the device, and checks that the device can create passkeys, before the passkey status check. The SDK shows a loader while it does both and passes the results to ACS, which factors the device check into whether registration is available. The passkey is tied to the browser used for registration, but these checks run in the app, before any browser opens. Options under consideration for the device identifier: (a) generate it silently in the same browser context as registration (works only if a silent context gives the same ID as the registration browser), (b) the SDK supplies its own device lookup key (for example a hardware-backed key, a UUID in secure storage, or the bank's device binding ID), which ACS links to the browser device ID at registration. How the SDK checks device capability (for example the OS version, and a biometric or screen lock set up) is also open. | Engineering | 3.1 |
| 19 | WebAuthn returns a single error for a customer cancel, a timeout and a missing passkey, so ACS cannot tell them apart. We map these to the `CANCELLED` result. Engineering to confirm whether the cases can be separated, and the mapping. | Engineering | 3.1.5 |
| 20 | The registration request and its reference. ACS holds the card, mobile number, type and expiry against the reference, the notification carries only the reference, and the SDK sends the reference with the signed-in customer's mobile number. Engineering to confirm the design, including that the reference is opaque, single-use and short-lived, and what an SMS deep link can safely carry. | Wibmo engineering | 3.1.2 |
| 21 | Which device details the registration script can capture and pass to ACS to store, for View passkeys. The browser's user agent gives the operating system and browser, but not reliably the phone model or a name the customer would recognise. Engineering to confirm what can be captured. Suggestion, if the SDK can read the information: the SDK sends a device name (for example the model) with the device lookup key in the registration request, and ACS stores it with the registration alongside the browser details. | Engineering | 3.4.1 |
| 22 | RuPay deregistration of a single device. Tridentity today removes all devices for a card. It needs to support removing one device by registration, which View passkeys requires. | Wibmo engineering | 3.4.3 |
| 23 | Confirm the device ID stays stable for a device, because registration always opens from the app in the same secure browser. What happens if the customer clears browser data. | Engineering | 3.5.1 |

### 8.4 For Wibmo product, engineering and the networks

| No. | Open point | Owner | Related section |
|---|---|---|---|
| 24 | How the checks in 3.3.1 (amount limit and RBA step-up) are applied for Visa on the issuer-led solution, because Visa handles passkey authentication before the transaction reaches ACS. | Wibmo product and engineering | 2.1, 3.3.1 |
| 25 | Wibmo has not yet implemented Visa's issuer-led solution. The Visa registration flow in 3.1.3 is our tentative understanding, based on Visa's issuer implementation guide. The build, and the details of Visa's calls, need confirming. | Wibmo product and engineering, Visa | 3.1.3 |
| 26 | Mastercard deregistration. Wibmo needs to integrate Mastercard's deregistration API, so that removing a passkey also removes the binding on Mastercard's side. Until then, ACS invalidates the passkey on its side and its own record decides (3.4.3). | Wibmo product and engineering, Mastercard | 3.4.3 |
| 27 | The retention period for the registration audit history and the consent record, and whether SBIC can see them. | Wibmo product | 6.4 |

---

## 9. Appendix: log items covered in this PRD

This table maps the items in the Passkey Enhancement Log to the sections of this PRD where they are covered. Items that are not covered are listed after the table.

| Log No. | Item | Where it is covered |
|---|---|---|
| 01 | Passkey status check API | 3.1.1, 4.4.1 |
| 02 | Inline consent eligibility check | 3.2, 4.1.2 |
| 03 | Registration request API, built-in validation | 3.1.1, 3.1.2, 3.3.3 |
| 04 | Network-agnostic registration API with provider routing | 3.1.1 to 3.1.5 |
| 05 | Multi-card registration | 7.3 (ADCB) |
| 06 | Scenario-specific consent text | 3.2, 3.3.3 |
| 09 | Registration result delivery to the bank | 3.1.6, 3.5.1 |
| 10 | Issuer application SDK-orchestrated registration | 3.1.1, 3.1.2 |
| 12 | Passkey and device visibility on the IVS Portal | 5.4 (the existing registered-passkeys view) |
| 13 | Deregistration API | 3.4.2, 3.5.2, 7.3 |
| 17 | Registration notification | 3.2, 3.1.2 (open point 2) |
| 18 | Deregistration webhooks | 3.5.1 |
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
| 38 | View passkeys API | 3.4.1 |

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
