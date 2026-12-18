# Issuer VPP: How the Solution Works

Sources: `Issuer vpp ppt.md` (Visa deck, Jan 2026) and `Issuer VPP Guide.md` (Visa Payment Passkey Issuer Implementation Guide v1.0, Aug 2025).

## 1. What it is

- A Visa Payment Passkey (VPP) is a FIDO/WebAuthn binding between **one device and one payment credential**. Visa acts as the relying party and verifier.
- The biometric or device unlock stays on the device. Visa never receives it.
- Enrollment relies on the cardholder completing ID&V first, so the binding can be trusted.
- Two enrollment routes:
  - **Merchant-led:** the user is prompted after a 3DS step-up.
  - **Issuer-led (this note):** the user enrolls inside the issuer's app or website. Per the deck, from **October 2026** issuers must offer enrollment and lifecycle management through their own channels.

## 2. Issuer-led flow

```mermaid
sequenceDiagram
    participant C as Cardholder (issuer app or site)
    participant IFE as Issuer front end
    participant IBE as Issuer backend
    participant VPP as Visa VPP

    C->>IFE: Log in
    IFE->>VPP: INITIALIZATION command (hidden iframe)
    VPP-->>IFE: fido_eligible, server state token, device profiling event
    IFE->>IBE: Server state token
    IBE->>VPP: Scope API (PAN / token, entitlement check)
    VPP-->>IBE: Updated server state token
    IBE->>VPP: Search Passkeys API
    VPP-->>IBE: Existing passkeys, with is_current_device flag
    C->>IFE: Taps "create passkey"
    IBE->>VPP: Create Passkey API
    VPP-->>IBE: Authorization request object and endpoint
    IFE->>VPP: AUTHORIZATION_REQUEST (iframe, or popup if iframe unsupported)
    C->>VPP: Consent and device biometric
    VPP-->>IFE: Auth code (binding created)
    IBE->>VPP: Confirm Binding API (optional, returns FIDO credential and attestation)
```

Key points:
- **Initialization** happens once per session (timeout 900 s). If `fido_eligible` is false, the user can manage existing passkeys but must **not** be offered a new one.
- **Scope API** confirms the issuer owns the card. Its response carries a new server state token, which is used for all later Create, Search, Update and Delete calls.
- **Search** shows whether this card already has a passkey on this device, using `is_current_device`.
- **Registration screen:** if the iframe isn't supported, VPP opens as a popup (about 500x600) and returns the result by form post. Otherwise it loads as an iframe.
- **Confirm Binding** is optional, because VPP has already validated the credential.

## 3. Lifecycle management

Same Initialization, Scope and Search steps, then:
- **Delete Passkey:** deletes one passkey (by its UUID) or all passkeys for a PAN across devices. It needs a deletion reason code. Success returns 204.
- **Update Device Nickname:** renames the device on a passkey. Success returns 200.
- **No user present:** the issuer can search and delete using only the Scope API, passing a software-statement claim set instead of a server state token.

## 4. Integration basics

- REST/JSON over Visa Developer Center (VDC). Sandbox: `sandbox.api.visa.com`. Production: `api.visa.com`.
- Authentication: 2-way SSL or X-Pay-Token. Message-level encryption is also required.
- Iframe embedding needs specific `allow` and `sandbox` permissions on the iframe and all its parent frames.
- Prerequisites on the device: a platform authenticator and WebAuthn support (roaming keys such as YubiKey are not supported). They are needed only to **create** a passkey, not to use or manage one.
- Onboarding:
  1. Create a VDC project.
  2. Request restricted access via developer@visa.com, with the BID.
  3. Provide a uniqueVendorID.
  4. Get the id, apn, product_code and version values from the Visa representative.

## 5. What the ACS handles (3DS side)

| Scenario | What happens |
|---|---|
| **Pre-registration challenge** | The AReq has Authentication Method = 80 and Challenge Indicator = 03/04. The issuer ACS runs a challenge (OOB recommended) and responds to the RReq with a trans status reason code. This means "OK to use this transaction for passkey enrollment". |
| **Registration (attestation)** | After the user's biometric, Visa sends an informational **NPA** (Challenge Indicator = 06, Authentication Method = 07). It carries the FIDO payload (attestation and public key) and the earlier authentication data. The ACS can respond with ECI 07 and a CAVV. |
| **Authentication (assertion)** | The AReq has Authentication Method = 07 plus the FIDO extension and a **VPP indicator**. The ACS approves frictionlessly with **ECI 05 and a CAVV**. |
| **Authorization host** | Issuers can identify VPP transactions in Field 126.9 (value 90), Field 126.20 (value Q) or Field 34 tag C0 (04 or 05). Acquirers are not affected. |

VPP indicator values:

| Value | Meaning |
|---|---|
| 01 | Not a VPP transaction. Standard Visa Secure rules. |
| 02 | VPP. Must approve frictionlessly with ECI 05 and a CAVV. No challenge allowed. |
| 03 | VPP. Approve frictionlessly or decline. No challenge allowed. |
| 04 | VPP informational message. Visa has already verified the transaction. |
| 05 | VPP, but signature validation failed or wasn't done. Standard Visa Secure rules apply, so the issuer can approve or challenge. |

The FIDO details come in the EMV 3DS FIDO Extension: the transaction type, device data (including FIDO MDS), signed data checks, and the authentication information for attestation.

## 6. Why this matters to us

- The issuer-led enrollment flow is mostly **API calls between the issuer's own app or site and Visa**. The ACS isn't involved in that part.
- Our ACS work is the **3DS side**: reading the FIDO extension, handling the NPA and assertion, applying the VPP indicator rules and returning ECI and CAVV.
- Each passkey is bound to a **device and a domain** (`auth.visa.com`). A passkey created in the issuer's mobile app works only on that device. This matches the single-device and low-adoption concern from the Jaskeerat walkthrough.
- Visa offers search, per-device delete and rename. The Mastercard route has no deletion API.

## 7. Open items

1. The deck and guide differ on the delete and update endpoint paths. The deck uses `/internal/lcm/...` and the guide uses `/bindings/` and `/confinements/`. Use the API reference to settle it.
2. The API reference is a separate document and has not been reviewed.
3. Which parts of the NPA and FIDO extension payload the ACS must verify (signed data checks) needs confirming against the EMV 3DS FIDO Extension PDF.
