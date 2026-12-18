**SBIC Passkey Scope Discussion-20261204\_140605-Meeting Recording**

4 December 2026, 08:36am

39m 57s

![](data:image/png;base64...) **Ananya Poit** started transcription

![](data:image/png;base64...) **Dinesh K N** 0:03
You.

![](data:image/png;base64...) **Anand Khanna** 0:03
And we need to go back to them with the detailed solutioning, open questions, what has to be done, right? And then accordingly, we'll see for internal nuances how we want to bring it up, right? This will become critical from next week because this is kind of a higher priority for them, right? Scope of work is that they want to integrate all the three pass keys.

![](data:image/png;base64...) **Dinesh K N** 0:09
Thank you.
Inside.
No, no, no.

![](data:image/png;base64...) **Anand Khanna** 0:23
right, wherein they want the Visa passkey also, MasterCard passkey, and the Rupay passkey, which is the Vibmo in-house passkey, to be integrated inside the SBI card application. That means that whenever a customer is doing transaction, the passkey will always be generated in the device where the SBI card app resides.
Right, and the initiation point for generation of passkey will always be via SBI card app. That means all the other passkey flow scope wherein the customer can generate a passkey in line of transaction are not in scope for SBI.

![](data:image/png;base64...) **Dinesh K N** 0:53
We have a...
1.
Ohh, Anand, one clarification as I...

![](data:image/png;base64...) **Anand Khanna** 1:02
What they have requested for, right? Yeah, Dinesh, please.

![](data:image/png;base64...) **Dinesh K N** 1:07
See why their first thing is why they are going for pass keys in a mobile app because already they have the issuer SDK integrated right? They can go with that itself actually. Why they want pass keys in that journey? That is first question.

![](data:image/png;base64...) **Anand Khanna** 1:24
Yeah.

![](data:image/png;base64...) **Dinesh K N** 1:25
Second thing is, if they are going to use the other device to register for pass keys, then that device will be used for recurring also, not the primary device which is used for initiative of the transaction, correct?

![](data:image/png;base64...) **Anand Khanna** 1:43
Correct. Correct.

![](data:image/png;base64...) **Dinesh K N** 1:45
Okay, why what is the reason they're going?

![](data:image/png;base64...) **Anand Khanna** 1:47
Yeah, so two points here, Dinesh, for the query to your first point, since in passkey you don't know the user, you just know the device, right? To address that problem, because their risk is not very comfortable with this kind of a solution, they kind of kind of...

![](data:image/png;base64...) **Dinesh K N** 1:55
Mmh.
Yeah.

![](data:image/png;base64...) **Anand Khanna** 2:06
rejected the passkey solution from day one, right? But now since, again guys, the simple motive is they're getting incentive from Visa, they're getting incentive from MasterCard to take the solution up, right? Hence they are, they want to go with it, but the reason they want to put it via the SBI card app because the app is device and SIM minded, right?

![](data:image/png;base64...) **Dinesh K N** 2:15
Okay, okay.
Okay.
No problem.

![](data:image/png;base64...) **Anand Khanna** 2:25
So they know who the user is, at least when the customer logs into the SBI card app, right? We have already shared the two approaches. We even tried to address a flow wherein we were able to support multiple flows, multiple devices also, ensuring the consent is taken from SBI card app. They are not okay with that, right?

![](data:image/png;base64...) **Dinesh K N** 2:31
Mm.

![](data:image/png;base64...) **Anand Khanna** 2:44
Hence, they want that it's okay. The passkey will always be restricted to one device, but that is how they want to go about it, right? I'll just complete Shubham. Secondly, yes, we are on the same page. Since our issued SDK is already inside the SBI card app, we have also proposed the same thing that...

![](data:image/png;base64...) **Dinesh K N** 2:44
Okay.
Gupta.

![](data:image/png;base64...) **Anand Khanna** 3:04
Instead of you doing 3 separate integrations right with individually, our SDK will manage that flow for you. So that doesn't matter from where the transaction is initiated. Once it is inside the SBI card app, the control goes to our issuer SDK. Our issuer SDK will generate the passkey for either of the schemes.
right, and accordingly give a response back to the application. This will also support, again, so now the passkey generation is any which was agnostic to a transaction, right? So both independently customer coming, selecting the card, generating a passkey, that flow will be also supported through us.

![](data:image/png;base64...) **Dinesh K N** 3:24
Mm.
Mm.
People.

![](data:image/png;base64...) **Anand Khanna** 3:44
Second flow is that anyone doing a transaction on ACS, then he's being redirected to the bank app. From bank app, he's generating a pass key through SDK. So both flows converge into one place only.

![](data:image/png;base64...) **Dinesh K N** 3:56
OK, means that they are taking our solution, not scheme solution, but it was...

![](data:image/png;base64...) **Ananya Poit** 3:58
Okay.

![](data:image/png;base64...) **Anand Khanna** 4:01
No, no, no, it is scheme only. It is scheme only. So for MasterCard passkey, we will be calling MasterCard, we will be opening the URL of MasterCard only, right, in the iframe and they will be only generating the passkey. Similarly for Visa, like he told, right, he will be exposing that APIs. We'll be doing that only. For Rupay, I think since it is our own, so it will go in the same that we're in.

![](data:image/png;base64...) **Dinesh K N** 4:10
Okay.

![](data:image/png;base64...) **Anand Khanna** 4:23
It will go to our ACS or ACS will only generate the passkey. The respective passkeys will be generated by the respective parties only. The initiation point will be from our SDK to the ACS to that particular schemes, particular API URL, whatever, to generate the passkey.

![](data:image/png;base64...) **Dinesh K N** 4:33
Six.
Abhishek.
Okay, so where the doubt came is, this guy, Visa, MasterCard, already they have a SDK flow also. They provide a SDK also. We are not using their SDK, we are using their API and we are going to manage it. Okay.

![](data:image/png;base64...) **Anand Khanna** 4:53
No.
Yes, yes, yes, no SDK flow currently.

![](data:image/png;base64...) **Dinesh K N** 4:58
Okay, okay.

