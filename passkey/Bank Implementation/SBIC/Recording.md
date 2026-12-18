

**Link**: https://wibmo-my.sharepoint.com/personal/anand_khanna_wibmo_com/_layouts/15/stream.aspx?id=%2Fpersonal%2Fanand%5Fkhanna%5Fwibmo%5Fcom%2FDocuments%2FRecordings%2FSBIC%20Passkey%20Scope%20Discussion%2D20261204%5F140605%2DMeeting%20Recording%2Emp4&referrer=StreamWebApp%2EWeb&referrerScenario=AddressBarCopied%2Eview%2Ef59a65b2%2Df568%2D4cbc%2D90ec%2Dae374c287c33

Scopes: All passkeys - Visa, MC, Wibmo, to be integrated within the SBIC app

* Passkey is always generated in the device where the SBIC app is there
	* Does that mean that when the app is deleted, the passkey is automatically purged?
	* Can the app be present in multiple devices?
		* If Yes, is the passkey unique to the device? If yes, then which get precedence
	**Answer - Passkey  will always be restricted to one device**

Passkey registration is always from the bank app
* Passkey

* SBIC has issuer SDK. Why do they want passkey?
	* In passkey they know only the device. By keeping the registration in-app alone, they are able to tag it to the user as well
	* App is device and sim binded

Our SDK is there. So SBIC integrated with our SDK. The SDK will connect with the passkeys. Issuer SDK will generate the passkey and give a response to the bank app

Passkey generation is agnostic to txn. 

Registration: 2 flows

1. In-line: Post txn, they are directed to the bank app to complete registration
2. Separate - Registration via the app directly in SDK

Visa and MC provide an SDK flow as well, along with the API. We are going to use only the API version in this case, which we are already connected to

![[Pasted image 20261209172614.png]]

Flow: 1,2,7, then 3,4,5,6

We fire push notification, or direct user to bank app where the registration will already be shown ( already done for SBIC) , once they have completed the registration

Passkey generation happens only after successful OTP completion. This is Anand's reccomendation



**Since ACS knows if a passkey has been generated for a card, we will never prompt for another passkey generation. Only time this will happen is if the de-registration API is called from the bank app and then there is no passkey linked with the card anymore**

**Deregistration is automatically called if the customer uninstalls the application or customer registers on another device. In both cases, SBIC will let us know to de-register the user and if needed, provision a new one**



Anand says consent will happen once for a card, i.e. consent is for generating a passkey for a card, not for that particular generation.

**Passkeys is card level enablement**

We need to map the individual passkey registration browser IDs to one user. This will help for risk profiling moving forward.

Think about how it we can handle it for a different ACS as well. But we want to keep the deivce intelligence to ourself


## Problem statements

1. How to prompt user ? How will I know if the app exists in the application? How will we solve it for SBIC?


What is the passkey flow and the in-app flow?

We ne

## Question


**Question: How are we gonna direct them post the transaction? ACS will have control**
**How long will the context for the passkey be there in the bank app, once the txn is completed?**

**To shubham, @11:00, what is the scenario explained?**

**Question: On switching device, should the passkey be generated automatically? what about user consent? Or should the user manually initiate it? Or should we/bank prompt ?**

**Question: Can the passkey registration be initiated from desktop or any device as well?**

When a browser cookie drop happens, for each passkey registration, will it be a separate one? 

What is user registration on SDK mean ?

Where is the passkey stored? - In browser or in mobile. Preference is that it is in device. Need to confirm where it is stored

If browser is different from what has been used for registration, how can we handle this?


----
Mastercard

Registration: 302 (Temp redirection) - to MC URL, then callback to ACS
In subsequent flow: we open an iframe