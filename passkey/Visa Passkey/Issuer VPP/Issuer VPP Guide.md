Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

Visa Payment Passkey Issuer
Implementation Guide
Version 1.0

August 2025

Visa Confidential

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

Important Information on Confidentiality and Copyright
© 2025. All Rights Reserved.
This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use
exclusively in managing their Visa programs. It must not be duplicated, published, distributed or
disclosed, in whole or in part, to merchants, cardholders or any other person without prior written
permission from Visa.

The trademarks, logos, trade names and service marks, whether registered or unregistered (collectively
the “Trademarks”) are Trademarks owned by Visa. All other trademarks not attributed to Visa are the
property of their respective owners.

This document is a supplement of the Visa Core Rules and Visa Product and Service Rules. In the event
of any conflict between any content in this document, any document referenced herein, any exhibit to
this document, or any communications concerning this document, and any content in the Visa Core
Rules and Visa Product and Service Rules, the Visa Core Rules and Visa Product and Service Rules shall
govern and control.

THIS GUIDE IS PROVIDED ON AN "AS IS,” “WHERE IS,” BASIS, “WITH ALL FAULTS” KNOWN AND
UNKNOWN. TO THE MAXIMUM EXTENT PERMITTED BY APPLICABLE LAW, VISA EXPLICITLY DISCLAIMS
ALL WARRANTIES, EXPRESS OR IMPLIED, REGARDING THE LICENSED WORK AND TITLES, INCLUDING
ANY IMPLIED WARRANTY OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE, AND NON-
INFRINGEMENT.

THE MATERIAL HEREIN MAY CONTAIN DEPICTIONS AND DESCRIPTIONS OF A PRODUCT, SERVICE
AND/OR PROGRAM CURRENTLY IN THE PROCESS OF DEVELOPMENT AND DEPLOYMENT, AND SHOULD
BE UNDERSTOOD AS A REPRESENTATION OF THE POTENTIAL FEATURES OF THE FULLY-DEPLOYED
PRODUCT, SERVICE AND/OR PROGRAM. ANY FINAL VERSION OF SUCH PRODUCT, SERVICE AND/OR
PROGRAM MAY NOT CONTAIN ALL OF THE FEATURES DESCRIBED IN THE MATERIAL. WHERE POTENTIAL
FUTURE FUNCTIONALITY IS HIGHLIGHTED, VISA DOES NOT PROVIDE ANY WARRANTY ON WHETHER
SUCH FUNCTIONALITY WILL BE AVAILABLE OR IF IT WILL BE DELIVERED IN ANY PARTICULAR MANNER OR
MARKET. PARTICIPATION IN PRODUCTS, SERVICES AND/OR PROGRAMS, IF AND WHEN OFFERED, MAY BE
SUBJECT TO VISA’S TERMS AND CONDITIONS.

THIS PUBLICATION COULD INCLUDE TECHNICAL INACCURACIES OR TYPOGRAPHICAL ERRORS.
CHANGES ARE PERIODICALLY ADDED TO THE INFORMATION HEREIN: THESE CHANGES WILL BE
INCORPORATED IN NEW EDITIONS OF THE PUBLICATION. VISA MAY MAKE IMPROVEMENTS AND/OR
CHANGES IN THE PRODUCT(S) AND/OR THE PROGRAM(S) DESCRIBED IN THIS PUBLICATION AT ANY
TIME.

Note: This document is not part of the Visa Rules. In the event of any conflict between any content in this document, any
document referenced herein, any exhibit to this document, or any communications concerning this document, and any content
in the Visa Rules, the Visa Rules shall govern and control.

i
Visa Confidential

Notice: This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use exclusively  in managing their Visa programs. It must
not be duplicated, published, distributed, or disclosed, in whole or in part, to merchants, cardholders or any other person without prior written permission from  Visa.
© 2025 Visa. All Rights Reserved.

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

If you have technical questions or questions regarding a Visa service or capability, contact your Visa
representative.

Contents

Contents .................................................................................................................................................... ii

1.   Visa Payment Passkey Issuer Implementation Guide .................................................................. 1

1.1 Introduction ............................................................................................................................................. 1

2   Integration Steps ............................................................................................................................... 2

2.1

2.2

2.3

2.4

2.5

Prerequisites .................................................................................................................................... 2

Initialization .................................................................................................................................... 2

Iframe Permission Requirements ...................................................................................... 7

API Authentication ......................................................................................................................... 7

API Endpoints ................................................................................................................................. 8

2.6 Client-Side Results .................................................................................................................................. 8