![](data:image/png;base64...) **Anand Khanna** 5:00
Shubham you had a question.

![](data:image/png;base64...) **Shubham Gandhi** 5:02
I mean, to somewhat extended to what Dinesh said, so effectively all registration of pass keys happens since on the mobile app itself. From an ACS standpoint, when we take the consent from the user, we just do a buffer page, it goes to the app, and within the app, then we identify which network of card it is from the issuer SDK and then trigger.

![](data:image/png;base64...) **Dinesh K N** 5:11
That's not an issue.
All the kids.
Pop and share the book.
Are you?

![](data:image/png;base64...) **Shubham Gandhi** 5:23
The respective flow: Mastercard, Visa, or our own passkey for Rohit, right?

![](data:image/png;base64...) **Dinesh K N** 5:24
No.

![](data:image/png;base64...) **Anand Khanna** 5:27
Yeah, so as of now, what we have aligned is yesterday that the customer will enter the OTP, right? They will click on the checkbox. I will just share that I think what that visa guy was showing. I couldn't take the second screenshot, but I took that one. I hope you guys can see my screen.

![](data:image/png;base64...) **Dinesh K N** 5:45
The.

![](data:image/png;base64...) **Anand Khanna** 5:46
Right.

![](data:image/png;base64...) **Dinesh K N** 5:47
Varghese.

![](data:image/png;base64...) **Shubham Gandhi** 5:48
Yes.

![](data:image/png;base64...) **Anand Khanna** 5:49
Yeah, so the steps would be one, two, and seven first, followed by three, 4, 5, 6, right? What we're saying is that customer enters the OTP, clicks on checkbox. Once we have verified the OTP, right, and the OTP is valid, right, that is where we will fire the push notification to the device so that the transaction is completed in any which ways. They're able to see the successful payment.

![](data:image/png;base64...) **Dinesh K N** 6:13
They.

![](data:image/png;base64...) **Anand Khanna** 6:14
And then they can either go through the push notification, launch the app, or they can manually invoke the app and the initiated transaction will be shown up front. This is something we're already doing for SBIC today, right, for an issuer SDK solution. So that they have that opportunity as a customer to generate the passkey independently of the transaction.

![](data:image/png;base64...) **Dinesh K N** 6:30
Thank you.
I know it.

![](data:image/png;base64...) **Anand Khanna** 6:35
If the OTP is not correct, we need to 1st get the OTP right from the customer and then use it. So that otherwise it may happen that the customer might simply tap on the push notification and leave the transition in middle, right? Again, we can keep both the options as a proposal to them, let them choose what they want to do, right? But I think that is a better way of going it. And today also they kind of agree to the same flow.

![](data:image/png;base64...) **Dinesh K N** 6:36
Okay.
Poit.
Push notification.

![](data:image/png;base64...) **Anand Khanna** 6:59
No, no, that complete the OTP first, then you fire the push notification, right? So.

![](data:image/png;base64...) **Dinesh K N** 7:02
Okay.
The complete parallelly, the merchant will show the success, failure, whatever it is. Parallelly, there will be a push notification triggered for you. OK.

![](data:image/png;base64...) **Anand Khanna** 7:09
Yes, yes, yes.
Correct, correct, yes.

![](data:image/png;base64...) **Shubham Gandhi** 7:17
OK, so then we are basically still sticking back to what we discussed earlier with them, which is transaction and passkey registration are independent activities, right? And, and OK.

![](data:image/png;base64...) **Anand Khanna** 7:18
Right.
Correct, correct. So now there are two flows. First flow is customer is doing this transaction, he is completing. Now he goes to the bank app, the context is already there for passkey generation. He can continue on that context, generate A passkey. That is 1 flow. Second is he is not doing any transaction.
He goes to the bank app, whatever initiation point SBI card defines, he can go to that touch point, click on that option, and then manually generate a passkey. Right? So the same flow will continue. That means your 5, 6 will still happen through that route also. So these are two ways on how they can generate a passkey.

![](data:image/png;base64...) **Shubham Gandhi** 8:07
Okay, so, but basically, if it's the transaction is happening on this, so one is standalone registration can anytime happen, right? That is separate, right? But in an inline transaction, if the same device has the bank app, then the user goes from the transaction to the bank app, generate the...

![](data:image/png;base64...) **Anand Khanna** 8:18
Yes.

![](data:image/png;base64...) **Shubham Gandhi** 8:27
Passkey. Now, passkey resides on this particular device itself. They do the recurring transaction on that one only, and they continue to use passkey. But let's say they come, the transaction gets initiated from a different device than where the bank app is. In that case, the user will still be like prompted to register a passkey. They can come to the bank app, register the...

![](data:image/png;base64...) **Anand Khanna** 8:41
Hmm.
No, no. So now, yeah. So again, this point was highlighted to them that I don't know that you know what to do if it's coming from a different device. Should I prompt it or not? That is also not a good user experience because you will always show them a consent. They go to the bank app and bank office say, oh, the passkey is already generated, right? So what they're saying is that.

![](data:image/png;base64...) **Shubham Gandhi** 8:48
Okay.
Thank you.

![](data:image/png;base64...) **Anand Khanna** 9:06
Since ACS already has an identifier that the passkey is already generated for this particular card, right, you will not show the consent to the user anymore, right? The only way the new passkey will be generated is wherein the SBI card has explicitly called the deregistration flow to purging the passkey, right? That can be in.
one scenario, or sorry, in two scenarios wherein the customer has, let's say, uninstalled the application, right, and reinstalled it. In that case, the customer has to do a device in SIM binding again, or he's switching devices. In both the scenarios, SBI card will call us promptly to tell us that since the user's device is not the same anymore.

![](data:image/png;base64...) **Dinesh K N** 10:07
OK, one.

![](data:image/png;base64...) **Shubham Gandhi** 10:08
Different scenario, I'll just go on, Dinesh. So I was talking about a different scenario, but the scenario that you called out, Anand, in that case, then we are saying that this consent that we show on the ACS page has to happen only once in the once in the life cycle of a card, right? And once the passkey is registered, any sort of deregistration, change in device, anything that...

