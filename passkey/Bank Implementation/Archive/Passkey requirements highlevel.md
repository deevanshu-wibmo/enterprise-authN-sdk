<!-- Slide number: 1 -->

![A person holding a phone with a face recognition AI-generated content may be incorrect.](PicturePlaceholder8.jpg)
Passkey Enhancements

Redefining Fast. Redefining Payments.

![Picture 3](Picture3.jpg)

![Picture 5](Picture5.jpg)
Date: 12/12/2026 Version: 1.0

<!-- Slide number: 2 -->
Where passkey is today
Passkey is live and working. Figures below are placeholders to be filled in.

[XX]
Banks live
[XX]
Transaction volume
[XX]%
Average success rate

Banks adopted, and the solution each uses
Visa passkey: [XX] banks  ([bank names])
Mastercard passkey: [XX] banks  ([bank names])
Wibmo passkey: [XX] banks  ([bank names])
Features available today
Passkey registration invocation during transaction flow
BIN level enablement
Passkey de-registration during at OTP fallback

Today: passkey is live with banks across networks and delivering a measurable success rate.

![image.png](Picture1.jpg)

<!-- Slide number: 3 -->
What's next at a glance
One passkey platform, extended across five areas of work.

Coverage
Amex is coming. Visa's issuer-led route is added. The Wibmo passkey covers all other cards.
1

Registration
Two new solutions: registration inside the bank app, and inline checkout as a route into the bank app.
2

Security and control
The bank decides who can use a passkey, where, and for how long. Lifecycle management
3

Customer and bank experience
Consent text, notifications and templates keep customers informed. Banks can act on many cards at once.
4

Auditability
Banks and support teams can see and prove each passkey: provider, devices, consent, creation and expiry, plus the solution enabled for each network.
5

The goal: passkey on every card, registered where the customer already is, and controlled by the bank at every step.

![image.png](Picture1.jpg)

<!-- Slide number: 4 -->
Coverage: more networks
Passkey coverage across the major card networks.

Coming soon
Coming soon
Expanding
Amex
Amex is coming
Amex cards will be onboarded to our platform
Amex network passkey registration follows soon
Visa
Issuer-led (new): Visa, like Mastercard, will run registration through ACS
Consent: in the issuer-led route, ACS receives the customer's consent
Wibmo passkey
Today: it primarily supports RuPay
Next: being extended to support Visa and Jaywan, the UAE's domestic card scheme
Fallback: covers every card not supported by a network passkey

The result: every card has a passkey route, whichever network issued it.

![image.png](Picture1.jpg)

<!-- Slide number: 5 -->
Registration: two new solutions
Two new ways for customers to register a passkey.

Solution 1
Solution 2
Registration inside the bank app
Customers register directly from the bank app.
1.  Customer opens the bank app and chooses to register a passkey
2.  Bank starts a secure registration session with ACS
3.  Passkey is created on the device after biometric or PIN approval
4.  Result is sent back to the bank
Inline checkout flow as a route into the bank app
Checkout becomes another way to reach app registration.
1.  ACS checks the device type, the bank's settings and the card's eligibility
2.  Customer sees the passkey consent and accepts
3.  OTP is verified and payment completes
4.  After a delay set by the bank, a push notification (SMS as a second option) opens the bank app to complete registration

The result: customers can register where it suits them, in the bank app or from checkout.

![image.png](Picture1.jpg)

<!-- Slide number: 6 -->
Solution 1: register several cards in one go
Customers pick cards in the bank app, confirm once on the phone, and see the result for each card.
1. Select cards
2. Verify on this phone
3. Passkeys registered

9:41
5G
9:41
5G
9:41
5G
Key features
One screen to select several cards, across networks such as Visa, Jaywan and Mastercard
Wibmo handles the routing and validation of the request internally
Registration happens inside the bank app, with one confirmation on the phone
The bank gets a confirmation with the result for each card
‹   Passkeys
‹   Passkeys
‹   Passkeys

Register for passkeys
Registering 2 cards

✓
Choose the cards you want to approve online payments on with your fingerprint, face or screen lock instead of an OTP.
Confirm once on this phone to finish.

Passkeys registered
Visa Platinum

VISA
Waiting
Your cards
•••• 4821
You can now approve online payments on these cards with your fingerprint, face or screen lock.

Visa Platinum

VISA

✓
Jaywan Gold
•••• 4821

JAYWAN
Waiting

•••• 7305
Visa Platinum

VISA
Registered

•••• 4821
Jaywan Gold

JAYWAN

✓
•••• 7305
Verify it's you
Device
This phone
Valid until
12 Dec 2027

Mastercard World

MC

Jaywan Gold

JAYWAN
•••• 1190
Registered
•••• 7305

