import 'root_profiles.dart' show L;

/// Daily number reading (Ank Rashifal). Texts are written by root number 1-9
/// of the day. They describe moods and habits for the day, never events.
class DayReading {
  final L career, money, love, health, doThis, avoid, colour, time;
  const DayReading(this.career, this.money, this.love, this.health, this.doThis,
      this.avoid, this.colour, this.time);
}

class AnkRashifal {
  static const Map<int, DayReading> byRoot = {
    1: DayReading(
      L('Your confidence is easy to see today. Put forward an idea, lead a small task or ask for the responsibility you want. Keep the tone firm but not bossy.', 'आज आपका आत्मविश्वास साफ़ दिखेगा। कोई विचार रखिए, छोटा काम संभालिए या मनचाही ज़िम्मेदारी माँगिए। लहजा दृढ़ रखिए, हुक्म वाला नहीं।'),
      L('A good day to decide on a purchase or plan you have delayed. Spend on what builds your future, not on show.', 'टाली हुई ख़रीद या योजना पर फ़ैसला करने के लिए अच्छा दिन। जो चीज़ भविष्य बनाए उस पर ख़र्च कीजिए, दिखावे पर नहीं।'),
      L('Say the warm thing first. Pride is the only thing that can spoil today, so let the other person finish speaking.', 'प्यार की बात पहले कहिए। आज सिर्फ़ अहंकार माहौल बिगाड़ सकता है, इसलिए दूसरे की बात पूरी सुनिए।'),
      L('Energy is high. Use it for a walk or exercise, and watch for headaches from skipped meals.', 'ऊर्जा ज़्यादा है। टहलने या कसरत में लगाइए, और खाना छूटने से सिरदर्द का ध्यान रखिए।'),
      L('Start the first step of something new.', 'किसी नई चीज़ का पहला क़दम उठाइए।'),
      L('Arguing to win.', 'जीतने के लिए बहस करना।'),
      L('Gold, orange, red', 'सुनहरा, नारंगी, लाल'),
      L('Morning, around sunrise', 'सुबह, सूर्योदय के आसपास')),
    2: DayReading(
      L('Teamwork works better than solo effort today. Listen first, then suggest. A quiet follow-up message can fix a small misunderstanding.', 'आज अकेले से ज़्यादा टीम में काम बनता है। पहले सुनिए, फिर सुझाव दीजिए। एक शांत फ़ॉलो-अप संदेश छोटी ग़लतफ़हमी सुलझा सकता है।'),
      L('Go slowly with money. Compare two options before you pay, and keep small savings steady rather than chasing a big gain.', 'पैसों में धीरे चलिए। भुगतान से पहले दो विकल्प मिलाइए, और बड़े फ़ायदे के पीछे भागने के बजाय छोटी बचत जारी रखिए।'),
      L('Feelings run deeper than usual. A soft word, a call or a small gesture means more than a gift.', 'भावनाएँ आज गहरी हैं। एक मीठा शब्द, एक फ़ोन या छोटा सा इशारा तोहफ़े से ज़्यादा मायने रखता है।'),
      L('Stress shows up in the stomach and sleep. Drink water, eat on time and take a few slow breaths.', 'तनाव पेट और नींद पर दिखता है। पानी पीजिए, समय पर खाइए और कुछ धीमी साँसें लीजिए।'),
      L('Cooperate and be patient.', 'सहयोग कीजिए और धैर्य रखिए।'),
      L('Taking small remarks to heart.', 'छोटी बातों को दिल पर लेना।'),
      L('White, cream, light green', 'सफ़ेद, क्रीम, हल्का हरा'),
      L('Evening, after sunset', 'शाम, सूर्यास्त के बाद')),
    3: DayReading(
      L('Speak, write, teach or present. People listen to you today. Pick one thing and finish it instead of starting five.', 'बोलिए, लिखिए, सिखाइए या प्रस्तुति दीजिए। आज लोग आपको सुनते हैं। पाँच काम शुरू करने के बजाय एक चुनकर पूरा कीजिए।'),
      L('Income ideas come from people you talk to. Do not lend on a casual promise, and note down what you spend on outings.', 'कमाई के विचार आज बातचीत से आते हैं। ज़ुबानी वादे पर उधार न दीजिए, और घूमने-फिरने का ख़र्च लिख लीजिए।'),
      L('Light, friendly and fun. Plan a meal or a chat with someone you like. Do not tease where it can hurt.', 'हल्का, दोस्ताना और मज़ेदार दिन। किसी पसंदीदा के साथ खाना या बातचीत तय कीजिए। जहाँ चोट लग सकती है वहाँ मज़ाक़ मत उड़ाइए।'),
      L('Throat, shoulders and nerves need care. Do not overtalk, and stretch if you sit long.', 'गला, कंधे और नसों का ध्यान रखिए। ज़्यादा मत बोलिए और देर तक बैठें तो खिंचाव (स्ट्रेच) कीजिए।'),
      L('Share your ideas and learn something small.', 'अपने विचार बाँटिए और कुछ छोटा सा सीखिए।'),
      L('Scattering energy on too many things.', 'बहुत सी चीज़ों में ऊर्जा बिखेरना।'),
      L('Yellow, saffron', 'पीला, केसरिया'),
      L('Late morning to noon', 'देर सुबह से दोपहर')),
    4: DayReading(
      L('Routine, paperwork and repairs go well. Slow, careful work beats speed. Keep your records and files clean.', 'रूटीन, काग़ज़ी काम और मरम्मत आज अच्छे चलेंगे। जल्दी से ज़्यादा धीमा और सावधान काम काम आता है। रिकॉर्ड और फ़ाइलें साफ़ रखिए।'),
      L('Check every bill and total twice. A budget written on paper helps more than a promise to yourself. Avoid risky shortcuts.', 'हर बिल और जोड़ दो बार जाँचिए। काग़ज़ पर लिखा बजट ख़ुद से किए वादे से ज़्यादा काम आता है। जोखिम भरे शॉर्टकट से बचिए।'),
      L('Show care by doing, not speaking: fix something, cook, or help. A rigid mood may feel cold to others, so soften it.', 'प्यार बोलकर नहीं, करके दिखाइए: कुछ ठीक कीजिए, पकाइए या मदद कीजिए। कड़क मिज़ाज दूसरों को ठंडा लग सकता है, इसे नरम रखिए।'),
      L('Back, knees and bones feel stiff. Light exercise and a proper sitting posture help.', 'पीठ, घुटने और हड्डियाँ अकड़ सकती हैं। हल्की कसरत और सही ढंग से बैठना मदद करता है।'),
      L('Finish a pending task step by step.', 'कोई अटका काम क़दम-दर-क़दम पूरा कीजिए।'),
      L('Sudden changes of plan and stubbornness.', 'अचानक योजना बदलना और ज़िद।'),
      L('Blue, grey, dark green', 'नीला, स्लेटी, गहरा हरा'),
      L('Mid-morning to early afternoon', 'मध्य सुबह से शुरुआती दोपहर')),
    5: DayReading(
      L('Things move fast. Good for calls, travel, selling and negotiation. Stay flexible, but read every message before you reply.', 'आज सब कुछ तेज़ चलता है। फ़ोन, यात्रा, बिक्री और बातचीत के लिए अच्छा। लचीले रहिए, पर जवाब देने से पहले हर संदेश पूरा पढ़िए।'),
      L('Chances to trade or bargain appear. Quick decisions can be wrong, so sleep on bigger ones. Keep cash for small needs.', 'सौदेबाज़ी के मौक़े दिखते हैं। जल्दी के फ़ैसले ग़लत हो सकते हैं, बड़े फ़ैसले एक रात सोचकर लीजिए। छोटी ज़रूरतों के लिए नक़द रखिए।'),
      L('Playful and curious. Try something new together. Avoid promising more than you can keep.', 'चंचल और जिज्ञासु मन। साथ मिलकर कुछ नया आज़माइए। जितना निभा सकें उससे ज़्यादा वादा मत कीजिए।'),
      L('Restless mind and uneven sleep. Walk in fresh air, cut down on caffeine and avoid hurried driving.', 'बेचैन मन और बिगड़ी नींद। खुली हवा में टहलिए, चाय-कॉफ़ी कम कीजिए और जल्दबाज़ी में गाड़ी मत चलाइए।'),
      L('Talk, travel short distances, try a new way.', 'बात कीजिए, छोटी यात्रा कीजिए, कोई नया तरीक़ा आज़माइए।'),
      L('Impulse spending and careless words.', 'आवेग में ख़र्च और बेपरवाह बोल।'),
      L('Light green, grey, silver', 'हल्का हरा, स्लेटी, चाँदी जैसा'),
      L('Afternoon', 'दोपहर के बाद')),
    6: DayReading(
      L('Relationships at work get easy. Good for customer care, design, teaching and anything that needs taste. Avoid taking on everyone\'s load.', 'काम की रिश्तेदारी आज आसान है। ग्राहक-सेवा, डिज़ाइन, पढ़ाने और सलीक़े वाले हर काम के लिए अच्छा। सबका बोझ अपने ऊपर मत लीजिए।'),
      L('Spend on home and family comforts, with a limit. A small gift for someone you love is a good use of money.', 'घर और परिवार के सुख पर सीमा में ख़र्च कीजिए। किसी अपने के लिए छोटा तोहफ़ा पैसों का अच्छा उपयोग है।'),
      L('A very warm day for family and partner. Share a meal and listen. Do not try to fix everyone.', 'परिवार और साथी के लिए बहुत स्नेह भरा दिन। साथ खाना खाइए और सुनिए। हर किसी को सुधारने की कोशिश मत कीजिए।'),
      L('Heart, throat and sweet-tooth habits need care. Eat light and sleep well.', 'दिल, गला और मीठे की आदत का ध्यान रखिए। हल्का खाइए और अच्छी नींद लीजिए।'),
      L('Make your home or desk beautiful and give time to family.', 'घर या डेस्क सजाइए और परिवार को समय दीजिए।'),
      L('Over-giving and then feeling unthanked.', 'ज़रूरत से ज़्यादा देना और फिर कद्र न मिलने का दुख।'),
      L('Pink, white, soft blue', 'गुलाबी, सफ़ेद, हल्का नीला'),
      L('Evening, before dinner', 'शाम, रात के खाने से पहले')),
    7: DayReading(
      L('Quiet focus beats noise today. Good for study, research, planning and editing. Skip crowded meetings if you can.', 'आज शोर से ज़्यादा शांत एकाग्रता काम आती है। पढ़ाई, शोध, योजना और संपादन के लिए अच्छा। हो सके तो भीड़ वाली मीटिंग टालिए।'),
      L('Do not rush deals. Read terms slowly and take advice from someone you trust. Today is for thinking, not for risk.', 'सौदों में जल्दबाज़ी मत कीजिए। शर्तें धीरे पढ़िए और भरोसेमंद से सलाह लीजिए। आज सोचने का दिन है, जोखिम का नहीं।'),
      L('You may want some space. Say so gently so that nobody feels left out. A walk together without phones helps.', 'आज थोड़ी दूरी चाहिए हो सकती है। यह नरमी से कह दीजिए ताकि कोई अनदेखा न महसूस करे। फ़ोन के बिना साथ टहलना अच्छा रहता है।'),
      L('Mind needs rest. Short silence, prayer or meditation, light food and early sleep.', 'मन को आराम चाहिए। थोड़ा मौन, प्रार्थना या ध्यान, हल्का खाना और जल्दी सोना।'),
      L('Read, reflect or pray in a quiet corner.', 'शांत कोने में पढ़िए, सोचिए या प्रार्थना कीजिए।'),
      L('Hurried decisions and noisy company.', 'जल्दबाज़ी के फ़ैसले और शोर-शराबे वाली संगत।'),
      L('White, pale green, light grey', 'सफ़ेद, फीका हरा, हल्का स्लेटी'),
      L('Early morning or late night', 'तड़के या देर रात')),
    8: DayReading(
      L('Discipline pays. Take responsibility for one hard task, be fair with colleagues and finish what you promised. Results build slowly but last.', 'अनुशासन का फल मिलता है। एक कठिन काम की ज़िम्मेदारी लीजिए, सहकर्मियों से न्याय कीजिए और वादा किया काम पूरा कीजिए। नतीजे धीरे बनते हैं पर टिकते हैं।'),
      L('Good for budgeting, repayments and long-term plans. Keep a record of every rupee. Avoid shortcuts and promises you cannot keep.', 'बजट, चुकौती और लंबी योजनाओं के लिए अच्छा। हर रुपये का हिसाब रखिए। शॉर्टकट और न निभाने वाले वादों से बचिए।'),
      L('You may sound serious or tired. Say thanks aloud and keep a little time for the people close to you.', 'आप गंभीर या थके लग सकते हैं। मुँह से धन्यवाद कहिए और अपनों के लिए थोड़ा समय रखिए।'),
      L('Knees, bones and tiredness. Do not skip rest, and keep a fixed sleep time.', 'घुटने, हड्डियाँ और थकान। आराम मत छोड़िए और सोने का समय तय रखिए।'),
      L('Do the hard task first and keep your word.', 'कठिन काम पहले कीजिए और बात निभाइए।'),
      L('Being harsh with yourself and others.', 'ख़ुद और दूसरों के साथ कठोर होना।'),
      L('Dark blue, black, deep purple', 'गहरा नीला, काला, गहरा बैंगनी'),
      L('Late afternoon', 'देर दोपहर')),
    9: DayReading(
      L('Energy is strong. Close old files, clear pending work and help a teammate. Keep your temper cool in tense talks.', 'ऊर्जा अच्छी है। पुरानी फ़ाइलें बंद कीजिए, अटके काम निपटाइए और किसी साथी की मदद कीजिए। तनाव वाली बातचीत में मिज़ाज ठंडा रखिए।'),
      L('A day to settle dues and let go of a small loss. Giving a little to a person in need feels right. Avoid heated money talk.', 'बकाया निपटाने और छोटे नुक़सान को जाने देने का दिन। ज़रूरतमंद को थोड़ा देना सही लगेगा। पैसों की गरमागरम बहस से बचिए।'),
      L('Passion is high and so is irritation. Forgive a small thing and finish an old conversation kindly.', 'जोश भी ज़्यादा है और चिड़चिड़ाहट भी। छोटी बात माफ़ कीजिए और किसी पुरानी बात को प्यार से ख़त्म कीजिए।'),
      L('Blood pressure, heat and injuries from rushing. Drink water, avoid anger and be careful with tools and vehicles.', 'ब्लड प्रेशर, गर्मी और जल्दबाज़ी से चोट। पानी पीजिए, ग़ुस्से से बचिए और औज़ार व गाड़ी में सावधान रहिए।'),
      L('Finish something, forgive something, help someone.', 'कुछ पूरा कीजिए, कुछ माफ़ कीजिए, किसी की मदद कीजिए।'),
      L('Anger, haste and starting big new things.', 'ग़ुस्सा, जल्दबाज़ी और बड़ी नई शुरुआतें।'),
      L('Red, maroon, coral', 'लाल, मैरून, मूँगिया'),
      L('Morning to noon', 'सुबह से दोपहर')),
  };