![](data:image/png;base64...) **Anand Khanna** 10:11
B.

![](data:image/png;base64...) **Shubham Gandhi** 10:29
results into passkey not being valid for the device is something that ownership is on SBI to tell us and then accordingly we will re-show the consent to the user again. Correct.

![](data:image/png;base64...) **Anand Khanna** 10:41
Not consent, but yeah, obviously. So if user, like let's say the SBI cards is please deregister it, right? I have deregistered, but customer said, no, I don't want to create a passkey right now. Right? Now next time, whenever the user is doing a transaction, then I will obviously show that consent to the user that you want to generate a passkey for this card.

![](data:image/png;base64...) **Shubham Gandhi** 11:00
If it gets re-registered. Now, I was talking about a scenario. What if, what about a first time scenario when, like, when we launched this feature, let's say, right? And now all these customers were transacting. Let's say someone is transacting from a desktop. In that case, do we show the consent checkbox and do we ask? Okay, so that means then.

![](data:image/png;base64...) **Anand Khanna** 11:00
Like them.
Yes.
Yeah, yeah, absolutely, absolutely. See, for first time, I don't have any any data for any customer of SBIC, right?

![](data:image/png;base64...) **Shubham Gandhi** 11:20
Correct, correct, correct. So in that case, then within the app, we have to make it very explicitly clear for the customer that while the passkey is generated, it's generated for your device where you have the bank app. Like, because the customer might feel that I'd started on desktop, so now I can use passkey there. So it has to be very explicitly explained to them, or customers may get confused.

![](data:image/png;base64...) **Anand Khanna** 11:31
Yes, yes.
Yes.
Absolutely, absolutely.

![](data:image/png;base64...) **Shubham Gandhi** 11:42
OK, OK, loose end, OK, fine.

![](data:image/png;base64...) **Anand Khanna** 11:46
This is how it is. Can't help it.

![](data:image/png;base64...) **Dinesh K N** 11:48
No, God-level.

![](data:image/png;base64...) **Shubham Gandhi** 11:48
I mean, like, it's very weird. We are initiating from anywhere, but customers would expect that to happen, would happen.

![](data:image/png;base64...) **Dinesh K N** 11:49
Just card level.

![](data:image/png;base64...) **Anand Khanna** 11:54
Yeah, I'm not sure if you were there yesterday. I explained the same thing. He said that, do you have any hidden agenda on why you're pushing it like that? Man, I'm talking for your customer only and I'm still solving for your problem. He was like, no, no, FRM has decided it is how it is going to be. Man, okay, sir. Can't argue beyond a point. So.

![](data:image/png;base64...) **Shubham Gandhi** 12:11
Sure. Okay, sure. Yes, for sure.

![](data:image/png;base64...) **Anand Khanna** 12:13
Yeah, Dinesh, go ahead, please.

![](data:image/png;base64...) **Dinesh K N** 12:15
No, no, Anand, I got it. It's a card level enablement, not at the device level. That's it.

![](data:image/png;base64...) **Anand Khanna** 12:21
Correct, correct. Okay, I think this is 1. So few points that we have to consider Dinesh and this is Deevanshu I want you to also think about it, right? First is that the one problem that I see is that how will I get a user data? Now I will not prompt the user for any registration because any which is SBI card does not want that issue SDK prompts for registration.

![](data:image/png;base64...) **Dinesh K N** 12:24
Hello!
Mm.

![](data:image/png;base64...) **Anand Khanna** 12:46
We have to see that if we can do it in an inline form. Or for this flow, do we even need to know the user, right? But we need to have a process in place wherein the SBI can tell me that if the app exists for the user or not, right? And maybe they give me that FCM data.
or I call their API and they file that push notification, right? So that the transaction can land to their app and then accordingly, they can handle, they can give that details to the SDK and SDK can manage that flow. Behind the scenes, the ACS can still use the existing APIs of tried entity.

![](data:image/png;base64...) **Dinesh K N** 13:10
Somasundaram.

![](data:image/png;base64...) **Anand Khanna** 13:24
for initiating the transaction, passing the transaction context for passkey for the consent part of it, so that even if the customer has disabled the push notification, they can still see the initiated transaction. But now this will be in a passkey context. So both flows have to run in parallel, right? The passkey flow will also work, and the issuer SDK flow will also work.
In the passkey flow, as of now, I've not really thought through whether we want to keep a user intent or whether we just become a pass through because I don't know the user at this point, right? SBI card has verified the user. They will tell me that these are the detail, please create a passkey. I usually would honour that request and do it, but maybe I can do an.
inline user registration also because since I'm getting the control, I can do a device ID capture and keep it with me. Why I want to do that is I want to solve for two problems. One is I want to uniquely map our data right from a fraud risk analysis standpoint. Again, this is just internal for us guys wherein we want to ensure.
that if I know that the passkey is getting generated from my device and the browser IDs can vary, just have that mapping available, right? For different schemes also, for that matter, right? So I'm like kind of funnelling it down to 1 user.
Right, but this is something we need to think through how to go about it.

![](data:image/png;base64...) **Dinesh K N** 14:43
Oh.
Okay, basically, Anand, what you're trying to say is, even though this is a device bound means the app bound pass keys for the particular buffer different devices, we need to during registration or during transaction, whichever device which is being the transaction being carried out, those agent details has to come through so that we map it.

![](data:image/png;base64...) **Ananya Poit** 14:47
Faizal.

![](data:image/png;base64...) **Anand Khanna** 15:09
Yeah, simple example. Manish, you are a user, you log into your SBI card app. They have you as one identifier, they have a device ID mapping, right? Now you are generating 3 pass keys, one for Visa, one for MasterCard, one for Rupay, right? Now there are three browser IDs that get generated where a cookie drop happens, right? Three different sessions. Now I need to internally map it to you only.

![](data:image/png;base64...) **Dinesh K N** 15:16
Oh.

![](data:image/png;base64...) **Anand Khanna** 15:30
So that tomorrow I know that, you know, whenever this is happening, this is the kind of device we have already mapped to it. You know, maybe the risk profiling or anything will be more usable from that standpoint, right?