3   Use Cases ............................................................................................................................................ 11

3.1 Registration/Create Passkey ..................................................................................................... 11

3.2 Passkey Lifecycle Management (Search/Update/Delete) ..................................................................... 16

3.3 Search/Delete without User Interaction ................................................................................................ 19

4 Error and Event Details .......................................................................................................................19

4.1 Event Types ........................................................................................................................................... 19

4.2 Message Types ...................................................................................................................................... 20

4.3 Error Types ............................................................................................................................................ 20

4.4 Error Codes ........................................................................................................................................... 21

5.   API Reference ....................................................................................................................................21

6   Change Log ........................................................................................................................................21

ii
Visa Confidential
Notice: This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use exclusively in managing their Visa progr ams. It must
not be duplicated, published, distributed, or disclosed, in whole or in part, to merchants, cardholders or any other person without prior written permission from  Visa.
© 2023 Visa. All Rights Reserved.

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

iii
Visa Confidential

Notice: This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use exclusively  in managing their Visa programs. It must
not be duplicated, published, distributed, or disclosed, in whole or in part, to merchants, cardholders or any other person without prior written permission from  Visa.
© 2025 Visa. All Rights Reserved.

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

1.   Visa Payment Passkey Issuer Implementation Guide

This chapter provides an overview of Visa Payment Passkey (VPP) and includes:

Introduction—Describes VPP purpose, functionality, and benefits.

1.1

Introduction

VPP enables seamless authentication of cardholders across all payment channels, including
(but not limited to) guest checkout and card-on-file. A payment passkey represents a strong
binding of a device to a Visa payment credential, introducing cardholder authentication
without adding unnecessary friction. Built using the FIDO (Fast Identity Online) standard and
leveraging Visa’s device intelligence, VPP increases confidence in payment authentication.
Using the device unlock method (facial scan, fingerprint, pattern, etc.) the cardholder
authenticates locally on the device (biometric data is never collected) and cryptographic proof
of the authentication is provided to the issuer upon completion.

The following document outlines the functionality to enable issuers to securely offer
enrollment and management of Visa Payment Passkeys directly through their own digital
channels, enhancing security and user experience while eliminating the need for separate
cardholder verification during registration.

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

2

Integration Steps

This section contains the steps necessary for integrating with Visa Payment Passkey.

2.1

Prerequisites

To ensure a seamless integration with VPP, the following prerequisites must be met:

•  The user's device must have a platform authenticator such as biometrics including face

recognition, fingerprint recognition, and/or screen lock enabled. Currently, VPP does not
provide support to roaming authenticators such as YubiKey.
•  The browser being used must have WebAuthn API support.

The above two prerequisites apply only when creating a new passkey; they are not required for
a cardholder to manage or use existing passkeys.

To access the VPP APIs, you will need to create an account and project on Visa Developer
Center (VDC). As the VPP APIs are under restricted access, you must email developer@visa.com
to request access to the VPP APIs and include the following information:

•  API project and user details
•
•  Notice that you are requesting access to the VPP APIs

Issuer BID

Your Visa representative may request additional information and inform you when the APIs will
be available for your project. Note that you will be onboarded under Visa ID & Credential
where the VPP APIs are housed. Refer to Visa Developer Quick Start Guide for more details on
getting started.

2.2

Initialization

All issuers must initiate the cardholder session by performing the Initialization step, which
verifies support for the required prerequisites. During this step, three key actions are
performed:

1.  FIDO Eligibility Check – Determines whether the device supports FIDO authentication.

2
Visa Confidential
Notice: This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use exclusively in managing their Visa progr ams. It must
not be duplicated, published, distributed, or disclosed, in whole or in part, to merchants, cardholders or any other person without prior written permission from  Visa.
© 2023 Visa. All Rights Reserved.

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

2.  Device Profiling – Collects various attributes from the device to generate a

dfp_session_id, a unique ID representing the device profiling session that is used
throughout the rest of the VPP workflow.

3.  Anonymous Session Creation – An anonymous session is created and the dfp_session_id

and other integrator details are assigned to this session.

These three actions will return a total of two separate results via postMessage events. Examples
of both can be found in Section 2.6 Client Side Results.

•  The first response returned is the Initialization Result, which includes a boolean field,

“fido_eligible,” indicating whether the device supports FIDO authentication. If “fido_eligible”
is false, the cardholder should only be permitted to manage existing passkeys as
registration attempts will not succeed. If the initialization is successful, you will receive
a server state token along with guidance to load VPP in either an iframe or popup during
the Authorization_Request step during registration.

