**ADCB – Passkey Registration**

**Functional Specification Document**

**Version History**

|  |  |  |  |  |
| --- | --- | --- | --- | --- |
| **Version Number** | **Author** | **Date** | **Brief description of changes** | **Reviewer** |
| 1.1 | Sivaraman | 19/11/2026 | FSD covering in app registration, deregistration for Mastercard passkeys | Shubham |
| 1.2 | Sivaraman | 23/11/2026 | Added the failure flows for registration and deregistration. Added the key callout segment and modified the subsequent journey flows | Shubham |
| 1.3 | Sivaraman | 23/11/2026 | Added supported in-app browsers, changes to the responsibility matrix |  |

**1. Purpose**

This document defines the proposed flow for passkey registration initiated from the ADCB mobile banking application before an e-commerce transaction.

The customer will initiate the registration from the ADCB app. Wibmo will orchestrate the registration process and, for Mastercard passkeys, will make the required API calls to Mastercard.

**2. Scope**

**In Scope**

* Registration initiated from the ADCB mobile banking application.
* ADCB integration with Wibmo’s passkey registration API.
* Mastercard passkey registration for Mastercard BINs.
* Wibmo integration with Mastercard registration APIs.
* Registration status handling.
* Callback and result delivery from Wibmo to ADCB.
* High-level error handling for Mastercard passkey registration.

**3. Proposed Scheme Mapping**

| Card Scheme / BIN | Passkey Type |
| --- | --- |
| Mastercard BINs | Mastercard Network Passkeys |
| Visa BINs | Issuer/ACS Passkeys |
| Jaywan BINs | Issuer/ACS Passkeys |

The detailed registration flow covered in this document is for Mastercard Network Passkeys.

**4. Registration flows**

**4.1Mastercard Passkey-Registration Journey**

![](data:image/png;base64...)
*Please note that the journey illustrated above is intended solely for representation and understanding purposes and does not reflect the actual screens.*

1. The customer selects Create Passkey for Mastercard in the ADCB mobile application.
2. The customer selects one or more eligible Mastercard cards for the passkey. The bank must ensure a seamless UI flow for the customers where Mastercard cards are exclusively routed to Mastercard Passkeys and non-Mastercard schemes are directed to issuer passkeys, preventing any network overlap during registration. The card selection flow will be controlled and shown by the bank.
3. ADCB calls the wibmo API with the required parameters (card number, callbackURL etc.) and in response gets the Wibmo URL
4. The ADCB application opens the in-app browser and loads the ACS URL
5. Wibmo calls the Mastercard Sessions API to create the registration session for the selected cards.
6. Wibmo opens the Mastercard registration experience for the customer.
7. The customer reviews the registration information and proceeds with passkey creation. Mastercard carries out the registration.
8. The customer authenticates using the biometric, PIN or device-unlock method available on the device.
9. Mastercard creates the passkey on the device and redirects the customer back to Wibmo with the registration result and a Proof of Authentication.
10. Wibmo validates the Proof of Authentication received from Mastercard.
11. Wibmo calls the Mastercard Authenticators (Bind) API to bind the passkey to the selected cards. Mastercard returns a common Binding ID for the cards registered in the session. One enrolment session creates one common Binding ID for all cards registered in that session. If the customer returns to the same device and adds more cards, the Binding ID remains the same.
12. Wibmo updates the registration status against the customer and card references.
13. Wibmo sends the registration result and the control securely to ADCB app via the Bank Callback URL.
14. The ADCB application receives the result, and displays the appropriate message to the customer.
15. If registration is successful, the customer is informed that the Mastercard payment passkey has been created and is available for future authentication.
16. If registration is unsuccessful, the customer is informed of the failure and may retry, where applicable.

NOTE:
**1)Passkey Supported:**

* Android: Custom Chrome Tabs
* iOS: ASWebAuthenticationSession, SafariViewController

**Not Supported:**

* Generic Android WebView
* iOS WKWebView

2)The bank must record whether a Binding ID exists for the card on a device, so it knows when to call Wibmo, and should allow registration only if none exists.

3)The bank must maintain Binding IDs for multiple devices and implement suitable customer nudges.

| Activity | Responsible party |
| --- | --- |
| Start registration | ADCB app |
| Show card selection to the customer for multiple card registeration | ADCB app/ADCB backend |
| Invoke the in app browser(Please refer the Note segment of the Registration Journey-Section 4.1 for the supported and un-supported in-app browsers) and call Wibmo registration API | ADCB app/ADCB backend |
| Create Mastercard registration session and call Mastercard session/registration API | Wibmo |
| Display Mastercard registration UI | Mastercard |
| Create passkey on the device | Mastercard / device |
| Validate Mastercard Proof of Authentication | Wibmo |
| Bind the passkey | Wibmo calls Mastercard Authenticators/Bind API |
| Call Bank Callback URL with the Registration details and provide the control back to the Bank | Wibmo |
| Receive and decrypt the final result | ADCB app/backend |
| Display of registration result to the customer(success or failure), maintaining Binding Ids for multiple devices and implementing suitable customer nudges. | ADCB app/backend |

