# Authentication Flows - Implementation Roadmap

## Status Overview

### ✅ Completed Flows
1. **Slide 6:** QR-Based Internet Banking Authentication
   - 5 scenes: Initiate → Scan → Evaluate → Approve → Authenticate
   - Actors: Browser (internet banking), Bank Backend, Tridentity, Mobile App
   - Pattern: QR scan from desktop to mobile, biometric approval

2. **Slide 7:** Network Passkey - Registration & Authentication  
   - 6 scenes: Select → URL → Create → Registered → Auth URL → Verify
   - Actors: Bank Phone, Merchant Phone, Wibmo SDK, ACS, Visa Network
   - Pattern: Two-phase (registration + authentication), device passkey with Face ID

### 🎯 Priority Flows to Build

#### **Slide 8: Flash Pay - User Registration Flow (ACS-driven)**
**Source:** PowerPoint slide 7, PRD sections 1-7

**Story:** Customer makes a card payment, sees OTP screen, checks "Enable passkey" checkbox, completes OTP, then ACS invokes biometric SDK for device binding and registration.

**Actors:**
- Merchant app (checkout initiation)
- Shopper phone (transaction)
- Wibmo ACS (consent capture, orchestration)
- Biometric AFA/3DS SDK
- Rule Engine/FRM
- 3DS Card Network
- Issuing Bank

**Key Scenes (~30s total):**
1. **Transaction Start:** Customer checks out, enters card details
2. **OTP Screen with Consent:** ACS shows OTP + "Enable passkey" checkbox
3. **Consent Captured:** Customer checks box, submits OTP
4. **SDK Invoked:** ACS triggers biometric SDK registration
5. **Device Binding:** Device health check, SIM binding, biometric capture
6. **Registration Complete:** Transaction succeeds, passkey enrolled

**Technical Notes:**
- BIN eligibility check (scene 2)
- Risk assessment from RBA Engine (scene 2-3)
- Device and SIM binding validation (scene 5)
- Mandatory biometric capture (scene 5)
- Secure communication SSL/AES throughout

---

#### **Slide 9: Flash Pay - Repeat Payment Flow (Biometric Authentication)**
**Source:** PowerPoint slide 8, PRD sections 1-7

**Story:** Returning customer with registered passkey. Merchant initiates payment → ACS validates device → Custom OOB page with biometric → Instant authentication (no OTP).

**Actors:**
- Merchant app
- Shopper phone
- Wibmo ACS
- Biometric AFA/3DS SDK
- Rule Engine/FRM
- 3DS Card Network
- Issuing Bank

**Key Scenes (~20s total):**
1. **Payment Initiation:** Customer starts checkout with saved card
2. **Device Validation:** ACS checks enrolled status, device intactness
3. **OOB Biometric Page:** Custom page with auto-timeout, biometric prompt
4. **Biometric Captured:** Face ID or fingerprint captured per OOB 3DS2
5. **Dynamic Token:** Generate and validate transaction token
6. **Authentication Complete:** Instant approval, no OTP needed
7. **Fallback (Optional):** Show fallback to OTP if biometric fails

**Technical Notes:**
- Customer/device intact check (enrolled vs returning)
- Device health check for compromise
- Biometric intactness validation
- OOB 3DS2 protocols with dynamic token
- Auto/manual fallback to OTP on failure

---

#### **Slide 10: Mastercard Passkey Flow**
**Source:** Passkey Flows - Visa, Mastercard, Wibmo.md, section 3

**Story:** Mastercard-specific passkey journey with iframe-based biometric and Binding API.

**Actors:**
- User browser
- Wibmo ACS
- Mastercard (iframe)

**Key Scenes - Registration (~25s):**
1. **Lookup Call:** JS loader captures user agent → Lookup API
2. **Not Registered:** Mastercard returns URL for registration
3. **OTP + Consent:** ACS shows OTP page with consent checkbox
4. **Mastercard Iframe:** ACS opens Mastercard URL in iframe
5. **Biometric Prompt:** Mastercard controls biometric in iframe
6. **Binding API:** Mastercard sends callback → ACS calls Binding API
7. **Registered:** Binding ID stored with card + user agent

**Key Scenes - Authentication (~15s):**
1. **Lookup Call:** Registered passkey found
2. **Skip OTP:** Direct to ACS page with Mastercard iframe
3. **Biometric Auth:** Mastercard iframe handles authentication
4. **Callback Validated:** ACS validates JWT callback
5. **Success/Fallback:** Proceed or fall back to OTP

**Technical Notes:**
- User agent from JS loader script (not HTTP headers)
- JWT callback validation
- Binding API creates binding ID
- No deregistration API from Mastercard
- Re-registration offered on every fallback

---

#### **Slide 11: Wibmo Passkey Flow (Tridentity)**
**Source:** Passkey Flows - Visa, Mastercard, Wibmo.md, section 4

