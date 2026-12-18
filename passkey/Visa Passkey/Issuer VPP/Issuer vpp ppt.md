Visa Payment
Passkey

Delivering a modern
authentication service

January 2026

Images displayed are for illustrative purposes only.

1

©2024 Visa. All rights reserved. Visa Confidential

Notice of confidentiality

This presentation is furnished to you solely in your capacity as a customer of Visa Inc. and/or a
participant in the Visa payments system. By accepting this presentation, you acknowledge that
the information contained herein (the “Information”) is confidential and subject to the
confidentiality restrictions contained in Visa’s operating regulations and/or other confidentiality
agreements, which limit your use of the Information. You agree to keep the Information
confidential and not to use the Information for any purpose other than in your capacity as a
customer of Visa Inc. or as a participant in the Visa payments system. The Information may only
be disseminated within your organization on a need-to-know basis to enable your participation
in the Visa payments system. Please be advised that the Information may constitute material non
public information under U.S. federal securities laws and that purchasing or selling securities of
Visa Inc. while being aware of material non public information would constitute a violation of
applicable U.S. federal securities laws.

2

Visa Confidential

Agenda

VPP Overview

1
2 VPP Consumer Flows
3
4
5 Next Steps

Implementation Details

VPP creation and LCM Flows

3

©2022 Visa. All rights reserved. Visa Confidential

Visa Payment Passkeys

4

©2021 Visa. All rights reserved. Visa Confidential

4

What is a Visa Payment Passkey?

Visa Payment Passkey (VPP) is a new product based on FIDO standards that allows consumers to
verify ecommerce transactions using their device unlock methods, improving on older methods like
OTP. It enables Visa to act as the verifier, enhancing trust and compatibility across Visa payment
services.

Unique Device

Unique Payment
Credential

Visa Payment Passkey

A payment passkey is a unique combination between a device and payment credential.

All passkey enrollments rely on the cardholder completing ID&V before creating a new
passkey for a credential and device, ensuring these bindings can be trusted

5

How does FIDO authentication work?
2 step process:
1. FIDO registration where passkey is generated
2. Use passkey to authenticate during payment

The user authenticates
locally to their device
using their biometric

The device authenticates the
user online using public key
cryptography

LOCAL

ONLINE

CONSUMER

CONSUMER’S DEVICE
(FIDO AUTHENTICATOR)

RELYING PARTY

Private Key

Public Key

©2024 Visa. All rights reserved. Visa Confidential

7

What kind of biometrics can be used?

Source: FIDO Alliance Presentation

Authentication is determined by
the device and can incorporate
current and future technologies

Facial biometrics

PIN

Iris scan

Fingerprint

LOCAL

ONLINE

CONSUMER

CONSUMER’S DEVICE
(FIDO AUTHENTICATOR)

RELYING PARTY

©2024 Visa. All rights reserved. Visa Confidential

8

Visa Payment Passkeys Consumer
Journey

©2021 Visa. All rights reserved. Visa Confidential

9

Cardholder enrollment options
Cardholders can create passkeys by using issuer channels or on the merchant checkout pages

Issuer-led enrollment

Merchant-led enrollment

Effective October 2026, issuers must offer Visa payment passkey enrolment and lifecycle management
capabilities to their cardholders via their mobile banking application or website.

©2023 Visa. All rights reserved. Visa Confidential

10

Issuer-led enrollment
Cardholder enabled to create a Visa Payment Passkey within issuer application and/or website

Consumer prompt

Redirect to Visa for binding

Biometric
verification

Passkey
confirmation

• Cardholder successfully authenticates into the issuer application or website and subsequently prompted to create passkey

•

•

Issuer maintains control of how to display and prompt user to create passkey prior to binding

Issuer Enrollment API is available on Visa Developer Centre

©2023 Visa. All rights reserved. Visa Confidential

11

Issuer-led Management
Cardholder can search, delete and update their payment passkey(s) within issuer application and/or website

•

Issuers will have control to display passkeys as they see fit, and Visa will provide best practice guidance in parallel

©2023 Visa. All rights reserved. Visa Confidential

12

Visa Payment Passkey merchant-led enrollment
Cardholder prompted to create new Visa Payment Passkey after successful 3DS step-up authentication

Consumer
prompt

Redirect to Visa for binding

Biometric verification

Passkey
confirmation

Images displayed are for illustrative purposes only.

©2023 Visa. All rights reserved. Visa Confidential

13

VPP merchant experience for payment authentication
Consumer authenticates payment using existing Visa Payment Passkey

Initiate
checkout

Existing passkey identified

Biometric verification

Payment
confirmation

Images displayed are for illustrative purposes only.

©2023 Visa. All rights reserved. Visa Confidential

14

Deep Dive into Issuer led Flows

©2023 Visa. All rights reserved. Visa Confidential

16

Visa Payment Passkey Enrollment

Cardholder

Issuer
Front End

Issuer
Backend

VPP Front end

VPP Back End

Eligibility Checks: is the
Device FIDO eligible

1. Cardholder login to issuer website / mobile banking
app

2. Initiate eligibility check

3. Return Initialization Result (Fido Eligibility , Server State token)

4. Device Profiling Result

PAN entitlement check

Search for passkey:
check whether passkey
is already enrolled

Create passkey:
Redirect cardholder to
VPP to create passkey

5. Invoke scope API to define session scope

8. Search passkeys API with pan and server state token

7. Return ARO with updated Server State Token

6.Entitlement check.

10. List of passkeys is displayed to cardholder

9. List of passkeys returned

11. Cardholder reaches “passkey screen” and selects
VPP enrollment prompt

14. Cardholder directed to VPP URL for enrollment

15. Cardholder provides consent to enroll  in
VPP and completes local device
authentication challenge

12. Create Passkeys API to prepare for
subsequent Authorization Request

13. Return token and URL path to perform registration

16. Authorization_Request Command

17. Passkey created, Auth Code is returned

18. Confirm Binding(Optional)

18. Fido credential/public key

©2025 VISA. All rights reserved. Confidential

18

Visa Payment Passkey Lifecycle management

Cardholder

Issuer
Front End

Issuer
Backend

VPP Front end

VPP Back End

1. Cardholder login to issuer website / mobile banking
app

2. Initiate eligibility check

3. Return Initialization Result (Fido Eligibility , Server State token)

4. Device Profiling Result

5. Invoke scope API to define session scope

8. Search for existing passkeys with pan and server state token

7. Return ARO with update Server State Token

6.Entitlement check.

10. List of passkeys is displayed to cardholder

9. List of passkeys returned

11. Cardholder requests lifecycle update (delete,
update device name)

12. Delete passkey/ update device nick name API

Eligibility Checks: is the
Device FIDO eligible

PAN entitlement check

Search for passkey:
return passkeys for
payment credential

Delete passkey/Update
device name associated
with passkey

14. UI updated to reflect completed actions (delete,
update device name)

13. Success message returned, update complete

*Back end API requests

©2025 VISA. All rights reserved. Confidential

21

VPP Flow Overview

1.Registration Flow

2.Life Cycle Management Flow

