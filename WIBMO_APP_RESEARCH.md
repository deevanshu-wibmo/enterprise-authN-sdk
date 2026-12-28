# Wibmo App Research Foundation

## 1. Competitive Landscape: Why Others Cannot Replicate This

### 1.1 Google Wallet (Why No Cards in India)

**What Google Wallet Does:**
- UPI-only in India
- QR code and UPI ID payments
- Merchant integrations via UPI

**Technical Barriers to Card Support:**
1. **TSM (Trusted Service Manager) Infrastructure Required**
   - Each issuer needs separate TSM contract
   - Token provisioning infrastructure per network
   - Device-specific secure element management

2. **Per-Issuer Partnership Model**
   - Manual card addition (user enters card number, CVV)
   - OTP verification per card (3-5 minutes each)
   - Bilateral agreements with each bank
   - No visibility into unissued cards

3. **No Network-Level Integration**
   - Cannot access issuer's card portfolio
   - Cannot auto-provision cards when issued
   - Cannot pull real-time card controls/limits
   - Limited to what user manually adds

4. **RBI Tokenization Compliance Overhead**
   - Card data localization requirements
   - Token lifecycle management per network
   - Compliance certification per issuer

**What Google Wallet Cannot Do:**
- Auto-provision cards when bank issues them
- Tokenize without user entering CVV/OTP
- Pull real-time card data at transaction time
- Recommend best card based on transaction context

### 1.2 Apple Pay (Why It Took Years)

**Timeline:**
- Launched in US: October 2014
- Launched in India: 2024 (10-year gap)

**Technical/Commercial Barriers:**
1. **Secure Element Certification**
   - Device-specific secure element (SE)
   - Network certification per geography (Visa, Mastercard, RuPay)
   - TSM infrastructure per market

2. **Issuer Agreement Complexity**
   - Revenue share negotiations (issuer vs Apple)
   - Liability framework (fraud, disputes)
   - Bilateral contracts with each bank

3. **Manual Card Addition Friction**
   - User enters card number, expiry, CVV
   - OTP verification per card
   - 3-5 minutes per card
   - No automatic provisioning

4. **Merchant Infrastructure**
   - NFC terminal requirement
   - Per-merchant integration
   - Terminal certification

**What Apple Pay Cannot Do:**
- Auto-provision cards when issued (requires manual addition)
- Access issuer's full card portfolio automatically
- Pull real-time card controls/limits at transaction time
- Work without NFC terminals
- Recommend best card per transaction

### 1.3 CRED

**What CRED Does:**
- Credit card bill payment
- Bill reminders
- Reward points aggregation
- Offers and deals

**Why It's Not a Payment Method:**
1. **No Network Integration**
   - Cannot process card transactions
   - No tokenization capability
   - No authentication infrastructure

2. **User Manually Links Cards**
   - User enters card details
   - Read-only access to statements
   - No transaction authorization

3. **Bill Payment Only**
   - Not a checkout payment option
   - Requires user to initiate payment
   - No real-time transaction context

**What CRED Cannot Do:**
- Be selected at merchant checkout
- Authorize transactions in real-time
- Tokenize cards for payment
- Access real-time card controls

### 1.4 OneCard

**What OneCard Does:**
- Single issuer (Federal Bank partnership)
- Own card issuance
- Card management app
- Controls and spending insights

**Why It's Limited:**
1. **Single Issuer Model**
   - Only Federal Bank cards
   - Not multi-bank
   - Requires customer to apply for new card

2. **No Multi-Bank Orchestration**
   - Cannot manage cards from other banks
   - No transaction-time intelligence across issuers
   - Limited to own portfolio

**What OneCard Cannot Do:**
- Manage cards from multiple banks
- Recommend best card across issuers
- Work as payment option for non-OneCard cards

## 2. What Wibmo Uniquely Has

### 2.1 Existing Infrastructure
1. **Issuer ACS Deployments (Live Today)**
   - 3DS authentication for major issuers
   - Access to card transactions in real-time
   - Integration with issuer systems

2. **Network Certifications**
   - Visa Token Service Provider
   - Mastercard Digital Enablement (MDES)
   - RuPay tokenization (NPCI)

3. **Token Hub Infrastructure**
   - Issuer Token Hub live
   - Token lifecycle management
   - Multi-network support

4. **Multi-Issuer Relationships**
   - Already integrated with banks
   - Existing commercial agreements
   - Trusted authentication provider

5. **Risk Management Platform**
   - Fraud detection
   - Device intelligence
   - Risk-based authentication

### 2.2 The Unique Construct

**Bank-Initiated Provisioning:**
- Bank issues card → API call to Wibmo → Card appears in app
- vs Competitors: User manually adds each card

