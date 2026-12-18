**Call with Jaskeerat singh Kalra-20261217\_144220-Meeting Recording**

December 17, 2026, 9:12AM

25m 23s

![](data:image/png;base64...) **Akhil Sukumaran** started transcription

![](data:image/png;base64...) **Jaskeerat singh Kalra** 0:04
Your voice is breaking.

![](data:image/png;base64...) **Akhil Sukumaran** 0:06
We're checking if the passkey registration like passkey is enabled for this bit, correct? The registration and processing is enabled.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 0:11
Huh, first check, first check is that we are checking if fast keys like enabled, like the feature flag or the feature is enabled for the fast key or not on this bin.

![](data:image/png;base64...) **Akhil Sukumaran** 0:20
Mm.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 0:23
Okay, if that is enabled, what we do now, we have to decide whether we have to go for registration or repeated journey. So we capture, as the first step in the CREC, we capture the user device information and whether the web author is available on.

![](data:image/png;base64...) **Akhil Sukumaran** 0:24
Okay.
Mhm.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 0:44
or not on that user device.

![](data:image/png;base64...) **Akhil Sukumaran** 0:46
Okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 0:48
Okay, so once we have that, then we make an API call. In Mastercard, we call the lookup API. In our issuer passkey, we call the tried entity token API.

![](data:image/png;base64...) **Akhil Sukumaran** 0:49
Mmh.
Okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 1:03
Okay, so what this API is written is that whether the passkey is already created.

![](data:image/png;base64...) **Akhil Sukumaran** 1:04
Mhm.
The identities, which are which, which API, identities, token API.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 1:11
The identity get get token API.

![](data:image/png;base64...) **Akhil Sukumaran** 1:14
Okay.
Okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 1:18
what these APIs return in the response is, whether the passkey is registered or not for this particular card and device information.

![](data:image/png;base64...) **Akhil Sukumaran** 1:18
Take care of that.
Mm.
Huh.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 1:28
and they return a registration URL or authentication URL. Let's say URL something that we have to redirect to.

![](data:image/png;base64...) **Akhil Sukumaran** 1:28
Yeah.
Oh.
Ahh.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 1:36
OK.

![](data:image/png;base64...) **Akhil Sukumaran** 1:36
Okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 1:38
So if it is not registered, like we get a false response boolean flag that passkey is not registered on either MasterCard or Tri identities end. Then we show the OTP page with the passkey consent checkbox.

![](data:image/png;base64...) **Akhil Sukumaran** 1:50
OK.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 1:56
Once the user checks on that checkbox and clicks on submit after OTP verification.

![](data:image/png;base64...) **Akhil Sukumaran** 1:56
Okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 2:04
Now we redirect to a second ACS page.

![](data:image/png;base64...) **Akhil Sukumaran** 2:07
Okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 2:08
What the second ACS page does is now it makes a call to the URL where you have to go for biometric authentication.

![](data:image/png;base64...) **Akhil Sukumaran** 2:13
All right.
Okay, got it.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 2:18
So, in case of Mastercard, we embed the Mastercard's URL in our iframe.

![](data:image/png;base64...) **Akhil Sukumaran** 2:24
Hi.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 2:24
and redirect the user to that MasterCard domain.

![](data:image/png;base64...) **Akhil Sukumaran** 2:27
Okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 2:28
It's not a full tree direction, it's just iframe embedding master. It's now the control goes to Mastercard. So Mastercard opens, Mastercard does some check at their end, and then it opens a biometric prompt.

![](data:image/png;base64...) **Akhil Sukumaran** 2:30
Oh.
Okay.
Yeah.
And.
Okay. Okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 2:44
OK, in case of webmobaskey, again, we whatever the registration URL we had got in the first API response, we call that API from user's browser.

![](data:image/png;base64...) **Akhil Sukumaran** 2:57
OKOK.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 2:59
Yes, we call that API from user's browser and bases on the challenge that is received from the API, we then invoke the WebAuthn APIs to open the biometric prompt.