•  The second response relates to the status of the Device Profiling attempt. If profiling is

successful, you will receive a DEVICE_DATA_CAPTURED event. If there are any issues with
profiling, you will receive a DEVICE_DATA_CAPTURE_FAILED event.

NOTE: A raw DeviceID is not returned in the device profiling event. Instead, the relevant
information including a dfp_session_id is embedded in a server state token and returned as
part of the client-side response to a successful Initialization Command. This server state token
must be included in subsequent server-side API calls. To successfully proceed to the next step
in the workflow, you need both the Initialization and Device Profiling to be successful.

3
Visa Confidential

Notice: This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use exclusively  in managing their Visa programs. It must
not be duplicated, published, distributed, or disclosed, in whole or in part, to merchants, cardholders or any other person without prior written permission from  Visa.
© 2025 Visa. All Rights Reserved.

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

NOTE: It is only expected for the Initialization step to be performed once during a single
session regardless of the number of actions requested (timeout = 900 seconds). If the timeout
limit is reached, you will need to initialize the cardholder session once again.

To complete the required implementation for Initialization, follow these steps:

•  Client creates a hidden iframe (visibility=hidden, height=0, width=0) with src set to
<base_url>/oauth2/authorization/request/hub#msg=<initialization-uri-fragment>

•  The client sends the Initalization command (Step 2 of Initialization Flow) to VPP using the URI
fragment. This value must be stringified using JSON.stringify() and then URL encoded using
encodeURIcomponent.

4
Visa Confidential
Notice: This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use exclusively in managing their Visa progr ams. It must
not be duplicated, published, distributed, or disclosed, in whole or in part, to merchants, cardholders or any other person without prior written permission from  Visa.
© 2023 Visa. All Rights Reserved.

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

Sample Initialization Command:

The placeholders in the example command will need to be updated with the correct values provided
during onboarding.

<!Doctype html>

<html>

  <head>

    <script>

        const VPP_BASE_URL= `https://sandbox.auth.visa.com`;

        const VPP_INIT_URL = `${VPP_BASE_URL}/oauth2/authorization/request/hub#msg=`;

        const INIT_COMMAND = {

            "type": "COMMAND",

            "ref": "38aa1649-100b-46d5-a0ec-2d38a34bb5c7", //this ref is used as
correlation id for the API calls made during INITIALIZATION flow.

            "ts": 1752835067477, //current time in millis

            "command": {

                "type": "INITIALIZATION",

                "data": {

                        "response_mode": "com_visa_web_message",

                        "redirect_uri": "url_where_you
want_response_back_in_redirection_flow",

            "session_context": {

                "apn": "APN_PROVIDED_DURING_ONBOARDING_IN_LOWER_CASE",

                "client_software": {

                    "top_origin": "top_origin_or merchant_origin",

                    "integrator_origin":
"fully_qualified_url_where_you_want_post_message_response",

    "settings": {

                     "capability": {

                        "eligibility": "OPTIONAL"

                     }

                 },

                    "uebas": [

                        {

                            "source": "VDI",

                            "ref": "DFP_SESSION_ID"

                        }

                    ],

5
Visa Confidential

Notice: This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use exclusively  in managing their Visa programs. It must
not be duplicated, published, distributed, or disclosed, in whole or in part, to merchants, cardholders or any other person without prior written permission from  Visa.
© 2025 Visa. All Rights Reserved.

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

                    "id": "ID_PROVIDED_DURING_ONBOARDING",

                    "version": "VERSION_PROVIDED_DURING_ONBOARDING",

                    "oauth2_version": "1.0",

                    "tenancy": {

                        "product_code": "PRODUCT_CODE_PROVIDED_DURING_ONBOARDING"

                    }

                }

            },

            "response_type": "urn:ext:oauth:response-type:server_state"

        }

    }

}

        window.addEventListener("message", (event) => {

            if (event.data.type === "RESULT") {

                if (event.data.result.command_type === "INITIALIZATION") {

                    if (event.data.result.status === "SUCCESS") {

                        // Initialization Success

                        // Check for iframe_support.binding and
iframe_support.authentication, if true the respective flows can be launched as an iframe
else it has to be pop-up.

                    } else {

                        // Initialization Failure

                    }

                }

            } else if (event.data.type === "EVENT") {

                if (event.data.event.type === "DEVICE_DATA_CAPTURED") {

                    // Device Profiling is success

                } else if (event.data.event.type === "DEVICE_DATA_CAPTURE_FAILED") {

                    // Device Profiling Failed

                }

            }

        });

  const fragment = encodeURIComponent(JSON.stringify(INIT_COMMAND));

        const url = `${VPP_INIT_URL}${fragment}`;

        document.getElementById("vpp-iframe").src = url;

    </script>