• INITIALIZATION Command ( Front End)
• Scope API (Back end)
• Search Passkeys API(Back End)

• Create Payment Passkey API (Back End)
• AUTHORIZATION_REQUEST Command (Front End)
• Confirm Binding API

•

Delete Passkeys API / Update Device Nickname API

©2022 Visa. All rights reserved. Visa Confidential

VPP Implementation Details

©2023 Visa. All rights reserved. Visa Confidential

API Implementation

1.

2.

Protocol: REST Web service / JSON

Security Details

•

•

•

•

•

•

The APIs use 2 Way SSL (Mutual Authentication) or X-Pay-Token method to connect to Visa

Reference: Two Way SSL tutorial link & X-Pay-Token tutorial link

The SSL certificates needs to be setup in Keystore and Trust store in order to establish connection

Detailed guide on how to configure 2 Way SSL Keystore with Java Keytool or OpenSSL available on VDP here

X-Pay-Token is a request authentication signature generated per API call using timestamp + request details

Reference on the codes to generate x-pay-token can be reviewed via VDP here

Endpoint URL

2 Way SSL

X-Pay-Token

Sandbox
https://sandbox.api.visa.com/

Production
https://api.visa.com

Recommended to use auto generated
CSR via VDP and private key

Generate x-pay-token with the obtained
API key and shared secret credentials in
sandbox environment

Partner to generate and upload own CSR to Visa

Generate x-pay-token with the obtained API key and
shared secret credentials in production environment

©2021 Visa. All rights reserved. Visa Confidential

25

Initialization Command

©2023 Visa. All rights reserved. Visa Confidential

Initialize
Performs device profiling , checks if the device supports FIDO and creates token

Sandbox: https://sandbox.auth.visa.com//oauth2/authorization/request/hub#msg=<initialization-uri-fragment>
Production: https://auth.visa.com//oauth2/authorization/request/hub#msg=<initialization-uri-fragment>

KEY PARAMETERS

Key Fields

Type

Ref

Ts

Command

Command.data.apn

Command.data.id

Command.data.version

Command.product_code

RESPONSE

Key Fields

Response 1

Response 2

Description/Values

COMMAND

GUID. The value passed across js commands and APIs for traceability

Current Time stamp

Object with type INITIALIZATION and data for initialization

“cpua-issuer-web” Apn provided during onboarding in lower case

“CPUAW” Id provided during onboarding

27.01. Id provided during onboarding

“CPUA” Product Code provided during onboarding

Description/Values

Token returned in Initialization command result.
This value serves as a Server state token to be used in SCOPE call.

Device Profiling Status in DEVICE_DATA_CAPTURED event.

Initialize : Request & Response Parameters
Request

Response

{"type":"COMMAND","ref":"99ff8972-ea44-4419-bb0b-
5b0581805209","ts":1769754771678,"command":{"type":"INITIALIZATION","data":{"response_
mode":"com_visa_web_message","redirect_uri":"https://integrator.com","session_context":{"apn
":"cpua-issuer-
Sample Response
web","client_software":{"top_origin":“https://www.domain.com","integrator_origin":"https://clie
nt.com","settings":{"event":{"on_success":"ON","on_failure":"ON"},"capability":{"webauthn":"REQ
UIRED","webauthn_options":{"platform_attachment":"REQUIRED","user_verification":"REQUIRE
D"}}},"uebas":[{"source":"VDI","ref":""}],"id":"CPUAW","version":"24.07","oauth2_version":"1.0","te
nancy":{"product_code":"CPUA"}}},"response_type":"urn:ext:oauth:response-
type:server_state"}}}

Response 1 – Initialization Result

{"type":"RESULT","ref":"55490178-7ded-4010-8c1f-
b75570695e08","ts":1769754778418,"result":{"command_type":"INITIALIZATION","command_ref":"
99ff8972-ea44-4419-bb0b-
5b0581805209","status":"SUCCESS","data":{"iframe_support":{"authentication":false,"binding":false
,"options":{"display_mode":{"binding":["visible"],"authentication":["visible","hidden"]}}},"tokens":[{"to
ken":"ezAwMX06AAQ5NzlBw5mVARSXrss_qQvd244hSW9PwDJJqdaNG5Xad95HbR0ZB1PzTJK
EsITIFfslUASU3xUP9fKKOmXp2UXx5lvUO-_AKEA32adZoJ5Fnh6vp-
5fQmUNG01JNFfDW0N9GzIpaGB9zqKDz68IMZ10khVtLj0Oq0XMnqM_RmIdwtnOk73QH0JsYU-
bH7iB286GgTWJ5oRmdnfhWvKjiUeZtlREhBsSMu2RXnlo0YBXD6GCRFYaxnluzvkW8bZOBruqm
WfNCa5fdCSeOA_aKIthlW338A8rQazI0t0JdPBltysgNvy2JKQkxEQnvKMu_JAOvXt0Zpa1cdg1Y_Yb
hAqW1RzKNFu8VkDHGI8likU6B_SHICPQu5d1O0aQMdC19Tt_O6uhB7K_...............","token_type":"B
earer","expires_in":480,"token_type_hint":"urn:ext:oauth:token-type-
hint:server_state"}],"screen_size":{"binding":{"height":600,"width":500},"authentication":{"height":4
80,"width":400}},"is_iframe_supported":false,"fido_eligible":true}},"i":"FailFastFlowStrategy_TokenFl
ow-ts-fm-rs"}

Response 2  - DEVICE_DATA_CAPTURED