![](data:image/png;base64...) **Akhil Sukumaran** 3:02
Huh?
Okay, well how does this work? The last part I didn't understand. So you are not, you are not in the MasterCard case, there's an iframe where you are essentially opening that MasterCard URL. Here you said we are, we open the registration, we call it from the user's browser itself.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 3:18
Yes.
Yes.
Ha, here, so here the set of set of APIs are such that for registration you have a begin registration and a finish registration API. OK, so first API that you call is a begin registration API.

![](data:image/png;base64...) **Akhil Sukumaran** 3:33
Okay.
Okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 3:38
Post which the tried entity back end returns a challenge response. It's a random 32 byte encoded response with the return. So it's Yubico. We use Yubico for server authentication in tried entity for pass keys. Yubico is a library associated with WebAuthn.

![](data:image/png;base64...) **Akhil Sukumaran** 3:42
Huh?
Ah.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 3:58
OK, so it returns, it generates a challenge and returns it back to the browser, and what browser does is now, based on this challenge and the public key options, it opens webauthn.createcredential, which is the library used to open a biometric prompt.

![](data:image/png;base64...) **Akhil Sukumaran** 3:58
Okay.
Huh?
Mm.
Okay.
The key browser opens, opens web authors, which are create user relation.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 4:22
I bought and create credential.

![](data:image/png;base64...) **Akhil Sukumaran** 4:25
OK, OK, and then the passkey that registration thing called.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 4:28
So...
Yes, now user gives the biometric. What Mastercard does, Mastercard validates it at their end and then they give us a call back.

![](data:image/png;base64...) **Akhil Sukumaran** 4:31
Yeah.
What?
Okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 4:40
It, they redirect it back to the user, they redirect the user back to the ACS page and give us a call back of the authentication result that we validated at the end. In case of remote passkey, again, we do a second call which is finished registration after user gives biometric.

![](data:image/png;base64...) **Akhil Sukumaran** 4:40
Okay. Yeah.
Ah.
Yeah.
Okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 4:58
So that we have to verify the credential now and the challenge whatever user has given the biometric against that challenge that was created earlier, right? So the server-side validation happens at tried entity in all these cases.

![](data:image/png;base64...) **Akhil Sukumaran** 5:07
Huh, OK, OK, OK.
Ohh, okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 5:15
Once we get a success response.

![](data:image/png;base64...) **Akhil Sukumaran** 5:15
Verify the registration and the challenge. This is done in tight entity. OK, these are all server calls too, right? So, what is server calls?

![](data:image/png;base64...) **Jaskeerat singh Kalra** 5:18
Yes.
Yes.
Not server to server. The first, like the first call get token API call is server to server. The second calls which are for registration are from users browser to try identity, not ACS backend.

![](data:image/png;base64...) **Akhil Sukumaran** 5:26
Huh?
Huh?
Okay, okay, browser calls, I want, not that service, okay, got it, got it, okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 5:42
It's A cross-origin, cross-origin call from ACS domain to the identity backend.
Okay, so once this validation of credential and everything is done, tried entity sends us a encrypted response, AW encrypted response.

![](data:image/png;base64...) **Akhil Sukumaran** 6:02
OKOK.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 6:03
which we validate at ACS end and verify whether the passkey was success or not.
Same for Mastercard, we validate their response that we receive in the callback. We validate it and mark the passkey success or not. And update in ACS in ACS DB also.

![](data:image/png;base64...) **Akhil Sukumaran** 6:17
Okay.
Okay, in the ACSDP, what do we store? Like, for a card number, we store that passkey is being created on this device. Like, where are the device details?

![](data:image/png;base64...) **Jaskeerat singh Kalra** 6:27
We sold the card number, the device ID, and the credential ID or the binding ID.