6
Visa Confidential
Notice: This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use exclusively in managing their Visa progr ams. It must
not be duplicated, published, distributed, or disclosed, in whole or in part, to merchants, cardholders or any other person without prior written permission from  Visa.
© 2023 Visa. All Rights Reserved.

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

  </head>

  <body>

      <iframe id="vpp-iframe" src="" style="visibility:hidden;" height=0
width=0></iframe>

  </body>
</html>

Following the completion of the client-side Initialization scripting, the client needs to make the SCOPE
API request.

2.3

Iframe Permission Requirements

If you intend to embed the registration flow in an iframe, you must grant the iframe—and every
ancestor frame—the permissions needed for VPP to complete its initialization and authorization
requests.

•  The integrator’s iframe (and every parent iframe) must include: allow="payment *; publickey-

credentials-get *; publickey-credentials-create *" referrerpolicy="strict-origin-when-cross-origin"

•

If you declare the iframe with a sandbox attribute, add these flags so VPP has the required access:
sandbox="allow-scripts allow-same-origin allow-forms allow-popups allow-popups-to-escape-
sandbox allow-top-navigation allow-top-navigation-by-user-activation allow-payment allow-
modals"

2.4   API Authentication

VPP APIs currently offer the following type of authentication:

•  All APIs require Two-Way SSL or X-Pay Token authentication. You can access the Credentials from

the sidebar of your Visa Developer Center (VDC) project dashboard. Refer to
https://developer.visa.com/pages/working-with-visa-apis/visa-developer-quick-start-
guide#section4 for more details.

7
Visa Confidential

Notice: This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use exclusively  in managing their Visa programs. It must
not be duplicated, published, distributed, or disclosed, in whole or in part, to merchants, cardholders or any other person without prior written permission from  Visa.
© 2025 Visa. All Rights Reserved.

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

•  Visa Payment Passkey also requires Message Level Encryption for enhanced security for message
payloads by using an asymmetric encryption technique (public-key cryptography). Refer to
https://developer.visa.com/pages/encryption_guide for more details.

2.5   API Endpoints

The following endpoints will be used across the different Use Cases. They will be referenced by the API
Description. Full details can be found in the API Reference document.

API Description

Endpoint

Create Passkey

https://api.visa.com/visaIdCredential/v1/passkeys/oauth2/authoriz
ation/request/pushed

Scope

https://api.visa.com/visaIdCredential/v1/passkeys/oauth2/authoriz
ation/request/pushed

Search for Passkeys

https://api.visa.com/visaIdCredential/v1/passkeys/payments/crede
ntials/bindings/search

Verb

POST

POST

POST

Delete Passkey /
Passkeys

Update Device
Nickname

https://api.visa.com/visaIdCredential/v1/passkeys/payments/crede
ntials/bindings/

DELETE

https://api.visa.com/visaIdCredential/v1/passkeys/payments/crede
ntials/confinements/

PUT

2.6  Client-Side Results

2.6.1  Initialization Result Data

(Step 2 of Passkey Create or Step 2.1 of Lifecycle Management Use Case Diagram)

const RESULT = {
        "type": RESULT, // "RESULT"
        "ref": crypto.randomUUID, // "<uuid>"
        "ts": Date.now(), // When this result was generated
        "result": {
            "command_type": 'INITIALIZATION', // This Result is against which command.
            "command_ref": 'This result is against which command reference ID.',
            "status": 'SUCCESS',

8
Visa Confidential
Notice: This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use exclusively in managing their Visa progr ams. It must
not be duplicated, published, distributed, or disclosed, in whole or in part, to merchants, cardholders or any other person without prior written permission from  Visa.
© 2023 Visa. All Rights Reserved.

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

            "data": {
                "iframe_support": {
                    "binding": Boolean,
                    "authentication": Boolean
                },

             "fido_eligible": Boolean

            }
        }
    }

2.6  Authorization Result Data

(Step 4.5 of Passkey Create Flow)

