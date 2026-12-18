# Issuer SDK Passkey Registration - Core Requirements

**Version:** 1.0  
**Last Updated:** 2026-12-18  
**Owner:** Deevanshu

---

## 1. What We Are Building

Issuer SDK Passkey Registration enables bank customers to register network passkeys (Visa, Mastercard, RuPay) for their cards through the bank's mobile application. Registration happens inside the Issuer SDK using an in-app browser to ensure cardholders are only allowed to register for Passkey.

### 1.1 Why This Matters

**For Customers:**
1. OTPLess authentication for card transactions
2. Faster checkout with biometric authentication
3. Enhanced security
4. Seamless experience across merchant websites

**For Banks:**
1. Reduced authentication friction
2. Lower transaction abandonment rates
3. Compliance with authentication standards
4. Competitive differentiation


### 1.2 Phase 1 Scope

**In Scope:**
1. Network passkey registration (one passkey per card)
2. Registration triggered from ACS opt-in OR manual Bank App action
3. In-app browser registration flow
4. Customer notification via push notification OR SMS [On Bank to conclude]
5. Device binding during registration

**Out of Scope (Later Phase):**
1. Wibmo cross-device passkey (one passkey for all cards)
2. Native passkey registration (without browser)
3. Passkey-based authentication flow on other devices
4. Non-financial authentication use cases

---

## 2. Component Responsibilities

### 2.1 ACS (Access Control Server)

**What ACS Does:**

1. **Consent Capture:**
   1. Display checkbox on OTP screen: "Enable passkey for faster checkout"
   2. Checkbox unchecked by default
   3. Capture consent only if checked when OTP submitted
   4. Send consent to TDY BE immediately post OTP Match
   5. Once consent captured for a card, never show consent checkbox again on ACS page for that card

2. **Eligibility Management:**
   1. Maintain eligible BIN list
   2. Check network support (Visa, Mastercard, RuPay)
   3. Provide eligibility status when requested
   4. Criteria: BIN allowed AND network supports AND card not registered

3. **Registration URL Generation:**
   1. Generate single-use URL per request from TDY SDK [relayed from TDY Backend]
   2. URL expires after 300 seconds (5 minutes) [Configurable]
   3. URL can be regenerated if expired [To have a new Transaction ID]

4. **Passkey Credential Storage:**
   1. For Network Passkey (Visa/Mastercard): Receive passkey registration status from Network Component (STATUS only, not credential)
   2. For Wibmo Passkey (RuPay): Receive and store passkey credential (public key plus metadata)
   3. Store updated status against card on ACS
   4. Notify TDY BE on successful Passkey Registration

5. **SMS Notification for Registration:** [Bank to give Sign Off for sending SMS]
   1. Send SMS to customer mobile
   2. SMS includes deeplink to open Registration Screen powered by Issuer SDK inside Mobile Banking App
   3. Character limit to be followed as per standard SMS

6. **Post-Consent Communication:**
   1. For cards with Consent YES but Passkey NOT_REGISTERED: Show text on subsequent transactions
   2. Text: "Complete passkey registration in {BankName} app"
   3. No consent checkbox shown (consent already captured)

### 2.2 TDY BE (Customer Management)

**What TDY BE Does:**

1. **Customer Creation:**
   1. Check if customer exists against mobile number
   2. Create customer record if new mobile number received
   3. Customer on BE can be created silently during first passkey registration
   4. No Issuer SDK MFA (User Level Auth) registration required [Passkey for a card and user registration for Issuer SDK across all cards work independently]

2. **Passkey Consent and State Management:**
   1. Store Passkey Consent per card (YES/NO)
   2. Store Passkey State per card (REGISTERED/NOT_REGISTERED)
   3. Provide card list with Consent and State to SDK

3. **Fresh SDK Install Handling:**
   1. When SDK invoked for first time on fresh SBIC app install
   2. TDY BE sends deregister request to ACS for all passkeys associated with that mobile number
   3. Ensures fresh install always shows "Register Passkey" option in Card Control
   4. Previous passkeys (if any) removed from ACS records

4. **Request Management:**
   1. Create new request when user taps "Register Passkey" button
   2. Each tap creates new request with new Request ID
   3. Store multiple requests per customer (one active request per card at a time)