{"type":"EVENT","ref":"3ae64df8-e9a9-464b-8b85-
a7f2f79d0f67","ts":1769754779183,"event":{"type":"DEVICE_DATA_CAPTURED","data":{"uebas":[{"s
ource":"VDI","ref":"2a60d574-6a71-4180-afe7-
19d57c82f810","hint":"FLOW_TYPE","ueba_ref":"2a60d574-6a71-4180-afe7-
19d57c82f810","ueba_source":"VDI"}],"status":"DEVICE_DATA_CAPTURED"}},"i":"DFPManager_proce
ssDFPCompletion_DEVICE_DATA_CAPTURED-wm-dfp"}

©2021 Visa. All rights reserved. Visa Confidential

29

Scope API

©2023 Visa. All rights reserved. Visa Confidential

Scope API
To set the scope of the session and perform entitlement check

Method: POST      Endpoint URL : /visaIdCredential/v1/passkeys/oauth2/authorization/request/pushed

HEADERS

Key Fields

X-VIA-HINT

keyId

REQUEST

Key Fields

response_type

issuer_bid

Scope

server_state

Description/Values

Received in initialization response

KeyId of the Message Level Encryption certificate from VDP

Description/Values
Tells which tokens are expected after a successful authentication.
Value: “code”

Issuer BID

Scope of the access request
Value: “openId”

Token returned by initialize command

authorizationdetails.type

com_visa_pan_scope

authorization_details.payer.account

"id": “PAN Credential value"

Prompt

Lookup

RESPONSE

Key Fields

server_state

Description/Values

Updated server state token

Scope API

Sample Request

Sample Response

{    "software_statement_claimset": {        "software_id": "<<SHARED BY VISA REPRESENTATIVE>>",
"integrator_origin": "<<INTEGRATOR ORIGIN - eg. https://issuer.com>>",        "tenancy_context": {
"product_code": "<<SHARED BY VISA REPRESENTATIVE>>"        },        "uebas": [            {
"ueba_ref": "<<FRONT END INTEGRATION - eg.3d1b0a80-30e1-4799-9861-023c7ee89456>>",
"ueba_source": "VDI"            }        ],        "top_origin": "<<INTEGRATOR ORIGIN - eg.
https://issuer.com>>",        "software_version": "24.09",        "declared_origin": "<<INTEGRATOR
ORIGIN - eg. https://issuer.com>>",        "oauth2_version": "1.0"    },    "response_type": "code",
"amr_values": [        "pop#fido2"    ],    "response_mode": "com_visa_web_message",    "ui_locales": [
"en"    ],    "authorization_details": [        {            "confinements": {                "origin": {
"source_hint": "SERVER_STATE"                },                "device": {                    "source_hint": "SERVER_STATE"
}            },            "type": "com_visa_pan_scope",            "ref": "1",            "payer": {                "claims": {
"email": "<<USER EMAIL ADDRESS>>"                },                "account": {                    "scheme":
"com_visa_pan",                    "id": "<<PAN/TOKEN CREDENTIAL VALUE>>"                }            }        },        {
"confinements": {                "origin": {                    "source_hint": "SERVER_STATE"                },
"device": {                    "source_hint": "SERVER_STATE"                }            },            "type":
"com_visa_pan_scope",            "ref": "2",            "payer": {                "claims": {                    "email": "<<USER
EMAIL ADDRESS>>"                },                "account": {                    "scheme": "com_visa_pan",                    "id":
"<<PAN/TOKEN CREDENTIAL VALUE>>"                }            }        }    ],    "scope": "openid",    "redirect_uri":
"<<INTEGRATOR ORIGIN - eg. https://issuer.com>>",    "prompt": "lookup"}

{    "server_state": "ezAwMX06AAMzOUE_B312l1a4PjUXncxPLpQT16P29o4x4nRnM-
9kn6jrN5S2OofR-Sd303KsO-VkglRumcrXRJz83LcDqY86HOIHFO0Fkp-
3gYUKeaMMpudr_LS7jPCZCjqj3BTYU-
9VjTcED9xPh5scfXm1MkMAkUWtJKnL35IAbbQHe8RRRHbndVe9MYHgaKfHlchs5cv0dj6oLg
soyagZD2CELHXEGums5zmm1kMj-
rGuZchsy7f87HEXzucxVCO4ST2zrUalHHU_WdbLpg7BuUS20C6F5P1o2b0w98_................",
"authorization_endpoint": "",    "expires_in": 480}

©2022 Visa. All rights reserved. Visa Confidential

Search Passkeys API

©2023 Visa. All rights reserved. Visa Confidential

Search Payment PassKeys API
Retrieve a list of all passkeys for a given set of Payment Credentials.
Method: POST        Endpoint URL :/visaIdCredential/v1/passkeys/payments/credentials/bindings/search?include=RESOURCE,CONFINEMENT

HEADERS

Key Fields

X-VIA-HINT

keyId

REQUEST

Key Fields

Server_state

Selector

Description/Values

Received in initialization response

KeyId of the Message Level Encryption certificate

Description/Values

Server State retrieved in Scope API call response

Selection criteria , required if  searching for  specific PANs. If not passed, all the bindings for PANs set in  server
state scope will be returned.

Selector.binding.type

com_visa_payment_credential_binding

Selector.binding.resources.type

PAN

Selector.binding.resources.source_hint_id

ACCOUNT_ID

Selector.binding.resources.source_id

PAN credentials value

RESPONSE

Key Fields

Bindings

Is_current_device

Description/Values

Array of all the bindings associated with the search criteria

Indicates if the passkey is created for current device.

Search Payment PassKey API – based on selection criteria

Sample Request

Sample Response

{    "selector": {        "binding": [            {                "ref": 1,                "type":
"com_visa_payment_credential_binding",                "resource": {
"type": "PAN",                    "source_id_hint": "ACCOUNT_ID",
"source_id": "<<PAN/TOKEN CREDENTIAL VALUE>>"                }
}        ]    },    "server_state":"<<SERVER_STATE_TOKEN>>"}

{  "bindings": [    {      "ref": 1,      "binding": [        {          "uuid": "afd26ce1-5014-465a-836e-610507fe9994",          "time": "2025-12-
10T07:22:58.426Z",          "type": "com_visa_payment_credential_binding",          "status": "ACTIVE",          "resources": [            {
"type": "PAN",              "source_id_hint": "VCARDID",              "source_id": "v-043-64194e7f-90ce-37c6-6f58-166e81b2ad01",
"source_id_masked_hint": "ACCOUNT_ID_LAST4",              "source_id_masked": "1548",              "source_img_hint": "VCMM",
"source_img_id": "v1/cardart/02b4c5eaa638441dbad00d293735f7f2_imageA@2x",              "name": "Gogoro Rewards商務御璽卡",
"source_id_type": "VISA"            }          ],          "confinements": [            {              "type": "DOMAIN_NAME",              "uuid": "8a81e80a-2d1b-
4307-9f6a-9c8c07da4503",              "source_id_hint": "HOSTNAME",              "source_id": "auth.visa.com",              "name": "",
"nickname": ""            },            {              "type": "DEVICE",              "uuid": "f44dd31d-c791-4727-ad29-852f7fb7865f",              "source_id_hint":
"VDID",              "source_id": "6588c11ea7ca4f47b86e64bd6547999s",              "name": "iPad, Safari",              "nickname": "",
"is_current_device": false            }          ],          "meta_data": [],          "entities": [            {              "role": "INTERMEDIARY",              "type":
"MERCHANT",              "source_id_hint": "ORIGIN",              "source_id": "merchant.com"            }          ]        },        {          "uuid": "2dd823c1-ec1f-
44ef-a818-ac952ef4605a",          "time": "2025-12-10T07:05:16.566Z",          "type": "com_visa_payment_credential_binding",
"status": "ACTIVE",          "resources": [            {              "type": "PAN",              "source_id_hint": "VCARDID",              "source_id": "v-043-
64194e7f-90ce-37c6-6f58-166e81b2ad01",              "source_id_masked_hint": "ACCOUNT_ID_LAST4",              "source_id_masked":
"1548",              "source_img_hint": "VCMM",              "source_img_id": "v1/cardart/02b4c5eaa638441dbad00d293735f7f2_imageA@2x",
"name": "Gogoro Rewards商務御璽卡",              "source_id_type": "VISA"            }          ],          "confinements": [            {              "type": "DEVICE",
"uuid": "119d3b0e-5f9f-4847-9a58-fcb3cc381da5",              "source_id_hint": "VDID",              "source_id":
"0571bac3ce394781b221eeea3f2183c8",              "name": "Mac OS, Chrome",              "nickname": "TestDevice",
"is_current_device": false            },            {              "type": "DOMAIN_NAME",              "uuid": "9c52dcec-de13-4e34-8dd1-e33317a16d0e",
"source_id_hint": "HOSTNAME",              "source_id": "auth.visa.com",              "name": "",              "nickname": ""            }          ],
"meta_data": [],          "entities": [            {              "role": "INTERMEDIARY",              "type": "MERCHANT",              "source_id_hint": "ORIGIN",
"source_id": "merchant.com"            }          ]        }      ]    },    {      "ref": 2,      "binding": [        {          "uuid": "a3119d22-c9dd-4c86-a8ce-
e19712606569",          "time": "2025-12-10T07:32:24.396Z",          "type": "com_visa_payment_credential_binding",          "status":
"ACTIVE",          "resources": [            {              "type": "PAN",              "source_id_hint": "VCARDID",              "source_id": "v-060-ab9c2916-
09cc-f501-b14b-1e3cc9275f01",              "source_id_masked_hint": "ACCOUNT_ID_LAST4",              "source_id_masked": "3437",
"source_img_hint": "VCMM",              "source_img_id": "v1/cardart/02b4c5eaa638441dbad00d293735f7f2_imageA@2x",
"name": "Gogoro Rewards商務御璽卡",              "source_id_type": "VISA"            }          ],          "confinements": [            {              "type": "DEVICE",
"uuid": "9f8f09b1-beea-459f-94ec-f72f976572e4",              "source_id_hint": "VDID",              "source_id":
"d4df243a44724533b650a53961db2931",              "name": "Windows, Chrome",              "nickname": "",              "is_current_device": false
},            {              "type": "DOMAIN_NAME",              "uuid": "3c9bad2f-0b22-40d7-b481-88fa37ca59b4",              "source_id_hint":
"HOSTNAME",              "source_id": "auth.visa.com",              "name": "",              "nickname": ""            }          ],          "meta_data": [],          "entities":
[            {              "role": "INTERMEDIARY",              "type": "MERCHANT",              "source_id_hint": "ORIGIN",              "source_id":
"merchant.com"            }          ]        }      ]    }  ]}