**4.2 Mastercard Passkey-Failure in Registration-Journey**

**![](data:image/png;base64...)**

1. The customer opens Card services in the ADCB app and taps Passkeys.
2. The customer selects the Mastercard cards and taps Register for Passkeys.
3. ADCB calls the wibmo API with the required parameters (card number, callbackURL etc.) and in response gets the Wibmo URL
4. The bank loads the Wibmo ACS URL in the in-app browser. (Please refer the Note segment of the Registration Journey- Section 4.1 for the supported and un-supported in-app browsers)
5. ACS calls the Mastercard registration APIs, and the customer is asked for biometric.
6. If the registration fails. Wibmo ACS sends(after receiving a call from Mastercard) the failure status back to the ADCB app.
7. The bank displays the appropriate failure message in the app.
8. The customer can tap Try again to restart the registration for the card.

Note: Registration failure scenarios include customer inaction, authentication method not available on the device and others.

**5. Important Registration Clarification**

**5.1 Common Registration Across Schemes**

A common registration in which the customer registers only once and becomes registered for both Mastercard Network Passkeys and Issuer/ACS Passkeys across all eligible cards is **not currently available**.

Therefore, Mastercard passkey registration and Issuer/ACS passkey registration will be treated as separate registration activities.

**5.2 Registration of Multiple Mastercard Cards**

Based on the Mastercard passkey API behaviour:

* A single passkey can be created for multiple Mastercard cards belonging to the same customer in one enrollment request.
* The customer can select multiple cards and provide consent once, in a single enrollment flow.
* One enrollment session creates one common Binding ID for all cards registered in that session.
* If the customer returns to the same device and adds more cards, the Binding ID remains the same.
* Deleting the binding of one card does not affect the bindings of the customer's other cards.

**5.3 Binding ID unique per device**
A customer can register Mastercard Passkeys for the same card from more than one device. Each device gets its own Binding ID, so one card can have several Binding IDs. The bank therefore needs to store and manage multiple Binding IDs per card, one per registered device.

**Bank Clarification:**
The Mastercard APIs(registration and deregistration) require the card number. The bank to confirm whether there are any concerns in sharing the card number with Wibmo and Mastercard.

**6. SUBSEQUENT TRANSACTION USER JOURNEY**

![](data:image/png;base64...)

*Please note that the journey illustrated above is intended solely for representation and understanding purposes and does not reflect the actual screens.*

**Passkey Authentication — User Journey Steps (Subsequent Transaction)**

1. Customer starts an e-commerce checkout using a card that already has a registered Mastercard passkey.
2. The transaction enters the EMV 3DS flow and is routed to Wibmo ACS.
3. Wibmo ACS receives the transaction (CReq) and calls Mastercard Lookup API.
4. Mastercard confirms that an eligible passkey is available.
5. ACS shows two options: authenticate via Passkey or authenticate via the bank app.
6. If the customer chooses Passkey, Wibmo ACS launches the Mastercard passkey authentication UI.
7. Mastercard displays the passkey authentication prompt.
8. Customer authenticates using device biometric, PIN, or screen lock.
9. Mastercard returns the authentication result and Proof of Authentication to Wibmo ACS.
10. Wibmo ACS validates the Proof of Authentication.
11. Wibmo ACS completes the 3DS authentication and sends RReq with passkey authentication method.
12. Customer is returned to the merchant success page.

Alternative: if the customer chooses the bank app, ACS calls ADCB API and loads the corresponding authentication page as per the existing process.

**7.Fallback Scenarios -User Journey Steps (Subsequent Transaction)**

**![](data:image/png;base64...)**

*Please note that the journey illustrated above is intended solely for representation and understanding purposes and does not reflect the actual screens.*

1. Customer starts an e-commerce checkout using a card with an existing Mastercard passkey.
2. The transaction enters the EMV 3DS flow and is routed to Wibmo ACS.
3. Wibmo ACS calls Mastercard Lookup API and identifies that passkey authentication is available.
4. ACS shows two options: authenticate via Passkey or authenticate via the bank app.
5. If the customer chooses Passkey, Wibmo ACS launches the Mastercard passkey authentication UI.
6. Mastercard displays the passkey authentication prompt.
7. Passkey authentication is cancelled by the customer. Mastercard informs Wibmo the same.
8. Wibmo ACS falls back to ADCB SecurePass authentication.
9. Customer receives a push notification on the ADCB Mobile Banking App.
10. Customer approves the transaction in the ADCB Mobile Banking App.
11. Wibmo ACS validates the SecurePass authentication result.
12. Wibmo ACS completes the 3DS authentication.
13. Customer is returned to the merchant success page.