**Network-Level Token Provisioning:**
- One biometric → All eligible cards tokenized
- No CVV entry, no per-card OTP
- vs Competitors: Per-card manual tokenization

**Transaction-Time Intelligence:**
- App receives transaction context (amount, merchant, category)
- App pulls real-time card data (limits, controls, offers, rewards)
- App calculates net benefit per card
- vs Competitors: Static card list, manual selection

**PA Integration Model:**
- PA integrates once → All PA merchants benefit
- vs Competitors: Merchant-by-merchant integration

## 3. Payment Aggregator (PA) Mechanics

### 3.1 What PAs Do Today
1. **Card Processing**
   - Integrate with issuers for authorization
   - Handle payment flow orchestration
   - Manage tokenization for saved cards

2. **Merchant SDK/API**
   - Checkout integration
   - Payment method selection
   - Transaction status

3. **Settlement**
   - Merchant payouts
   - Reconciliation
   - Fee collection

### 3.2 Wibmo + PA Integration

**What Changes:**
1. **PA adds "Wibmo Pay" option** in checkout SDK
2. **Deep link to Wibmo app** (Android can detect if installed)
3. **Transaction context passed** (amount, merchant, category, eligible offers)
4. **Wibmo app pulls card data** and recommends best card
5. **User approves with biometric** → Authorization flows back to PA
6. **PA completes transaction** as normal

**What Stays Same:**
- PA still orchestrates the transaction
- PA still settles with merchant
- PA still collects fees

### 3.3 PA Concerns & Answers

**Q: Does this cannibalize saved card usage?**
A: No. It enhances saved cards by adding:
- Real-time offer discovery
- Best card recommendation
- Biometric approval
- Better completion rates

**Q: Do we lose control?**
A: No. PA still:
- Receives authorization response
- Controls transaction flow
- Manages settlement
- Owns merchant relationship

**Q: Integration effort?**
A: One-time PA integration vs per-merchant effort required by Apple/Google Pay

**Q: Revenue impact?**
A: Positive:
- Better conversion = More transactions = More fee revenue
- Faster checkout = Better merchant satisfaction
- Lower failure = Less support cost

## 4. Compliance Landscape

### 4.1 RBI (Reserve Bank of India)

**Tokenization of Card Data (2022)**
- Card data storage restrictions
- Tokenization mandatory for recurring payments
- Data localization requirements
- Reference: rbi.org.in/Scripts/NotificationUser.aspx?Id=12070

**Authentication Mechanisms for Digital Payment Transactions (2025)**
- Alternative authentication frameworks
- Risk-based authentication
- Compliance timelines
- Reference: rbi.org.in/Scripts/NotificationUser.aspx?Id=12898

**Card Storage and Security**
- PAN storage restrictions
- Tokenization as alternative
- Issuer responsibility

### 4.2 EMVCo

**3DS 2.x Specifications**
- Challenge and frictionless flows
- Cardholder authentication
- Message format standards

**Tokenization Specifications**
- Token format and lifecycle
- Token requestor ID
- Token assurance levels

**Secure Remote Commerce (SRC)**
- Click to Pay framework
- Guest checkout flows

### 4.3 Network Rules

**Visa Token Service**
- Token provisioning
- Token lifecycle management
- Token requestor requirements

**Mastercard Digital Enablement Service (MDES)**
- Token provisioning flow
- Lifecycle notifications
- Token requestor onboarding

**RuPay Tokenization (NPCI)**
- India-specific tokenization
- UPI integration
- Issuer/acquirer requirements

### 4.4 PCI DSS

**Token Storage**
- Token vs PAN treatment
- Token vault requirements
- Key management

**Secure Transmission**
- TLS requirements
- Certificate management
- API security

## 5. Beyond Cards: The Broader Vision

### 5.1 Core Capabilities Being Built

**Verified Identity Layer:**
- KYC-verified identity
- Multi-issuer identity consolidation
- Cross-platform identity

**Device Trust:**
- Device binding
- Biometric authentication
- Device integrity checks

**Real-Time Decisioning:**
- Context-aware recommendations
- Risk-based authentication
- Multi-factor orchestration

**Multi-Party Orchestration:**
- Bank + PA + Merchant + User
- Real-time data exchange
- Consent management

### 5.2 Applications Beyond Cards

**Account Opening/KYC:**
- One-time biometric verification
- Multi-issuer account linking
- Instant account provisioning

**High-Value Transfers:**
- Biometric approval for large amounts
- Multi-party authorization
- Real-time fraud checks

**Subscription Management:**
- One-time approval for recurring
- Real-time cancellation
- Multi-subscription dashboard