You will confirm once on this phone. Your passkey stays on this device.
Device
This phone
Use your fingerprint or face to register passkeys for 2 cards on this phone.
Valid until
12 Dec 2027

Done

Register 2 cards
Cancel
View passkey details

![image.png](Picture1.jpg)

<!-- Slide number: 7 -->
Solution 1: View and remove passkeys
Customers see the passkey details for each card, and can remove several passkeys in one go.
4. Passkey details
5. Remove passkeys

9:41
5G
9:41
5G
Key features
The customer selects a card and sees its passkey, devices and dates
Details come from one API that covers every registered card, with its devices
The customer can remove passkeys for several cards in one go
One deregistration request covers one or many cards and devices, with a result for each card
‹   Passkeys
‹   Passkeys

Your passkeys
Remove passkeys
Choose the cards to remove passkeys from. You can remove several at once.
Select a card

Visa
Jaywan
Mastercard
•••• 4821
•••• 7305
•••• 1190
Cards with a passkey

Visa Platinum

VISA

✓
Visa Platinum
Active
•••• 4821 · 2 devices
2 devices can approve payments on this card.

Jaywan Gold

JAYWAN

✓

This phone (Pixel 8)
•••• 7305 · 1 device
Registered 12 Dec 2026
Valid until 12 Dec 2027

The passkey is removed from every device on the card. You will use an OTP for payments until you register again.

Tablet (iPad)
Registered 3 Nov 2026
Valid until 3 Nov 2027

Remove 2 passkeys

Remove passkeys

![image.png](Picture1.jpg)

<!-- Slide number: 8 -->
Solution 1: what the bank integrates
Four APIs and the SDK power the in-app experience.

Pre-check eligibility API
The bank checks whether passkey registration is available for a selected set of cards, and can allow registration only for those cards.
1

Card and passkey details API
One API returns the bank's cards with each card's passkey status, provider and devices. It powers the select-cards and passkey-details screens.
2

Multi-card registration API
One API takes several cards in a single request. Wibmo routes and validates the request, and returns a result for each card.
3

Deregistration API
One API removes passkeys for one or many cards and devices in a single request, with a result for each card.
4

Bank app SDK
The SDK in the bank app runs the device step: the secure session, the fingerprint, face or PIN prompt, and the result back to the app.
5

The result: banks build the screens in their own app, while Wibmo handles routing, validation and the passkey itself.

![image.png](Picture1.jpg)

<!-- Slide number: 9 -->
Solution 2: checkout on desktop
The customer sees the passkey consent on the desktop checkout, and the notification arrives on their phone.
1. Desktop checkout, with the passkey consent
2. Payment successful on desktop
3. Notification on the phone

secure.yourbank.com

secure.yourbank.com

9:41
5G

Verify your payment

✓

9:41
Example Store
Amount 1,250.00
Visa Platinum  •••• 4821
Payment successful
Enter the OTP sent to your mobile ending 4321
Saturday, 12 December
Example Store  ·  1,250.00

•

•

•

•

•

•

Your bank will send a notification to your phone shortly to finish setting up your passkey.

Set up a passkey for this card.
It will be created on the phone where your bank app is installed, so your next payments are faster.

✓

B
YOUR BANK
now
Complete your passkey registration

Return to merchant
Open your mobile banking app to finish setting up your passkey.

Submit

Key features
ACS shows the consent only where the bank has enabled passkey registration for the customer's device type
The consent says the passkey will be created on the phone where the bank app is installed
After a delay set by the bank, a push notification reaches the phone, even though checkout was on a desktop
Tentative design, not final. ACS shows the checkout pages. The bank builds the app screens.

![image.png](Picture1.jpg)

<!-- Slide number: 10 -->
Solution 2: checkout on mobile
The customer sees the consent in the merchant's app, and the notification arrives on the same phone.
1. Checkout in the merchant app
2. Success, then notification

9:41
5G
9:41
5G
Key features
ACS shows the consent on the mobile checkout only where the bank has enabled it for mobile
The consent says the passkey will be created on the phone where the bank app is installed
After a delay set by the bank, the push notification arrives on the same phone, so the payment is not affected
Tapping the notification opens the bank app to finish registration

‹   Example Store

B
YOUR BANK
now

Complete your passkey registration
Verify your payment
Open your mobile banking app to finish setting up your passkey.

Example Store
1,250.00
Visa Platinum  •••• 4821

✓
Enter the OTP sent to your mobile ending 4321

•

•

•

•

•

•
Payment successful

Example Store  ·  1,250.00
Set up a passkey for this card.
It will be created on the phone where your bank app is installed, so your next payments are faster.

✓
Tentative design, not final. ACS shows the checkout page. The bank builds the app screens.

Submit

Return to merchant

![image.png](Picture1.jpg)

