
# Visa



# Mastercard / Issuer

We get AReq. No change in payload

Everything happens in CReq

1. Check if feature is enabled on passkey
2. If enabled

Decision: Resgitration or repeat

In Creq, we capture the user device info and if WebAuthN is available on user device

Once available,

In MC -> Lookup API
Issuer -> Tridentity getToken API. 

API returns if passkey is registered or not. Then they return a URL, where they have to be redirected to

Not registered -> False boolean. Show OTP page with passkey consent checkbox

If opted in, after OTP submission,

Redirect to second ACS page

Here it calls the URL for biometric authentication

MC -> Embedded in iframe, and direct to MC page.
MC performs a check and open a biometric prompt. 

In wibmo passkey, we take the URL, we call it from the user the browser and basis on the challenge received from the 

here you have begin registration API, -> TDY calls a challenge response, 32 -bit code. UBICO is is used here (Library for WebAuthN).

Then basis this challenge and public key, browser opens webAuthN Create Credential

Then user gives bio-metric.

MC -> They validate and give a callback back to ACS, with Authentication result

In Wibmo, we do finish registration -> verify the registration and the challenge. This is validated by TDY

User browser calls TDY not backend, not ACS server

Then TDY sends an encrypted response, which ACS verifies. Same for MC, where we validate it. And update it in the ACS DB

In ACS

Card number, Device ID, Credential ID/Binding ID and timestamp

Device ID -> We generate at loader script. Unique for a browser. Done during the loading page.
MC only -> User agent

Device ID -> In MC, populate the user agaent

Credential ID -> Wibmo passkey
Binding ID -> MC passkey.

In MC case,after verify callback, call the binding API to mention we have verified and that they can create the binding ID

------
## Repeat

Call lookup API and getToken API 

Here we receive Passkey is generated

We skip OTP page. Move to ACS page, where user is redirected to MC URL, or we call the TDY API.

Two APIs begin auth and finish Auth. 

In MC -> MC takes contorl. Opens Biometric prompt, user gives biometric, mc passes to us. We validate the result. If no passkey success, fallback to OTP, else proceed

Cases
	* User idle
	* User cancel
	* Biometric failure

Wibmo

Beign AuthN call. TDY c=generates a challenge and gives ACS.

ACS calls WebAuthn.GetCredential (Earlier it was create Credential)
* If passkey is found, webAuthN give prompt is given, user performs, Result goes to TDY, they validate. They generate a credential ID (Map / persist it), then they give a response back to ACS. ACS validates response and handles
* All happens within the same ACS page
* If failure (as MC), fallback to OTP

If fallback to OTP is done, two offers
* Desregistration consent
* Re-registration

We can offer. WebAuthN returns single error -> Not allowed. Not sure if we should offer de-registration, or re-registration (Given in all MC cases)

in Wibmo passkey (de-registration, and in subsequent txn re-registration) in future we offer only re-resgitration

Currently we can de-register  either from dashboard or in txn. As of now, de-registration is on all devices. De-registration is only Wibmo passkey


--------

# Visa

1. Visa takes consent on merchant page
2. In AReq, they pass an extension indicating what flow they want
	1. Attestation - Registration
	2. Assertion - AuthN
	3. Information
	4. Deletion
3. In Attestation, we show OTP, after that, visa generates an NPA request with the specific request fields in the AReq packet. 

We only consume the informatino that Visa gives.
card, device details, credential ID
We store in DB

User gives bio-metric on merchant page. 

In Subsequent txn, Visa gives assertion request in AReq - They give card, device details, credential ID

We Match. If it is match, we mark the passkey as success by returning frictionless flow

Deletion - We mark the passkey as de-registered. 