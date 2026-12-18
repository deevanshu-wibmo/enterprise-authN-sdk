
The consent for registration for passkeys can be captured either during a transaction authentication or standalone through the SBI Card mobile application

The registration will always happen within the SBI Card application integrated with Wibmo’s Issuer SDK.

BIN-level enablement of Passkeys at ACS

        Consent for passkey registration will be shown on OTP page only if


iConsent for passkey registration will be shown on OTP page only if
* BIN in enabled for Passkeys at ACS
* **Tridentity backend receives confirmation of SBI Card mobile app being installed on the transacting device. In scenarios where app is available, SBI Card backed to share the FCM token with Tridentity backend**

**Tridentity Backend will send push notification to registered device (SBIC to confirm if Tridentity backend can store FCM tokens post 1st call and there will be periodic refresh of these tokens or Tridentity backend is required to call SBI Card backend for each transaction to get the FCM token to fire the PN).**

Enablement of passkeys for specific cards

ACS to pass E-Com transactions authentication type identifier to SBIC via Networks (VISA and Rupay) as part of CAVV. SBI Card is required to have the ability to parse and extract this information at their end.

ix.	Passkey stats to be shared in the same format as is being shared for Merchant SDK dashboard

Fallback to OTP is supported in below scenarios:
(a)	The passkey is not eligible based on ACS configuration
(b)	The cardholder cancels the SecureNxt / Mastercard Passkey journey
*In case of VISA, the passkey authentication is handled by VISA before the transaction reaches ACS. If step-up is required, the same can be done via risk rule settings in ACS/RBA.
(c)	Mastercard returns a negative acknowledgment

Risk rules for identifying step up during subsequent transactions will be configured on the Wibmo RBA portal as they are done today.

Registration for passkeys happens only on devices where the SBI Card application is installed.

The cardholder can register for passkeys by:
•	Providing consent to register for Passkeys on the ACS authentication page and receiving a push notification to be led to the SBI Card mobile application installed on the transacting device. 
•	Manually opening the SBI Card mobile application, logging in, selecting a card and initiating the passkey registration process.

Push notification will be sent by Tridentity backend / SBI Card backend (yet to be finalized) in the below cases:
•	ACS passes the consent capture for passkey registration
•	Tridentity backend receives a positive response from SBI Card backend of the mobile application being available within the transacting device along with a valid FCM token


-----
# Accounted

 BIN in enabled for Passkeys at ACS

The consent for registration for passkeys can be captured either during a transaction authentication or standalone through the SBI Card mobile application

The registration will always happen within the SBI Card application integrated with Wibmo’s Issuer SDK.

Fallback to OTP is supported in below scenarios:
(a)	The passkey is not eligible based on ACS configuration
(b)	The cardholder cancels the SecureNxt / Mastercard Passkey journey
*In case of VISA, the passkey authentication is handled by VISA before the transaction reaches ACS. If step-up is required, the same can be done via risk rule settings in ACS/RBA.
(c)	Mastercard returns a negative acknowledgment

Registration for passkeys happens only on devices where the SBI Card application is installed.

The cardholder can register for passkeys by:
•	Providing consent to register for Passkeys on the ACS authentication page and receiving a push notification to be led to the SBI Card mobile application installed on the transacting device. 
•	Manually opening the SBI Card mobile application, logging in, selecting a card and initiating the passkey registration process.


----

# Not Accounted

Passkey stats to be shared in the same format as is being shared for Merchant SDK dashboard

**ACS preconfigured rules for transaction processing:**

1.     Restrict passkey‑approved transactions to INR 2,000 per transaction

2.     For transactions more than INR 2,000 authentication will be done via OTP

1.     Post the 1st 3 transactions (INR 2,000 and below) being authenticated via Passkey, 4th transaction onwards authentication will be done through passkey + OTP as (step-up)


Handling of CAVV changes for RuPay and visa

 Passkey registration consent along with EMI options (as applicable) will be presented within OTP flow as per conditions provided in the FSD

## Visa passkey

### Transaction flow

1. Cardholder is redirected to Visa domain for passkey authentication
2. Cardholder initiates passkey authentication
3. Visa Payment Passkey generates a challenge and sends it to the user’s browser
4. Cardholder completes device authentication
5. Assertion is signed with the private key and sent for validation. Visa Payment Passkey validates the assertion with the public key. Merchant is informed of successful passkey authentication
6. Merchant / 3DSS submits AReq with the Visa Payment Passkey access code
7. Directory Server retrieves the assertion payload using the access code
8. Visa Payment Passkey shares the assertion payload with Directory Server
9. Visa Directory Server sends AReq to Issuer ACS with FIDO extension and VPP indicator set
10. Issuer responds frictionlessly with ECI05 and CAVV
11. Directory Server sends issuer response to 3DSS
12. Transaction is completed post successful authorization


-----

# Not Sure how to do 

ACS to pass E-Com transactions authentication type identifier to SBIC via Networks (VISA and Rupay) as part of CAVV. SBI Card is required to have the ability to parse and extract this information at their end.


* What is the VISA standalone flow
* *


-----

# SDK

Tridentity backend receives confirmation of SBI Card mobile app being installed on the transacting device. In scenarios where app is available, SBI Card backed to share the FCM token with Tridentity backend**

**Tridentity Backend will send push notification to registered device (SBIC to confirm if Tridentity backend can store FCM tokens post 1st call and there will be periodic refresh of these tokens or Tridentity backend is required to call SBI Card backend for each transaction to get the FCM token to fire the PN).**

Registration for passkeys happens only on devices where the SBI Card application is installed.

Push notification will be sent by Tridentity backend / SBI Card backend (yet to be finalized) in the below cases:
•	ACS passes the consent capture for passkey registration
•	Tridentity backend receives a positive response from SBI Card backend of the mobile application being available within the transacting device along with a valid FCM token

In case of PN led initiation, SBI Card can send the card context directly to Tridentity backend to initiate passkey registration.

Wibmo SDK / Backend performs user validation

1. Wibmo SDK / Backend initiates passkey registration process with Wibmo System / Issuer ACS.

1.     Customer **need not be** registered for Issuer SDK MFA flow to be able to register for Network passkeys



----

# RBA

Risk rules for identifying step up during subsequent transactions will be configured on the Wibmo RBA portal as they are done today.


-----


# Questions

If EMI is also there, then what should be shown? Where is passkey in this flow?

* How are controls enforced in VPP? The issuer led registration solution is there, but subsequent tranasction detection is the same.*