©2022 Visa. All rights reserved. Visa Confidential

Search Payment PassKey API – based on server state

Sample Request

Sample Response

{  "server_state": "<<SERVER_STATE_TOKEN>>"}

{  "bindings": [    {      "ref": 1,      "binding": [        {          "uuid": "afd26ce1-5014-465a-836e-610507fe9994",          "time": "2025-12-
10T07:22:58.426Z",          "type": "com_visa_payment_credential_binding",          "status": "ACTIVE",          "resources": [            {
"type": "PAN",              "source_id_hint": "VCARDID",              "source_id": "v-043-64194e7f-90ce-37c6-6f58-166e81b2ad01",
"source_id_masked_hint": "ACCOUNT_ID_LAST4",              "source_id_masked": "1548",              "source_img_hint": "VCMM",
"source_img_id": "v1/cardart/02b4c5eaa638441dbad00d293735f7f2_imageA@2x",              "name": "Gogoro Rewards商務御璽
卡",              "source_id_type": "VISA"            }          ],          "confinements": [            {              "type": "DOMAIN_NAME",              "uuid":
"8a81e80a-2d1b-4307-9f6a-9c8c07da4503",              "source_id_hint": "HOSTNAME",              "source_id": "auth.visa.com",
"name": "",              "nickname": ""            },            {              "type": "DEVICE",              "uuid": "f44dd31d-c791-4727-ad29-852f7fb7865f",
"source_id_hint": "VDID",              "source_id": "6588c11ea7ca4f47b86e64bd6547999s",              "name": "iPad, Safari",
"nickname": "",              "is_current_device": false            }          ],          "meta_data": [],          "entities": [            {              "role":
"INTERMEDIARY",              "type": "MERCHANT",              "source_id_hint": "ORIGIN",              "source_id": "merchant.com"            }          ]
},        {          "uuid": "2dd823c1-ec1f-44ef-a818-ac952ef4605a",          "time": "2025-12-10T07:05:16.566Z",          "type":
"com_visa_payment_credential_binding",          "status": "ACTIVE",          "resources": [            {              "type": "PAN",
"source_id_hint": "VCARDID",              "source_id": "v-043-64194e7f-90ce-37c6-6f58-166e81b2ad01",
"source_id_masked_hint": "ACCOUNT_ID_LAST4",              "source_id_masked": "1548",              "source_img_hint": "VCMM",
"source_img_id": "v1/cardart/02b4c5eaa638441dbad00d293735f7f2_imageA@2x",              "name": "Gogoro Rewards商務御璽
卡",              "source_id_type": "VISA"            }          ],          "confinements": [            {              "type": "DEVICE",              "uuid": "119d3b0e-5f9f-
4847-9a58-fcb3cc381da5",              "source_id_hint": "VDID",              "source_id": "0571bac3ce394781b221eeea3f2183c8",
"name": "Mac OS, Chrome",              "nickname": "TestDevice",              "is_current_device": false            },            {              "type":
"DOMAIN_NAME",              "uuid": "9c52dcec-de13-4e34-8dd1-e33317a16d0e",              "source_id_hint": "HOSTNAME",
"source_id": "auth.visa.com",              "name": "",              "nickname": ""            }          ],          "meta_data": [],          "entities": [            {
"role": "INTERMEDIARY",              "type": "MERCHANT",              "source_id_hint": "ORIGIN",              "source_id": "merchant.com"
}          ]        }      ]    },    {      "ref": 2,      "binding": [        {          "uuid": "a3119d22-c9dd-4c86-a8ce-e19712606569",          "time": "2025-12-
10T07:32:24.396Z",          "type": "com_visa_payment_credential_binding",          "status": "ACTIVE",          "resources": [            {
"type": "PAN",              "source_id_hint": "VCARDID",              "source_id": "v-060-ab9c2916-09cc-f501-b14b-1e3cc9275f01",
"source_id_masked_hint": "ACCOUNT_ID_LAST4",              "source_id_masked": "3437",              "source_img_hint": "VCMM",
"source_img_id": "v1/cardart/02b4c5eaa638441dbad00d293735f7f2_imageA@2x",              "name": "Gogoro Rewards商務御璽
卡",              "source_id_type": "VISA"            }          ],          "confinements": [            {              "type": "DEVICE",              "uuid": "9f8f09b1-beea-
459f-94ec-f72f976572e4",              "source_id_hint": "VDID",              "source_id": "d4df243a44724533b650a53961db2931",
"name": "Windows, Chrome",              "nickname": "",              "is_current_device": false            },            {              "type": "DOMAIN_NAME",
"uuid": "3c9bad2f-0b22-40d7-b481-88fa37ca59b4",              "source_id_hint": "HOSTNAME",              "source_id": "auth.visa.com",
"name": "",              "nickname": ""            }          ],          "meta_data": [],          "entities": [            {              "role": "INTERMEDIARY",              "type":
"MERCHANT",              "source_id_hint": "ORIGIN",              "source_id": "merchant.com"            }          ]        }      ]    }  ]}

©2022 Visa. All rights reserved. Visa Confidential

Create Payment Passkeys API

©2023 Visa. All rights reserved. Visa Confidential