5. **Device Binding:**
   1. Receive device ID and other details from SDK during registration
   2. Store device binding

6. **Status Tracking:**
   1. Track request status: INITIATED → APPROVED/DECLINED/CANCELLED/EXPIRED
   2. Receive updates from ACS (APPROVED, DECLINED)
   3. Receive updates from SDK (CANCELLED, EXPIRED)
   4. Maintain audit log

### 2.3 Issuer SDK (Embedded in Bank App)

**What SDK Does:**

1. **Initialization (NOT on App Launch):**
   1. SDK initialized ONLY when:
      1. User navigates to Card Control section
      2. User taps action requiring SDK
      3. User taps deeplink from SMS

2. **Home Screen States:**
   1. Fresh Customer: Show "Enable Issuer SDK MFA (User Level Auth)" option
   2. Consent YES + Passkey NOT_REGISTERED: Show "Register Passkey" button for eligible cards
   3. Registered for Issuer SDK MFA (User Level Auth) Only: Show History Screen plus "Register Passkey" option
   4. Registered for Passkey Only: Show registered passkeys plus Issuer SDK MFA (User Level Auth) registration option
   5. Both MFA and Passkey registered: Show combined dashboard

3. **Card Display:**
   1. Show all cards with Consent and Passkey State
   2. For Consent YES + Passkey NOT_REGISTERED: Show "Register Passkey" button
   3. For Passkey REGISTERED: Show registered status
   4. No "Remove" or "Dismiss" button
   5. No history of completed/failed registrations

4. **In-App Browser Management:**
   1. Open browser when URL received
   2. Browser supports WebAuthn (passkey creation)

5. **Callbacks to Bank App while passkey registration:**
   1. Registration complete: notify Bank App
   2. Registration failed: notify with error code wherever possible
   3. Registration cancelled: cannot notify user action
   4. Include card hash in callback

6. **Passkey Integrity Check:**
   1. Check if passkey still exists on device [Feasibility Check is Pending] when user loads Issuer SDK manually, for passkey registered cards

### 2.4 Bank Mobile Application

**What Bank App Does:**

1. **Card Control Section:**
   1. Show list of cards with passkey status:
      1. Not Registered: "Register Passkey" button
      2. Registered: "Deregister Passkey" button
      3. No Option if passkey system has some issue

2. **SDK Method Invocation:**
   1. Initialize SDK when Card Control loads
   2. Check card status for each card
   3. Register passkey when user taps button (pass consent: true)
   4. Check passkey integrity when Card Control loads

3. **Callback Handling:**
   1. Registration complete: show success toast, refresh status
   2. Registration failed: show error message

4. **Deeplink Handling:**
   1. Handle deeplink: `sbicbank://issuer-sdk`
   2. Launch app and navigate to SDK home


### 2.5 Network Component (Visa / Mastercard / RuPay)

**What Network Component Does:**
1. Customer completes registration in browser
2. Create passkey credential (WebAuthn standard)
3. For Network Passkey (Visa/Mastercard): Send registration status to ACS
4. For Wibmo Passkey (RuPay): Send credential to ACS for storage
5. Support Android and iOS platforms

---

## 3. Customer States

### 3.1 Four Customer States

**State 1: Fresh Customer**
1. No customer ID, no MFA, no passkey, no consent
2. Sees: "Enable Issuer SDK MFA (User Level Auth)" option
3. Next: Consent Given OR MFA Only

**State 2: Issuer SDK MFA (User Level Auth) Only**
1. MFA registered, no passkey
2. Sees: MFA dashboard plus "Register Passkey" option for cards with Consent YES + Passkey NOT_REGISTERED
3. Next: Both

**State 3: Passkey Only**
1. Passkey registered, no MFA
2. Sees: Registered passkeys list plus "Enable Issuer SDK MFA (User Level Auth)" option
3. Next: Both

**State 4: Both MFA and Passkey**
1. Both services registered
2. Sees: Combined dashboard
3. Next: Can add more cards

### 3.2 State Transitions