**Access Control:**
- Building access
- System access
- Identity verification

**Cross-Border Transactions:**
- Currency conversion
- Compliance checks
- Multi-country orchestration

## 6. Mechanics: Time & Steps Eliminated

### 6.1 Card Addition (Manual vs Wibmo)

**Manual (Apple Pay / Google Wallet):**
1. Open app
2. Navigate to "Add Card"
3. Enter card number (16 digits)
4. Enter expiry date
5. Enter CVV
6. Wait for OTP
7. Enter OTP
8. Wait for verification
9. Repeat for each card

**Time per card:** 3-5 minutes
**Steps per card:** 9 manual actions
**For 3 cards:** 9-15 minutes

**Wibmo:**
1. Bank issues card → Card appears in app (zero user action)
2. User opens app → Sees all eligible cards
3. One biometric → All cards tokenized

**Time per card:** 0 (automatic)
**Steps:** 1 biometric for all cards
**For 3 cards:** 10 seconds (one biometric)

**Time saved:** 9-15 minutes eliminated

### 6.2 Transaction (OTP vs Biometric)

**OTP Flow:**
1. Select card (manual search through 3-5 cards)
2. Check which card has offer (manual)
3. Proceed to payment
4. Enter OTP screen
5. Wait for OTP SMS (10-30 seconds)
6. Switch app to read OTP
7. Switch back, enter OTP
8. Submit

**Time:** 45-60 seconds
**Steps:** 8 manual actions
**Failure rate:** 15% (OTP timeout, SMS delay, wrong OTP)

**Wibmo Flow:**
1. Select "Wibmo Pay" at checkout
2. App opens (deep link)
3. App shows recommended card with net benefit
4. User approves with biometric
5. Done

**Time:** 8-10 seconds
**Steps:** 2 manual actions (select Wibmo Pay, biometric)
**Failure rate:** 5% (biometric authentication)

**Time saved:** 35-50 seconds per transaction
**Failure rate improved:** 15% → 5% (10 percentage points)

### 6.3 Card Activation (Industry vs Wibmo)

**Industry Benchmark (Manual):**
- Card issued
- User receives physical card (3-7 days)
- User calls to activate OR uses banking app
- Multiple steps to link/activate
- First transaction: 15-30 days after issuance
- Activation rate: 40-50% (many cards never activated)

**Wibmo:**
- Card issued → Appears in app (same day)
- User opens app → Sees new card
- One biometric → Card tokenized and ready
- First transaction: Within 24 hours
- Activation rate: 70-85% (cards immediately visible and usable)

**Time saved:** 15-30 days → <1 day
**Activation rate improved:** 45% → 80% (reference: typical digital activation improvements)

## 7. Key Questions Answered

### Q: Why can't existing players do this?
A: They lack one or more of:
- Issuer ACS deployments (Wibmo has)
- Network certifications (Wibmo has)
- Multi-issuer relationships (Wibmo has)
- Token Hub infrastructure (Wibmo has)
- Risk management platform (Wibmo has)

### Q: Why would PAs integrate?
A: Because it:
- Improves their conversion rate (more fee revenue)
- Requires one-time effort vs per-merchant
- Differentiates their offering
- Reduces support costs (fewer payment failures)

### Q: Why would banks push cards to the app?
A: Because it:
- Improves activation rate (45% → 80%)
- Accelerates time to first transaction (30 days → 24 hours)
- Increases usage frequency (better card-top-of-wallet)
- Reduces SMS OTP costs
- Better customer experience

### Q: What's in it for merchants?
A: Pure upside:
- Better conversion (10% improvement)
- Faster checkout (better UX)
- Zero integration effort (PA handles it)
- Zero additional cost

### Q: What's in it for users?
A: 
- Time saved (10 min on setup, 50 sec per transaction)
- Money saved (best card recommendation)
- Better experience (no manual searching, instant offers)
- More secure (biometric vs OTP)

## 8. References to Add

**RBI:**
- Tokenization directions: rbi.org.in/Scripts/NotificationUser.aspx?Id=12070
- Authentication mechanisms: rbi.org.in/Scripts/NotificationUser.aspx?Id=12898
- Card data security: rbi.org.in/Scripts/BS_ViewMasDirections.aspx?id=13760

**Networks:**
- Visa Token Service: visa.com/products/vts
- Mastercard MDES: mastercard.com/digital-enablement
- EMVCo 3DS: emvco.com/specifications

**Industry:**
- Card activation rates: (need industry report)
- Checkout abandonment: (need industry report)
- OTP vs biometric success rates: (need industry report)

## END OF RESEARCH DOCUMENT