Create Payment PassKey API
Prepare the necessary data for a subsequent Authorization Request.
Method: POST         Endpoint URL : /visaIdCredential/v1/passkeys/oauth2/authorization/request/pushed

HEADERS

Key Fields

X-VIA-HINT

keyId

REQUEST

Key Fields

response_type

response_mode

Scope

server_state

authorization_details

Trustchain

redirect_uri

Prompt

Description/Values

Received in initialization response

KeyId of the Message Level Encryption certificate

Description/Values
Tells which tokens are expected after a successful authentication.
Value: “code”

list of identifiers for how the requested token is to be handed over to the caller of this API
Values :  "form_post"

Scope of the access request. Value: “openId”

Server state token received from scope API response

Type - com_visa_payment_credential_binding
Payer Details.
Payee Details

Trustchain.anchor.authentication.protocol- OIDC
Trustchain.anchor.authentication.source_hint- CARD_ISSUER
Trustchain.anchor.authentication.source_id_hint - IDT_JTI
Trustchain.anchor.authentication.source_id – id unique to the issuer for the session

URL where the tokens will be delivered

Create

Create Payment PassKey API
Prepare the necessary data for a subsequent Authorization Request.

Endpoint URL : /visaIdCredential/v1/passkeys/oauth2/authorization/request/pushed

RESPONSE

Key Fields

Request

Description/Values

Authorization Request Object containing an updated ServerStateToken

authorization_endpoint

The URL cardholder needs to be redirected to for passkeys creation

Create Payment PassKey API

Sample Request

Sample Response