const RESULT = {
        "type": RESULT, // "RESULT"
        "ref": crypto.randomUUID, // "<uuid>"
        "ts": Date.now(), // When this result was generated
        "result": {
            "command_type": 'AUTHORIZATION_REQUEST', // This Result is against which

command.

            "command_ref": 'This result is against which command reference ID.',
            "status": 'SUCCESS',
            "data": {
                "tokens": [
                    {
                        "token": string,
                        "token_type": TokenType,
                        "expires_in": number,
                        "token_type_hint": TokenHintType,
                        "token_data": {
                            "state": string
                        }
                    }
                ],
                "x_via_hint": string
            }
        }
    }

9
Visa Confidential

Notice: This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use exclusively  in managing their Visa programs. It must
not be duplicated, published, distributed, or disclosed, in whole or in part, to merchants, cardholders or any other person without prior written permission from  Visa.
© 2025 Visa. All Rights Reserved.

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

2.7

Error Result

const RESULT = {
        "type": RESULT, // "RESULT"
        "ref": crypto.randomUUID, // "<uuid>"
        "ts": Date.now(), // When this result was generated
        "result": {
            "command_type": 'AUTHORIZATION_REQUEST', // This Result is against which

command.

            "command_ref": 'This result is against which command reference ID.',
            "status": 'SUCCESS',
            "data": {
                "error": ErrorCodes,
                "error_description": ErrorClassifications,
                "error_details": {
                    "error": ErrorTypes,
                    "error_description": string
                }
            }
        }
    }

2.7.2  Device Data Event

For more details on Error Codes, refer to 4 Error and Event Details.

const EVENT = {
        "type": EVENT, // "EVENT"
        "ref": string, // "<UNIQUE_GUID>"
        "ts": number, // TIME_IN_MILLIS
        "event": {
            "type": EventType,
            "data": DFP_Event_Data || null
        }
    }

10
Visa Confidential
Notice: This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use exclusively in managing their Visa progr ams. It must
not be duplicated, published, distributed, or disclosed, in whole or in part, to merchants, cardholders or any other person without prior written permission from  Visa.
© 2023 Visa. All Rights Reserved.

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

3   Use Cases

3.1

Registration/Create Passkey

11
Visa Confidential

Notice: This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use exclusively  in managing their Visa programs. It must
not be duplicated, published, distributed, or disclosed, in whole or in part, to merchants, cardholders or any other person without prior written permission from  Visa.
© 2025 Visa. All Rights Reserved.

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

Visa Payment Passkey creation via issuer website or application

1.  The cardholder authenticates into the issuer application or website (Step 1).
2.  The issuer initiates the VPP Initialization step. The Initialization Result includes a

ServerStateToken to be used in the subsequent Scope API request and an indicator of the
device’s FIDO eligibility via the boolean field “fido_eligible.” If the device is not FIDO eligible
(i.e. “fido_eligible: false”), the cardholder may still manage existing passkeys but must not
be offered the option to create a new passkey, as registration will fail (Step 1.1).

12
Visa Confidential
Notice: This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use exclusively in managing their Visa progr ams. It must
not be duplicated, published, distributed, or disclosed, in whole or in part, to merchants, cardholders or any other person without prior written permission from  Visa.
© 2023 Visa. All Rights Reserved.

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

3.  The issuer will use the ServerStateToken to call the Scope API, providing a list of payment
credentials (e.g., PANs) to define the scope of the session. To make a Scope request, the
type of the request should be set to “com_visa_pan_scope.” Once received, VPP will perform
an entitlement check to confirm that the issuer is the legitimate issuer of each credential. If
the entitlement check fails for one or more credentials, the request will be rejected. If the
check is successful, the Scope API will return an Authorization Request Object (i.e. ARO) in
the response containing an updated ServerStateToken. The ServerStateToken should be
extracted from the ARO and used in all subsequent Create, Search, Update, or Delete
requests (Steps 3 – 3.1).

4.  The issuer shall call the Search for Passkeys API to retrieve the complete list of passkeys

associated with the specified credentials. The API response includes an
“is_current_device”  flag for each passkey, indicating whether that passkey is bound to the
cardholder’s current device. If none of the returned items have “is_current_device”: true, it
indicates that no passkey exists for that card on the current device. This flag enables the
issuer to determine whether the cardholder already has a passkey for a given card–device
combination, to help the cardholder recognize the passkey, and to identify which
credential(s), if any, should trigger a prompt to create a new passkey (Step 3.2).

5.  The cardholder selects or reaches the ‘passkey screen’ within the issuer application/site or
selects an enrollment prompt within the issuer UI. The issuer will send a Create Passkey
request (Steps 3.3 - 4.2).

6.  VPP services will respond with:

•  200: Is eligible for FIDO Registration and provides a Token and url path to perform