```
Fresh Customer → [Consents on ACS] → Shows "Register Passkey" button
Fresh Customer → [Registers MFA] → Issuer SDK MFA (User Level Auth) Only

Consent YES + Passkey NOT_REGISTERED → [Taps Register, Completes] → Passkey REGISTERED

Issuer SDK MFA (User Level Auth) Only → [Registers passkey] → Both

Passkey Only → [Registers Issuer SDK MFA (User Level Auth)] → Both

Both → [Registers more cards] → Both (more passkeys)
```

---

## 4. Passkey States and Request Lifecycle

### 4.1 Passkey Consent (Per Card)

**Consent YES:**
1. When: User checks consent checkbox on ACS and submits OTP
2. What happens: ACS sends consent to TDY BE, TDY BE stores Consent = YES for that card
3. ACS behavior: Never show consent checkbox again for this card
4. SDK behavior: Show "Register Passkey" button (if Passkey State = NOT_REGISTERED)

**Consent NO:**
1. When: User never gave consent on ACS
2. What happens: TDY BE has no consent record for that card
3. ACS behavior: Show consent checkbox on every transaction
4. SDK behavior: Do not show "Register Passkey" button

### 4.2 Passkey State (Per Card)

**Passkey State: REGISTERED**
1. When: Passkey successfully created for card
2. SDK shows: Registered passkey with card details
3. Bank App shows: "Deregister Passkey" button

**Passkey State: NOT_REGISTERED**
1. When: No passkey exists for card
2. If Consent YES: SDK shows "Register Passkey" button
3. If Consent NO: SDK does not show register option

### 4.3 Request State (Per Registration Attempt)

**INITIATED:**
1. When: User taps "Register Passkey" button, TDY BE creates request
2. Who sets: TDY BE
3. Customer sees: Loading indicator, then in-app browser with registration page
4. Next: APPROVED, DECLINED, CANCELLED, or EXPIRED

**APPROVED:**
1. When: Passkey successfully created, Network Component notifies ACS, ACS notifies TDY BE
2. Who sets: ACS notifies TDY BE
3. Customer sees: Success toast
4. Passkey State changes: NOT_REGISTERED → REGISTERED
5. Terminal state

**DECLINED:**
1. When: User declined on biometric prompt
2. Who sets: ACS notifies TDY BE
3. Customer sees: Error message
4. Passkey State remains: NOT_REGISTERED
5. User can retry (creates new request)

**CANCELLED:**
1. When: User closes browser mid-registration
2. Who sets: SDK notifies TDY BE
3. Customer sees: Cancellation message
4. Passkey State remains: NOT_REGISTERED
5. User can retry (creates new request)

**EXPIRED:**
1. When: User did not complete registration within 300 seconds
2. Who sets: ACS page detects timeout
3. Customer sees: Expiry message
4. Passkey State remains: NOT_REGISTERED
5. User can retry (creates new request)

### 4.4 Request State Transitions

```
User taps "Register Passkey" → INITIATED

INITIATED → [Passkey created successfully] → APPROVED (Passkey State = REGISTERED)
INITIATED → [User declined biometric] → DECLINED (Passkey State = NOT_REGISTERED)
INITIATED → [User closed browser] → CANCELLED (Passkey State = NOT_REGISTERED)
INITIATED → [Timeout] → EXPIRED (Passkey State = NOT_REGISTERED)

DECLINED → [User taps "Register Passkey" again] → New request INITIATED
CANCELLED → [User taps "Register Passkey" again] → New request INITIATED
EXPIRED → [User taps "Register Passkey" again] → New request INITIATED
```

---

## 5. Component Interactions

### 5.1 ACS to TDY BE

**Interaction 1: Consent Captured**
1. When: Customer checks checkbox and submits OTP on ACS
2. ACS sends: Mobile Number, Card Hash, Card Last 4, Card BIN, Card Network, Consent Timestamp
3. TDY BE receives: Creates customer (if new), stores Consent = YES, Passkey State = NOT_REGISTERED

**Interaction 2: Registration Approved**
1. When: Network Component sends final passkey status to ACS, ACS stores it
2. ACS sends: Request ID, Card Hash, Card BIN, Card Last 4, Status (APPROVED)
3. TDY BE receives: Marks request APPROVED, updates Passkey State = REGISTERED, notifies SDK

**Interaction 3: Registration Declined**
1. When: User declined on biometric prompt
2. ACS sends: Request ID, Card Hash, Card BIN, Card Last 4, Status (DECLINED), Error Code, Error Message
3. TDY BE receives: Marks request DECLINED, Passkey State remains NOT_REGISTERED