{    "response_type": "code",    "response_mode": "com_visa_web_message",    "scope":
"openid",    "server_state": "<<SERVER_STATE_TOKEN>>",    "redirect_uri": "<<INTEGRATOR
ORIGIN - eg. https://issuer.com>>",    "prompt": "lookup",    "amr_values": [        "pop#fido2"    ],
"ui_locales": [        "en"    ],    "authorization_details": [        {            "type":
"com_visa_payment_credential_binding",            "preferences": {                "notification": {
"email": "<<USER EMAIL ADDRESS>>"                }            },            "ref": "1",            "payee": {
"name": "Issuer Name",                "origin": "<<INTEGRATOR ORIGIN - eg. https://issuer.com>>"
},            "payer": {                "account": {                    "scheme": "com_visa_pan",                    "id":
"<<PAN/TOKEN CREDENTIAL VALUE>>"                }            },            "trustchain": {                "anchor": {
"authentication": [                        {                            "protocol": "OIDC",                            "source_hint":
"CARD_ISSUER",                            "amr": [],                            "source_id_hint": "IDT_JTI",
"source_id": "<<ISSUER ORIGIN APP SESSION IDENTIFIER eg. 3745d188-546c-431d-b82b-
9633f2c2d9cc>>",                            "time": "<<TRANSACTION INITIATION EPOCH TIMESTAMP
eg.1770978858>>"                        }                    ]                },                "surrogate": {
[                        {                            "amr_values": [                                "pop#fido2"                            ],
"time": ""                        }                    ]                }            }        }    ]}

"authentication":

{    "request":
"eyJraWQiOiIxMmFkY2VmYyIsInR5cCI6IkpXVCIsImFsZyI6IkVTMjU2In0.eyJpc3MiOiJodHRwczovL
3d3dy52aXNhLmNvbSIsImF1ZCI6Imh0dHBzOi8vd3d3LnZpc2EuY29tIiwiaWF0IjoxNzcwOTgwNT
M2LCJleHAiOjE3NzA5ODE0MzYsIm1heF9hZ2UiOjAsImFtcl92YWx1ZXMiOlsicG9wI2ZpZG8yIl0sIm
NsaWVudF9pZCI6IiIsInJlc3BvbnNlX3R5cGUiOiJjb2RlIiwicmVzcG9uc2VfbW9kZSI6ImNvbV92aXN
hX3dlYl9tZXNzYWdlIiwicmVkaXJlY3RfdXJpIjoiaHR0cHM6Ly9pbnRlZ3JhdG9yLmNvbSIsInNjb3BlI
joib3BlbmlkIiwic2VydmVyX3N0YXRlIjoiZXpBd01YMDZBQVF6TXpGQkdsbUFDcVJQOFJuY2VOa3
d2VEhQNVVuNS1vbFE0VjAtOFVGRnYzY3NNWEdzQkV0bUhNeDhiQmplR1h3YUhrWjZ0alItRmhq
Tk83dXRvN2NVbjFNWm9jUTV3Z0VybmFQTTFEWEtUcnh6N2NCaDVneW5oRHlVZWpHZHhKQ
WpLZk04OVVoSFhQVlJndEZZMHJZcC1zSWd2R0RfT3RTSm50MlQ4Zm1aNHZOZzRVODJUZ1pXa
280aWJNZkFNQlMyRjh5dUExNG4wcUIwem12SnZ6TFBpaEx3Z29Fd0JoSmlTbU5GVExqS1pQSzRl
UkpvSWUyQXJUWG1xZDJqZEFub3F6a2Y0OWllcENUXzdxQjV2dFNQb1dkcjVUYXJLeFVIUlBrY3hx
VUJOOVQzU0YyRGktb2otbjZyWXBGYWx6YWpLSU9PVzdQaEtpcUMzUDlpTmNac1JIM09jeFFqS
2JnVnh0M3NPRkQ5emlGSWhPLTV4UUx1b2ZGTFlUdDBqQ1ZQcWFRaGhxS0Z3d0Y0MmlxVGJta
UNTYjVmUXF4NUpFWmxaWlEzaEJiclpoYnBacGd2OUp5TUV3……..",    "authorization_endpoint":
"<<FRONT END INTEGRATION URL - eg. /oauth2/authorization/request/hub/payment-credential-
binding>>",    "expires_in": 480}

©2022 Visa. All rights reserved. Visa Confidential

AUTHORIZATION_REQUEST For Passkey
Registration

©2024 Visa. All rights reserved. Visa Confidential

AUTHORIZATION_REQUEST For Passkey Registration

SANDBOX : https://sandbox.auth.visa.com/oauth2/authorization/request/hub/<authorization_endpoint_from_par>#<binding-uri-fragment>

PRODUCTION: https://auth.visa.com/oauth2/authorization/request/hub/<authorization_endpoint_from_par>#<binding-uri-fragment>

KEY FRAGMENT PARAMETERS

Key Fields

Type

Ref

Ts

Command.type

Command.data

RESPONSE

Key Fields

Token

State

Description/Values

COMMAND

GUID. The value passed across calls for traceability

Current Time stamp

AUTHORIZATION_REQUEST

Request parameter received from Create Passkey API response object

Description/Values

One time auth code to be utilized to fetch the fido credential

State of Authorization Request

AUTHORIZATION_REQUEST For Passkey Registration

Sample Request

Sample Response

{
  "type": "COMMAND",
  "ref": "c0137716-38cf-4c92-89b5-2254f1820eda",
  "ts": 1769076495121,
  "command": {
    "type": "AUTHORIZATION_REQUEST",
    "data": {
      "request": ”<redacted>",
      "authorization_endpoint": "/oauth2/authorization/request/hub/payment-credential-
binding"
    }
  }
}

<!Doctype html>
<html>
<body>
<form ref={formRef} id='b2cFormPost'
action={redirect_uri_passed_in_par_payload} method='post' className='b2c-form-
post'>
<input type='hidden' id='code' name='code' value={code} />
<input type='hidden' id='state' name='state' value={state} />
<input type='hidden' id='x_via_hint' name='x_via_hint' value={xViaHint} />
</form>
</body>
</html>

©2022 Visa. All rights reserved. Visa Confidential

Confirm Binding API

©2024 Visa. All rights reserved. Visa Confidential

Confirm Binding API
To confirm and get the details of passkey created using Create Passkey API
Method: POST              Endpoint URL: /visaIdCredential/v1/passkeys/payments/credentials/bindingdetails

Headers

Key Fields

X-VIA-HINT

keyId

KEY PARAMETERS

Key Fields

Code

RESPONSE

Key Fields

Description/Values

Received in initialization response

KeyId of the Message Level Encryption certificate

Description/Values

Auth Code received from AUTHORIZATION_REQUEST response

Description/Values

Fido credential and attestation object

Fido credential and attestation object associated with the binding

Confirm Binding API

Sample Request

Sample Response

{    "code": "<<FRON END INTEGRATION - AUTHORISATION COMMAND RESPONSE -
TOKEN VALUE - eg.
{001}:AAQ5NzlB6pcYn072ETC+2iegndIeMV89izxM7YbKxg0BgkoWAABYGH0jxW0
oRqMU0NGcY2nFBYv3zugS1GYnFFR3TMBySlhVEexIJgnhY+6whQeidnXc7rSbykZp
N2GmDfd6P0YAliQkUumngpGX4zHf0pcD4tDvZxDd9EpPyL6/UGKO2PRlCknL+v4v
CCfiH8QQQfsC0zsRHyJhDv4Js2QvyFxIE+QzFabOEC8Kp0TLmmE/AxIwK6pCi3Cu3
NaOgCVbaCcA52UtXG4s+92v8nXydujkKNCwIRQfWF4Iq+6+bwj1z0ZJPWI5Lxz8lJe2
HoTv0fF2OlwnANRL96q07TXkD7tIkJuYEvX7tYRawkp1MpVLElU4yLwLn/pUIYltEkA
QAgHdqyCROExmuZ2oDiOwmHamuUPY5nG76vqSFxzbzW7PZAfGYwllM8wIvAW
jEZq8GEfLsVUcfcg9a6A9YMK1BlJdZ1PAQhoqQA4Nyp1+yh+ntvidDlDB1WgbSi6l/6rs
bh56/yXE+D73X231vEdZZg9LC/cqJeyJlpyaETOrR41AdmOgu9RPux4pFXAcQvuv5ii
gcCySgT3ANZgInEvLpjf8Xk2h3MJrIrGlYbanOSkmrfKqTDpUPrUdN6dWAPL+QySiV
Pewpu1z2aj5D+iTC7xWCj+vngSX5/g7Qki82s9AGxN3TbVh98QfRcArnsUc6nAa5JRu
UuxthQL3dXK90wN2tqKi3zDKDboHxSQduN5Cj61/wCRKs0pk1LISJHviE9nDQrqKY
ZbYlwtXEhHRzwj1LXG5RIvtAiFGbNka66ujMojCosz66sHVimNyi+9QouGeEI5LnleAJ
T2Vr3pqRDBZ1V1Np7usF4jWhAGrcnMNdmDhvb+jGXVTTv5fPU+eIJ99+Gd8nsw9i18
oGYlyKzOYUOXhuukOl1QgaauIMcNKuvy7UkTfWXc9d8uQDmr46suptg0wCr62cW
5KwwqWOKT+4N4WZ4HDkZSJb158vIDg4UpLuivFS9t+vrs7Yizlb7cE8HPPK+Iq5FFy
Bo4W12lxrGr8+BgLtIyn9hl5cmcpQ6z29mDR2VdzFPAo+…………………………..…………"}

{

{    "uuid": "212be571-9213-4e6a-b4ed-d420978cda06",    "type": "com_visa_payment_credential_binding",
"status": "ACTIVE",    "metadata": [        {            "name": "AGENT_VERSION",            "value": "144.0.0.0"        },
"name": "AGENT",            "value": "CHROME"        },        {            "name": "TL_SURROGATE_SOURCE_ID",
"value": "_ttvuC3f3wY0Lsv-IyIE4V6YlW5rZvCoPBJnigu_UlE"        },        {            "name":
"TL_SURROGATE_SOURCE_ID_HINT",            "value": "AUTHENTICATOR_CREDENTIAL_ID"        },        {
"name": "PLATFORM",            "value": "MAC OS"        },        {            "name": "USED_TIME",            "value": "2026-02-
13 11:09:51.241"        }    ],    "time": "2026-02-13T11:09:51.241Z",    "trustchain": {        "anchor": {            "time":
"2026-02-13T11:09:51.241Z",            "authentication": [                {                    "source_hint": "CRD",
"source_id_hint": "ACS_TNX_ID",                    "source_id": "8e92c56f-ad97-4cbb-a819-9944433548e4",
"protocol": "TDS",                    "amr": [                        ""                    ],                    "amr_values": [],                    "time": "2026-02-
13T11:09:51.241Z",                    "proof": {                        "fido2": {                            "credential_id": "",
"client_data_json": "",                            "attestation_object": "",                            "authenticator_data": "",
"assertion_signature": "",                            "user_handle": "",                            "type": ""                        }                    }                }            ]
},        "surrogate": {            "time": "2026-02-13T11:09:51.241Z",            "authentication": [                {
"source_hint": "ICM",                    "source_id_hint": "AUTHENTICATOR_CREDENTIAL_ID",                    "source_id":
"_ttvuC3f3wY0Lsv-IyIE4V6YlW5rZvCoPBJnigu_UlE",                    "source_user_id_hint": "ACCOUNT_ID",
"source_user_id": "5c683129-fe32-4c3f-89a6-9dbd5fb2c501",                    "amr": [                        "pop#fido2"
],                    "amr_values": [],                    "time": "2026-02-13T11:09:51.241Z",                    "proof": {                        "time":
"2026-02-13T11:09:51.241Z",                        "fido2": {                            "credential_id": "_ttvuC3f3wY0Lsv-
IyIE4V6YlW5rZvCoPBJnigu_UlE",                            "client_data_json":
"eyJ0eXBlIjoid2ViYXV0aG4uY3JlYXRlIiwiY2hhbGxlbmdlIjoiSUcxUGVPZ3QydFhzdEFrVk1sVFl4Y2NobTl
NWVhxZWJXTUZROUpkdGh1WTVPR1U1TW1NMU5tWXRZV1E1TnkwMFkySmlMV0U0TVRrdE9UazBO
RFF6TXpVME9HVTAiLCJvcmlnaW4iOiJodHRwczovL2IyY2lhbS1pYW0tZmlkb3BheS11aS1xYTEwYi5vY
2UtbnAtc20tZGRwLXAtZW4udHJ1c3RlZC52aXNhLmNvbSIsImNyb3NzT3JpZ2luIjpmYWxzZX0",
"attestation_object":
"o2NmbXRmcGFja2VkZ2F0dFN0bXSiY2FsZyZjc2lnWEgwRgIhAPYq_DA5BJiXLzqZqspu3EkSfsiS3bqQ
ZqHxRGNC72PtAiEAl6sMc9y39le5A5EUEsSwm3umoRU4hOG9Aqi4wh4S6eRoYXV0aERhdGFYpF2S
NXW-juAPQoHvVJJZ7t_tJPMzo4QaSSLi4VbDRDJlRQAAAACtzgACNbzGCmSLCyXx8FUDACD-22-
4Ld_fBjQuy_4jIgThXpiVbmtm8Kg8EmeKC79SUaUBAgMmIAEhWCBGpj6spseGUosA87sycTWBxtWLp
V01irTrQfqrlBPGtyJYIILz0z5pNXu0H30gvgl9uaEb15TAsjZyy5yybS3re0Os",
"authenticator_data": "",                            "assertion_signature": "",                            "user_handle": "",                            "type":
"public-key"                        }                    }                }            ]        }    },    "resources": [        {            "type": "PAN",            "uuid":
"c1167ef2-692b-4adf-898e-c71aab7bdef8",            "source_id_hint": "VCARDID",            "source_id": "v-097-
69dd5b60-f0fe-3de2-4963-112334715f01"        }    ],    "confinements": [        {            "type": "DOMAIN_NAME",
"uuid": "8a81e80a-2d1b-4307-9f6a-9c8c07da4503",            "source_id_hint": "HOSTNAME",            "source_id":
"b2ciam-iam-fidopay-ui-qa10b.oce-np-sm-ddp-p-en.trusted.visa.com",            "name": ""        },        {
"type": "DEVICE",            "uuid": "cb4ca4ad-fa52-4e80-9d23-17b6b196566e",            "source_id_hint": "VDID",
"source_id": "19ad222489b64bfc8303a099e6f595fd",            "name": "Mac OS, Chrome"        }    ],    "entities":
[]}

©2022 Visa. All rights reserved. Visa Confidential

Update Device Nickname API

©2024 Visa. All rights reserved. Visa Confidential

Update Device Nickname API
API allows updating the nickname of a device associated with a passkey.
Method: PUT           Endpoint : /visaIdCredential/internal/lcm/payments/credentials/confinements

Headers

Key Fields

X-VIA-HINT

keyId

Description/Values

Received in initialization response

KeyId of the Message Level Encryption certificate

KEY PARAMETERS

Key Fields

Description/Values

Selector.confinement

Type = DEVICE, uuid of the Device

nick_name

Server_State

RESPONSE

Key Fields

nick_name

The new name of device to be updated

Server state token received from scope API response

Description/Values

Updated name

Update Device Nickname API

Sample Request

Sample Response

{  "selector" : {    "confinement" : {      "type" : "DEVICE",      "uuid" : "fac0d6ef-cbc2-4f64-a449-
a34b57f34e87"    }  },  "name" : "Windows, Edge",  "nick_name" : "Windows, Edge CPUA1",
"server_state" : "<<SERVER_STATE_TOKEN>>"}

{    "type": "DEVICE",    "uuid": "fac0d6ef-cbc2-4f64-a449-a34b57f34e87",    "source_id_hint":
"VDID",    "source_id": "046e4750a23b4c82a48e92c6f6937eae",    "name": "Windows, Edge",
"nick_name": "Windows, Edge CPUA1"}

©2022 Visa. All rights reserved. Visa Confidential

Delete Passkeys API

©2024 Visa. All rights reserved. Visa Confidential

Delete Passkeys API
Delete Passkeys for a PAN
Method: DELETE             Endpoint : /visaIdCredential/internal/lcm/payments/credentials/bindings

Headers

Key Fields

X-VIA-HINT

keyId

KEY PARAMETERS

Key Fields

deletion_reason_code

selector

Server_State

RESPONSE

Key Fields

No response body

Description/Values

Received in initialization response

KeyId of the Message Level Encryption certificate

Description/Values

Reason for deletion

PAN and device id for deletion

Server state token received from scope API response

Description/Values

Delete Passkey for a PAN and Device

Sample Request

Sample Response

{  "deletion_reason_code": "User_Request",  "selector": {    "bindings": [      {        "resources": [          {
"source_id_hint": "ACCOUNT_ID",            "source_id": "<<PAN/TOKEN CREDENTIAL VALUE>>"          }
],        "confinements": [          {            "source_id_hint": "HOSTNAME",            "source_id":
"auth.visa.com"          },          {            "source_id_hint": "VDID",            "source_id":
"046e4750a23b4c82a48e92c6f6937eae"          }        ]      }    ]  },  "server_state":
"<<SERVER_STATE_TOKEN>>"}

{}

Delete all Passkeys for a PAN

Sample Request

Sample Response

{  "deletion_reason_code": "User_Request",  "selector": {    "bindings": [      {        "resources": [          {
"source_id_hint": "ACCOUNT_ID",            "source_id": "<<PAN/TOKEN CREDENTIAL VALUE>>"          }
],        "confinements": [          {            "source_id_hint": "HOSTNAME",            "source_id":
"auth.visa.com"          },          {            "source_id_hint": "VDID",            "source_id":
"046e4750a23b4c82a48e92c6f6937eae"          }        ]      }    ]  },  "server_state":
"<<SERVER_STATE_TOKEN>>"}

{}

©2022 Visa. All rights reserved. Visa Confidential

Next Steps

©2023 Visa. All rights reserved. Visa Confidential

54

Onboarding Steps

1. Create a project in Visa Developer Center (VDC) by selecting the Visa Payment Passkey product. The issuer bundle “Visa Payment Passkey Issuer

Enrollment and Lifecycle Management” under Visa Payment Passkey product is restricted.

2. Request access by emailing Developer at developer@visa.com with:

• VDC account username (your VDC login email — please ensure the account is created first)
• BID
• Required access: Visa Payment Passkey Issuer Enrollment and Lifecycle Management (restricted LCM APIs) under Visa Payment Passkey

product

• Additional information may be requested for external requests

Once access is granted/unrestricted, go to your VDC project home page and click “+ Add API” next to VPP on the Onboarding Dashboard, then
follow the standard onboarding steps in the Quick Start Guide

3. Provide uniqueVendorID for VPP

For the VPP product, enter your uniqueVendorID in the API registration section of your VDC project.
Work with your Visa Representative to obtain this value.

4. Initialization Parameters

Your Visa Representative will also provide the id, apn, product_code, and version required for the Initialization command.

©2021 Visa. All rights reserved. Visa Confidential

56

Additional Steps for adding uniqueVendorId to the VDC Project

©2021 Visa. All rights reserved. Visa Confidential

58

Additional Resources

1. Two-Way SSL: CSR instructions for SBX
https://developer.visa.com/pages/working-with-visa-apis/two-way-ssl

2. X-Pay-Token: Instructions for SBX/PROD
https://developer.visa.com/pages/working-with-visa-apis/x-pay-token

2. Going Live: CSR instructions for CERT/PROD
https://developer.visa.com/pages/going-live

3. Message Level Encryption: CSR instructions for MLE
https://developer.visa.com/pages/encryption_guide

4. Visa developer Quick Start Guide
https://developer.visa.com/pages/working-with-visa-apis/visa-developer-quick-start-guide

©2021 Visa. All rights reserved. Visa Confidential

59

©2021 Visa. All rights reserved. Visa Confidential

60

Appendix

©2023 Visa. All rights reserved. Visa Confidential

61

Additional information required in gaining access to restricted APIs

1. Company legal name?
2. URL?
3. Your full name?
4. Your role?
5. Which APIs are you interested in?
6. Your email address associated with the company?
7. What capabilities or functions will your application provide to your customers?
8. Business use case information?
9. Who are your customers?
10. Which countries will your application be used in?
11. Which country is your business located in?
12. What will be your anticipated transaction volume for the first two years?
13. Do you have an existing relationship with Visa? If yes, can you provide the name

of your Account Executive or other contact?

14. Are you a merchant, acquirer, issuer, or processor?

©2023 Visa. All rights reserved. Visa Confidential

62

Cardholder Authentication Flow before VPP Registration

1. AReq: 3DSS to include the following1:
a)
b)

3DS Requestor Authentication Method = 80
3DS Requestor Challenge Indicator = 03/04

2. ARes: Issuer to invoke challenge flow2

5. RReq: Issuer to respond with transstatus reason = 913

6. RRes

3. CReq

4. CRes

Visa
Directory Server

Issuer ACS

Merchant

3DSS

Consumer

Purpose of this is to invoke a challenge from the ACS/issuer

1.
2. A challenge flow is  required in order for passkey creation. Recommended that an Out-of-Band (OOB) authentication is utilized in these instances
This indicates the agreement of the issuer to use this transaction for future FIDO enrolment. In the absence of this indicator, it is assumed that the
3.
merchant can proceed with VPP enrollment of the cardholder
Source: 3-D Secure Visa Payment Passkey Issuer Implementation Guide v 1.1

4.

©2023 Visa. All rights reserved. Visa Confidential

63

VPP 3DS Registration (Attestation) Flow
Assumption: Cardholder ID&V (Step-Up) has been completed with the issuer prior to initiating FIDO registration

Authentication flow:
Authorization  flow:

Non Payment
Authentication (NPA)
request1 + FIDO Data to
inform issuer of
binding action

3

3DSS

NPA Req:
a)
b)

