
On the SBIC passkey, the point we were discussing yesterday, the flow of registration in the SBI app would work like this:

Stand alone registration (user directly comes on to the SBI App)

1. User lands on card page where they click on "Register for passkey" (this page is developed by the bank)
2. Issuer SDK is invoked <-> Tridentity backend <-> ACS backend provides the ACS URL
3. Issuer SDK loads the ACS URL in an in app browser for a NPA
4. Based on card network ACS redirects to the respective registration flow of Mastercard, Visa or Issuer Passkey (Rupay)
5. Customer registration happens based on networks domain and control is returned back to ACS page after completion and respective identifier (eg: binding ID for MC) is shared with ACS backend by the network
6. ACS provides control back to Issuer SDK: Bank is given confirmation after successful registration by the SDK and Customer is onboarded on the SDK for future use cases of AuthN
7. Bank shows successful passkey registration on their page (bank will own this page)

Registration triggered via inline transaction:

1. User is shown consent box on ACS page based on passkey availability for the PAN 
2. If user gives consent and submits OTP: ACS backend -> Banks Backend -> Tridentity backend (triggers push notification to customer device containing bank mobile app)
3. User clicks on PN -> Authenticates on bank app -> ACS page invoked same as in standalone flow from point #2 and additionally the customer is onboarded to issuer SDK for future authentication use case 
    1. Flow remains same after this point from point #3 onwards in standalone registration

So broadly ye flow hai, there might be some inconsistencies which we can discuss and refine. Issuer SDK related flows you know better to waha suggest karna ki where we can improve this. 

To your question we are redirecting to ACS url since we have those flows already built in and then can be extended to other banks where issuer SDK is not used