![](data:image/png;base64...) **Akhil Sukumaran** 6:33
Id.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 6:34
And time stamps.

![](data:image/png;base64...) **Akhil Sukumaran** 6:36
Device ID card number, device ID, then credential ID, or binding ID. OK, OK, so this device ID is what we're getting from identity itself in the first call, and that we have.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 6:41
Yes, credential ID or binding ID and type stance.
This device ID is what we generate at ACS end when we do a loader script.

![](data:image/png;base64...) **Akhil Sukumaran** 6:56
What it does? OK, right, that's when that's the context.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 6:58
In case of Vimo, we only generate the device ID, which is a unique identification given to a browser or a device. So for Chrome, it will be a different device ID. For Edge, it will be a different device ID. For different device, different device ID.

![](data:image/png;base64...) **Akhil Sukumaran** 7:02
Do you think the customer configuration data share will happen now? OK, this is captured when we when we're loading the ACS page, right?

![](data:image/png;base64...) **Jaskeerat singh Kalra** 7:14
Yes, during the first CREC.

![](data:image/png;base64...) **Akhil Sukumaran** 7:17
And for Mastercard, they will, they will do it.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 7:20
Mastercard, they only need the user agent information, which we again capture it in the loader screen and send it to the lookup API of Mastercard.

![](data:image/png;base64...) **Akhil Sukumaran** 7:27
Got it, so device ID only gets populated in the case of issue ID, I mean, with more pass key, right? The binding ID comes in Mastercard, or does device ID get populated in boom?

![](data:image/png;base64...) **Jaskeerat singh Kalra** 7:35
Yes.
So binding ID, I think device ID in case of Mastercard, we only populate the user agent. In case of Vibmo Paski, we populate the device ID. And binding ID comes in case of Mastercard, credential ID we get in case of Vibmo Paski.

![](data:image/png;base64...) **Akhil Sukumaran** 7:41
Ohh.
Ohh.
You know, OK, OK, like this.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 7:54
I mean, these are analogous fields, analogous fields, if you can say so.

![](data:image/png;base64...) **Akhil Sukumaran** 8:00
OK, and binding ID, there's one more call to generate the binding ID on the more API policy.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 8:05
Oh, sorry. In Mastercard case, there is one more call. After we verify the callback response, we have to call the binding API of Mastercard to tell them that we have validated the response. Now you can create a binding at your end.

![](data:image/png;base64...) **Akhil Sukumaran** 8:06
Okay.
Okay, okay.
Did you?
Okay, got it.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 8:20
So there's one additional call in case of Mastercard. There's no such call in case of Bib Mobasi.

![](data:image/png;base64...) **Akhil Sukumaran** 8:23
Ah.
And to to mention the okay, mention we have verified and that they can create the browser. Okay, binding ID is going to be same for the browser. Okay, got it. In that case, we're not passing the user agent here, right? User agent is just initially passed.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 8:37
Yes.

![](data:image/png;base64...) **Akhil Sukumaran** 8:43
During the lookup API.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 8:44
Haha, it's only initially passed.

![](data:image/png;base64...) **Akhil Sukumaran** 8:46
Okay, this is now in a repeat.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 8:49
OK, clear with the registration.
Ha, so in the repeat what happens again the C-REC comes to us.

![](data:image/png;base64...) **Akhil Sukumaran** 8:56
Hey, uh.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 8:56
Again, we capture the user agent and the device ID.

![](data:image/png;base64...) **Akhil Sukumaran** 9:00
Correct.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 9:00
Respectively, in case of Mastercard and Vimbo Passkey, again, we call the lookup API and get token API respectively.

![](data:image/png;base64...) **Akhil Sukumaran** 9:03
Thank you.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 9:09
Okay, this step is the same. After that, in the response, we receive pass keys created or sorry, pass keys available, pass keys registered.