### 5.2 TDY BE to ACS

**Interaction 1: Fresh Install Deregister All Passkeys**
1. When: SDK invoked for first time on fresh SBIC app install
2. TDY BE requests: Mobile Number, Customer ID
3. ACS responds: Deregisters all passkeys for that mobile number, returns Success

**Interaction 2: Generate Registration URL**
1. When: SDK requests URL after user taps "Register Passkey"
2. TDY BE requests: Request ID, Mobile Number, Card Hash, Card BIN, Card Last 4, Card Network, Customer ID
3. ACS responds: Registration URL (if eligible), Expiry Timestamp, Expiry Duration (300 seconds)

**Interaction 3: Deregister Passkey**
1. When: User taps "Deregister Passkey" in Bank App
2. TDY BE requests: Mobile Number, Card Hash, Card BIN, Card Last 4, Customer ID
3. ACS responds: Success

### 5.3 Issuer SDK to TDY BE

**Interaction 1: Fetch Card Passkey Info**
1. When: SDK initializes
2. SDK requests: Customer ID
3. TDY BE responds: List of cards with:
   1. Card Hash, Card BIN, Card Last 4, Card Network
   2. Passkey Consent (YES/NO)
   3. Passkey State (REGISTERED/NOT_REGISTERED)
   4. Active Request ID (if exists and not concluded)

**Interaction 2: Create Registration Request**
1. When: User taps "Register Passkey" (manual registration from Bank App with consent: true OR from SDK for consented card)
2. SDK requests: Card Hash, Card BIN, Card Last 4, Card Network, Customer ID, Consent (true)
3. TDY BE responds: Request ID (status = INITIATED), Registration URL, Expiry Timestamp, Expiry Duration

**Interaction 3: Mark Request Status**
1. When: User closes browser OR registration expires
2. SDK sends: Request ID, Status (CANCELLED or EXPIRED), Reason (optional)
3. TDY BE responds: Confirmation of status update

### 5.4 Bank App to Issuer SDK

**Interaction 1: Initialize SDK**
1. When: Card Control loads OR user opens SDK from menu
2. Bank App calls: Initialize method with Mobile Number
3. SDK responds: Card list with Consent and Passkey State, initialization success

**Interaction 2: Check Card Status**
1. When: Card Control displays cards
2. Bank App calls: Check status method with Card Hash
3. SDK responds: Passkey Consent (YES/NO), Passkey State (REGISTERED/NOT_REGISTERED)

**Interaction 3: Register Passkey**
1. When: Customer taps "Register Passkey" in Card Control
2. Bank App calls: Register method with Card Hash, Consent (true)
3. SDK opens: Registration UI immediately, callback when done

---

## 6. Assumptions

### 6.1 ACS Assumptions

1. **Consent Persistence:** Once consent captured for a card, ACS never shows consent checkbox again (consent is permanent for that card)
2. **BIN Eligibility:** BIN wise enablement of Passkey
3. **URL Generation:** ACS can generate unique registration against a card for passkey registration
4. **Network Component Integration:** Visa, Mastercard, and RuPay integration already exists and is functional
5. **SMS Gateway:** ACS has existing SMS gateway with capacit and passkey registration SMS can be sent
6. **Page Timeout Detection:** ACS registration page can detect and report timeout after 300 seconds
7. **Bulk Deregister:** ACS can deregister all passkeys for a given mobile number in single request (fresh install scenario)

### 6.2 TDY BE Assumptions

1. **Mobile Number Uniqueness:** One mobile number maps to one customer ID
2. **Customer Creation:** Customer can be created silently without explicit Issuer SDK MFA registration

### 6.3 Issuer SDK Assumptions

1. **Browser Compatibility:** In-app browser supports WebAuthn on all supported Android and iOS versions, and does not intiate request if device can support passkey
2. **Network Detection:** SDK can detect when browser closed by user (for CANCELLED state)
3. **Initialization Trigger:** Bank App controls when SDK is initialized (not automatic on app launch)
4. **Callback Limitation:** SDK cannot notify Bank App when user action causes cancellation (browser close detected internally)
5. **Integrity Check:** Feasibility of passkey creation and integrity check on device is pending technical validation
6. **Fresh Init:** Issuer SDK to do fresh registration and request ACS to de-regsiter all passkey registered, if any