  /// Monday = index 0.
  static const List<L> weekday = [
    L('Monday leans soft and emotional. Be gentle with your words.', 'सोमवार का स्वर नरम और भावुक है। शब्दों में कोमलता रखिए।'),
    L('Tuesday carries push and energy. Use it, but do not pick fights.', 'मंगलवार में ज़ोर और ऊर्जा है। उसे काम में लगाइए, झगड़े में नहीं।'),
    L('Wednesday favours talk, trade and quick thinking. Check facts before you speak.', 'बुधवार बातचीत, व्यापार और तेज़ सोच का दिन है। बोलने से पहले तथ्य जाँचिए।'),
    L('Thursday favours learning, advice and fairness. Ask a mentor.', 'गुरुवार सीखने, सलाह और न्याय का दिन है। किसी बड़े से पूछिए।'),
    L('Friday favours comfort, looks and relationships. Enjoy something simple.', 'शुक्रवार सुख, सजावट और रिश्तों का दिन है। कुछ सादा आनंद लीजिए।'),
    L('Saturday asks for patience and discipline. Slow work lasts longer.', 'शनिवार धैर्य और अनुशासन माँगता है। धीमा काम ज़्यादा टिकता है।'),
    L('Sunday favours confidence and rest. Spend time in the sun and with family.', 'रविवार आत्मविश्वास और आराम का दिन है। धूप में और परिवार के साथ समय बिताइए।'),
  ];