![](data:image/png;base64...) **Dinesh K N** 15:37
Mmh.
No, got it.

![](data:image/png;base64...) **Anand Khanna** 15:43
Today, that is all varied. Today, I don't have a browser ID context or device ID context. With that, I can stitch it here, right? Tomorrow, guys, there is one more possibility which they kind of sounded off to us, that they also have a secondary ACS razor pay, right? There's a possibility they might.

![](data:image/png;base64...) **Dinesh K N** 15:48
Correct.
Mm.
But.

![](data:image/png;base64...) **Anand Khanna** 16:02
come to us in future asking that for those bins also, the integration has to happen, right? So we need to think about that also. But like I said, we have to keep it like a pass through layer when it comes to SBI integration, right? So that a request is coming, I am processing and passing it back, whether it is my ACS or someone else's ACS in future, right? Because.

![](data:image/png;base64...) **Dinesh K N** 16:06
Integrate with this, yes.
Mm.

![](data:image/png;base64...) **Anand Khanna** 16:24
If that comes as a hard request, there is no way we can say no, right? But we can put it in such a format so that it can support it. But the device intelligence that we want to keep it, that will be strictly with us only, right, for our usage.
So this is just an idea so that all of us are on the same page and have the same thought while we are working on the solution for the entire thing, right?

![](data:image/png;base64...) **Dinesh K N** 16:48
But they said anything why they are going to reserve a Anand.

![](data:image/png;base64...) **Anand Khanna** 16:49
Next.
Yeah, I think there was a RBI thing that you, because of that, you remember Dinesh, in the previous past it happened that ACS went down because we did not pay the fees and all, right? That got really escalated to RBI and I think then it kind of laid out that you should have a backup ACS also, right?

![](data:image/png;base64...) **Dinesh K N** 17:03
Mm-hmm.

![](data:image/png;base64...) **Anand Khanna** 17:12
So that is where SBIC went in that direction just to see how will that pan out. So today they are running two ACS today, right? They have a razor pay also I think on one and two bin. So they're trying to match the solution. Four bins, right? So, but we kind of upper hand with flash pay and other things, but this will come.

![](data:image/png;base64...) **Ananya Poit** 17:23
Orbans.

![](data:image/png;base64...) **Dinesh K N** 17:26
Okay.

![](data:image/png;base64...) **Anand Khanna** 17:32
A very strongly back, you know, especially on this part on the pass key part.

![](data:image/png;base64...) **Dinesh K N** 17:36
Yeah, so as all of us are here, I want to highlight the RBI circular is right what they're saying, but it is not applicable to ACS. Okay, why I will tell two things. One is today in AMV code 3.0, okay, the card schemes, right?

![](data:image/png;base64...) **Anand Khanna** 17:44
Mm.
OK.

![](data:image/png;base64...) **Dinesh K N** 17:55
they have something called Atom server, which is a backup of ACS for every issuer. If issuer enables that, in case of issuer ACS is down, this Atom server will kick in and it can produce an ECA indicator and CAVB on behalf of this ACS and still the authorization can go through.

![](data:image/png;base64...) **Anand Khanna** 17:58
Okay.
Okay.

![](data:image/png;base64...) **Dinesh K N** 18:15
Okay, this is first point. There is no need for another vendor itself. Second thing, today, the transaction from the directory server is routed through bins from the card schemes. Okay, in earlier 1.0, there used to be a concept called primary and secondary mapping, where the card schemes will map.

![](data:image/png;base64...) **Anand Khanna** 18:15
Two.

![](data:image/png;base64...) **Dinesh K N** 18:34
the primary vendor like Wipmo, secondary Wipmo vendor like Razor Bay, but today that concept has been removed from the card schemes. For one bin, there can be only one vendor. Okay. If Razor Bay comes in, either our bin has to go there completely or it has to stay with us. That is the concept.
whether banks are aware of these things and all. No, right? We didn't explain all these things to them.

![](data:image/png;base64...) **Anand Khanna** 19:00
I doubt Dinesh and I don't have that much visibility, I'll be very honest, right? But I think this is how currently it is going, that they are pushing Razor Pay also to have an equivalent solution in what we have, right? That's why I...

![](data:image/png;base64...) **Dinesh K N** 19:04
Okay.
Then bins will go, bins will go. It is not primary and secondary. Yeah, understood.

![](data:image/png;base64...) **Anand Khanna** 19:14
It will go correct, correctly.
Correct, correct, correct. Yeah, yeah, absolutely. The bin, but the SBI card is single, right? And the customer can have a card belonging to a bin, which is with Razor Pen, which is with Deepti Mohan, right? So if you look from that standpoint, they will not have two different solutions, right? They would want a single integration, right? So we gave, they were in the idea that, you know, we can do it in SBI card, but...

![](data:image/png;base64...) **Dinesh K N** 19:26
Mhm.
Mm.

![](data:image/png;base64...) **Anand Khanna** 19:38
I have kind of managed to pull them that no was do it via SDK because they're already doing it for you just a version upgrade, right? Most of the endpoints will remain changed with few changes. So maybe I can put the guards piece as a secondary for me and make this as a primary piece for now, right? So that I'm able to fulfil the three passkey request. And like I said, since this is incentive tied, they have a.

![](data:image/png;base64...) **Dinesh K N** 19:45
Mhm.
Okay.
Mm-mm.
Correct, correct.
Mm.
I understood.

![](data:image/png;base64...) **Anand Khanna** 20:15
tomorrow that can be chargeable or something we can think about it right at least.

![](data:image/png;base64...) **Dinesh K N** 20:19
Yeah, yeah, sure.

![](data:image/png;base64...) **Anand Khanna** 20:21
Okay, I hope we are clear right, Sivakesav, Dinesh, Ananya, Shubham, Deevanshu. I hope you are also clear right on this part, especially on how the dependency is in.

![](data:image/png;base64...) **Shubham Gandhi** 20:29
I mean, I have a couple of questions.

![](data:image/png;base64...) **Anand Khanna** 20:33
Okay.

