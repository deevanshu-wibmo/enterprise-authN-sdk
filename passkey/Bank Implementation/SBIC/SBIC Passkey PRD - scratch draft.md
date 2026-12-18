# SBI Card (SBIC) Passkey: Product Requirements

Passkey registration and authentication for SBI Card across Visa, Mastercard and RuPay.

---

## 1. Background and purpose

### Purpose
This document describes what we are building for SBI Card (SBIC) so the team can review the product before delivery. It defines the scope, the flows, the requirements, the bank controls and the open points. Parts of it are written to be reused for ADCB, because both banks need the same in-app registration pattern. Section 9 lists what ADCB needs on top.

### Where passkey is today
Wibmo's ACS supports passkey authentication on three routes:
- **Visa passkey**
- **Mastercard passkey**
- **Wibmo passkey** (used for RuPay)

Passkey is live with several banks, but adoption is still low. Banks have told us two things:
1. **No way to verify the cardholder.** Anyone holding the card can register a passkey on their own device, and we cannot confirm they are the cardholder.
2. **No control over passkey lifecycle.** Banks cannot decide how many devices a card can register, when passkey can be used, or which cards are enabled.

### How this addresses it for SBIC
- **Registration always happens inside the SBIC mobile app**, where the customer is already signed in. This is how the registrant is tied to the cardholder.
- **The bank sets the controls:** which BINs and cards are enabled, the device limit, the amount limit and the risk rules.
- **The bank receives passkey statistics** and a passkey indicator in its transaction report.

### How this document fits with the other documents
| Document | What it answers |
|---|---|
| Passkey Enhancements deck | Why we are doing this and what we are building |
| Passkey Enhancement Log (Excel) | The itemised requirements, with source (ADCB, SBIC, ICICI), priority, and whether each belongs to the registration flow or the payment flow |
| This document | How it works for SBIC, in detail |

### What SBIC has asked for
From SBIC's functional scope document (17 December 2026):
- Passkeys on **Mastercard, RuPay and Visa**.
- **BIN-level enablement** at ACS, and controlled enablement for specific cards in UAT and production.
- **Consent for registration** captured either during a transaction (on the OTP page) or standalone in the SBIC app. Registration itself is always independent of the transaction and always completes in the SBIC app, integrated with Wibmo's Issuer SDK.
- **Registration and deregistration** of passkeys.
- **Subsequent authentication** with a registered passkey, with fallback to OTP.
- The **authentication mode** passed to SBIC in the CAVV for Visa and RuPay.
- **Passkey statistics** in the same format as the Merchant SDK dashboard.
- **Risk rules** configured on the Wibmo RBA portal.

---

## 2. Scope

### 2.1 In scope

**Networks:** Visa, Mastercard and RuPay.

**Registration**
- BIN-level enablement of passkeys at ACS.
- A card that is not eligible sees the regular OTP page, or the in-app swipe plus biometric flow where it applies, with no passkey consent.
- **Consent on the OTP page** is shown only when both are true:
  - the BIN is enabled for passkeys at ACS, and
  - the SBIC app is confirmed to be installed on the transacting device.
- After consent and a successful OTP, a notification takes the customer to the SBIC app on the same device. How this notification is delivered is still being agreed with SBIC (see section 8).
- The customer can also register by opening the SBIC app, signing in, choosing a card and starting registration.
- Registration happens only on a device where the SBIC app is installed. Passkey use is limited to the combination of card, device with the SBIC app, and browser.
- **One device per card.** The device is the mobile device with the SBIC app. The limit is configurable by the bank; today it is one.
- **EMI transactions:** if an EMI transaction is authenticated with OTP, the passkey consent checkbox is still shown, so the customer can register a passkey.

**Authentication on later transactions**
- A registered passkey is used to authenticate later eligible transactions on each network.
- Fallback to OTP in these cases:
  - the passkey is not eligible under the ACS configuration;
  - the cardholder cancels the Mastercard or SecureNxt passkey journey;
  - Mastercard returns a negative acknowledgement.
- For Visa, passkey authentication is handled by Visa before the transaction reaches ACS. Any step-up goes through risk rule settings in ACS and RBA.
- **Amount limit:** passkey-approved transactions are limited to INR 2,000 per transaction. Above INR 2,000 the customer authenticates with OTP.
- **Step-up rule:** after the first three passkey transactions of INR 2,000 or less, the fourth transaction onwards uses passkey plus OTP as a step-up. (To be confirmed with SBIC, see section 8.)
- Risk rules are configured on the Wibmo RBA portal as they are today. Wibmo will help SBIC's risk team set up the first rules.

**Deregistration**
- The customer deregisters from the SBIC app, so the experience is the same across networks. For Visa and Mastercard, Wibmo calls the network. For RuPay, it is handled inside Wibmo's system.
- When the customer changes device, the passkeys must be updated to match. How this is handled is described in section 4.

**Reporting and indicators**
- ACS passes the **authentication mode** in the CAVV for Visa and RuPay, and SBIC parses it on its side.
- **Passkey statistics** are shared in the same format as the Merchant SDK dashboard.
- The standard transaction report includes a passkey indicator.

### 2.2 Out of scope
- Registering a passkey on the ACS page itself. Consent can be given there, but registration always completes in the SBIC app.
- Passkey registration and authentication in page-overlay scenarios.
- Passkey registration as part of the Issuer SDK MFA registration flow.
- SDK-based transactions.
- Showing EMI options for passkey transactions. This is consistent with the amount limit: passkey is limited to INR 2,000 and EMI starts at about INR 2,500, so passkey authentication on an EMI transaction does not occur.
- Deep link redirection to the SBIC app during transaction authentication.
- UI handling before the Issuer SDK starts registration and after it returns the final result.
- Merchant-side integration changes.
- Cross-border transactions that are not on 3DS rails.
- RuPay flows that are not SecureNxt.
- AAV for Mastercard, which needs a discussion between SBIC, Mastercard and Wibmo.
- Offline or card-present transactions.
- Changes to the existing OTP flow, keys and certificates, beyond the ACS page and template changes this feature needs.
- Custom reports or dashboards beyond the standard passkey indicator in the transaction report.
- Changes to the existing offline transaction feed to SBIC.
- Any connection with Falcon from Wibmo's side. SBIC parses the authentication identifier from the network message itself.
- Automatic enablement of other schemes such as Amex. Each needs separate integration and BIN onboarding.

*Note on the SBIC FSD:* its out-of-scope list includes "limit registration to a maximum of two devices per card account" and "no more than two passkeys per device". This is replaced by the decision above: the device limit is configurable by the bank, and today it is one. The FSD should be updated to match.

### 2.3 Assumptions
- The customer does not need to be registered for the Issuer SDK MFA flow to register a network passkey.
- Customer devices support biometric authentication or FIDO2-compatible authenticators.
- The issuer provides the eligible BINs.
- The standard transaction report includes a passkey indicator column.
- For in-app journeys, the SBIC app opens the ACS page in a compatible secure browser context, because passkey needs browser capabilities such as WebAuthn and the device biometric or PIN prompt. Which browser views are supported is open for engineering (see section 8).

(3.1.5 and 3.1.6 were pushed to the PRD on 18 Dec.)