3DS Requestor Challenge Indicator =06
3DS Requestor Authentication Method = 07

Visa
Directory Server

Issuer ACS

VPP

2

Passkey
Creation

1

Passkey
Eligibility
check

Consumer

Merchant

1. This is an  informational only message (3DS Requestor Challenge Indicator =06) & highlights to the issuer that the verification of the cardholder was done using
a FIDO authenticator (3DS Requestor Authentication Method = 07)
Purpose of the NPA is to provide the FIDO payload (attestation blob (including public key)) to the issuer as well as details of previous fully challenged
authentication data. Full details of the data can be found in Visa EMV 3DS FIDO Extension v 2.0
2. The issuer can respond to the NPA Areq with ECI 07, Ares = I & CAVV. Full details can be found in 3-D Secure Visa Payment Passkey Issuer Implementation
Guide v 1.1 section 3.1.1

©2023 Visa. All rights reserved. Visa Confidential

64

VPP 3DS Authentication (Assertion) Flow for merchants

Authentication flow:
Authorization  flow:

VPP

3DSS

1

Passkey
Eligibility
check

2

Passkey
Authentication

Authentication
Flow

3

Authentication request + FIDO Data

AReq: 3DSS to include the following:
a)
b)

3DS Requestor Authentication Method = 07
VPP Indicator = 02