![](data:image/png;base64...) **Shubham Gandhi** 20:35
First, with respect to this enrollment journey, what visa has shared, right? So, help me understand, the first three screens, this is going to be our ECS page for visa network cards, right? Where there will be a consent to enrol for passkey, am I correct?

![](data:image/png;base64...) **Anand Khanna** 20:40
Mhm.
Correct, correct.

![](data:image/png;base64...) **Shubham Gandhi** 20:55
Great. Now, if user has given consent right now, let's talk about a scenario where my transaction initiating device is different than where my SBIC app is installed. OK, I gave this consent and AC has got this information.

![](data:image/png;base64...) **Anand Khanna** 21:08
Mm.

![](data:image/png;base64...) **Shubham Gandhi** 21:14
That password registration has to happen, and previously just discussed on this call itself that registration and both are going to be independent close, right? Once authentication like OTP is correct, et cetera, right? We'll simply post the REC and and on the other side we will.

![](data:image/png;base64...) **Anand Khanna** 21:17
Hmm.
Mhm.

![](data:image/png;base64...) **Shubham Gandhi** 21:33
Initiate this registration process. So far, am I on the same page?

![](data:image/png;base64...) **Anand Khanna** 21:38
Yeah, yeah.

![](data:image/png;base64...) **Shubham Gandhi** 21:39
Great. Now, here the concern is, user can be registered on our issuer SDK or cannot be registered. If it is registered, then it is very straightforward. We can simply send a nuts to user, user can come to our application and we can then generate the public and private key pair and then can save it on the key chain.

![](data:image/png;base64...) **Anand Khanna** 22:00
Correct.

![](data:image/png;base64...) **Shubham Gandhi** 22:00
So, we can generate the pass team fully, and in case if user is not registered, right?
Then we are expecting, so basically I'm just giving you a reverse QT and I'll ask a couple of questions. So just let me know if I'm on same page or not, okay? And in this case, if user is not registered, then we will be having some sort of API from bank where we let them know that boss, this is the card.

![](data:image/png;base64...) **Anand Khanna** 22:07
Hmm.
MMM.

![](data:image/png;base64...) **Shubham Gandhi** 22:27
owner and in case if we have a mobile number we send these two details to bank or could be some other thing we can agree on. Let me let them know that this user has given consent. So you please send them push notification so that our SDK can be invoked with needful preload so that we can generate the passkey and then our SDK can communicate back to our ECS that the passkey has been generated for this particular card.
Is it how we are envisioning this flow?

![](data:image/png;base64...) **Anand Khanna** 22:53
Yes, yes, kind of is and also Deevanshu that part wherein like how ACS calls trying to be back in today when the transaction is initiated for out of band, right? So that the back end already has context that will also happen for this passkey also when the customer gives a consent for passkey enrollment.

![](data:image/png;base64...) **Shubham Gandhi** 23:01
Yash.
When user is registered, that's why I'm clear that I don't have any secondary.

![](data:image/png;base64...) **Anand Khanna** 23:13
And I mean when user is not registered also we have to solve for that part. Like I said maybe.

![](data:image/png;base64...) **Shubham Gandhi** 23:18
That's what I asked for, that's what I asked for, like, our, like, what kind of discussion we have had with bank, that in case a user is not registered, because we'll have no information that which user.

![](data:image/png;base64...) **Anand Khanna** 23:27
Yeah, that is what Deevanshu, that is where we will have to see that what details we need from bank to support that flow, right? That is the solution we need to design, wherein we can support both the flows or maybe we can look at a hybrid approach as well. That is what we need to solutionize internally, right? That how we want to approach that.

![](data:image/png;base64...) **Dinesh K N** 23:43
And.

![](data:image/png;base64...) **Anand Khanna** 23:45
What, what, what uh details we need from bank to enable that kind of?

![](data:image/png;base64...) **Shubham Gandhi** 23:50
Not only about the flow when the user consents for pass key, but they are they don't have the app installed, right? That's the only open, if user registered, then it's straightforward, then there is no doubt, right? Fair, fair, but if I got registered for issuer SDK, I'm asking another scenario is if the user consents for pass key, but they don't have the bank app installed.

![](data:image/png;base64...) **Anand Khanna** 23:55
No, no, they have the app installed. They're not registered for Azure SDK. He's referring to that one.

![](data:image/png;base64...) **Shubham Gandhi** 24:13
So, basically, we will tell them bank app is not, we'll have to tell them, so my point is, if bank exposes as an endpoint which can be sent a payload, so, for example, ask us to payload based on...
I'll call that bank standpoint, okay? That this is the user, right? And I can generate some temporary ID, and I can send P.I. Jopi, and with that particular ID, they will invoke user SDK directly.
Correct, my SDK can have deep link support, right? I think, and it can then make a connexion with backend and can do the registration and can also take care of pass key generation. That's how we can sort it out, and in case if user does not have application, right, so they can respond back to us that we don't have application and so request.
I'll consider it as cancelled, because user does not have an app cancelled, and we do customer handling of telling customer in the customer, cancel this, yeah, could be company, you know, who will banker responsibility, so bank can send us.

![](data:image/png;base64...) **Anand Khanna** 25:26
Hey guys, guys, let's not get into the details right now. Abhi, let's just discuss from a scope if there's any doubt or anything.

![](data:image/png;base64...) **Shubham Gandhi** 25:31
Yeah, yeah, I'm just trying to.
Anna Igor question, so passkey, the key, the private key that the user will store, right? It can either be in the password manager on the browser or can be on the like device, right? That will be applicable in this case also, right? Now you want.

![](data:image/png;base64...) **Anand Khanna** 25:52
Yeah, in the mobile device, usually it is not prompting like that. It is primarily going to the OS only. That is what we have seen. It is usually coming in the desktop.

![](data:image/png;base64...) **Shubham Gandhi** 26:01
But I hope that password, which I got iPhone, my, uh, sorry, sorry, you are saying on the app, it's doing that way, is it what you're saying or what? I didn't get that.

![](data:image/png;base64...) **Anand Khanna** 26:06
Got it.
Yeah, yeah, yeah, yeah. For the mobile device, it is by default going for a keychain or for an OS based only, right? In the browser, in the desktop kind of a flow, it is usually prompt. You can select that option to, you know, store that in the browser actually instead of the OS.

