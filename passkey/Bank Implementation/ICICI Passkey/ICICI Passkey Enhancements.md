
Scope - Issuer passkey

1. SMS and email delivery on failed registration
	1. To be taken at platform
2. SMS and email delivery on de-registration
	1. To be taken at platform

Passkey Admin screen
* For a cardnumber, what are the passkey's registered
* This needs a discussion with the bank
* What's in the work?
	* If you enter a cardnumber, you will be able to see all the passkey's registered with it
	* De-register all the passkey
	* Passkey's are at a device level
		* Connect with Jatin on what is happening
	* See how to charge it?

Common consent dashboard
* Need to check with ICICI on the requirement

Non-whitelisted card
* This is already there

Device details in transaction report
* They want to have detailed device transaction report
* We need to know what device information that they want.
* We need to know what is the device components that we are extracting for this

They want a list of data that we are fetching and storing. We need to check with infosec on how to handle this data.

With ecomm consent, they want to enable passkey registration as well - Need to pushback. 

If ecomm consent is disabled, then we should ensure that the consent is shown, but transaction seems to happen with passkey. Once consent is enabled, then we should go for passkey

What happens if the card is expired and comes to the transaction? - We need to check this. We should work on de-registering - need to look into this

Amount thresholds at currency level - To start, let's do it for the bank

De-registration approach - How this needs to be done? Currently, it is being done, only if transaction has failed, and it goes into OTP fallback. Currently it is at a card level, not at a passkey level. The view for this is in development.

We have also exposed an API to ICICI for passkey deregistration

If passkey is deregistered on wibmo device, but not on their device, then 

What is the rationale for the cool down period?, What do they have in mind?











