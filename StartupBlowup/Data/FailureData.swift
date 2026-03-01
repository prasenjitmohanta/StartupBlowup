import SwiftUI

struct FailureData {
    static let failures: [StartupFailure] = [
        StartupFailure(
            reason: "No offense, but ... your startup was destined for failure",
            backgroundColor: Color(red: 0.96, green: 0.72, blue: 0.76),
            accentColor: Color(red: 0.85, green: 0.55, blue: 0.60),
            companyName: "Quibi",
            story: "Quibi was a short-form streaming platform founded by Jeffrey Katzenberg and led by CEO Meg Whitman. It launched in April 2020 with $1.75 billion in funding. The platform offered \"quick bites\" — episodes of 10 minutes or less designed for mobile viewing. Despite star-studded content and massive investment, Quibi shut down just six months after launch in October 2020. The service failed to attract subscribers, peaking at only 500,000 paying users. The COVID-19 pandemic kept people at home with big screens, killing the \"watch on the go\" value proposition. The content wasn't shareable — no screenshots, no social clips. Users couldn't even cast to their TVs at launch.",
            improvement: "Quibi could have launched with TV casting support from day one. They should have allowed social sharing of clips to create viral moments. Testing the concept with a smaller budget before going all-in with $1.75B would have revealed the fundamental issues with the mobile-only approach. Most importantly, they needed to validate that people actually wanted premium short-form content when free alternatives like YouTube and TikTok already existed.",
            advice: "Don't assume massive funding guarantees success. Validate your core assumption before scaling. If your product's value proposition depends on specific user behavior (watching on the go), make sure that behavior actually exists at scale."
        ),
        StartupFailure(
            reason: "It was you vs tech giants",
            backgroundColor: Color(red: 0.68, green: 0.85, blue: 0.95),
            accentColor: Color(red: 0.50, green: 0.70, blue: 0.85),
            companyName: "Gowalla",
            story: "Gowalla was a location-based social network that let users check in at different spots and collect virtual items. Founded in 2009, it was a direct competitor to Foursquare. Despite beautiful design and a passionate community, Gowalla couldn't keep up with Foursquare's aggressive growth strategy. Then Facebook launched check-ins as a built-in feature, essentially making both apps less relevant. Gowalla was acquired by Facebook in 2012 and shut down. The team was absorbed, and the product disappeared entirely.",
            improvement: "Gowalla could have differentiated more aggressively from Foursquare instead of competing head-to-head on check-ins. They could have leaned harder into the gamification and virtual items aspect — creating a unique experience that Facebook couldn't easily replicate with a simple feature addition. Building strategic partnerships with local businesses early on would have created a defensible moat.",
            advice: "When tech giants can replicate your core feature as a checkbox addition to their existing platform, you need a deeper moat. Focus on what makes you unreplicable, not just different."
        ),
        StartupFailure(
            reason: "Your product was a solution looking for a problem",
            backgroundColor: Color(red: 0.75, green: 0.92, blue: 0.78),
            accentColor: Color(red: 0.55, green: 0.78, blue: 0.60),
            companyName: "Google Glass",
            story: "Google Glass was unveiled in 2012 as a revolutionary augmented reality wearable. Priced at $1,500 for the Explorer Edition, it promised to put information right in your line of sight. But the product faced massive backlash. People wearing Glass were called \"Glassholes.\" Restaurants and bars banned the device over privacy concerns. The camera made everyone around the wearer uncomfortable. The battery lasted only a few hours. The display was hard to read in sunlight. Google halted consumer sales in January 2015, though it pivoted to enterprise use cases.",
            improvement: "Google should have launched Glass as an enterprise tool from the start, where the privacy concerns are manageable and the use cases are clear (warehouse picking, surgery assistance, field service). They rushed to consumers without solving the social acceptability problem. A less conspicuous design and a lower price point could have helped, but the fundamental issue was that nobody asked for a face computer.",
            advice: "Technology that's cool in a demo isn't necessarily a product people want in real life. Social acceptability matters as much as technical capability. Sometimes the world isn't ready for your product yet."
        ),
        StartupFailure(
            reason: "You built trust on a foundation of lies",
            backgroundColor: Color(red: 0.95, green: 0.85, blue: 0.65),
            accentColor: Color(red: 0.85, green: 0.72, blue: 0.45),
            companyName: "Theranos",
            story: "Theranos was founded by Elizabeth Holmes in 2003 with the promise of revolutionizing blood testing — running hundreds of tests from a single drop of blood. The company reached a $9 billion valuation. The only problem? The technology never actually worked. Theranos faked demonstrations, used commercial machines from other companies for most tests, and produced wildly inaccurate results that put patients at risk. The fraud was exposed by journalist John Carreyrou in The Wall Street Journal in 2015. Holmes was convicted of fraud in 2022 and sentenced to prison.",
            improvement: "This one's simple: don't commit fraud. If the technology doesn't work, go back to the lab. Be honest with investors, partners, and most importantly, patients whose health depends on accurate test results. Theranos could have been a legitimate research company working toward a real breakthrough, but the pressure to deliver on impossible promises led to criminal deception.",
            advice: "There are no shortcuts in science. If your core technology doesn't work, no amount of marketing, celebrity board members, or secrecy will save you. Integrity isn't optional — it's the foundation."
        ),
        StartupFailure(
            reason: "Nobody wanted to rate their neighbors",
            backgroundColor: Color(red: 0.90, green: 0.75, blue: 0.90),
            accentColor: Color(red: 0.75, green: 0.55, blue: 0.78),
            companyName: "Peeple",
            story: "Peeple launched in 2015 as the \"Yelp for People\" — an app that let you rate and review other human beings. The backlash was immediate and brutal. Critics called it a cyberbullying platform, a stalker's dream, and \"the most hated app ever\" before it even launched. The founders received death threats. They tried to pivot to a positivity-only platform, but by then the brand was toxic. The app launched with heavily modified features and quietly faded into obscurity, never gaining meaningful traction.",
            improvement: "The founders should have done extensive user research and ethical review before building. The concept of rating humans like restaurants raises obvious red flags. If they wanted to build a reputation platform, they could have focused on professional contexts (like LinkedIn endorsements) where ratings are expected and constructive. Most importantly, they needed to anticipate the social backlash and have a plan for it.",
            advice: "Just because you CAN build something doesn't mean you SHOULD. Consider the ethical implications and potential for misuse. If your product's first impression makes people angry or scared, rethink the concept, not just the marketing."
        ),
        StartupFailure(
            reason: "You burned cash faster than a rocket burns fuel",
            backgroundColor: Color(red: 0.98, green: 0.80, blue: 0.68),
            accentColor: Color(red: 0.90, green: 0.65, blue: 0.48),
            companyName: "Jawbone",
            story: "Jawbone was once the darling of wearable tech, raising over $900 million for its fitness trackers and Bluetooth speakers. The UP fitness band was a hit — initially. But quality issues plagued the products, with high return rates and reliability complaints. As Fitbit and Apple Watch dominated the market, Jawbone couldn't compete on hardware quality or software ecosystem. The company pivoted multiple times, burned through its massive funding, and entered liquidation in 2017. Despite nearly a billion dollars raised, it left behind nothing but debt.",
            improvement: "Jawbone should have focused obsessively on product quality before scaling. The high return rates were a clear signal. Instead of fighting a multi-front war (speakers + wearables), they should have picked one and dominated it. Building a strong software ecosystem and health platform could have differentiated them from Fitbit's hardware focus.",
            advice: "Money doesn't solve product problems. If your core product has quality issues, more funding just means more defective units at scale. Fix the product first, then grow."
        ),
        StartupFailure(
            reason: "You ignored what users actually wanted",
            backgroundColor: Color(red: 0.70, green: 0.82, blue: 0.95),
            accentColor: Color(red: 0.52, green: 0.65, blue: 0.82),
            companyName: "Doppler Labs",
            story: "Doppler Labs created Here One — wireless earbuds that could filter and augment real-world sound. You could lower the volume of a crying baby, boost a speaker's voice, or add effects to live music. The technology was genuinely impressive. But at $299, the earbuds had terrible battery life (just 2-3 hours), connectivity issues, and a confusing app. Users wanted reliable wireless earbuds that sounded great. Doppler gave them a science experiment. The company shut down in November 2017 after failing to secure additional funding.",
            improvement: "Doppler Labs should have nailed the basics first — battery life, connectivity, and audio quality — before layering on the augmented audio features. They could have launched with a simpler, cheaper product that worked reliably, then added the fancy sound manipulation in a premium version. Users will forgive missing features but won't forgive a product that doesn't do the basics well.",
            advice: "Innovation is exciting, but users prioritize reliability over novelty. Make sure your product does the basics brilliantly before adding breakthrough features. A product that does one thing well beats a product that does five things poorly."
        ),
        StartupFailure(
            reason: "Your timing was catastrophically wrong",
            backgroundColor: Color(red: 0.85, green: 0.92, blue: 0.75),
            accentColor: Color(red: 0.68, green: 0.80, blue: 0.55),
            companyName: "Webvan",
            story: "Webvan was an online grocery delivery service that launched in 1999 during the dot-com boom. The vision was right — people ordering groceries online for home delivery. The company raised $375 million in its IPO and spent lavishly on warehouses, delivery infrastructure, and rapid expansion to multiple cities. But in 1999, only 30% of Americans were online. Broadband was rare. People weren't comfortable entering credit cards on websites. Webvan burned through its cash trying to build demand that didn't yet exist and went bankrupt in 2001.",
            improvement: "Webvan should have started in a single city, proven the economics, and grown slowly. Instead of building massive automated warehouses, they could have used existing grocery store inventory and focused on the delivery logistics. They were essentially right about the future — Instacart, Amazon Fresh, and others proved it — but 15 years too early.",
            advice: "Being right about the future and being right about the timing are two different things. The best idea in the world will fail if the market isn't ready. Start small, prove demand, then scale."
        ),
        StartupFailure(
            reason: "You couldn't figure out how to make money",
            backgroundColor: Color(red: 0.92, green: 0.78, blue: 0.88),
            accentColor: Color(red: 0.78, green: 0.58, blue: 0.72),
            companyName: "Vine",
            story: "Vine, the 6-second looping video platform, was a cultural phenomenon. Acquired by Twitter before it even launched for $30 million in 2012, Vine spawned countless memes, launched creator careers, and had 200 million monthly viewers. But Twitter never figured out how to monetize it. There was no ad platform, no creator fund, no revenue sharing. Top creators left for YouTube and Instagram where they could actually make money. When Instagram launched 15-second videos, Vine's unique advantage evaporated. Twitter shut Vine down in January 2017.",
            improvement: "Twitter should have built a creator monetization system — ads, tipping, brand partnerships — to keep top creators on the platform. They also should have evolved the format, extending video length as user behavior changed, instead of rigidly sticking to 6 seconds. Investing in the platform's growth instead of neglecting it within Twitter's larger strategy would have made all the difference.",
            advice: "A massive user base means nothing without a business model. If your creators can't make money on your platform, they'll go where they can. Treat your platform as a business, not just a product."
        ),
        StartupFailure(
            reason: "Your ego was bigger than your product",
            backgroundColor: Color(red: 0.78, green: 0.88, blue: 0.82),
            accentColor: Color(red: 0.58, green: 0.72, blue: 0.65),
            companyName: "Juicero",
            story: "Juicero raised $120 million to build a $400 Wi-Fi-connected juicer that squeezed proprietary juice packs. The machine was over-engineered — with custom parts, aircraft-grade aluminum, and enough force to lift two Teslas. Then Bloomberg revealed that you could squeeze the juice packs by hand and get the same result. The internet erupted. The $400 machine was literally unnecessary. The company slashed the price to $200, but the damage was done. Juicero shut down in September 2017, becoming Silicon Valley's favorite punchline.",
            improvement: "Maybe don't build a $400 machine for something hands can do? Juicero could have focused on the juice packs alone as a subscription business — fresh, pre-portioned, organic juice delivered to your door. The machine was an ego project born from the Silicon Valley obsession with disrupting things that don't need disrupting.",
            advice: "Not everything needs to be \"disrupted\" by technology. Sometimes the simplest solution is the best one. Validate that your hardware actually adds value before spending $120 million on it."
        ),
        StartupFailure(
            reason: "You underestimated the power of anonymity to destroy",
            backgroundColor: Color(red: 0.88, green: 0.82, blue: 0.95),
            accentColor: Color(red: 0.72, green: 0.62, blue: 0.85),
            companyName: "Yik Yak",
            story: "Yik Yak was an anonymous social media app that let users post short messages visible to everyone within a 5-mile radius. It exploded on college campuses in 2013-2014, reaching a $400 million valuation. But anonymity bred toxicity — cyberbullying, threats, and harassment became rampant. Schools banned it. When Yik Yak tried to fix things by requiring usernames, the core appeal vanished. Users left in droves. The company shut down in 2017, selling its engineering team and IP to Square for just $1 million.",
            improvement: "Yik Yak needed robust content moderation from day one. They could have implemented community-driven moderation, AI filtering, or reputation systems that preserved some anonymity while discouraging abuse. They also shouldn't have removed anonymity entirely — they needed a middle ground that kept the fun while blocking the harm.",
            advice: "Anonymity is a double-edged sword. If your product relies on it, build powerful moderation tools BEFORE you scale, not after the damage is done."
        ),
        StartupFailure(
            reason: "You let a bigger player eat your lunch",
            backgroundColor: Color(red: 0.72, green: 0.88, blue: 0.88),
            accentColor: Color(red: 0.52, green: 0.72, blue: 0.72),
            companyName: "Rdio",
            story: "Rdio was a music streaming service launched in 2010 by the co-founders of Skype. It was widely praised for having the best design and user experience of any streaming service. Critics and music lovers preferred it over Spotify. But Rdio couldn't match Spotify's aggressive growth spending and label deals. Spotify raised billions and offered generous free tiers. Rdio tried to compete on quality over quantity but couldn't sustain itself. It filed for bankruptcy in 2015 and was acquired by Pandora for $75 million — a fraction of what it could have been worth.",
            improvement: "Rdio needed to be more aggressive with fundraising and marketing. A superior product means nothing if nobody knows about it. They should have secured exclusive content deals or found a niche (audiophiles, artists) instead of trying to compete head-to-head with Spotify's war chest.",
            advice: "The best product doesn't always win. Distribution, marketing, and funding matter just as much as product quality. If you're in a winner-take-all market, you need to play to win, not just play to be good."
        ),
        StartupFailure(
            reason: "Your business model was mathematically impossible",
            backgroundColor: Color(red: 0.95, green: 0.72, blue: 0.72),
            accentColor: Color(red: 0.82, green: 0.52, blue: 0.52),
            companyName: "MoviePass",
            story: "MoviePass offered unlimited movie theater tickets for $9.95 per month — when a single ticket cost $12-15. The math never worked. For every subscriber who watched even one movie, MoviePass lost money. The company was subsidizing moviegoing at a massive loss, hoping to somehow monetize the data or negotiate deals with theaters. At its peak, MoviePass had 3 million subscribers and was hemorrhaging $20-40 million per month. The company ran out of cash, couldn't process transactions, and shut down in 2019.",
            improvement: "MoviePass should have started at a sustainable price point (3-4 movies per month, not unlimited). They needed theater partnership deals BEFORE launching, not after. The data monetization thesis needed to be validated before burning hundreds of millions hoping it would work.",
            advice: "If your unit economics are negative and your plan to become profitable requires something that hasn't been proven yet, you're gambling with investor money. Make sure the math works at a basic level before scaling."
        ),
        StartupFailure(
            reason: "You created a weapon disguised as a toy",
            backgroundColor: Color(red: 0.82, green: 0.90, blue: 0.72),
            accentColor: Color(red: 0.65, green: 0.78, blue: 0.52),
            companyName: "Secret",
            story: "Secret was an anonymous sharing app where users could post secrets that would be shared with friends-of-friends. It launched in 2014 and quickly raised $35 million at a $100 million valuation. The concept was simple: share what you really think without your name attached. But Secret became a breeding ground for gossip, workplace harassment, and malicious rumors. People used it to spread lies about coworkers, ex-partners, and public figures. Co-founder David Byttow shut it down in 2015 and returned money to investors, acknowledging the product caused harm.",
            improvement: "Secret needed to focus on positive anonymous expression — gratitude, confessions, vulnerable truths — rather than becoming a gossip engine. Content moderation, anti-harassment features, and community guidelines should have been core from day one, not an afterthought.",
            advice: "If your product can be easily weaponized against individuals, you have a moral obligation to prevent that. Sometimes shutting down is the right thing to do. Credit to the founder for recognizing this."
        ),
        StartupFailure(
            reason: "You spent millions on marketing instead of the product",
            backgroundColor: Color(red: 0.95, green: 0.88, blue: 0.72),
            accentColor: Color(red: 0.85, green: 0.75, blue: 0.52),
            companyName: "Pets.com",
            story: "Pets.com became the poster child of the dot-com bubble. The online pet supply retailer spent lavishly on marketing, including a famous Super Bowl ad featuring a sock puppet mascot. The puppet became a pop culture icon. But behind the marketing blitz, the business was shipping heavy, low-margin products (dog food, cat litter) at prices below cost. Pets.com was selling a $30 bag of dog food for $25 and then paying $10 to ship it. The company burned through $300 million and went from IPO to liquidation in just 268 days.",
            improvement: "Pets.com should have focused on high-margin, lightweight products first (toys, accessories, medications) and built a loyal customer base before expanding into heavy commodities. They also needed a regional fulfillment strategy to reduce shipping costs. Most importantly, they shouldn't have spent millions on Super Bowl ads before proving the business model worked.",
            advice: "Marketing can't fix broken unit economics. If you lose money on every sale, more sales just means more losses. Prove the business model works profitably on a small scale before spending on awareness."
        ),
        StartupFailure(
            reason: "You raised too much money too fast",
            backgroundColor: Color(red: 0.75, green: 0.85, blue: 0.98),
            accentColor: Color(red: 0.55, green: 0.68, blue: 0.88),
            companyName: "Color Labs",
            story: "Color Labs raised $41 million before even launching its product — a photo-sharing app that used proximity to group photos from people at the same event. When it launched in 2011, reviews were brutal. The app was confusing, buggy, and solved a problem nobody had. Users didn't want their photos automatically shared with strangers nearby. The massive funding created unrealistic expectations and media scrutiny. Every misstep was amplified because of the absurd pre-launch valuation. Color Labs pivoted multiple times before being acquired by Apple in 2012 for just its talent — the product was abandoned entirely.",
            improvement: "Color Labs should have launched a basic MVP, gathered real user feedback, and iterated before raising tens of millions. The proximity photo-sharing concept needed validation with real users, not just investors. Starting with a modest raise and proving product-market fit would have given them room to experiment without the spotlight.",
            advice: "Raising too much money too early can be as dangerous as too little. It creates pressure to justify the valuation, attracts unwanted scrutiny, and removes the urgency to find product-market fit. Stay lean until you know what you're building."
        ),
        StartupFailure(
            reason: "You couldn't evolve when the world changed",
            backgroundColor: Color(red: 0.85, green: 0.78, blue: 0.72),
            accentColor: Color(red: 0.68, green: 0.58, blue: 0.52),
            companyName: "Friendster",
            story: "Friendster was one of the first social networks, launching in 2002 — a full two years before Facebook. It accumulated over 100 million users and was offered $30 million by Google (which the founder refused). But Friendster's technology couldn't scale. Pages took 20-40 seconds to load. The site crashed constantly. When Facebook and MySpace offered faster, better experiences, users migrated en masse. Friendster tried to pivot to a social gaming platform in Southeast Asia but couldn't recapture the magic. It finally shut down in 2015.",
            improvement: "Friendster should have invested heavily in infrastructure and engineering talent to fix the performance issues that were driving users away. They also should have taken Google's acquisition offer when they had the chance. Being first doesn't matter if you can't maintain the experience that attracted users in the first place.",
            advice: "Being first to market gives you a head start, not a guaranteed win. If you can't scale your technology and maintain quality as you grow, faster competitors will eat your lunch. Infrastructure isn't glamorous, but it's essential."
        ),
        StartupFailure(
            reason: "You scaled a broken process",
            backgroundColor: Color(red: 0.92, green: 0.85, blue: 0.80),
            accentColor: Color(red: 0.78, green: 0.68, blue: 0.60),
            companyName: "Homejoy",
            story: "Homejoy was an on-demand home cleaning service that launched in 2012. It offered $19 introductory cleanings and grew rapidly, raising $38 million in funding. The problem? Customers would use the cheap first cleaning, then hire the cleaner directly, bypassing Homejoy entirely. Worker retention was terrible — cleaners were classified as contractors but treated like employees, leading to lawsuits. The unit economics never worked because the customer acquisition cost was astronomical and retention was abysmal. Homejoy shut down in 2015.",
            improvement: "Homejoy needed to build loyalty with both customers and cleaners. A subscription model, quality guarantees, and insurance/benefits for cleaners would have created stickiness. The $19 introductory price created price-sensitive customers who had no incentive to stay. They should have focused on value and convenience rather than undercutting prices.",
            advice: "If your customers and service providers both have strong incentives to cut you out of the equation, your marketplace has a fundamental structural problem. Build real value that makes disintermediation less attractive."
        ),
        StartupFailure(
            reason: "You tried to disrupt trust itself",
            backgroundColor: Color(red: 0.80, green: 0.92, blue: 0.85),
            accentColor: Color(red: 0.60, green: 0.78, blue: 0.68),
            companyName: "Beepi",
            story: "Beepi was an online used car marketplace that promised to eliminate dealerships. Customers could buy and sell cars entirely online, with Beepi handling inspection, delivery, and a 10-day return policy. The company raised $150 million and was valued at $560 million. But behind the scenes, Beepi was burning $7 million per month. Executive spending was extravagant — $10,000 monthly office flower budgets and lavish perks. The company failed to reach enough markets to achieve scale, and the cost of inspecting and delivering individual cars was unsustainable. Beepi shut down in 2017.",
            improvement: "Beepi needed to control costs ruthlessly and prove the model in one market before expanding. The executive spending culture was toxic and wasteful. They also needed to find a way to reduce per-transaction costs, perhaps by partnering with existing service centers instead of building everything in-house.",
            advice: "Culture starts at the top. If leadership is spending lavishly while the business loses millions, it signals a fundamental misalignment of priorities. Frugality isn't just about saving money — it's about respecting the mission."
        ),
        StartupFailure(
            reason: "Even genius founders can build the wrong product",
            backgroundColor: Color(red: 0.88, green: 0.75, blue: 0.85),
            accentColor: Color(red: 0.72, green: 0.55, blue: 0.68),
            companyName: "Essential Phone",
            story: "Essential was founded by Andy Rubin — the creator of Android. With that pedigree, the company raised $330 million and launched the Essential Phone PH-1 in 2017. The phone had a unique design with a titanium frame and modular accessories. But it launched with a terrible camera, buggy software, and at $699 — competing directly with the iPhone and Pixel. Sales were dismal — only 150,000 units in the first year. The modular accessories ecosystem never materialized. Essential canceled the PH-2 and shut down in 2020.",
            improvement: "Rubin's name wasn't enough to compete with Apple and Google in hardware. Essential should have focused on a niche — privacy-focused phone, developer phone, or enterprise device — instead of trying to be a mainstream flagship. The modular concept needed a committed ecosystem of partners to work.",
            advice: "A famous founder doesn't guarantee product-market fit. The smartphone market is brutally competitive, and going head-to-head with trillion-dollar companies requires more than good design — it requires a compelling reason for consumers to switch."
        ),
    ]
}