![](data:image/png;base64...) **Shubham Gandhi** 26:18
Hey Cortana.
I feel happy there.
What would happen?
Browser in a browser to Google.

![](data:image/png;base64...) **Anand Khanna** 26:34
But mobile device OS biometric invoke right OS accordingly first preference OS standard OS browser right? It is not storing as a cloud. Yeah, that is what I.

![](data:image/png;base64...) **Shubham Gandhi** 26:39
I said, you know.
We are sure of that now, because if that doesn't happen, if that doesn't happen, and if user gets the default, like on some devices, they get the access to store it on the browser, then it will be synced across all their browsers, then this all this purpose.

![](data:image/png;base64...) **Anand Khanna** 26:58
Let's validate that here once it's okay. I think using Rohit Di Karta, let's validate that once from there. It's okay, let's call it out in our document if that is the case, but we'll have to cheque that once, yeah.

![](data:image/png;base64...) **Shubham Gandhi** 27:07
Hey Cortana.
No, I can save it, then I think this is an open point to validate, like, I'll ask my question, like, in a device when you register for passkey and you type, it gives you an option to either save the passkey, like, on the password is on the device, right? Yeah, so when you when you...

![](data:image/png;base64...) **Anand Khanna** 27:14
Mm.
That's it.

![](data:image/png;base64...) **Shubham Gandhi** 27:34
If you get this option, if you save it on a browser, let's say you save it on Chrome browser, now Chrome, and if you're logged into Chrome in an in-app browser session, also, if your default browser is Chrome, that opens up in your SBI app, right? You save it on the browser, now that will that passkey generally is accessible across all your browsers, but that is what SBI doesn't want, SBI wants the access on that particular device.

![](data:image/png;base64...) **Anand Khanna** 27:55
But, but it will not work, Shubham, even when you do that, because I'm no cookie drop, right?

![](data:image/png;base64...) **Shubham Gandhi** 28:00
That is the other one.

![](data:image/png;base64...) **Anand Khanna** 28:02
Yeah, yeah, yes, yes, yes, it is there. It is there. Visa Garg again.

![](data:image/png;base64...) **Shubham Gandhi** 28:05
The Mastercard, Mastercard, we know that Mastercard does it on their own, right?

![](data:image/png;base64...) **Anand Khanna** 28:07
Please.
Yes, Visa, MasterCard doing it. We are also doing it. Visa, I don't know. Visa would be also doing the 20%.

![](data:image/png;base64...) **Shubham Gandhi** 28:15
Visa is an open point.
That's how it will do: restrict to one device and open point, we have to confirm whether Visa does it or not. Hey, browser, we can restrict the browser option IP, so we can restrict the browser, that can be done, so at the end of this.

![](data:image/png;base64...) **Anand Khanna** 28:21
Yes, yes.
Yash.

![](data:image/png;base64...) **Shubham Gandhi** 28:37
But what is Kulkarni?

![](data:image/png;base64...) **Anand Khanna** 28:40
I, I, I think I, right, Sivakesav, sorry, you want to go ahead? Sorry, you had your hand raised for a while now.

![](data:image/png;base64...) **Shubham Gandhi** 28:41
Badmi.

![](data:image/png;base64...) **Sivaraman S** 28:48
Or should I go?

![](data:image/png;base64...) **Ananya Poit** 28:52
Yeah, I have two questions. Anand, we had discussed briefly yesterday. I had asked whether prerequisite issuer registered for issuer SDK. And I think you'd mentioned because the services are separate, we'll try and keep them separate as well. It's not necessary for them to be registered for issuer SDK when they want to register for passkey.
Right.

![](data:image/png;base64...) **Anand Khanna** 29:15
Yeah, we will think of a hybrid approach, wherein the user is not explicitly registering in the Azure SDK, right? Maybe we'll make it like in a seamless manner, right? I'm able to capture a device ID, you know, pass it to my back end. Again, we'll have to see how we want to solution that for now.

![](data:image/png;base64...) **Ananya Poit** 29:37
And second was, as per their condition, that one card will have one passkey on a single device, correct?

![](data:image/png;base64...) **Anand Khanna** 29:46
Yes.

![](data:image/png;base64...) **Ananya Poit** 29:48
Okay.

![](data:image/png;base64...) **Anand Khanna** 29:50
But you have to approach to that one.

![](data:image/png;base64...) **Dinesh K N** 29:50
Not on a single device means Ananya, it is the mobile app where the mobile app is there, that is the device for past case, that's it.

![](data:image/png;base64...) **Ananya Poit** 29:53
Huh?

![](data:image/png;base64...) **Anand Khanna** 30:01
Correct.

![](data:image/png;base64...) **Dinesh K N** 30:03
Yeah.

![](data:image/png;base64...) **Ananya Poit** 30:03
Right.

![](data:image/png;base64...) **Anand Khanna** 30:06
Yes, Shubhra, go ahead.

![](data:image/png;base64...) **Sivaraman S** 30:07
A, Anand, for when we had discussion with Mastercard, right, so there we have discussion also in the scope and for Mastercard, the education is on a single card, it cannot be done for multiple cards. Any discussion happened on the scope for registration for Visa cards or...?

![](data:image/png;base64...) **Anand Khanna** 30:25
Sorry, your voice is not very clear. Sorry, can you repeat that?

![](data:image/png;base64...) **Sivaraman S** 30:28
Can you hear me now? Hello, hello.

![](data:image/png;base64...) **Anand Khanna** 30:30
Good.

![](data:image/png;base64...) **Sivaraman S** 30:31
For ADCV, right, so when we had a discussion of in-app registration for Mastercard passkeys, right, so their deregistration was in scope. So they have different APIs for deregistration. And for Mastercard, we can deregister only one card at a time. Multiple card deregistration is not possible. Anything was communicated by Visa.

![](data:image/png;base64...) **Anand Khanna** 30:32
Khan.
Mhm.
Correct.

![](data:image/png;base64...) **Sivaraman S** 30:49
On this, and...