<!-- Slide number: 11 -->
Solution 2: finish registration in the bank app
Tapping the notification opens the bank app. The customer signs in, confirms on the phone, and the passkey is registered.
1. Sign in to the bank app
2. Verify on this phone
3. Passkey registered

9:41
5G
9:41
5G
9:41
5G
Key features
Tapping the notification opens the bank app, and the customer signs in
The card chosen at checkout is registered, with no card selection
One confirmation on the phone completes registration
SMS with a link is a second option, still being checked
A bank can also offer card selection, as in Solution 1
‹   Passkeys
‹   Passkeys

Registering 1 card

✓

B
Confirm once on this phone to finish.

Passkey registered
Visa Platinum

VISA
Waiting
Sign in
•••• 4821
You can now approve online payments on this card with your fingerprint, face or screen lock.
Sign in to finish setting up your passkey.

Visa Platinum
User ID

VISA
Registered
•••• 4821

user1234

Verify it's you
Device
This phone
Valid until
12 Dec 2027
Password or mPIN

••••••••

Use your fingerprint or face to register a passkey for this card on this phone.
Tentative design, not final. The bank builds and owns these screens in its mobile banking app.

Done

Sign in
Cancel
View passkey details

![image.png](Picture1.jpg)

<!-- Slide number: 12 -->
Solution 2: how ACS decides, and what the bank sets
Registration starts at checkout on any device, and always completes in the bank app.

How ACS decides
1.  ACS checks the device type of the transaction: desktop or mobile
2.  ACS checks whether passkey registration is enabled for that device type, in the bank's settings
3.  If it is, and the card is eligible, ACS shows the consent checkbox
4.  After the transaction completes and the bank's delay passes, the notification is sent
5.  The customer opens the bank app and completes registration
What the bank sets
The device types where registration is offered (desktop, mobile)
The delay between the transaction and the notification
The notification channel: push, with SMS as an option
Management: the same APIs as Solution 1 to see and remove passkeys

The result: customers can start registration from any device, and always finish it in the bank app.

![image.png](Picture1.jpg)

<!-- Slide number: 13 -->
Security and control
Every passkey moves through three stages. The bank sets a control at each stage.
1   Register
2   Active
3   End of life

Device cap per card
The bank sets how many devices can hold a passkey for one card. Once the cap is reached, new registrations for that card are declined.
Example: a cap of 2 devices
Block or unblock cards and registrations
The bank can block a card, which stops its use and new registrations, or block only new registrations. Blocks can be applied individually on the portal, in bulk by SFTP upload, or through an API.
Example: block a card under review, unblock after clearance
Passkey validity period
The bank sets how long a passkey stays valid. Each passkey carries its own expiry date.
Example: valid for 12 months

Automatic deregistration on expiry
When the period ends, the passkey is removed automatically. The customer registers again to keep using passkeys.

Card-level authorization
Each card is checked before registration, so the bank decides which cards can set up a passkey.

Deregistration on request
One or many cards and devices can be removed in a single request.

The result: banks stay in control of every passkey, from creation to removal.

![image.png](Picture1.jpg)

<!-- Slide number: 14 -->
Customer and bank experience
Customers know what is happening, and banks can act on many cards at once.
For customers
For banks

Scenario-specific consent text
The consent wording changes with where the customer sets up the passkey, so customers always see text that fits the moment.
Example: at checkout, or in the bank app
Several cards in one call
One API call registers or deregisters passkeys for several cards. All the cards must use the same passkey solution provider.

Registration notification
The customer is notified when a passkey is set up. The bank can send it by push notification, or by SMS when the bank enables it.

Request validation built into the API
The API checks each registration request before it is processed, and rejects requests that mix passkey providers.

Configurable message templates
The bank sets the wording of the message for each lifecycle event.
Example: passkey registered, expiring, or removed

The result: a clear journey for customers and less manual work for banks.

![image.png](Picture1.jpg)

<!-- Slide number: 15 -->
Auditability and operability
Banks and support teams can see and prove everything.
What the bank sees for a card
How the bank gets it

Portal view
The bank sees the passkeys and devices for a card on the portal. A configuration screen shows which settings are enabled.

Passkey provider
Wibmo

Device ID
a1b2c3d4e5

Device name
iPhone 15
API and webhooks
The same card details are available through an API. Webhooks tell the bank about every deregistration.

Consent timestamp
12 Dec 2026, 10:42

Creation timestamp
12 Dec 2026, 10:45
Expiry date (if configured)
12 Dec 2027
Solution overview
An overview of the solution enabled for each network, with BIN coverage and blocked cards.

Status
Active
Sample values, for illustration

The result: every passkey can be traced from consent to expiry.

![image.png](Picture1.jpg)

<!-- Slide number: 16 -->
Thank You

![A black background with text and colorful squares Description automatically generated with medium confidence](Picture7.jpg)