  /// A line for each Mulank (1-9): what the day asks of that person.
  static const Map<int, L> mulankNote = {
    1: L('As a Mulank 1 person you lead by instinct. On any day, ask whether you are guiding or only pushing, and pick guiding.',
        'मूलांक 1 के लोग सहज रूप से नेतृत्व करते हैं। किसी भी दिन ख़ुद से पूछिए कि आप राह दिखा रहे हैं या सिर्फ़ धकेल रहे हैं, और राह दिखाना चुनिए।'),
    2: L('As a Mulank 2 person you read moods well. Use it to calm a situation today, and do not take on other people\'s feelings as your own.',
        'मूलांक 2 के लोग मूड अच्छे से पढ़ लेते हैं। आज इसे माहौल शांत करने में लगाइए, और दूसरों की भावनाएँ अपनी मत बना लीजिए।'),
    3: L('As a Mulank 3 person your words carry colour. Use them to encourage someone today, and finish one thing you start.',
        'मूलांक 3 के लोगों के शब्दों में रंग होता है। आज इनसे किसी का हौसला बढ़ाइए, और जो शुरू करें उसमें से एक चीज़ पूरी कीजिए।'),
    4: L('As a Mulank 4 person you are the steady builder. Today, notice one small thing that needs fixing, and fix it without complaint.',
        'मूलांक 4 के लोग भरोसेमंद निर्माता होते हैं। आज एक छोटी चीज़ देखिए जो ठीक होनी है, और बिना शिकायत उसे ठीक कीजिए।'),
    5: L('As a Mulank 5 person you love change and speed. Today, slow down for one decision and read the details before you say yes.',
        'मूलांक 5 के लोग बदलाव और रफ़्तार पसंद करते हैं। आज एक फ़ैसले पर रुकिए और हाँ कहने से पहले ब्योरा पढ़िए।'),
    6: L('As a Mulank 6 person you care for others naturally. Today, do one thing just for yourself and do not feel guilty about it.',
        'मूलांक 6 के लोग स्वाभाविक रूप से दूसरों की परवाह करते हैं। आज एक काम सिर्फ़ अपने लिए कीजिए और उस पर दोषी मत महसूस कीजिए।'),
    7: L('As a Mulank 7 person you think deeply and prefer quiet. Today, share one thought you usually keep to yourself with someone you trust.',
        'मूलांक 7 के लोग गहराई से सोचते हैं और शांति पसंद करते हैं। आज एक ऐसा विचार किसी भरोसेमंद से बाँटिए जो आप अक्सर अपने तक रखते हैं।'),
    8: L('As a Mulank 8 person you are built for responsibility. Today, hand over one task and notice that things still work.',
        'मूलांक 8 के लोग ज़िम्मेदारी के लिए बने होते हैं। आज एक काम किसी को सौंपिए और देखिए कि फिर भी सब चलता है।'),
    9: L('As a Mulank 9 person you give freely and feel deeply. Today, let go of one small irritation before it grows.',
        'मूलांक 9 के लोग खुलकर देते हैं और गहराई से महसूस करते हैं। आज एक छोटी खीज को बढ़ने से पहले जाने दीजिए।'),
  };