![](data:image/png;base64...) **Akhil Sukumaran** 9:11
Play.
That will be.
Okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 9:18
Okay, so now in this case we skip the OTP page and we directly move to a ACS page where we have to redirect the user to the MasterCard URL or call the Tridentity API.

![](data:image/png;base64...) **Akhil Sukumaran** 9:30
Okay, move to ACS page where user is redirected to MCURL or we call the identity API.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 9:40
Here also the two APIs come into play, begin authentication, finish authentication.

![](data:image/png;base64...) **Akhil Sukumaran** 9:46
Okay, so you guys, we can add and finish off. Okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 9:52
So in Mastercard case, again, we open the like Mastercard takes control, opens the biometric prompt. User gives biometric, Mastercard gives us a callback.

![](data:image/png;base64...) **Akhil Sukumaran** 10:00
Absolutely.
OK, that gives.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 10:05
We validate the call back, pass the mark the passkey success.

![](data:image/png;base64...) **Akhil Sukumaran** 10:10
And I click and see passes to us, we validate the result, right? The result.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 10:18
Yes, if there is anything where we don't get the passkey success, in that case, we fall back to OTP.

![](data:image/png;base64...) **Akhil Sukumaran** 10:19
No.
Got it, OK. Call back to D.P. That's the question, OK, and an issue.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 10:32
So these cases can include a pass key authentication failure during web authent or user canceling the biometric voluntarily or user staying idle on the web authent prompt doing nothing. So we time out that thing and we fall back to OTP.

![](data:image/png;base64...) **Akhil Sukumaran** 10:49
User idle, user cancel, and what is the last one? Biometric field.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 10:53
Any error in the biometric failure, huh? Yes.

![](data:image/png;base64...) **Akhil Sukumaran** 10:57
Okay, fine. Got it.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 10:58
So, in the key, what happens again? We do a begin authentication call, try identity back end generates a challenge, gives back to ACS domain, ACS domain calls webauth.getcredential now to fetch the existing credential that is there.

![](data:image/png;base64...) **Akhil Sukumaran** 11:06
Okay.
Yes, ACS, ACS calls, which one?

![](data:image/png;base64...) **Jaskeerat singh Kalra** 11:19
Web authent dot get credential.

![](data:image/png;base64...) **Akhil Sukumaran** 11:22
I bought 10 dot get credential. OK, and the other one, what was the name? I'm just trying to...

![](data:image/png;base64...) **Jaskeerat singh Kalra** 11:25
Yes, earlier it was create, earlier it was create credential, now it is get credential.

![](data:image/png;base64...) **Akhil Sukumaran** 11:30
OKOK, got it. OK.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 11:32
Yes, so if the passkey is found on user's device, a web auth and opens a biometric prompt. User gives biometric, then we call the finish authentication API, try identity back and validates the challenge, and creates A credential ID at their end, and then gives a response back to ACS.

![](data:image/png;base64...) **Akhil Sukumaran** 11:39
Ahh.
It's done.
Three.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 11:51
We decrypted, we validate it.

![](data:image/png;base64...) **Akhil Sukumaran** 11:51
One sec, I'll take it just that was a bit too much. If passkey is from web often prompt is given, user validate and result comes to identity.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 12:01
This tried entity backend validates the challenge.

![](data:image/png;base64...) **Akhil Sukumaran** 12:02
Is given.
Performs result result goes to PDY.
They validate, they validate, and generator.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 12:17
and generate A credential ID.

![](data:image/png;base64...) **Akhil Sukumaran** 12:20
Okay. Okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 12:21
Or map, you can say map map or persist the credential ID.

![](data:image/png;base64...) **Akhil Sukumaran** 12:26
Okay, okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 12:28
And then they give a response back to ACS, encrypted response back to ACS.

![](data:image/png;base64...) **Akhil Sukumaran** 12:32
Yeah.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 12:35
ACS validates the response.

![](data:image/png;base64...) **Akhil Sukumaran** 12:35
Okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 12:39
marks the passkey success or fallback to OTP in case of any failures.