![](data:image/png;base64...) **Anand Khanna** 30:50
Then here, Visa will come back on Monday on this. Today only we got to know that they also do an NPA kind of a flow like MasterCard, you know. The screenshot we have attached in the chat, we just got to know today only. Before this, we never had those details. So Monday we have a call. We will invite you to that call. I think let's clarify it there.

![](data:image/png;base64...) **Sivaraman S** 30:55
K.
Okay.
Okay.
So, deregistration is in scope of this part for this, okay?

![](data:image/png;base64...) **Anand Khanna** 31:11
Yes, yes, absolutely. Yes, yes, because now, like I said, there is only one device, right? Now I can, I don't know when to prompt the user to generate a passkey again, right? Because it is not app specific, SBI card specific, right? So the SBI app has to tell me that user has changed the device, maybe reinstalled the app.

![](data:image/png;base64...) **Sivaraman S** 31:16
Aha.
Mhm.

![](data:image/png;base64...) **Anand Khanna** 31:30
right? So they will tell me to perform deregistration. That is where I invoke the deregistration API and prompt the user to re-register again, right? Again, if it's the same device, I will relink it, or if it's a new device, I will generate a new passkey, right? So that flow will still happen that ways. But the initiator will be the SBI card app.

![](data:image/png;base64...) **Sivaraman S** 31:38
OK.
OK, and...

![](data:image/png;base64...) **Anand Khanna** 31:50
For that, we will not do it on our own.

![](data:image/png;base64...) **Sivaraman S** 31:53
But, but the integration with Mastercard or Visa, that will be done by the initiation, OK.

![](data:image/png;base64...) **Anand Khanna** 31:57
By Vibmo, yes. So SDK or Vibmo will be a single point of contact talking to Visa, talking to Mastercard, and also managing the in-house passkey as well. So initiator will be trying to do SDK. Now whether it talks to ACS component, ACS is talking to all the three components because like for Mastercard, it goes to ACS, ACS.

![](data:image/png;base64...) **Sivaraman S** 32:02
Mm.
Mmh.
OK.

![](data:image/png;base64...) **Anand Khanna** 32:17
post the iframe right where the APIs are whether that URL is invoked right for Mastercard in same shape or form form we will also call a visa is saying that they have their API concept which we really don't know what it is. Monday we'll get to know. Same way we will try to expose it to that as well and for in-house passkey any which is I have to call ACS only.

![](data:image/png;base64...) **Sivaraman S** 32:22
OK.

![](data:image/png;base64...) **Anand Khanna** 32:37
to open that iframe and generate the passkey, right? So we will just keep a common place only for that.

![](data:image/png;base64...) **Sivaraman S** 32:37
Mhm.
And I'm assuming it will be change also will be there in the S.K.

![](data:image/png;base64...) **Anand Khanna** 32:49
Sorry, sorry, can you repeat? Your voice is not very clear. I don't know. There's your money problem. Repeat. Go ahead, go ahead.

![](data:image/png;base64...) **Sivaraman S** 32:51
Hello, hello.
In the mobile app, wherein we show that the transition was authenticated by a passkey inside the banking app, or that is out of school.

![](data:image/png;base64...) **Anand Khanna** 33:00
I.
No, no, no, authentication then it doesn't matter. Now see, SBI card app is just a initiator point. Now you use the same device on any merchant, then SBI card app has got nothing to do with it. The passkey validation will happen like it happens today, right? Why ACS calling the MasterCard and then validating that the browser is same as what it was used, right?

![](data:image/png;base64...) **Sivaraman S** 33:09
Hari.
Mm.
Yeah.
Yeah.

![](data:image/png;base64...) **Anand Khanna** 33:23
commonly used browser, then it will go for it. Obviously, if the browser is different, then we'll have to call it. We'll have to again redirect it to the bank app, right? Because I cannot support the passkey syndication. I think that's a good point that if the browser is different, how do we handle that? I think that is something we need to look at it once.

![](data:image/png;base64...) **Sivaraman S** 33:31
K.
Thank you.
Right.

![](data:image/png;base64...) **Ananya Poit** 33:38
Okay.

![](data:image/png;base64...) **Sivaraman S** 33:40
For ADCB, what was called out is if the browser is different, then there's no query we can authenticate a transaction. So that was a call out from MasterCard also that the in-app browser should be of the same type.

![](data:image/png;base64...) **Ananya Poit** 33:40
Thank you.

![](data:image/png;base64...) **Anand Khanna** 33:52
Yeah, but example, what I mean there, let's say I have generated via Google, right, in the SBI card app. Now, any merchant is coming via Edge. Obviously, that passkey will not happen, right? So I will then simply take them to the OTP flow.

![](data:image/png;base64...) **Sivaraman S** 33:58
Mmh.
Mhm.
Correct, it will not happen.

![](data:image/png;base64...) **Anand Khanna** 34:10
right? I don't think I can offer consent or I should be offering consent because if you offer consent, I really have to take it to the bank app, right? Because I will not be able to make out. So this can be one open point, we can park it. I think it's a good point on how you.

![](data:image/png;base64...) **Sivaraman S** 34:10
Right.

![](data:image/png;base64...) **Shubham Gandhi** 34:22
You.
But if you have a default browser on a on a device which is a Chrome, right, and you register for SBI app and Chrome gets invoked, and when you do a transaction on a merchant app, then also Chrome will be involved, right? Your browser invoked, customer Edge browser transaction on a browser transaction.

![](data:image/png;base64...) **Dinesh K N** 34:30
Yes.
No.
Correct.
And.

![](data:image/png;base64...) **Anand Khanna** 34:44
Merchant ka in a browser kon se sure muski vat kar ha movie error edge wala be point actually.

![](data:image/png;base64...) **Shubham Gandhi** 34:53
Yes, so browser OSP Android iOS browser default browser.
till the time they are opening a browser window and not opening their own browser within the app.

![](data:image/png;base64...) **Anand Khanna** 35:05
Mhm.
Higher, but I think we should call it out against, right? We cannot leave it open-ended, basically.