registration and session ID.

•  Error: If not eligible or request was not formatted correct.

7.  Depending on the type of integration, the issuer should load the VPP URL on their site or
app. The cardholder will be prompted for VPP enrollment and redirected to VPP's UI.

•

If supported, the issuer should load VPP as an iframe.

o  The iframe will be a visible iframe.
o  The height of the iframe will be 269px and width will be 343px.
o  The iframe src will be <base_url>/oauth2/authorization/request/hub#msg=<authorization-

o

request-uri-fragment>
In the Authroization_Request, the response_mode should be set to
“com_visa_web_message.”

•

If unsupported, the issuer should redirect to VPP in a new popup window.

13
Visa Confidential

Notice: This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use exclusively  in managing their Visa programs. It must
not be duplicated, published, distributed, or disclosed, in whole or in part, to merchants, cardholders or any other person without prior written permission from  Visa.
© 2025 Visa. All Rights Reserved.

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

o  For the best experience, the recommended height of the popup window is 600px

and width is 500px.
o  The popup url will be <base_url><authorization-endpoint-from-

par>#msg=<authorization-request-uri-fragment>
In the Authroization_Request, the response_mode should be set to form_post.

o

8.  On the registration screen, the cardholder is asked to provide consent to enroll into VPP

and to consent to a binding of their Payment Credential & Device (Step 4.2).

9.  VPP, as a Relying Party, sends to the user’s browser a challenge and relying party info,

where the cardholder performs device authentication (with their Biometric/PIN, but this
never leaves the device*) (Steps 4.2 - 4.3).

10. Upon successful authentication, a new private-public keypair** and attestation is created***.

The new public key, credential ID and attestation is sent back to VPP, and a binding is
created (Step 4.4).

11. A success message is returned based on the response_mode and integration type (Steps 4.4

- 4.5).

12. VPP returns an auth code that the issuer can use to retrieve the attestation details linked to

the passkey. These details can serve as a reference for verifying future authentication
events. Since VPP already performs this validation, retrieving the attestation is optional
(Steps 4.4 - 4.5).

* Visa will never access, receive, or store biometric information. This is always held on the
device, stored securely in the secure element of the device in accordance with the device’s
operating system.

** Private Key: This is a cryptographic key that sits on the device or user's cloud account which
is generated when the cardholder registers for FIDO. This allows for transactions made using
Biometrics to be authenticated as it generates a signature that can be matched to the Public
Key. Public Key: This is a signature verification tool which is meaningless without further
information. In itself it cannot identify an individual but is stored with other personal
information. The Public key is used to validate the signature generated by the Private Key.

*** In case of a synced passkey, a new Public key pair and Attestation will not be created.
Instead, VPP will link the prior passkey from the other device to this device to be used.

14
Visa Confidential
Notice: This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use exclusively in managing their Visa progr ams. It must
not be duplicated, published, distributed, or disclosed, in whole or in part, to merchants, cardholders or any other person without prior written permission from  Visa.
© 2023 Visa. All Rights Reserved.

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

Sample Authorization Request to load VPP prompt:

<!Doctype html>

    <html>

        <head>

            <script>

                const VPP_BASE_URL= `https://auth.visa.com`.

                const AUTHORIZATION_REQUEST_COMMAND = {

                    "type": "COMMAND",

                    "ref": crypto.randomUUID(),

                    "ts": Date.now(),

                    "command": {

                        "type": "AUTHORIZATION_REQUEST",

                        "data": {

                            "request":
"<authorization_request_object_in_response_from_par_api>", //This is the ARO

                            "authorization_endpoint":
"/oauth2/authorization/request/hub/payment_credential_binding"

                        }

                    }

                }

                const fragment =
encodeURIComponent(JSON.stringify(AUTHORIZATION_REQUEST_COMMAND));

                const VPP_AR_URL =
`${VPP_BASE_URL}${AUTHORIZATION_REQUEST_COMMAND.command.data.authorization_request}#msg=$
{fragment}`;

                const createPasskey = () => {

                    const top1 = 120;

                    const window_name ='passkeyenrolment';

                    const width = 500;

                    const height = 600;

                    const left1 = (window.screen.width - width) / 2;

                    const window_settings =
`width=${width},height=${height},top=${top1},left=${left1},scrollbars=yes,resizable=no,st
atus=yes,location=no`;

                    window.open(`${VPP_AR_URL}`, window_name, window_settings);

                }

            </script>

        </head>

15
Visa Confidential