![](data:image/png;base64...) **Akhil Sukumaran** 12:43
OK, got it, but here there is no redirection.
It's all within the same, where it's all within the same AC space this is happening, right?

![](data:image/png;base64...) **Jaskeerat singh Kalra** 12:47
Uh, the direction.
Yes, yes, yes, yes.

![](data:image/png;base64...) **Akhil Sukumaran** 12:55
OK, same ACS page, same failure case, right?

![](data:image/png;base64...) **Jaskeerat singh Kalra** 13:02
Haha, same for your guesses.

![](data:image/png;base64...) **Akhil Sukumaran** 13:04
Okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 13:07
So now what you can also add one more point is key in case of fallback to OTP cases in the recurring journey.

![](data:image/png;base64...) **Akhil Sukumaran** 13:14
Hmm.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 13:15
There can be two things that we can offer. Either we can offer the deregistration consent to the user in case of Vimopaski, or we can offer re-registration, like again, re-register on the same session on the same transaction in both the cases in Mastercard and Vimopaski.

![](data:image/png;base64...) **Akhil Sukumaran** 13:23
Uh-huh.
Ohh, OK, but how do we know which one to offer?

![](data:image/png;base64...) **Jaskeerat singh Kalra** 13:38
So it's a configurable, it's a configurable thing. We can decide whether the particular error, I mean, see again, the limitation here is with WebAuthn is we don't know whether the error was due to passkey not available or whether the user has cancelled the biometric prompt. The WebAuthn returns a single error only, not allowed error.

![](data:image/png;base64...) **Akhil Sukumaran** 13:38
Do we know if...
Yeah, but, yeah, I think, yeah.
Okay.
But.
Okay.
All right, so we got all together.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 13:59
something like that. So I we it's our choice now if we have we have to decide whether to offer deregistration in this case and then in subsequent transaction we should offer a registration or in the same transaction we have to offer registration. It's our choice. It's a product choice that we have to make.

![](data:image/png;base64...) **Akhil Sukumaran** 14:05
I think I can, I can, I can.
Ahh.
OK, what are we are we deciding today or?

![](data:image/png;base64...) **Jaskeerat singh Kalra** 14:21
As of today in Mastercard case, we offer the re-registration every time.
In such failure cases.

![](data:image/png;base64...) **Akhil Sukumaran** 14:30
Okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 14:31
And in Vimo Parsky, as of now, what is implemented is we offer deregistration.

![](data:image/png;base64...) **Akhil Sukumaran** 14:37
Okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 14:38
And then, in subsequent transaction, we have to offer re-registration, but again, I think Shubham has already created one ticket where we should offer re-registration, like to be same to stay consistent, yes, in the same transaction, offer re-registration.

![](data:image/png;base64...) **Akhil Sukumaran** 14:46
Okay, continues.
Okay, so we want to offer the registration, we'll only keep offering the registration in all cases, right?

![](data:image/png;base64...) **Jaskeerat singh Kalra** 14:57
Yes, yes.

![](data:image/png;base64...) **Akhil Sukumaran** 15:00
Okay.
One second, Jaskira, on this right, on the passkey deregistration, do we have the deregistration API right now, like functioning or only in the OTP case is allowed?

![](data:image/png;base64...) **Jaskeerat singh Kalra** 15:11
Yes.

![](data:image/png;base64...) **Akhil Sukumaran** 15:13
The registration API, like, for example, if I want to, I think we have a dashboard right from where we can be register a fastly.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 15:18
We do have a deregistration API from dashboard we can deregister or from the transaction journey also you can deregister.

![](data:image/png;base64...) **Akhil Sukumaran** 15:26
Uh, currently, currently, but we don't have an API exposed that banks can use, right?

![](data:image/png;base64...) **Jaskeerat singh Kalra** 15:35
At bank send, it's not there yet, but bank can integrate it. I mean, we can give them the API.