Authentication Response with
CAVV & ECI 05

4

Visa
Directory Server

Issuer ACS

ACS approves and
returns CAVV with
ECI 05

Authorization Request
with CAVV & ECI 05

5

6

Consumer

Merchant

Acquirer

Authorization
Flow

     Visa Nett

7

Issuer Host

Authorization Response

©2023 Visa. All rights reserved. Visa Confidential

65

ACS changes needed to support VPP 3DS transaction processing

1.

2.

In EMV 3DS, there are multiple data elements specific to FIDO such as threeDSReqAuthMethod,
threeDSReqAuthData, threeDSReqAuthMethodInd  etc.

To streamline processing, Visa has released a EMV 3DS  FIDO Extension. This extension will be
supplied to issuers for VPP Areqs and includes:

— The FIDO transaction type
— Device Data - including FIDO Alliance Metadata Service (MDS) data
— Signed Data Checks
— Authentication Information (Attestation transactions only)

3. Additionally, the FIDO extension contains the VPP indicator that provides additional information

regarding the processing requirements for the authentication transaction.

©2021 Visa. All rights reserved. Visa Confidential

66

Next Steps for Issuers

1.

2.

Able to make host related changes to identify VPP transactions in authorization

There will be no impact on acquirers

Authorization changes to identify VPP 3DS transactions

Issuers may look at the following identifiers to determine which transactions were processed via VPP:

I.

II.

Field 126.9 – Usage 3, position 2: A value of 90 represents frictionless flow using FIDO standards

Field 126.20 – A value of Q represents frictionless flow using FIDO standards

III.

Field 34 - Dataset ID 01, tag C0: A value of 04 represents authentication via Visa Payment Passkey with Visa secure1

Issuers need to read the CAVV Key Indicator to determine whether to validate the CAVV:

Note:
Issuer may receive ECI 5 with
Visa generated CAVV

1.

A value of 05 in Field 34 Dataset ID 01, tag C0, represents authentication via Visa Payment Passkey with Visa Token Services

©2021 Visa. All rights reserved. Visa Confidential

67

VPP Indicator Value Description

VPP Indicator Value

Description

01

02

03

04

05

This authentication request is not a VPP transaction. Standard Visa Secure processing rules apply .

This is a Visa Payment Passkey transaction. The issuer must approve the authentication request friction free
with an ECI 05 response and CAVV. Challenges are not permitted.

This is a Visa Payment Passkey transaction. The issuer should process the authentication request friction free
with an approval of ECI 05 and CAVV or a decline response. Challenges are not permitted.

This is a Visa Payment Passkey informational message. Visa has verified and processed this transaction and
provided an authentication approval response to the merchant.

This is a Visa Payment Passkey transaction. Standard Visa Secure processing rules apply. The issuer can
approve or step up/challenge the authentication request1.

1.

A VPP Indicator of 05 would be populated when the VPP signature validation has failed or was not performed. In such cases, Visa recommends that the
issuer follow their standard Visa Secure processing to determine an authentication decision.

          Source: 3-D Secure Visa Payment Passkey Issuer Implementation Guide v 1.1

©2021 Visa. All rights reserved. Visa Confidential

68

©2021 Visa. All rights reserved. Visa Confidential

69


