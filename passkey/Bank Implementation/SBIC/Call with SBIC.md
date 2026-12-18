
SBIC token doesn't store any FCM token. Only the person triggering the push stores the FCM token. 

FCM token is user/device based.

So we will have to call.

They have a provision to check via applink if the app is installed. 

-----

Need a separate call to decide on how to trigger the deeplink / push notification

----

They want EMI with passkey

They won't be able to share the card number in the call. They will not be able to pass the card number.

SBIC is file upload. We have the hash

----

User can choose where to store the passkey - It is in user choice. User can choose whether in device cache or browser cache. 
* Choice is with user. We cannot check it

----
Business rule

* Max txn - 2000 per day
* Limit on 3 per day

Needs to be made configurable

----

Orchestrator needs to come in to make rules configurable
* Seems to be with Trident. Need to confirm.

----

CAVV changes

* Aligned for Visa and RuPay
* Mastercard is pending
* 