Notice: This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use exclusively  in managing their Visa programs. It must
not be duplicated, published, distributed, or disclosed, in whole or in part, to merchants, cardholders or any other person without prior written permission from  Visa.
© 2025 Visa. All Rights Reserved.

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

        <body>

            <button onClick=createPasskey()>Create Passkey</button>

        </body>
  </html>

3.2 Passkey Lifecycle Management (Search/Update/Delete)

Visa Payment Passkey management via issuer application or website including capabilities to
search for existing passkeys, delete passkey(s), and update device nickname.

16
Visa Confidential
Notice: This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use exclusively in managing their Visa progr ams. It must
not be duplicated, published, distributed, or disclosed, in whole or in part, to merchants, cardholders or any other person without prior written permission from  Visa.
© 2023 Visa. All Rights Reserved.

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

1.  The cardholder authenticates into the issuer application or website (Step 1 – 1.1).
2.  The issuer initiates the VPP Initialization step. The Initialization Result includes a

ServerStateToken to be used in the subsequent Scope API request and an indicator of the
device’s FIDO eligibility. If the device is not FIDO eligible, the cardholder may still manage
existing passkeys but must not be offered the option to create a new passkey, as
registration will not succeed (Step 2 – 2.1).

3.  The issuer will use the ServerStateToken to call the Scope API, providing a list of payment
credentials (e.g., PANs) to define the scope of the session. To make a Scope request, the
type should be set to “com_visa_pan_scope.” Once received, VPP will perform an
entitlement check to confirm that the issuer is the legitimate issuer of each credential. If the
entitlement check fails for one or more credentials, the request will be rejected. If the check
is successful, the Scope API will return an Authorization Request Object (i.e. ARO) in the
response containing an updated ServerStateToken. The ServerStateToken should be
extracted from the ARO and used in all subsequent Create, Search, Update, or Delete
requests (Step 2.2).

4.  When the cardholder selects or reaches the ‘passkey screen’ within the issuer application,
the issuer shall call the Search for Passkey API with the ServerStateToken to retrieve the
complete list of passkeys associated with the specified credentials. The API response

17
Visa Confidential

Notice: This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use exclusively  in managing their Visa programs. It must
not be duplicated, published, distributed, or disclosed, in whole or in part, to merchants, cardholders or any other person without prior written permission from  Visa.
© 2025 Visa. All Rights Reserved.

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

includes an “is_current_device” flag for each passkey, indicating whether that passkey is
bound to the cardholder’s current device. If none of the returned items have
“is_current_device”: true, it indicates that no passkey exists for that card on the current
device. This flag enables the issuer to determine whether the cardholder already has a
passkey for a given card–device combination, to help the cardholder recognize the passkey,
and to identify which credential(s), if any, should trigger a prompt to create a new passkey
(Step 3 – 3.1).

5.  The issuer should display all available passkeys to the cardholder to view and manage

within their UI. The cardholder should be provided the ability to delete their passkey(s) and
update the device nicknames associated with their passkeys in the issuer UI.

•  Delete: If the user chooses to delete a passkey or all passkeys for a given credential, the
issuer will make a Delete Passkey API request and include the required delete reason
code and ServerStateToken. A delete request can be used to delete either a single
passkey, or all passkeys associated with a selected credential across all devices.

o

o

If deleting a single passkey, the UUID returned in the Search for Passkey API must be
included to identify the unique passkey to be deleted.
If deleting all passkeys for the credential, the PAN should be included in the request
instead.

•  Update: If the user chooses to update the device nickname for a given passkey, the

issuer will make an Update Device Nickname API request with the updated nickname,
UUID returned in the Search for Passkey response and ServerStateToken.

6.  VPP services use the aforementioned data collected to check the database for matching
records to determine the response to the Lifecycle Management requests (i.e. delete,
update) (Step 3 – 3.1).

7.  VPP services will respond with:

•  Success:

o  A successful Delete Request will return a 204 response.
o  A successful Update request will return a 200 response.

•  Error: Confirming that an error occurred and the requested action was unsuccessful.

8.  The applicable notification based on the VPP response can be surfaced to the cardholder

within the issuer UI (i.e. your passkey was successfully deleted) (Step 3.2).

18
Visa Confidential
Notice: This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use exclusively in managing their Visa progr ams. It must
not be duplicated, published, distributed, or disclosed, in whole or in part, to merchants, cardholders or any other person without prior written permission from  Visa.
© 2023 Visa. All Rights Reserved.

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

3.3 Search/Delete without User Interaction