![](data:image/png;base64...) **Akhil Sukumaran** 15:37
I guess from...
Okay, and does the deregistration deregister across all devices for the car or specific?

![](data:image/png;base64...) **Jaskeerat singh Kalra** 15:46
As of now, it occurs on all devices if you provide a card number, but it's a coming up feature where you can pass the specific device ID also, and then we can deregister only that device.

![](data:image/png;base64...) **Akhil Sukumaran** 15:54
Ohh.
Ohh.
And this is for both Mastercard and Cure.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 16:02
No, this is only for for Mastercard, we they they haven't given us a deregistration API.

![](data:image/png;base64...) **Akhil Sukumaran** 16:10
Just a second, the registration is only on.
Okay, got it. Okay, this should be good for the stick for Mastercard and issuer. I think I've got it. I'll have a review this once again to make sure I've crossed it. Okay, Visa.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 16:30
No.
For visa, okay, I'll tell you what I know, but if you might want to confirm with Hari also. So in visa, what happens is the consent visa takes on the merchant page.

![](data:image/png;base64...) **Akhil Sukumaran** 16:38
Huh.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 16:44
For the passkey registration, and then in the AREC, in the AREC, they pass us a message extension.

![](data:image/png;base64...) **Akhil Sukumaran** 16:45
Okay, okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 16:52
indicating what kind of flow they want.

![](data:image/png;base64...) **Akhil Sukumaran** 16:52
Yeah.
Okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 16:57
So there are I think 4 kind of cases. One is attestation, one is assertion.

![](data:image/png;base64...) **Akhil Sukumaran** 16:58
Okay.
All right.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 17:05
One is information and other is deletion. So what attestation mean is the registration.

![](data:image/png;base64...) **Akhil Sukumaran** 17:07
Playing.
Ah.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 17:11
Assertion means is authentication.

![](data:image/png;base64...) **Akhil Sukumaran** 17:14
Uh...

![](data:image/png;base64...) **Jaskeerat singh Kalra** 17:14
Information, I don't know if what it is. Deletion is deletion.

![](data:image/png;base64...) **Akhil Sukumaran** 17:17
Calling Sivaraman.
OK, got it for deletion, right? Configuration and deletion. OK, correct. OK.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 17:22
Yes, so all this information comes in the AREC message extension.
So what happens once we get an attestation request?

![](data:image/png;base64...) **Akhil Sukumaran** 17:31
Is that a thing?
Mm.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 17:35
We show the OTP page to the user, user completes the OTP, and then subsequently Visa gives us a NPA call, NPA payment request, with the specific credential IDs in the AREC packet itself.

![](data:image/png;base64...) **Akhil Sukumaran** 17:37
Is it?
I think.
Okay, so, request with the specific request fields, okay?

![](data:image/png;base64...) **Jaskeerat singh Kalra** 17:59
Yes.
So here 2 transactions are involved only for registration. One is a normal transaction where you give the OTP, then is a subsequent NPA transaction from Visa, after which we mark the registration at our end.

![](data:image/png;base64...) **Akhil Sukumaran** 18:05
Ahh.
Okay, so then in the NPA transaction, what happens? Like, is there something that happens in between? Where does the registration actually happen for the user?

![](data:image/png;base64...) **Jaskeerat singh Kalra** 18:19
Hi.
So, what happens is we don't do anything at our end in this case. We only consume the information what Visa gives us. So, user gives the biometric at the merchant page only, which Visa coordinates.

![](data:image/png;base64...) **Akhil Sukumaran** 18:28
Ohh.
Okay.
Yeah, please.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 18:38
And Visa tells us in the NPA that this is a registration request with this particular device, card and credential ID.

![](data:image/png;base64...) **Akhil Sukumaran** 18:45
Okay. Okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 18:47
Add to populate in IEB.