**NOTE:**
1)Fallback will be triggered in scenarios such as:

* Mastercard returns a negative acknowledgment.
* Customer cancels the Mastercard passkey flow.
* Mastercard passkey flow times out.
* Passkey is not eligible due to applicable configuration

2) If the customer closes the browser during authentication, the transaction will not be completed and will not go through.

**8.1 Mastercard Passkey De-registration Journey**

**![](data:image/png;base64...)**

*Please note that the journey illustrated above is intended solely for representation and understanding purposes and does not reflect the actual screens.*

1. The customer opens the ADCB app, selects the card and taps De-register Passkey.
2. The ADCB app calls Wibmo with the Mastercard parameters (card number, Binding ID, binding status DELETED, certifiedMfaMethodId, audit info) and the Wibmo-specific parameters.
3. Wibmo validates the request, and prepares the Mastercard request.
4. Wibmo calls the Mastercard Binding Update API (POST /{id}/bindings/statusupdate), to set the binding status to DELETED.
   Referring to the below API spec of Mastercard:
   ![](data:image/png;base64...)
5. Mastercard processes the request and returns the Binding ID.
6. Wibmo sends the result to the ADCB app.
7. The app shows "For the card selected, Passkeys have been removed". If the request failed, it shows a failure message and the customer can retry.
8. Bank would need to purge the Binding ID on successful deregistration.

| **Step** | **Description** | **Responsibility** |
| --- | --- | --- |
| 1 | Customer opens Passkey settings in the ADCB app, selects the card and taps De-register Passkey. | ADCB app |
| 2 | ADCB calls Wibmo with the Mastercard parameters and the Wibmo-specific parameters. | ADCB |
| 3 | Wibmo validates the request, prepares the Mastercard request. | Wibmo |
| 4 | Wibmo calls the Mastercard Binding Update API (POST /{id}/bindings/statusupdate) to set the binding status to DELETED. | Wibmo → Mastercard |
| 5 | Mastercard processes the request and returns the Binding ID | Mastercard |
| 6 | Wibmo sends the result to the ADCB app. | Wibmo |
| 7 | The app shows "For the card selected, Passkeys have been removed", or a failure message if the request failed. | ADCB app |
| 8 | Bank would need to purge the Binding ID on successful deregistration. | ADCB app. |

**Bank team Clarifications:**

Bank team to confirm if there is a limit on the number of devices that can have the bank app active. If there is a limit and the customer reaches it, the bank must inform Wibmo which device needs to be de-registered.

**Mastercard API Clarifications:**

Since Wibmo will be calling Mastercard API(/{id}/bindings/statusupdate)
 and not the bank for de-registration, need Mastercard teams help on the below

* the value of certifiedMfaMethodId
* When the customer initiates the deregistration API from the banking app, what should be the auditInfo values(as its initiated by the end app user and not the customer representation)
* Whether customers can re-register using the same API.
* Can two or more card numbers be de-registered at once.
* Can this API be called by Wibmo without the customer initiating the deregistration process from the bank app. In case the customer device is compromised what options does the customer have to de-register? Can the customer inform the bank and then Wibmo can call the Mastercard de-registration API.

**8.2 Mastercard Passkey-Failure in De-Registration-Journey**

**![](data:image/png;base64...)**

1. The customer opens Passkey settings in the ADCB app and selects the card.
2. The customer taps De-register Passkey.
3. The ADCB app calls Wibmo with the Mastercard parameters (card number, Binding ID, binding status DELETED, certifiedMfaMethodId, audit info) and the Wibmo-specific parameters.
4. Wibmo validates the request, and prepares the Mastercard request.
5. Wibmo calls the Mastercard Binding Update API (POST /{id}/bindings/statusupdate), to set the binding status to DELETED. The de-registration fails.
6. If the de-registration fails, Mastercard will inform Wibmo. Wibmo then sends the failure status back to the bank.
7. The bank displays the failure message in the app.
8. The customer can tap Try again to repeat the de-registration for the card.

**9.Out of Scope**1) Any Mastercard APIs other than the registration and deregistration APIs will be considered out of scope.

2)Common passkeys registration across schemes

**10.Key Callouts**

Passkey authentication works only on devices where the customer has registered for Passkeys through the ADCB app