Sections 3.1 and 3.2 outline use cases in which the issuer engages directly with the cardholder
and can complete the initialization step to obtain a ServerStateToken. In situations where the
cardholder is not participating in the session and the issuer must manage the passkeys (i.e.
deletion) independently, the issuer should follow these instructions instead.

1.  The issuer shall first call the Scope API, providing a list of payment credentials (e.g., PANs)
to define the scope of the session. To make a Scope request, the type should be set to
“com_visa_pan_scope. The issuer must include the optional “software_statement_claimset”
object to successfully call the Scope API without a ServerStateToken or the request will fail.
2.  VPP will perform an entitlement check to confirm that the issuer is the legitimate issuer of

each credential. If the entitlement check fails for one or more credentials, the request will be
rejected. If the check is successful, the Scope API will return an ARO object in the response
containing a ServerStateToken, which must be extracted and included in all subsequent
Search and Delete requests.

3.  The issuer can proceed to make requests to both the Search and Delete APIs with the
ServerStateToken received from the Scope API and continue to follow implementation
details found in Section 3.2.

4 Error and Event Details

4.1 Event Types

S. No

Event Type

1

DEVICE_DATA_CAPTURED

2

DEVICE_DATA_CAPTURE_FAILED

Description

The Integrator SDK will receive an EVENT from
VPP SDK as a postMessage when the device
profiling is captured.

The Integrator SDK will receive an EVENT from
VPP SDK as a postMessage when the device
profiling is failed.

19
Visa Confidential

Notice: This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use exclusively  in managing their Visa programs. It must
not be duplicated, published, distributed, or disclosed, in whole or in part, to merchants, cardholders or any other person without prior written permission from  Visa.
© 2025 Visa. All Rights Reserved.

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

S. No

Event Type

3

POPUP_WINDOW_TERMINATED

4

4.   NOTFOUND_AMR_VALUES

4.2 Message Types

Description

The Integrator SDK will receive an EVENT from
VPP SDK as a postMessage when the Popup
window is terminated.

During registration, if amr values are not
present

S. No  Message Type

Description

1

2

3

EVENT

 These are triggered from VPP Iframe or Popup to parent or window
opener based on the context from where they are triggered.

COMMAND

These are sent by the integrator to VPP as URI fragment and contains
info regarding operation VPP must do

 RESULT

For each command VPP returns a result with success or failure status
and a token for the B2B call.

4.3 Error Types

S.
No

Error Types

Description

1

USER_ABORTED

User has aborted the flow.

2

3

4

5

WEBAUTHN_NOT_SUPPORTED

Web AuthN is not supported on this device.

INVALID_REQUEST

 Request is Invalid

WEBAUTHN_NOT_ALLOWED_ERROR

User cancelled biometric prompt

USER_ABORTED

User clicked on skip or verify another way

20
Visa Confidential
Notice: This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use exclusively in managing their Visa progr ams. It must
not be duplicated, published, distributed, or disclosed, in whole or in part, to merchants, cardholders or any other person without prior written permission from  Visa.
© 2023 Visa. All Rights Reserved.

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

6

ERR_BAD_REQUEST

Invalid command, some field is either missing or
invalid

4.4 Error Codes

S. No

Error Codes

Error Classifications

Description

1

400

BAD_REQUEST

2

401

UNAUTHORIZED

3

500

INTERNAL_SERVER_ERROR

The server cannot or will not
process the request due to an
apparent client error (e.g.,
malformed request syntax, size
too large, invalid request
message framing, or deceptive
request routing).

The user does not have valid
authentication credentials for
the target resource.

Internal Server Error, Ref Error
descriptions and details for
more information.

5.   API Reference

For API Specifications, please reference separate API documentation.

6   Change Log

Version  Description

Date

0.1

Initial Draft

07 Mar 2025

21
Visa Confidential

Notice: This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use exclusively  in managing their Visa programs. It must
not be duplicated, published, distributed, or disclosed, in whole or in part, to merchants, cardholders or any other person without prior written permission from  Visa.
© 2025 Visa. All Rights Reserved.

Visa Payment Passkey

Visa Payment Passkey Issuer Implementation Guide

1.0

External Version  XXX

22
Visa Confidential
Notice: This information is proprietary and CONFIDENTIAL to Visa. It is distributed to Visa participants for use exclusively in managing their Visa progr ams. It must
not be duplicated, published, distributed, or disclosed, in whole or in part, to merchants, cardholders or any other person without prior written permission from  Visa.
© 2023 Visa. All Rights Reserved.