**Story:** Wibmo/Tridentity passkey with cross-origin WebAuthn calls, challenge-response, and browser-based credential creation.

**Actors:**
- User browser
- Wibmo ACS
- Tridentity backend

**Key Scenes - Registration (~25s):**
1. **Device ID Generated:** JS loader creates unique device ID
2. **getToken Call:** ACS calls Tridentity (server to server)
3. **Not Registered:** Tridentity returns registration URL
4. **OTP + Consent:** ACS shows consent checkbox
5. **Begin Registration:** Browser calls Tridentity (cross-origin)
6. **Challenge Received:** Tridentity returns 32-byte challenge + options
7. **WebAuthn Create:** Browser creates credential with biometric
8. **Finish Registration:** Browser submits credential to Tridentity
9. **Validated:** Tridentity validates, returns encrypted response
10. **Stored:** ACS stores card + device ID + credential ID

**Key Scenes - Authentication (~18s):**
1. **Device ID Check:** getToken API finds registered passkey
2. **Skip OTP:** No OTP screen
3. **Begin Auth:** Tridentity generates challenge
4. **WebAuthn Get:** Browser gets credential, biometric prompt
5. **Finish Auth:** Tridentity validates challenge
6. **Success/Fallback:** Proceed or fall back to OTP

**Technical Notes:**
- Device ID unique per browser (Chrome vs Edge = different IDs)
- Cross-origin browser-to-Tridentity calls (not through ACS)
- Challenge-response cryptographic validation
- Deregistration: server-side only, all devices per card
- Coming: device-specific deregistration

---

#### **Slide 12: Visa Payment Passkey Flow**
**Source:** Passkey Flows - Visa, Mastercard, Wibmo.md, section 5

**Story:** Visa-driven passkey flow where consent and biometric happen on merchant page. ACS stores attestation data and matches assertions. Frictionless authentication.

**Actors:**
- User
- Merchant page (Visa coordinated)
- Wibmo ACS
- Visa backend

**Key Scenes - Registration (2 transactions, ~30s):**
1. **Consent on Merchant:** User consents to passkey on Visa checkout page
2. **AReq with Attestation:** Merchant sends AReq with attestation extension
3. **Transaction 1 OTP:** Standard OTP transaction completes
4. **Biometric on Merchant:** Visa coordinates biometric (no ACS involvement)
5. **NPA Message (Transaction 2):** Visa sends NPA with card, device details, credential ID
6. **Stored:** ACS stores registration data

**Key Scenes - Authentication (~12s):**
1. **AReq with Assertion:** Visa sends AReq with assertion extension
2. **Credential Match:** ACS matches card + device details + credential ID
3. **Frictionless Flow:** No challenge, no OTP - instant success
4. **Result Returned:** Authentication complete

**Key Scenes - Deregistration:**
1. **Deletion Extension:** Visa sends deletion request
2. **Marked Deregistered:** ACS marks record as deregistered

**Technical Notes:**
- AReq message extension types: Attestation, Assertion, Information, Deletion
- Two-transaction registration (OTP + NPA)
- ACS role: storage and matching only (no biometric step)
- Frictionless repeat authentication
- Visa-initiated deregistration only

---

## Implementation Priority

### High Priority (Next 2 flows)
1. **Slide 8:** Flash Pay User Registration - Core product flow
2. **Slide 9:** Flash Pay Repeat Payment - Core product flow

### Medium Priority (Following 2 flows)  
3. **Slide 10:** Mastercard Passkey - Major network
4. **Slide 11:** Wibmo Passkey - Proprietary solution

### Lower Priority (Final flow)
5. **Slide 12:** Visa Payment Passkey - Specialized use case

## Design Considerations

### Visual Consistency
- Use established color system: brand (teal/green) for registration, travel (blue) for authentication
- Phone mockups for mobile actors
- Card-style components for backend services
- Packet animations for all API calls and data transfers

### Timing Guidelines
- Registration flows: 25-30 seconds total
- Authentication flows: 15-20 seconds total
- Simple steps: 2-3 seconds
- Complex steps (biometric, validation): 4-6 seconds
- Use PLAYBACK_RATE: 0.5 for half-speed if needed

### Caption Writing
- **Title:** Short, action-oriented (e.g., "Capture consent and verify cardholder")
- **Description:** Explain WHY and business value, not just WHAT happens
- Use banking terminology, avoid technical jargon
- Max 2 sentences per scene

### Accessibility
- Proper ARIA labels for all interactive elements
- Keyboard navigation (Arrow keys, Space, R for replay)
- Reduced motion support
- Status announcements with aria-live

## Next Steps

When ready to implement:
1. Choose the flow to build (recommend starting with Slide 8)
2. Review source documentation thoroughly
3. Define BEATS array with scenes and timing
4. Map MODES object for actor positioning
5. Write PACKET_EVENTS for data transfer visualization
6. Implement state management and animations
7. Add HUD with captions and controls
8. Test thoroughly (theme toggle, navigation, timing)