![](data:image/png;base64...) **Shubham Gandhi** 35:16
We won't be able to solve for it, and we'll go back to what you were saying, right?

![](data:image/png;base64...) **Anand Khanna** 35:20
Right, right, and what the journey will look like right in that scenario.

![](data:image/png;base64...) **Shubham Gandhi** 35:26
You never look like fair.

![](data:image/png;base64...) **Anand Khanna** 35:30
Hey guys, anything else on the scope part? This is the high level scope, guys, what we want to achieve, right? Visa clarity will get it on Monday, but rest, this is the flow we want to do. So we have to solve on the SDK piece of it, how it will support the issuer SDK, how we want to support this. Like I said.
It can be a pass through layer also, but I am not sure at this point. We need to think through it, right? And again, that SDK also has to support other enterprise solutions also tomorrow, right? And this can even go to NVVL also. So Deevanshu, this is specifically for you, right? Just to give a background. So that solutioning and designing, you have to do it in such a manner that tomorrow these are already factored.
in while building the solution. Obviously, the initiation point for development can be very pass key specific, right? In parallel to supporting the issue SDK flows.
Dinesh, I hope you are clear on the scope now because I think they would want a workflow diagram on this by next week, right? In a solution document calling out clearly what are open items, questions, and anything.

![](data:image/png;base64...) **Dinesh K N** 36:37
Yeah, yeah, so already there is one thing shared by Ananya, right? On top of that, we need to update all these things.

![](data:image/png;base64...) **Anand Khanna** 36:46
Yes, so I think we can remove the approach, other approach that we have. Just keep a single approach and add all these pointers to that, right?

![](data:image/png;base64...) **Dinesh K N** 36:50
Mm.
The.
Yeah, yeah.

![](data:image/png;base64...) **Anand Khanna** 36:54
Then we can do a re-review. I think just, Dinesh, maybe you can, if needed, maybe Monday, Tuesday, we can have a discussion on the approach for Azure SDK. But I think at least for SBIC, you can just create a first level draught, because I think for them, they don't need to know, right? For them, it's more about calling out the.
open items which is needed from a like a solution discussion standpoint or from a UI UX standpoint, right? Or key exceptions that may not be handled, right? Rest we can discuss internally how we want to solution it out.

![](data:image/png;base64...) **Dinesh K N** 37:23
Seven.
Desai.

![](data:image/png;base64...) **Anand Khanna** 37:28
Yeah.
Okay, I am good. If anyone has any other question.

![](data:image/png;base64...) **Dinesh K N** 37:31
Yeah.

![](data:image/png;base64...) **Sivaraman S** 37:39
Nothing for my.

![](data:image/png;base64...) **Shubham Gandhi** 37:41
Next step for Anand for us is just to share a solution doc with them, right?

![](data:image/png;base64...) **Dinesh K N** 37:41
Is it?

![](data:image/png;base64...) **Anand Khanna** 37:45
Yes, so yeah, solution doc, which is like kind of a line between solutioning and product, right? And then we have to run it through the tech also on that, then we should go back to them, ideally, you know.

![](data:image/png;base64...) **Shubham Gandhi** 37:51
Uh-huh.
OK, and and just for my context, I think we have even so I was telling issuer passkey along with our Mastercard Visa is nowhere deployed as of today, and this is a custom build on top of having issuer SDK coupled with it, right? So this is...

![](data:image/png;base64...) **Dinesh K N** 38:07
And.

![](data:image/png;base64...) **Anand Khanna** 38:12
Yeah, this is completely custom. This does not exist today, these flows what we're talking about. Only the standard passkey flows exist, whether in an MPA form or a normal inline transaction form. But the taking it to the bank app, creating it from there, that is not there today at all. So that is a completely new requirement.

![](data:image/png;base64...) **Dinesh K N** 38:12
Yes.

![](data:image/png;base64...) **Shubham Gandhi** 38:13
This combination.
Okay.

![](data:image/png;base64...) **Dinesh K N** 38:18
Sing song.
Did you, Riti?

![](data:image/png;base64...) **Anand Khanna** 38:32
And over and above, our SDK doing all the three things is again a new thing, plus accommodating the existing issuer SDK flows also within that, right? So that is why this code becomes very big for us, you know, and we have to factor in all the things while developing this.

![](data:image/png;base64...) **Shubham Gandhi** 38:37
Yes.

![](data:image/png;base64...) **Dinesh K N** 38:44
Okay.
We want separate apps for what?

![](data:image/png;base64...) **Shubham Gandhi** 38:49
Yeah.

![](data:image/png;base64...) **Anand Khanna** 38:50
Right, and also keep in mind how can we leverage the data for our use case so that we can have a more intelligent and we can pass it to our FRM system for a more intelligent risk analysis, right? So basically it's all about stitching all the data to narrow it down to a single user, right, from different shape and forms.

![](data:image/png;base64...) **Dinesh K N** 38:54
Good morning.
How you doing? How you doing?
Hotel.

![](data:image/png;base64...) **Anand Khanna** 39:09
And again, this will be a platform level development so that the same use case can be extended to others as well. It's a good use case that means wherein you're kind of restricting it to a bank app so you know the user who is. But again, other banks can go for a solution wherein they are okay to enable more devices, right? Not restricted to a bank app only, right? To a device where the bank app exists.

![](data:image/png;base64...) **Dinesh K N** 39:17
Okay.

![](data:image/png;base64...) **Anand Khanna** 39:30
So that way, they can scale out.

![](data:image/png;base64...) **Dinesh K N** 39:34
install.

![](data:image/png;base64...) **Anand Khanna** 39:37
Okay, guys, so Dinesh, when can we meet on this? Can we meet on Monday or Tuesday maybe on this just to review the document? Because Shukla will be after our lives, I'm telling you from next week on this.

![](data:image/png;base64...) **Dinesh K N** 39:37
Yeah.
Okay.
So, Tuesday, because I have a couple of things in HDFC also going on, so Monday we can, I'll try to make some draught actually.

![](data:image/png;base64...) **Anand Khanna** 39:52
Okay, sure.
Shah.

![](data:image/png;base64...) **Ananya Poit** stopped transcription
