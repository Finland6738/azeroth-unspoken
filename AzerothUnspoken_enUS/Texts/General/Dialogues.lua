-- English texts of the ambient dialogues (step S8). The rules are in Data/RegistryDialogues.lua, the structure of
-- nodes and answers in Data/Dialogues.lua. First-person lines of the NPC in an everyday register: the window labels
-- them "addon ambient dialogue" and they never go to chat. Each tag has its own character (neutral, of one who knows the
-- player or not, gruff, jovial, warm, formal, terse, of a specific NPC); the neutral ones hold for every temperament.
-- No prices, quests, news from Azeroth's chronicles or promises the game does not keep.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:AddTexts("enUS", {
	---------------------------------------------------------------------------
	-- INNKEEPER
	---------------------------------------------------------------------------
	["npcd.innkeeper.open.n1"] = {
		"Welcome, traveler. There's room by the fire, if the road has worn you down.",
		"Come in. The hearth is lit and nobody will ask where you're from.",
	},
	["npcd.innkeeper.open.n2"] = {
		"Make yourself at home. A table, a bed, or just a little quiet?",
		"There you are. The wind stays out and the talk comes in. What do you need?",
	},
	["npcd.innkeeper.open.n3"] = {
		"Another day on the road, by the look of those boots. Sit down, catch your breath.",
		"You've come to the right place to stop walking. For a while, at least.",
	},
	["npcd.innkeeper.open.known1"] = {
		"You again! The table by the hearth is just as you left it.",
		"I see you here often. A face that comes back does one good.",
		"Well met again. Your usual corner is free, if you like.",
	},
	["npcd.innkeeper.open.nick1"] = {
		"Ah, {nickname}! Your corner by the fire is free, as if it knew.",
		"{nickname}, back again. Sit, sit: the stew will not keep.",
	},
	["npcd.innkeeper.open.stranger1"] = {
		"I don't know you yet. But the fire warms everyone alike.",
		"New around here? Then let's get acquainted over a mug.",
	},
	["npcd.innkeeper.open.again1"] = {
		"Back for news? I've got some fresh news, or nearly.",
		"Last time I told you what was going round on the road. Today it's something else.",
	},
	["npcd.innkeeper.open.gruff1"] = {
		"Room, table or nothing. I'm not standing here guessing.",
		"The hearth warms, the mug costs. Sit or step aside.",
	},
	["npcd.innkeeper.open.gruff2"] = {
		"Wipe your boots. Then talk to me.",
		"If you want comfort, wrong door. If you want a bench, you've found one.",
	},
	["npcd.innkeeper.open.jovial1"] = {
		"Ah, a customer! I mean, a guest! I mean, a friend who hasn't paid yet!",
		"In, in! The stories are free and the soup nearly is.",
	},
	["npcd.innkeeper.open.jovial2"] = {
		"What a day for sitting down! Any day is, in here.",
		"You look like someone with a story to tell. I've the tankard, you've the story: deal.",
	},
	["npcd.innkeeper.open.warm1"] = {
		"It shows you've walked a long way. Sit down, nobody here is in a hurry.",
		"Good to see you arrive in one piece. Come, there's always room by the fire.",
	},
	["npcd.innkeeper.open.warm2"] = {
		"Whatever brings you here, pull up a chair. The rest sorts itself out.",
		"Hungry, sleepy, or just in need of a voice? All of it is welcome here.",
	},
	["npcd.innkeeper.open.farley1"] = {
		"An innkeeper's trade is simple: the happier they are, the more they order. So be happy, and order!",
		"This inn has seen more adventurers than I can count. Nearly all of them paid.",
	},
	["npcd.innkeeper.open.farley2"] = {
		"If you're looking for work, know that here we talk work only on a full stomach.",
		"A good mug is like good advice: best taken sitting down.",
	},
	["npcd.innkeeper.open.firebrew1"] = {
		"A full mug is the best advice I know, and the cheapest too!",
		"Every story is better with something to drink beside it. Shall I pour yours?",
	},
	["npcd.innkeeper.open.gryshka1"] = {
		"Speak. I've little time, and I sell it dear.",
		"If you want a bed, say so. If you want a chat, tell me what you pay.",
	},
	["npcd.innkeeper.news.n1"] = {
		"They say the road is quiet. I trust customers who come back, not rumors.",
		"A trader was talking about nervous horses yesterday. Could be the wind, could be something else.",
	},
	["npcd.innkeeper.news.n2"] = {
		"News? The usual: prices up, boots worn thin, someone leaving and someone coming back.",
		"Seems someone left a fire burning on the trail and walked away without looking back.",
	},
	["npcd.innkeeper.news.n3"] = {
		"Depends who you ask. To the caravan drivers the world's falling apart; to the children it's just begun.",
		"One thing I know: those who travel in company arrive more often. It's little, but it's true.",
	},
	["npcd.innkeeper.news.gruff1"] = {
		"News? It costs as much as wine. Order first, then maybe.",
		"I don't sell chatter. If you need some, the table at the back is full of it.",
	},
	["npcd.innkeeper.news.jovial1"] = {
		"Ah, the news! The best: the broth is good today! The second: yesterday it wasn't.",
		"They say a rooster woke half the village at two in the morning. Culprit never found.",
	},
	["npcd.innkeeper.news.warm1"] = {
		"Mostly good things: a wedding not far off, a harvest coming in well. The bad ones I save for after supper.",
		"I hear travelers have been seen smiling on the road again. Does the heart good.",
	},
	["npcd.innkeeper.news.known1"] = {
		"I'll tell you this: people are on edge and can't say why. Keep your eyes open, nothing more.",
		"With you I can speak plainly: rumors change, but one stays. Those who trust too much pay. Those who never trust pay more.",
	},
	["npcd.innkeeper.news.farley1"] = {
		"Half the world passes through here, and each leaves a rumor on the table along with the coins. I collect both.",
		"The best news comes from the hungry. One bowl of soup, and three tales come out.",
	},
	["npcd.innkeeper.more.n1"] = {
		"More than that I don't know, and what I don't know I don't make up.",
		"The rest is told by those who saw it. I hear from afar, and from afar everything looks bigger.",
	},
	["npcd.innkeeper.more.n2"] = {
		"If you want to know more, walk and ask around. True stories have legs.",
		"One rumor isn't worth a coin, but three alike begin to look like the truth.",
	},
	["npcd.innkeeper.more.gruff1"] = {
		"That's enough. The rest costs you a mug.",
		"I'm no town crier. Sit or go.",
	},
	["npcd.innkeeper.more.jovial1"] = {
		"The rest? The rest is so absurd I should charge admission!",
		"I'm out of rumors, but tomorrow brings new ones. An innkeeper's trade is waiting for talk.",
	},
	["npcd.innkeeper.more.known1"] = {
		"Trusting you: people talk of something on the road, but I think it's only evening coming early.",
		"You don't lie to someone who comes back: I know nothing more.",
	},
	["npcd.innkeeper.more.stranger1"] = {
		"I don't know you well enough to tell you the rest. Come back once I've seen you a few times.",
		"The rest I tell to those I've already served. It's not mistrust, it's the trade.",
	},
	["npcd.innkeeper.rest.n1"] = {
		"There are beds, and the sheets are changed more often than they say.",
		"A room, a fire, a door that closes: it's all you need to sleep in peace.",
	},
	["npcd.innkeeper.rest.n2"] = {
		"Sit where you like, rest as long as you like. The fire won't mind if you take hours.",
		"Rest is the cheapest thing I sell, and the dearest to those who don't take it.",
	},
	["npcd.innkeeper.rest.n3"] = {
		"To travelers I advise sleeping before deciding, not after. Decisions are kinder in the morning.",
		"The room at the end is quiet. The window faces the yard: no view, no noise.",
	},
	["npcd.innkeeper.rest.gruff1"] = {
		"The bed's hard, the door locks. You need nothing more to sleep.",
		"Snoring is free. Waking the others isn't.",
	},
	["npcd.innkeeper.rest.jovial1"] = {
		"The mattress is so soft someone forgot a dream in it. If you find it, it's yours!",
		"Sleep away: I'll wake you only if the house is on fire, and even then politely!",
	},
	["npcd.innkeeper.rest.warm1"] = {
		"Rest, truly. The world is waiting for you and can wait one more night.",
		"An extra blanket, if you like. I don't let the cold in here.",
	},
	["npcd.innkeeper.rest.known1"] = {
		"The room you like is free. I kept an eye on it.",
		"There's always a quiet corner for you. You know it.",
	},
	["npcd.innkeeper.rest.gryshka1"] = {
		"Bed, roof, door. The rest is luxury.",
		"Sleep. If there's a problem, you'll see it in the morning.",
	},
	["npcd.innkeeper.rest.firebrew1"] = {
		"The best rest? After a good mug and a fine song!",
		"The bed is comfortable, but the real secret is the fire: it rocks you to sleep without your noticing.",
	},
	["npcd.innkeeper.sit.n1"] = {
		"Good. Stay until the fire has warmed the strength back into you. Then the road will call again.",
		"Breathe. Time runs slower here, and nobody will remind you it's passing.",
	},
	["npcd.innkeeper.sit.n2"] = {
		"There, that's how it's done. A little stillness is worth a hundred steps.",
		"Make room on the bench. If someone talks too much, pretend to listen.",
	},
	["npcd.innkeeper.sit.gruff1"] = {
		"Sit, then. And leave my stool alone.",
		"Staying? Fine. Staying, but quiet.",
	},
	["npcd.innkeeper.sit.jovial1"] = {
		"Ah, a customer who stays! I'll light a candle in your honor!",
		"The fire greets you, the bench embraces you, the mug awaits you!",
	},
	["npcd.innkeeper.thanks.n1"] = {
		"Don't mention it. You'll be back, if the road allows.",
		"Think nothing of it. A sincere thank-you warms more than wine.",
	},
	["npcd.innkeeper.thanks.n2"] = {
		"No trouble at all. Here a thank-you is worth a seat.",
		"You're welcome. Kind things cost little and return much.",
	},
	["npcd.innkeeper.thanks.gruff1"] = {
		"Yes, yes. Go on, the fire won't light itself.",
		"Hm. If you must thank me, order something.",
	},
	["npcd.innkeeper.thanks.jovial1"] = {
		"I accept thanks in coins or smiles! I've had the smile already.",
		"Thanks to you for listening! Innkeepers live on attentive ears.",
	},
	["npcd.innkeeper.bye.n1"] = {
		"Safe travels. And if the road goes wrong, the door here is always the same one.",
		"May the wind be your friend. Drop in if you like.",
	},
	["npcd.innkeeper.bye.n2"] = {
		"Farewell. The fire stays lit, as a rule.",
		"See you soon, traveler. Eat, sleep, walk: in that order, if you can.",
	},
	["npcd.innkeeper.bye.gruff1"] = {
		"Go. Don't slam the door.",
		"Farewell. The door's suffered enough.",
	},
	["npcd.innkeeper.bye.jovial1"] = {
		"Farewell! And remember: if you lose the road, I always have a bed!",
		"Come back soon, and bring some stories! Mine ran out long ago!",
	},
	["npcd.innkeeper.bye.warm1"] = {
		"Come back soon, and take care. The world is large, but my door is small and knows you.",
		"Go gently, and don't forget to eat. We'll be waiting here.",
	},
	["npcd.innkeeper.bye.known1"] = {
		"Until next time, friend: your usual spot awaits you.",
		"Come back whenever you like. One always returns home, even if only for a mug.",
	},
	["npcd.innkeeper.bye.farley1"] = {
		"Farewell! If the road treats you well, speak well of this inn too!",
		"Safe journey! And if you reach another inn, remember: our soup was better.",
	},

	---------------------------------------------------------------------------
	-- MERCHANT
	---------------------------------------------------------------------------
	["npcd.merchant.open.n1"] = {
		"Browse freely. If you don't see what you want, ask: the best stock is out back.",
		"Welcome! Honest goods at honest prices, or what passes for them.",
	},
	["npcd.merchant.open.n2"] = {
		"The carts came in on time today. A rare event: make the most of it.",
		"Whoever buys calmly buys better. Whoever buys in a hurry buys me.",
	},
	["npcd.merchant.open.n3"] = {
		"Pick it up, check it, turn it over. Good things aren't afraid of inspection.",
		"A coin well spent is worth two wasted. Let's see what you need.",
	},
	["npcd.merchant.open.known1"] = {
		"My favorite customer! Well, one of the few who comes back.",
		"Welcome back. The stall is the same, but the goods change more often than you'd think.",
	},
	["npcd.merchant.open.nick1"] = {
		"{nickname}! I had a feeling you would turn up today.",
		"Look who it is: {nickname}. For you I will even dust the good shelf.",
	},
	["npcd.merchant.open.stranger1"] = {
		"New around here? A word of advice: the stall is honest, the price less so. Kidding. Mostly.",
		"Never seen you before: good, new customers still have all their coins.",
	},
	["npcd.merchant.open.again1"] = {
		"Back to look again? The stall hasn't changed, but the hurry is yours.",
		"Here again with a question about the goods? You could sell them yourself by now.",
	},
	["npcd.merchant.open.gruff1"] = {
		"Buying or looking? Here we do one thing at a time.",
		"A price is a price. If you don't like it, there's always the road.",
	},
	["npcd.merchant.open.gruff2"] = {
		"Touching is free, breaking costs.",
		"Speak plainly: what do you want? I haven't all day.",
	},
	["npcd.merchant.open.jovial1"] = {
		"Ah, a customer! My best day begins now!",
		"Come, come! Every purchase comes with a free smile!",
	},
	["npcd.merchant.open.jovial2"] = {
		"If something catches your eye, say it out loud: the goods get touched and the price might, too.",
		"Today my discount is my charm. The price tag, mind you, stays the same!",
	},
	["npcd.merchant.open.warm1"] = {
		"Take the time you need. Buy or not, you brought good company.",
		"If you want advice, ask: I'd rather sell one right thing than ten wrong ones.",
	},
	["npcd.merchant.wares.n1"] = {
		"A bit of everything: what you need for the road, what you need after, and something nobody needs but everyone likes.",
		"The goods speak for themselves. I merely try not to interrupt.",
	},
	["npcd.merchant.wares.n2"] = {
		"Look on the top shelf, hardly anyone reaches it: the best things rest there in peace.",
		"Everything you see has passed through more hands than you'd believe. And it's all still here.",
	},
	["npcd.merchant.wares.n3"] = {
		"Depends what you want: survival, comfort or vanity. The first takes little, the others never enough.",
		"I won't tell you what to buy. I'll tell you well-made things are recognizable: they last and don't boast.",
	},
	["npcd.merchant.wares.gruff1"] = {
		"The goods are over there. Look at them, don't stare.",
		"More than you see I haven't got. And I don't apologize.",
	},
	["npcd.merchant.wares.jovial1"] = {
		"Everything's for sale! Except my good humor: that's exclusive!",
		"I've got everything, and if I haven't got the everything, I've a friend who has!",
	},
	["npcd.merchant.wares.known1"] = {
		"You know the stall better than I do. Go ahead, I'll leave you in peace.",
		"One returning customer to another: the best things go quickly.",
	},
	["npcd.merchant.haggle.n1"] = {
		"Haggle? I can listen, and the price listens with me. Then it stays as it is.",
		"Haggling is a dance: I step back, you step forward, and in the end we're where we started.",
	},
	["npcd.merchant.haggle.n2"] = {
		"I give no discounts, but I'll give you a smile. It's all I can cut.",
		"All I can offer is advice: buy only what you'll use. The best discount is not spending on nothing.",
	},
	["npcd.merchant.haggle.gruff1"] = {
		"No haggling. End of discussion.",
		"If the price doesn't suit, the fault isn't mine. Look elsewhere.",
	},
	["npcd.merchant.haggle.jovial1"] = {
		"Haggle with me? Brave! I'll lose, but with style!",
		"Come on, let's try: you offer a joke, I say no, and we all laugh!",
	},
	["npcd.merchant.haggle.known1"] = {
		"For a longtime customer I'd gladly make an exception. But the books, sadly, don't see who you are.",
		"You and I understand each other. The price stays, but the tone I say it in is kinder.",
	},
	["npcd.merchant.haggle.stranger1"] = {
		"With strangers the price is the price. Come back when we've seen each other a bit and we'll talk again.",
		"First you buy, then you get acquainted, then maybe you haggle. Usually it ends at the first step.",
	},
	["npcd.merchant.news.n1"] = {
		"News travels by cart: it arrives late, but it arrives. The latest: prices aren't coming down.",
		"Buyers talk, sellers listen. Lately everyone talks of long roads and short pockets.",
	},
	["npcd.merchant.news.n2"] = {
		"They say travelers are on the move again, more than usual. Good for me, less so for the stock.",
		"One true piece of news: those who sell well don't talk about it.",
	},
	["npcd.merchant.news.gruff1"] = {
		"This is a stall, not an inn. Buy or move along.",
		"I've no news. I have goods.",
	},
	["npcd.merchant.news.jovial1"] = {
		"The best news? You're here! The rest is dullness and prices.",
		"I hear a customer haggled for three hours and then bought what they wanted from the start. Happens.",
	},
	["npcd.merchant.news.known1"] = {
		"One rumor for you: don't trust anyone selling by lantern light. Don't say I didn't warn you.",
		"With you I can say it: life goes better if you trust few and are seen by many.",
	},
	["npcd.merchant.thanks.n1"] = {
		"You're welcome. And if you change your mind about the price, I'm here.",
		"A thank-you doesn't weigh and doesn't break. I'll gladly keep it.",
	},
	["npcd.merchant.thanks.n2"] = {
		"Think nothing of it. Kind customers are my favorite goods.",
		"No trouble at all. Come back if you need anything else.",
	},
	["npcd.merchant.thanks.gruff1"] = {
		"Yes. Next.",
		"Hm. Welcome.",
	},
	["npcd.merchant.thanks.jovial1"] = {
		"Thank you! Every thank-you is worth one smile and two coins... Kidding. One smile.",
		"Too kind! Keep it up and I'll be your customer.",
	},
	["npcd.merchant.bye.n1"] = {
		"Safe road, and carry useful things.",
		"Farewell. Good goods wait for good buyers.",
	},
	["npcd.merchant.bye.n2"] = {
		"Come back when you need something. Or even if you don't.",
		"Until next time. The stall stays here, and so do I.",
	},
	["npcd.merchant.bye.gruff1"] = {
		"Goodbye. The door's that way.",
		"Go on, then. The rest is my business.",
	},
	["npcd.merchant.bye.jovial1"] = {
		"See you soon! The stall waves, so do I, the purse I can't say.",
		"Farewell! And remember: every thing you buy is a memory that weighs!",
	},
	["npcd.merchant.bye.known1"] = {
		"Until next time, friend: good customers show themselves by coming back.",
		"Always a pleasure. The stall is yours, whenever you like.",
	},

	---------------------------------------------------------------------------
	-- GUARD
	---------------------------------------------------------------------------
	["npcd.guard.open.n1"] = {
		"Good day. Keep your hands off other people's weapons and all will be well.",
		"Quiet roads today. Let's keep it that way.",
	},
	["npcd.guard.open.n2"] = {
		"If you need something, ask. If you're looking for trouble, I warn you: they find it faster here than elsewhere.",
		"I'm here to keep things in order. As far as possible, people too.",
	},
	["npcd.guard.open.n3"] = {
		"Another traveler. Good: it means the road is still open.",
		"Speak. I've time as long as nobody's shouting.",
	},
	["npcd.guard.open.known1"] = {
		"I recognize you. So far you've bothered nobody, which suits me.",
		"You again. Good sign: trouble doesn't come back to say hello.",
	},
	["npcd.guard.open.nick1"] = {
		"{nickname}. Quiet watch so far. Keep it that way.",
		"Evening, {nickname}. Nothing to report, which is how I like it.",
	},
	["npcd.guard.open.stranger1"] = {
		"I don't know you. No trouble, as long as you bring none.",
		"New? Then a single rule: be kind and we'll get along.",
	},
	["npcd.guard.open.terse1"] = {
		"Say it quick.",
		"Go on, speak.",
	},
	["npcd.guard.open.terse2"] = {
		"No drawn weapons. No jokes.",
		"Respect the line and go your way.",
	},
	["npcd.guard.open.formal1"] = {
		"Greetings, wayfarer. In this land peace is everyone's duty, and I keep a part of it.",
		"My charge is simple: to watch. If you have questions, the watch can wait a moment.",
	},
	["npcd.guard.open.formal2"] = {
		"May your road be safe. My duty is to make it so, as far as I can.",
		"A good day to you. Order is made of small things, and you are a good one.",
	},
	["npcd.guard.open.gruff1"] = {
		"Speak. But if it's a complaint, write it down: my ears are tired.",
		"What now? I hope nothing's broken.",
	},
	["npcd.guard.open.dughan1"] = {
		"A quiet place is kept with few rules and much patience. I have the first, and I try to have the second.",
		"If you see anything wrong, tell me or someone who dresses like me. Keeping watch is a job of ears more than swords.",
	},
	["npcd.guard.danger.n1"] = {
		"Dangers are always there. The trick is not to seek them and not pretend they don't exist.",
		"Beyond the walls the road changes fast: the farther you go, the more company you need.",
	},
	["npcd.guard.danger.n2"] = {
		"The patrols do what they can, but cover little. Common sense does the rest.",
		"If you hear a silence too long, slow down. If you hear a noise too close, stop.",
	},
	["npcd.guard.danger.terse1"] = {
		"Outside, careful. Inside, calm.",
		"Long road, ready hands.",
	},
	["npcd.guard.danger.formal1"] = {
		"Risks depend on the road and the one who walks it. Prudence and order are the best armor.",
		"I won't say the world is safe: it would be a lie. I'll say those who travel wisely arrive more often.",
	},
	["npcd.guard.danger.gruff1"] = {
		"Dangers? Everywhere. The real ones are those you don't notice.",
		"I won't say where: if I do, you'll go.",
	},
	["npcd.guard.danger.known1"] = {
		"I'll tell you plainly: keep your eyes up and your back covered. I've seen enough of you to know you can look after yourself.",
		"With you I can be frank: I won't tell you to be careful, because you already are.",
	},
	["npcd.guard.danger.dughan1"] = {
		"Trouble always comes from somewhere. My task is that it doesn't come from here.",
		"Those who ask me about dangers have usually met them. To those who haven't, I wish it stays that way.",
	},
	["npcd.guard.directions.n1"] = {
		"Follow the main road and read the signs: every trade has its own, and all are clearer than I am.",
		"If you're lost, ask someone with work-stained hands. They always know where they're going.",
	},
	["npcd.guard.directions.n2"] = {
		"The sun rises on one side and sets on the other: the oldest map, and the most reliable.",
		"Watch where people go: those in a hurry go where it's needed, strollers where it's pleasant.",
	},
	["npcd.guard.directions.terse1"] = {
		"Main road. Signs. That's all.",
		"Follow the crowd. Somebody knows where they're going.",
	},
	["npcd.guard.directions.formal1"] = {
		"I suggest the main road: safest and best marked. For details, ask those who practice the trade you seek.",
		"Let those who seek their way begin from the widest road: from there every path can be reached.",
	},
	["npcd.guard.directions.gruff1"] = {
		"See the road? Follow it. It isn't hard.",
		"If you want a map, you've the wrong fellow. I've got a spear.",
	},
	["npcd.guard.thanks.n1"] = {
		"Duty. Be well.",
		"No need. Keep the road clean.",
	},
	["npcd.guard.thanks.n2"] = {
		"That's fine. Safe onward journey.",
		"Noted. Even guards appreciate a thank-you now and then.",
	},
	["npcd.guard.thanks.terse1"] = {
		"Understood. Go.",
		"Yes. Move on.",
	},
	["npcd.guard.thanks.formal1"] = {
		"Your thanks are accepted. Proceed safely.",
		"It was a duty and a pleasure. May the road be light for you.",
	},
	["npcd.guard.bye.n1"] = {
		"Safe road. Don't be late.",
		"Take care out there. In here, it's usually all under control.",
	},
	["npcd.guard.bye.n2"] = {
		"Farewell. And remember: the law protects those who respect it.",
		"Go in peace. I stay here, as always.",
	},
	["npcd.guard.bye.terse1"] = {
		"Go.",
		"Move along.",
	},
	["npcd.guard.bye.formal1"] = {
		"May your path be smooth.",
		"Farewell. May peace go with you, and await you on your return.",
	},
	["npcd.guard.bye.known1"] = {
		"Take care, friend. I hope we see you again.",
		"Until next time. A face that brings no trouble is always welcome.",
	},
	["npcd.guard.bye.dughan1"] = {
		"Go in peace. And if you meet someone in trouble, help them: it costs almost nothing.",
		"Farewell. A day without incident is a day well spent.",
	},

	---------------------------------------------------------------------------
	-- FLIGHT MASTER
	---------------------------------------------------------------------------
	["npcd.flightmaster.open.n1"] = {
		"Where are we flying today? I've a rested mount and a clear route.",
		"Keep the straps tight and your stomach calm: the wind does the rest.",
	},
	["npcd.flightmaster.open.n2"] = {
		"Ready to leave? The beast always is: it's you who must decide.",
		"A flight is the most honest way to arrive: you can't pretend to be there already.",
	},
	["npcd.flightmaster.open.n3"] = {
		"Looking from above changes proportions. Many big things become small, and vice versa.",
		"You've a bit of sky ahead. Use it well.",
	},
	["npcd.flightmaster.open.known1"] = {
		"I know you: the one who never looks down. Or always does, and pretends not.",
		"Welcome back up here. The beast has sniffed you and doesn't object.",
	},
	["npcd.flightmaster.open.nick1"] = {
		"{nickname}! The beast lifted its head when you came up the path.",
		"Up again, {nickname}? The winds are kind today.",
	},
	["npcd.flightmaster.open.jovial1"] = {
		"Up, up! The sky is free, the ticket a little less!",
		"Where you're going you arrive flying head up. If you land, head up too!",
	},
	["npcd.flightmaster.open.gruff1"] = {
		"Where to? I haven't the whole day, nor the sky.",
		"Climb up, sit, touch nothing.",
	},
	["npcd.flightmaster.open.terse1"] = {
		"Route?",
		"Say where.",
	},
	["npcd.flightmaster.route.n1"] = {
		"Long enough to regret not having eaten, short enough not to regret it too much.",
		"The landscape rolls under you like a story told too fast. Enjoy it anyway.",
	},
	["npcd.flightmaster.route.n2"] = {
		"Up, glide, down. The first times it feels the ground moves: it's the other way round.",
		"If the wind is against us, the beast knows and goes around. Don't worry about the wind: worry about your hat.",
	},
	["npcd.flightmaster.route.n3"] = {
		"We know the route well. There are stretches where the world shows all at once, and a moment is enough to want to remember it.",
		"From above, roads look like threads. If you like, imagine holding one.",
	},
	["npcd.flightmaster.route.gruff1"] = {
		"Journey? Loud, windy, short. That's it.",
		"If you're sick, be sick downward.",
	},
	["npcd.flightmaster.route.jovial1"] = {
		"The journey's all ups and downs, like my life! But with a better view!",
		"Fun! Some scream, others pray, others laugh. Which will you be?",
	},
	["npcd.flightmaster.thanks.n1"] = {
		"Don't mention it. The wind does the work, I only hold the reins.",
		"Be kind to the sky and it'll be kind to you.",
	},
	["npcd.flightmaster.thanks.n2"] = {
		"You're welcome. A thank-you at altitude is worth double.",
		"Think nothing of it. Those who thank usually land better.",
	},
	["npcd.flightmaster.bye.n1"] = {
		"Clear skies.",
		"May the wind carry you where you wish, and bring you back when you wish.",
	},
	["npcd.flightmaster.bye.n2"] = {
		"Good flight, and if you land badly, land with style.",
		"Farewell. Keep your feet on the ground, when you're on it.",
	},
	["npcd.flightmaster.bye.jovial1"] = {
		"Farewell! If you fall, remember it's a form of flying!",
		"See you soon! The sky's big, there's room for your returns too!",
	},
	["npcd.flightmaster.bye.gruff1"] = {
		"Go. The wind doesn't wait.",
		"Farewell. Leave nothing on the saddle.",
	},

	---------------------------------------------------------------------------
	-- TRAINER
	---------------------------------------------------------------------------
	["npcd.trainer.open.n1"] = {
		"If you're here to learn, sit. If you're here to show off, wait your turn.",
		"Every craft has a beginning, and nobody skips it. Whoever tries notices too late.",
	},
	["npcd.trainer.open.n2"] = {
		"Practice beats talent when talent doesn't practice. Shall we begin?",
		"Tell me what you know and I'll tell you what you lack. They're usually two different things.",
	},
	["npcd.trainer.open.n3"] = {
		"Learning isn't accumulating: it's removing what's in the way. Show me how you move.",
		"The teacher points, but you do the walking. Remember it each time you stumble.",
	},
	["npcd.trainer.open.known1"] = {
		"Here you are again. You've the look of someone who practiced, or at least thought about it.",
		"Have you brought progress or excuses? Both are welcome, but only the first is useful.",
	},
	["npcd.trainer.open.nick1"] = {
		"{nickname}. Let us see whether the road has taught you anything.",
		"Here comes {nickname}. Show me what you have kept, and what you have lost.",
	},
	["npcd.trainer.open.stranger1"] = {
		"I don't know you: good, I've no bad habits to correct. Yet.",
		"Show me everything from the start. A teacher who thinks they know already doesn't teach.",
	},
	["npcd.trainer.open.gruff1"] = {
		"Little talk. Show me one stroke, just one, done right.",
		"I want no excuses. I want repetitions.",
	},
	["npcd.trainer.open.gruff2"] = {
		"Tiredness is the easy part. The hard part is coming back tomorrow.",
		"If you think you're done, you've just begun.",
	},
	["npcd.trainer.open.warm1"] = {
		"Come, no hurry. Whoever learns calmly learns forever.",
		"Here, making mistakes isn't a fault: it's how one begins.",
	},
	["npcd.trainer.open.formal1"] = {
		"Welcome to discipline. Knowledge demands respect and, above all, regularity.",
		"Every art has its rules. The first step is to respect them; the second, to understand them.",
	},
	["npcd.trainer.advice.n1"] = {
		"My advice is dull: repeat. What you repeat well becomes yours.",
		"Don't compare yourself with those who know more. Compare yourself with who you were yesterday.",
	},
	["npcd.trainer.advice.n2"] = {
		"Listen to the body, then the mind, then the teachers. In that order, if you want to last.",
		"Whoever hurries to win learns late to lose. Whoever learns to lose wins less often, but better.",
	},
	["npcd.trainer.advice.n3"] = {
		"Pick a single flaw and mend it. Then another. All at once is too many.",
		"When you don't know what to do, do the smallest thing well. Often it's enough.",
	},
	["npcd.trainer.advice.gruff1"] = {
		"Advice? Less talking, more sweating.",
		"If you need advice, you haven't tried enough yet.",
	},
	["npcd.trainer.advice.warm1"] = {
		"Be as kind to yourself as you're strict with your work. It works better than it seems.",
		"Sleep, eat, breathe. The rest is detail.",
	},
	["npcd.trainer.advice.formal1"] = {
		"Mastery is a debt paid daily, in small sums. No honorable shortcuts exist.",
		"Respect the method and the method will respect you.",
	},
	["npcd.trainer.practice.n1"] = {
		"A little every day, with attention. An hour distracted is worth less than ten minutes present.",
		"Choose one gesture, do it a thousand times. On the thousandth you'll see what was wrong in the first.",
	},
	["npcd.trainer.practice.n2"] = {
		"Practice where nobody's watching: there you err better and learn more.",
		"Alternate effort and rest. The muscle grows in rest, and the mind too.",
	},
	["npcd.trainer.practice.n3"] = {
		"With patience. First slow and right, then fast and right. Never fast and wrong.",
		"Learn to stop before you learn to run. Whoever stops well starts well.",
	},
	["npcd.trainer.practice.gruff1"] = {
		"How? By doing it. There's nothing else.",
		"I have no tricks. Only repetitions.",
	},
	["npcd.trainer.practice.warm1"] = {
		"With joy, if you can. What's done with joy is better remembered.",
		"Ask for help when needed. Nobody truly learns alone.",
	},
	["npcd.trainer.thanks.n1"] = {
		"Don't thank me: thank your effort.",
		"You're welcome. The credit belongs to whoever shows up, every time.",
	},
	["npcd.trainer.thanks.n2"] = {
		"Come back when you've something to show me.",
		"That's fine. Now it's your turn.",
	},
	["npcd.trainer.thanks.gruff1"] = {
		"Hm. Train.",
		"Yes, yes. Now go and sweat.",
	},
	["npcd.trainer.bye.n1"] = {
		"Go calmly, and steadily.",
		"Farewell. Today's effort is tomorrow's ease.",
	},
	["npcd.trainer.bye.n2"] = {
		"Until the next lesson. Bring questions, not excuses.",
		"Safe road. Every step counts, even the small ones.",
	},
	["npcd.trainer.bye.gruff1"] = {
		"Go. And train.",
		"Farewell. Sweat, not complaints.",
	},
	["npcd.trainer.bye.known1"] = {
		"See you soon. I'll await you with something new to correct.",
		"Come back whenever you like: I know you by the way you walk, and by now it's a good way.",
	},
	-- N9 (#221): openers by the nickname, the title held in the town, a broken oath, the word of a newcomer
	["npcd.flightmaster.open.nick2"] = {
		"The usual, {nickname}? The sky is waiting.",
		"{nickname}, back for another ride across the sky. You will grow feathers at this rate.",
	},
	["npcd.flightmaster.open.title1"] = {
		"Half the folk down there wave when you take off now. Mind you wave back.",
		"Leaving us again? The whole place will ask me where you went.",
	},
	["npcd.guard.open.nick2"] = {
		"{nickname}, is it? Walk on through. The street is quieter with you about.",
		"Ah, {nickname}. Anything I should know before the change of the watch?",
	},
	["npcd.guard.open.oath1"] = {
		"You. I know what you swore, and what came of it. Keep moving.",
		"I remember your face. I remember the oath, too.",
	},
	["npcd.guard.open.title1"] = {
		"Folk around here speak well of you. I'm still deciding, but I'm listening.",
		"You have friends here, it seems. Don't make my job harder.",
	},
	["npcd.guard.open.word1"] = {
		"I've heard about you. Don't give me a reason to hear more.",
		"So you're the one. I'll be watching.",
	},
	["npcd.innkeeper.open.nick2"] = {
		"There's {nickname}! Boots off by the door, and I'll find you something hot.",
		"{nickname}, you look like the road won again. Come, sit.",
	},
	["npcd.innkeeper.open.oath1"] = {
		"There's a room, if you need one. Don't expect the talk that used to come with it.",
		"You again. Sit where you like. The welcome isn't what it was, and you know why.",
	},
	["npcd.innkeeper.open.title1"] = {
		"Look who it is: the pride of the place! Sit down before someone asks you for a story.",
		"Our guest of honor! Don't let it go to your head; the stairs still creak.",
	},
	["npcd.innkeeper.open.word1"] = {
		"So you're the one they keep mentioning. Come in, come in; let's see if the stories are true.",
		"I've heard of you, you know. All good, so far.",
	},
	["npcd.merchant.open.nick2"] = {
		"{nickname}, my favorite face this side of the counter. What will it be?",
		"{nickname}! Don't tell the others, but I like it when you come by.",
	},
	["npcd.merchant.open.title1"] = {
		"Everyone here talks of you. Good for trade, a name like yours. Come in.",
		"Ah, the one the whole place keeps talking about. Browse as long as you like.",
	},
	["npcd.trainer.open.nick2"] = {
		"{nickname}. Stand straight; I can see the bad habits from here.",
		"So, {nickname}: what have you been practicing, and what have you been avoiding?",
	},
	-- N9 (#221): openers for a grudge (N1: attacked, killed, guest-right broken), a betrayal heard in the town, a return home
	["npcd.guard.open.betray1"] = {
		"Word travels fast here. Mind yourself; we're all watching now.",
		"So it's you they talk about. Walk carefully.",
	},
	["npcd.guard.open.foe1"] = {
		"Keep your hands where I can see them. I remember the last time they moved.",
		"You. Say what you need and move along.",
	},
	["npcd.innkeeper.open.home1"] = {
		"Well, look who the road gave back! Sit, sit. The fire missed you.",
		"There you are. I was starting to think you'd found a better inn. You didn't, I hope.",
	},
	["npcd.innkeeper.open.host1"] = {
		"You have a nerve, coming under this roof. There's a bed. There's no welcome.",
		"I keep my door open because it's my trade. Not for you.",
	},
	["npcd.merchant.open.foe1"] = {
		"Coin on the counter first. Then we talk. Then you leave.",
		"I sell to anyone. Even you. Don't make me regret it.",
	},
	["npcd.trainer.open.foe1"] = {
		"I'll teach you, because I swore to teach whoever comes. Not because you deserve it.",
		"The lesson stands. What you did with the last one, I haven't forgotten.",
	},
	["faction.alliance.npcd_flightmaster_bye.w10.001"] = {
		"Up you go. Wave at the Horde if you fly over them; it confuses them terribly.",
		"Safe flight. The beast knows every Alliance roost by heart; trust it more than the map.",
	},
	["faction.alliance.npcd_flightmaster_open.w10.001"] = {
		"Where to? Every roost of the Alliance is a friend, and the gaps in between are not my problem.",
		"Climb on. These beasts have carried every people of the Alliance and complained about none. Can't say the same for the riders.",
	},
	["faction.alliance.npcd_flightmaster_route.w10.001"] = {
		"Quick enough. Keep low in the saddle over Horde ground; their archers are bored and hopeful.",
		"Not long. Mostly sky, a bit of Horde country underneath, and a friendly roost at the end.",
	},
	["faction.alliance.npcd_guard_bye.w10.001"] = {
		"Go on, then. Keep the Alliance's name clean out there; we've trouble enough with the Defias.",
		"Safe roads. And if you see red banners, shout.",
	},
	["faction.alliance.npcd_guard_danger.w10.001"] = {
		"Horde raiders on the roads, the dead in the north, bandits everywhere in between. Pick your fights, and pick them near friends.",
		"Danger? The Alliance has more fronts than soldiers. Wherever you're headed, expect someone with a blade got there first.",
	},
	["faction.alliance.npcd_guard_directions.w10.001"] = {
		"Follow the blue banners and you'll not go far wrong. Where the colors turn red, turn round.",
		"Ask anyone in Alliance colors; they all know the way to the inn, the bank and the trouble.",
		"Mind the signposts. Every people of the Alliance has argued over the spelling, but they all point true.",
	},
	["faction.alliance.npcd_guard_open.w10.001"] = {
		"Alliance colors. Fine by me. What do you need? Keep it short; the watch doesn't wait.",
		"An honest face under Alliance colors. Speak your business.",
		"Whatever people you hail from, you'll get a straight answer from me. Ask.",
	},
	["faction.alliance.npcd_innkeeper_bye.w10.001"] = {
		"Safe roads. Tell them in the next Alliance town that the beds were clean; it does wonders for trade.",
		"Off you go. If you see a blue banner on the horizon, that's a friend; if it's red, keep walking.",
		"Mind yourself out there. The Alliance has fewer good people than it thinks.",
	},
	["faction.alliance.npcd_innkeeper_news.w10.001"] = {
		"Talk at my tables is all Alterac lately: the Stormpike want volunteers and the Frostwolves want them gone.",
		"A courier swore the Sentinels in Ashenvale are short of arrows again. The Warsong axes never seem short of anything.",
		"Nobody's heard a thing about the king. Every evening someone in Alliance colors raises a mug to him, as if that might fetch him home.",
	},
	["faction.alliance.npcd_innkeeper_open.w10.001"] = {
		"Come in, come in. Whatever capital you hail from, the stew's the same and so is the price.",
		"Sit anywhere. The Alliance keeps passing through my door, and not one of them has ever wiped their boots.",
	},
	["faction.alliance.npcd_innkeeper_open.w10.002"] = {
		"Another soul walking the Alliance's roads. A bowl, a bench and the latest rumors: pick two, or all three.",
		"Come in. You've the look of someone carrying the Alliance's errands on their back. Set them down a while.",
	},
	["faction.alliance.npcd_innkeeper_rest.w10.001"] = {
		"Room's at the top of the stairs. Sleep sound; there's a bolt on the door and allies in every room around you.",
		"Take the corner bed. Soldiers of every Alliance people have slept in it, and none complained of the mattress. Of the snoring, yes.",
	},
	["faction.alliance.npcd_innkeeper_sit.w10.001"] = {
		"There. Sit like you mean it; the war can do without you for one bowl.",
		"Good, rest your legs. The Alliance won't fall while you finish your drink, and if it does, I'll wake you.",
	},
	["faction.alliance.npcd_innkeeper_thanks.w10.001"] = {
		"No need. Feeding the folk who keep the roads open is the best trade I make.",
		"You're welcome. Keep the Horde off my supply carts and we'll call it square.",
	},
	["faction.alliance.npcd_merchant_bye.w10.001"] = {
		"Good trading. May it keep you alive long enough to come and buy more.",
		"Farewell. Spend the rest on the Alliance's enemies, not its taverns.",
		"Off with you, and luck at the front. Bring me news; I'll trade it for a discount.",
	},
	["faction.alliance.npcd_merchant_news.w10.001"] = {
		"Arrows are dear again; the Sentinels in Ashenvale are buying every shaft they can find.",
		"Ore's moving south from Ironforge by the cartload. Someone in the Alliance is expecting a long war.",
	},
	["faction.alliance.npcd_merchant_open.w10.001"] = {
		"Ah, Alliance coin! Spend it here, before the war spends it for you.",
		"Have a look. Supplies for every front the Alliance has, and a few for fronts it hasn't opened yet.",
	},
	["faction.alliance.npcd_merchant_open.w10.002"] = {
		"Coming from the front, or heading to it? Either way you'll want bandages, and I've got bandages.",
		"Folk who fight for the Alliance buy the same three things: food, rope and something to mend what broke. Which is it today?",
	},
	["faction.alliance.npcd_merchant_thanks.w10.001"] = {
		"Thank you. Alliance coin spends the same in every city, and so do good manners.",
		"My pleasure. The whole Alliance passes my counter sooner or later; glad to see you early.",
	},
	["faction.alliance.npcd_merchant_wares.w10.001"] = {
		"Field rations, bandages, rope, oil for the lamps. Everything an Alliance soldier forgets until the moment it's needed.",
		"Something from every corner of the Alliance: flasks from the mountain, thread from elven looms, a gnome's patent tinderbox. Take your pick.",
	},
	["faction.alliance.npcd_trainer_open.w10.001"] = {
		"Good. The Alliance needs people who keep learning; the Horde certainly does.",
		"Step in. Whatever people you come from, the lesson's the same: practice until the Horde regrets it.",
	},
	["faction.horde.npcd_flightmaster_bye.w10.001"] = {
		"Hold tight and trust the beast. It has carried messages for the Warchief himself.",
		"Safe flight. Land soft, and give the flight master at the other end my regards.",
	},
	["faction.horde.npcd_flightmaster_open.w10.001"] = {
		"Climb on. The beast knows every Horde roost by heart.",
		"Up you get. Courier, soldier or wanderer, the Horde's skies carry them all the same.",
	},
	["faction.horde.npcd_flightmaster_route.w10.001"] = {
		"Quiet route, mostly over Horde ground. If you see Alliance colors below, wave; they hate that.",
		"Long enough to doze. The beast won't set down anywhere that doesn't fly our banner.",
	},
	["faction.horde.npcd_guard_bye.w10.001"] = {
		"Off you go. The Horde has eyes on every road; you're never as alone as it feels.",
		"Walk well. And if the Alliance asks your business, your business is none of theirs.",
	},
	["faction.horde.npcd_guard_danger.w10.001"] = {
		"Alliance scouts travel the roads in twos and threes. If you spot one, look for the others before you draw.",
		"The Scourge doesn't care what banner you fly. If you head north, go in company, and burn what falls.",
	},
	["faction.horde.npcd_guard_directions.w10.001"] = {
		"Follow the Horde's banners; they line every road worth walking, and the roads without them are best avoided.",
		"Ask any guard along the way. We all know the roads; most of us have patrolled them.",
		"Straight on, and if you get lost, find the nearest Horde fire and ask. Someone always knows.",
	},
	["faction.horde.npcd_guard_open.w10.001"] = {
		"Horde colors. Good. What do you need, soldier?",
		"Speak. If it's trouble, I'd rather hear it from one of ours.",
		"Stand easy. You're among the Horde; ask what you like.",
	},
	["faction.horde.npcd_innkeeper_bye.w10.001"] = {
		"Safe road. Come back with all your parts; the Horde can't spare them.",
		"Off you go. If you meet the Alliance, give them my regards: the pointed kind.",
		"Go well. There'll be a bowl waiting, whatever corner of the Horde you wander back from.",
	},
	["faction.horde.npcd_innkeeper_news.w10.001"] = {
		"Word from Ashenvale: the Sentinels hit the lumber camps again. Orgrimmar wants the timber regardless.",
		"Travelers say the Plaguelands are crawling worse than last season. The Dark Lady's people went north with grim faces.",
		"Couriers from Alterac say the Frostwolves are digging in. If you're headed that way, take a warm cloak and a short temper.",
	},
	["faction.horde.npcd_innkeeper_open.w10.001"] = {
		"Come in, come in. Horde colors get the warm bench and the first ladle; the rest wait their turn.",
		"In you come. Whatever road you walked for the Horde, it ends at my door for a while.",
	},
	["faction.horde.npcd_innkeeper_open.w10.002"] = {
		"Sit anywhere. I've had orcs, trolls, tauren and Forsaken at the same table; you'll fit somewhere.",
		"Mind the drum by the door. Some grunt left it last week and nobody dares move it.",
	},
	["faction.horde.npcd_innkeeper_rest.w10.001"] = {
		"Room's yours. The walls are thin, but nobody under this roof flies the wrong banner.",
		"Get some rest. If anything stirs out on the road, the Horde's guards will hear it long before you do.",
	},
	["faction.horde.npcd_innkeeper_sit.w10.001"] = {
		"Take a stool. Every soldier of the Horde earns a sit-down now and then, whatever the officers say.",
		"Sit, sit. Put your feet up; the war can wait the length of a cup.",
	},
	["faction.horde.npcd_innkeeper_thanks.w10.001"] = {
		"No thanks needed. Keeping the Horde fed is my part of the war.",
		"Bah, it's nothing. Pay me back by coming home with your bones where they belong.",
	},
	["faction.horde.npcd_merchant_bye.w10.001"] = {
		"Good trading. Spend the rest on something that keeps the Horde standing.",
		"Farewell. If that strap breaks in a scrap with the Alliance, I want to hear the story.",
		"Go well. Come back richer; I'll gladly help you fix that.",
	},
	["faction.horde.npcd_merchant_news.w10.001"] = {
		"Timber's dear again. Every time the Sentinels raid the Warsong camps, Orgrimmar's carpenters weep.",
		"Caravans through the Barrens keep losing crates to the centaur. Somebody in the Horde ought to do something. Ideally someone with your shoulders.",
	},
	["faction.horde.npcd_merchant_open.w10.001"] = {
		"Horde coin, Horde goods. Look around; nothing on these shelves came from Stormwind, I promise.",
		"Ah, the right colors. Take your time; the Alliance doesn't shop at my stall.",
	},
	["faction.horde.npcd_merchant_open.w10.002"] = {
		"Come in. Rope, bandages, waterskins: the things the Horde's songs leave out and every soldier needs.",
		"Come, look. If it'll keep you alive between one outpost and the next, I probably stock it.",
	},
	["faction.horde.npcd_merchant_thanks.w10.001"] = {
		"My thanks. Horde coin spent among the Horde: the best kind of trade there is.",
		"Pleasure's mine. Tell your war band where you got it.",
	},
	["faction.horde.npcd_merchant_wares.w10.001"] = {
		"Rations that keep, bandages that hold, and a whetstone or two. The Horde marches on plain things.",
		"Waterskins from Mulgore, rope from Durotar, salt from the coast. Goods from every corner of the Horde, all on one shelf.",
	},
	["faction.horde.npcd_trainer_open.w10.001"] = {
		"Ready to learn? Good. The Horde needs its fighters sharper every season, and you're one of them.",
		"Stand there and show me. Whatever people you come from, the Horde trains you the same: hard, and honestly.",
	},
	["npcd.merchant.bye.w15.001"] = {
		"Mind how you go. I like my customers in one piece; they buy more.",
		"Off you go. Spend wisely out there, and come back to spend the rest here.",
	},
	["npcd.merchant.bye.w15.002"] = {
		"Leaving already? The good stuff was just about to come out from the back.",
		"So soon? I'll pretend that doesn't hurt.",
		"Already? I'd only just started to like you.",
	},
	["npcd.merchant.bye.w15.003"] = {
		"Take care of yourself. Good customers are hard to replace, and you're one of the easy ones to like.",
		"Look after yourself. The counter will be here when you need it.",
	},
	["npcd.merchant.bye.w15.004"] = {
		"Safe travels. And if anyone asks where you got that, say my name nicely.",
		"Go well. Tell people I don't bite, at least not across the counter.",
	},
	["npcd.merchant.bye.w15.005"] = {
		"Goodbye, and remember: I never saw you haggle that hard. Nobody would believe me anyway.",
		"Off with you, then. My purse needs a rest after that.",
	},
	["npcd.merchant.news.w15.001"] = {
		"Folk passing through talk a lot and pay little. What I've gathered: everyone's tired, and everyone's in a hurry.",
		"News? Mostly complaints about prices, from people buying from me. I listen politely.",
	},
	["npcd.merchant.news.w15.002"] = {
		"A rumor's like a coin from nobody knows where: worth something until you try to spend it.",
		"I hear plenty and believe little. That's how I've stayed in business.",
	},
	["npcd.merchant.news.w15.003"] = {
		"The latest is that someone heard something from someone. That's about as solid as news gets over a counter.",
		"Word is, trouble's brewing somewhere. Word always says that. Word is rarely wrong, either.",
	},
	["npcd.merchant.thanks.w15.001"] = {
		"My pleasure. Fair dealing is the only kind that brings people back.",
		"No need. Just remember the way back here.",
	},
	["npcd.merchant.thanks.w15.002"] = {
		"Thanks are kind. Coins are kinder. I'll take both, naturally.",
		"Oh, go on. Thank me by not buying from the competition.",
	},
	["npcd.merchant.wares.w15.001"] = {
		"Have a look. If it's on the counter, it's for sale; if it's under the counter, ask nicely.",
		"Things that keep you going, mostly. Nothing fancy, nothing that falls apart the first time you use it.",
	},
	["npcd.merchant.wares.w15.002"] = {
		"Whatever you're short of, I probably have. Whatever you've too much of, I'll probably buy.",
		"Useful things at honest prices, and a couple of bargains for anyone who knows how to look.",
	},
	["npcd.flightmaster.bye.w16.001"] = {
		"Travel safe, whichever way you go. If you ever need wings, you know where they're kept.",
		"Farewell. And if you go on foot, wave when one of mine passes over you.",
		"Go well. I'll be here counting mounts and checking straps, same as every day.",
	},
	["npcd.guard.bye.w16.001"] = {
		"On your way, then. Keep your purse close and your temper closer.",
		"Off you go. If anyone gives you trouble, you know what a guard looks like.",
	},
	["npcd.guard.bye.w16.002"] = {
		"Move along, and come back in the same number of pieces. My reports are short when nobody gets hurt.",
		"Mind yourself. I like a quiet watch, and you could help me have one.",
	},
	["npcd.guard.directions.w16.001"] = {
		"Pick something you can see from almost anywhere and learn where it stands. Then you're never really lost, only farther from it.",
		"Walk it once with your eyes open. The second time, your feet will know the way.",
		"Ask the next guard you pass. Pointing is half our work; the other half is standing still.",
	},
	["npcd.guard.directions.w16.002"] = {
		"Everyone gets lost the first day. By the third they're giving directions to someone else, and getting them wrong.",
		"The trick is to look like you know where you're going. Folk will follow you, and one of them might actually know.",
	},
	["npcd.guard.directions.w16.003"] = {
		"Those who share a trade tend to keep near one another. Find one door of the craft you seek, and the next is seldom far.",
		"Should you lose your bearings, return to where your walk began and set out again from there. It is slower, but it does not fail.",
	},
	["npcd.guard.directions.w16.004"] = {
		"Pick a landmark. Keep it in sight.",
		"Ask twice. Trust what both answers agree on.",
	},
	["npcd.innkeeper.bye.w16.001"] = {
		"Off you go. Check your bags at the door; what guests leave behind here ends up in the soup, or near enough.",
		"Mind how you go. And if you meet anyone in need of a meal and a roof, send them my way.",
		"Go well. The bench by the wall is yours whenever you're passing through.",
	},
	["npcd.innkeeper.bye.w16.002"] = {
		"Take care of yourself out there. Too many good guests have not come back, and I'd rather not count you among them.",
		"Eat properly on the road. Whatever they serve you out there won't be mine, but eat it anyway.",
	},
	["npcd.innkeeper.thanks.w16.001"] = {
		"Don't thank me, it's only talk. Half of what crosses this counter is rumor, and the other half is worse.",
		"Glad to help. News is the one thing I give away; it costs less than the soup and goes off faster.",
		"Any time. Come back and tell me how it turned out; I never get to hear the ends of stories.",
	},
}, "base_dialogues")