  /// A short affirmation for each day number (1-9).
  static const Map<int, L> affirmation = {
    1: L('Thought for the day: I begin with courage and I keep my word.',
        'आज का विचार: मैं हिम्मत से शुरुआत करता हूँ और अपनी बात निभाता हूँ।'),
    2: L('Thought for the day: I listen first, and my calm helps others.',
        'आज का विचार: मैं पहले सुनता हूँ, और मेरी शांति दूसरों की मदद करती है।'),
    3: L('Thought for the day: My words are kind, clear and honest.',
        'आज का विचार: मेरे शब्द दयालु, साफ़ और सच्चे हैं।'),
    4: L('Thought for the day: Small steady steps build something that lasts.',
        'आज का विचार: छोटे और स्थिर क़दम ऐसी चीज़ बनाते हैं जो टिकती है।'),
    5: L('Thought for the day: I stay flexible and I choose with a clear mind.',
        'आज का विचार: मैं लचीला रहता हूँ और साफ़ मन से चुनता हूँ।'),
    6: L('Thought for the day: I care for others and I also care for myself.',
        'आज का विचार: मैं दूसरों की परवाह करता हूँ और अपनी भी।'),
    7: L('Thought for the day: In stillness I find my answers.',
        'आज का विचार: शांति में मुझे अपने जवाब मिलते हैं।'),
    8: L('Thought for the day: I use my strength with fairness and discipline.',
        'आज का विचार: मैं अपनी ताक़त का इस्तेमाल न्याय और अनुशासन से करता हूँ।'),
    9: L('Thought for the day: I finish what is ready to end and I let go with grace.',
        'आज का विचार: जो ख़त्म होने को तैयार है उसे पूरा करता हूँ और शालीनता से छोड़ देता हूँ।'),
  };
}