### 6.4 Bank App Assumptions

1. **Deeplink Registration:** Bank App registers and handles custom deeplink scheme with OS
2. **Card List API:** Bank App has method to fetch all customer cards with Card Hash, BIN, Last 4, Network and can be shared with Issuer SDK
3. **UI Refresh:** Bank App refreshes Card Control UI after SDK callback to show updated passkey state
4. **Consent Flag:** When calling SDK from Card Control, Bank App passes consent: true (implicit consent for manual registration)

### 6.5 Network Component Assumptions

1. **Visa/Mastercard:** Send registration status (success/failure) to ACS
2. **RuPay:** Passkey credential (public key) storage on ACS
3. **Biometric Support:** Network Component handles biometric prompt on both Android and iOS
4. **Error Codes:** Network Component provides specific error codes for failure scenarios (biometric declined, device not supported, etc.)

---

## 7. UI Elements and Customer Experience

### 7.1 ACS OTP Screen

**Consent Checkbox (Shown only if Consent = NO):**
1. Label: "Enable passkey for faster checkout"
2. Position: Below OTP input field, above Submit button
3. Checkbox unchecked by default
4. Behavior: Customer can submit OTP even if checkbox not checked

**Post-Consent Text (Shown if Consent = YES, Passkey = NOT_REGISTERED):**
1. Text: "Complete passkey registration in {BankName} app"
2. Position: Where consent checkbox was shown
3. No checkbox visible
4. Text shown on every transaction until passkey registered

### 7.2 Bank App Card Control Section

**Card Display (Per Card):**

**State: Consent NO, Passkey NOT_REGISTERED**
1. Card visual: Network logo, Card ending XXXX
2. Passkey status: Not displayed (no consent)
3. No action button

**State: Consent YES, Passkey NOT_REGISTERED**
1. Card visual: Network logo, Card ending XXXX
2. Passkey status badge: "Not Registered" (gray)
3. Action button: "Register Passkey" (blue, enabled)

**State: Passkey REGISTERED**
1. Card visual: Network logo, Card ending XXXX
2. Passkey status badge: "Registered" (green checkmark)
3. Action button: "Deregister Passkey" (gray, enabled)

### 7.3 Issuer SDK Home Screen

**Fresh Customer (No MFA, No Passkey, No Consent):**
```
Issuer SDK

[Shield Icon]
Enable Issuer SDK MFA (User Level Auth)
Get biometric authentication for all transactions

[Enable Now]
```

**Consent YES, Passkey NOT_REGISTERED (No MFA):**
```
Issuer SDK

Cards Eligible for Passkey

[Visa Logo] Card ending 1234
[Register Passkey]

[MC Logo] Card ending 5678
[Register Passkey]

---
[Shield Icon] Enable Issuer SDK MFA (User Level Auth)
[Enable Now]
```

**Passkey REGISTERED, No MFA:**
```
Issuer SDK

Registered Passkeys
✓ Card ending 1234 (Visa)
✓ Card ending 5678 (Mastercard)

---
[Shield Icon] Enable Issuer SDK MFA (User Level Auth)
[Enable Now]
```

**Both MFA and Passkey REGISTERED:**
```
Issuer SDK

✓ Active Services
• Biometric Authentication (Issuer SDK MFA)
• Passkey (2 cards)

Recent Activity
[Transaction list...]

Registered Passkeys
• Card ending 1234, Card ending 5678
```

### 7.4 Registration Flow Experience

**Step 1: User Taps "Register Passkey"**
1. Button disabled immediately
2. Loading indicator appears
3. Text: "Requesting registration URL..."

**Step 2: In-App Browser Opens**
1. URL bar visible (shows acs.wibmo.com)
2. Close button (X) in top-right corner
3. Browser content: ACS registration page loads

**Step 3: ACS Registration Page**
1. Page heading: "Create Passkey for Card ending 1234"
2. Card network logo displayed
3. Biometric prompt appears automatically
4. Instruction text: "Place your finger on sensor" OR "Use Face ID"