![](data:image/png;base64...) **Akhil Sukumaran** 18:50
What were the details that they gave? Card.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 18:53
Card device details and the credential IDs.

![](data:image/png;base64...) **Akhil Sukumaran** 18:56
Okay.
Okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 19:01
So, after that, once we purchased in RDB, we mark the registration complete, and in the subsequent transaction, we that gives us a assertion.

![](data:image/png;base64...) **Akhil Sukumaran** 19:08
But I mean, that's good.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 19:11
Request in the ERIC.

![](data:image/png;base64...) **Akhil Sukumaran** 19:14
Yeah.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 19:15
In this assertion request, they send us the again the card device information and credential IDs. We have to match whether it's the same credential information that was during the registration. If that matches, then we mark the passkey as success in a fictionless flow.

![](data:image/png;base64...) **Akhil Sukumaran** 19:15
Okay.
So, this is, is, is.
Ohh.
I do that.
Actually, mark the key as success by returning.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 19:39
Ask your authentication, we mark a success in a frictionless flow by matching the credentials that are there in our DB with what is coming in the during assertion call.

![](data:image/png;base64...) **Akhil Sukumaran** 19:47
Okay.
Okay, okay, okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 20:05
Yes.

![](data:image/png;base64...) **Akhil Sukumaran** 20:05
Remaining whether what it is.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 20:07
No, no.

![](data:image/png;base64...) **Akhil Sukumaran** 20:09
Okay, okay, got it.
Okay, and information, any other information relation?

![](data:image/png;base64...) **Jaskeerat singh Kalra** 20:16
I think information is only just for indicating purposes. I don't know if it falls in the in which thing it falls, but there is something that comes in information. Deletion is a deletion request only that you have to mark the bus key as deregistered.

![](data:image/png;base64...) **Akhil Sukumaran** 20:17
Just the coffee.
Yeah, we can see about the donuts, okay, ohh, on our listing page.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 20:35
Yes.
I will give you, I think you already have some document for VPP.

![](data:image/png;base64...) **Akhil Sukumaran** 20:38
Ohh.
Let me just check. I have a couple of things. The data mapping card specific, my ACS print, first key, Visa.
VPP, I have a couple, yeah, implementation guide is there, because payment is sure implementation pass, passkey sure implementation guide.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 21:01
I think you will get the details. You'll get this details there. There is a technical design specification also. I'll share that also if you don't have.

![](data:image/png;base64...) **Akhil Sukumaran** 21:10
Ahh.
Yeah, I'm just thinking there's one that is PSC flow. I'm trying to figure out what challenges that Abhishek has been resolved here, and what will happen if you start working with me?

![](data:image/png;base64...) **Jaskeerat singh Kalra** 21:20
Actually, the major challenge was that only because, see, what you are doing is we are taking the consent on one device where the user is doing the transaction, but then we are registering the passkey in the issuer SDK where the mobile is there.

![](data:image/png;base64...) **Akhil Sukumaran** 21:29
Got it.
Correct.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 21:36
Right, so user will be able to use the passkey only on that mobile device.

![](data:image/png;base64...) **Akhil Sukumaran** 21:38
Mm.
Correct.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 21:42
If user tries to do a transaction again in their browser or Mac or Windows, whatever it is, again, they'll be prompted for the same thing. They'll not be able to use that pass keynote. So again, and you know the challenges with the sure SDK that were there. So I think that was the major concern for Abhishek that it will not be any adoption.

![](data:image/png;base64...) **Akhil Sukumaran** 21:48
Got it, it will fail.
This is.
Thank you.
Oh.
What's the challenges with issuer is taking? Like, what challenges are there with issuer is taking?

![](data:image/png;base64...) **Jaskeerat singh Kalra** 22:01
There was no adoption as such. There was no adoption as such and the Sr. was also very low.

![](data:image/png;base64...) **Akhil Sukumaran** 22:04
How I like got it?
Okay.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 22:09
So I think fundamentally what Abhishek was pointing out that it does not solve any use case for us.

![](data:image/png;base64...) **Akhil Sukumaran** 22:10
Okay, got it.
Yeah.
No, I agree. It doesn't solve much. It only enables registration on a single device, essentially, right? That's it.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 22:27
Yes.

![](data:image/png;base64...) **Akhil Sukumaran** 22:29
The only thing, the only use case it does solve for us is that we are able to identify which user is registering on the device because the user is authenticated in the issuer SDK in a very common file. So the question of whether it's just a card holder doing it or not is answered.
With the sure SDK, but that is the major solve.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 22:46
Ha ha ha, correct. The registration request for passkey is coming from Issuer SDK, but again, it it will the passkey will not be able to work on other devices where the user is actually doing the transaction.

![](data:image/png;base64...) **Akhil Sukumaran** 22:58
Correct.
Correct, correct, correct, yes. And then again, you will end up showing the registration flow and they'll come back and then they will. In these cases, we'll have to just check for a card number, is a passkey registered or not. And then based on basis that, instead of the device ID itself, we'll have to check for showing the consent, whether we should register or not.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 23:07
Yes.
But that's a very fundamental thing of a solution, no? For us also, for MasterCard also, device ID or device identifier is a very fundamental thing. So I don't think so. Yeah.

![](data:image/png;base64...) **Akhil Sukumaran** 23:22
Uh-huh.
Yeah, but now here we'll have to discard that. Yeah, we'll have to disregard that and just check his passkey registered or not and then decide what to do next.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 23:35
Correct.

![](data:image/png;base64...) **Akhil Sukumaran** 23:36
That's how the flow will look like. Okay, I just wanted this understanding Jessica once so that I am also glad not had the chance to go through these documents in detail. But I think with the information you've given me, and I've recorded this session also, I hope you don't mind, so that I can just get the transcript out of this in case I've missed something. So I'll just go through this once again and...

![](data:image/png;base64...) **Jaskeerat singh Kalra** 23:52
Sure.
Yeah, yeah.

![](data:image/png;base64...) **Akhil Sukumaran** 23:56
I'll see what's there. Cool. Thanks, Jessica. Thank you so much. I, since you already have been working on the passkey piece, right? There was one point I wanted to just ask regarding one.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 23:57
Okay.

![](data:image/png;base64...) **Akhil Sukumaran** 24:10
I'm glad I put that.
One ticket was there that was part of the release notes, I thought it knew it since I have it here, plus PCCB 3399.
In-house pass key to audit fix.
You know what that was regarding?

![](data:image/png;base64...) **Jaskeerat singh Kalra** 24:35
Chaha, I think it was when you do it from the dashboard, sorry, from our admin portal, there was some audit entry which was missing, but I think that's fixed already.

![](data:image/png;base64...) **Akhil Sukumaran** 24:39
Thank you.
Ohh.
I was just linking to the overall ticket, so I wasn't sure what was getting resolved here. That's why I just wanted to check.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 24:51
Ha, so it was only the card audit or the user admin audit that we are maintaining, that who has deregister the passkey, who has attempted to deregister the passkey.

![](data:image/png;base64...) **Akhil Sukumaran** 25:02
Okay, that was the only thing that is there, right?

![](data:image/png;base64...) **Jaskeerat singh Kalra** 25:02
It's already part of 3.25, yes, yes.

![](data:image/png;base64...) **Akhil Sukumaran** 25:05
But it's just an audit fix that's there. It's not like we've introduced a new deregist functionality altogether. It's just that we fixed the audit to confirm who has performed the deregistration. Okay. I just want to check that also. Cool. Thanks, Jessica. Thank you.

![](data:image/png;base64...) **Jaskeerat singh Kalra** 25:11
No, no.
Right, got it.
Yeah.
Okay, thank.

![](data:image/png;base64...) **Akhil Sukumaran** stopped transcription