**Step 4A: Registration Success**
1. Browser shows: "Passkey registered successfully!"
2. Checkmark icon displayed
3. Browser auto-closes after 2 seconds
4. Bank App shows toast: "Passkey registered for card ending 1234"
5. Card Control refreshes automatically
6. Card status updates to "Registered" (green)

**Step 4B: User Declines Biometric**
1. Browser shows: "Registration declined. You can try again from {BankName} app."
2. Browser auto-closes after 3 seconds
3. Bank App shows toast: "Passkey registration declined. Please try again."
4. Card status remains "Not Registered"
5. "Register Passkey" button re-enabled

**Step 4C: User Closes Browser (Taps X)**
1. Browser closes immediately
2. Bank App shows toast: "Registration cancelled. You can try again from Card Control."
3. Card status remains "Not Registered"
4. "Register Passkey" button re-enabled

**Step 4D: URL Expires (Over 300 seconds)**
1. Browser shows: "Registration link expired. Please request a new one."
2. Browser auto-closes after 3 seconds
3. Bank App shows toast: "Registration link expired. Please try again."
4. Card status remains "Not Registered"
5. "Register Passkey" button re-enabled

### 7.5 Error Messages

**Network Error (During URL Request):**
1. Toast message: "Network error. Please check your connection and try again."
2. Duration: 3 seconds
3. "Register Passkey" button re-enabled

**Card Not Eligible:**
1. Toast message: "This card does not support passkey registration."
2. Duration: 3 seconds
3. "Register Passkey" button hidden permanently

**Service Unavailable (ACS Down):**
1. Toast message: "Service temporarily unavailable. Please try again later."
2. Duration: 3 seconds
3. "Register Passkey" button re-enabled

**Device Not Supported:**
1. Browser shows: "Your device does not support passkey registration. Please upgrade to Android 14+ or iOS 16+."
2. Browser auto-closes after 5 seconds
3. Bank App shows same message as toast
4. "Register Passkey" button re-enabled

### 7.6 Success Confirmation

**In Bank App Card Control:**
1. Success toast appears (green background, white text)
2. Toast text: "Passkey registered for card ending 1234"
3. Toast duration: 3 seconds with auto-dismiss
4. Card Control list refreshes automatically
5. Card badge changes: "Not Registered" (gray) → "Registered" (green checkmark)
6. Button changes: "Register Passkey" → "Deregister Passkey"

**In Issuer SDK:**
1. If customer navigates to SDK after registration:
2. Card appears in "Registered Passkeys" section
3. Format: "✓ Card ending 1234 (Visa)"
4. No pending action shown for this card

**On ACS (Next Transaction):**
1. Customer does transaction on registered card
2. OTP screen shows: "Card ending 1234 - Passkey Registered ✓"
3. No consent checkbox shown
4. No registration reminder text shown

---

## 8. Glossary

**ACS:** Access Control Server - Wibmo's authentication server

**BIN:** Bank Identification Number - First 6 digits of card

**Credential:** Passkey public key plus metadata, stored on ACS for Wibmo Passkey (RuPay only)

**Customer ID:** Unique identifier in TDY BE system

**Device Binding:** Association of device with customer

**Deeplink:** URL scheme opening specific app screen

**DLT:** Distributed Ledger Technology - SMS template pre-approval

**FCM:** Firebase Cloud Messaging - Push notification service

**In-App Browser:** Browser embedded inside mobile app

**Issuer SDK:** Wibmo's authentication SDK in bank app

**Issuer SDK MFA (User Level Auth):** Wibmo's user-level multi-factor authentication service

**Network Passkey:** Passkey per card for Visa and Mastercard (ACS receives status only, not credential)

**Passkey:** WebAuthn credential for passwordless authentication

**Passkey Consent:** User consent captured on ACS (YES/NO per card)

**Passkey State:** Registration status per card (REGISTERED/NOT_REGISTERED)

**Request ID:** Unique identifier for each registration attempt

**Request State:** Lifecycle status of registration attempt (INITIATED/APPROVED/DECLINED/CANCELLED/EXPIRED)

**TDY BE:** Tridentity Backend - Customer management system

**WebAuthn:** Web standard for passwordless authentication

**Wibmo Passkey:** Passkey for RuPay cards (ACS receives and stores credential)

---

**END OF CORE REQUIREMENTS**
