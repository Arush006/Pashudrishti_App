const DISEASE_KNOWLEDGE = {
  fmd: {
    aliases: ['foot and mouth', 'foot-and-mouth', 'fmd', 'mouth'],
    summaryEn: 'Foot-and-Mouth Disease (FMD) is a highly contagious viral infection causing fever, blisters/lesions in the mouth, tongue, and hooves, and heavy salivation.',
    summaryHi: 'खुरपका-मुंहपका रोग (FMD) एक अत्यधिक संक्रामक वायरल बीमारी है जिसमें तेज बुखार, मुंह/जीभ और खुरों में छाले, तथा अत्यधिक लार टपकती है।',
    careEn: 'Provide soft green fodder or gruel, clean lukewarm water, rinse mouth/hoof lesions with mild antiseptic (e.g. weak potassium permanganate or alum solution), and keep bedding dry.',
    careHi: 'नरम हरा चारा या दलिया दें, साफ गुनगुना पानी पिलाएं, मुंह और खुरों के घावों को हल्के एंटीसेप्टिक (जैसे फिटकरी या हल्के पोटेशियम परमैंगनेट घोल) से साफ करें, और सूखा बिछावन रखें।',
    spreadEn: 'Extremely contagious. Strictly isolate the animal, disinfect utensils and footwear, and do not share water troughs or move animals.',
    spreadHi: 'यह अत्यंत संक्रामक है। पशु को तुरंत अन्य पशुओं से अलग रखें, बर्तन व जूते कीटाणुरहित करें, और पानी का हौद साझा न करें।',
    urgentEn: 'Call a veterinarian urgently if the animal stops eating completely, develops severe lameness, breathing distress, or if calves show sudden weakness.'
  },
  mastitis: {
    aliases: ['mastitis', 'udder', 'teat'],
    summaryEn: 'Mastitis is udder inflammation (often bacterial) causing swollen, hot, or painful udder quarters and abnormal/clotted milk.',
    summaryHi: 'थनैला रोग (Mastitis) थन की सूजन/संक्रमण है जिससे थन गर्म व दर्दनाक हो जाते हैं और दूध में थक्के या बदलाव आ जाता है।',
    careEn: 'Gently milk out affected quarters completely and frequently (discarding abnormal milk safely), apply warm/cold compresses as advised by a vet, and keep the shed floor clean and dry.',
    careHi: 'प्रभावित थन से दूध को नियमित व पूरी तरह निकालकर सुरक्षित नष्ट करें (उपयोग न करें), पशु चिकित्सक की सलाह अनुसार सिकाई करें, और बाड़े को साफ व सूखा रखें।',
    spreadEn: 'Wash hands and dip teats before and after milking; milk infected animals last so infection does not spread via hands or milking equipment.',
    spreadHi: 'दूध दुहने से पहले व बाद में हाथ धोएं और टीट-डिप करें; संक्रमित पशु का दूध सबसे अंत में निकालें ताकि अन्य पशुओं में न फैले।',
    urgentEn: 'Seek urgent vet care for antibiotic sensitivity testing/treatment if fever rises, the udder turns hard/blue, or milk stops.'
  },
  lsd: {
    aliases: ['lumpy', 'lsd', 'nodule', 'skin'],
    summaryEn: 'Lumpy Skin Disease (LSD) is a viral disease causing fever, firm raised skin nodules across the body, nasal/eye discharge, and reduced appetite.',
    summaryHi: 'लम्पी स्किन डिजीज (LSD) एक वायरल रोग है जिसमें बुखार, त्वचा पर उभरी हुई गांठें, आंख-नाक से स्राव और भूख में कमी होती है।',
    careEn: 'Keep skin nodules clean to prevent secondary maggot/bacterial infection, provide shade, clean water, and nutritious soft feed.',
    careHi: 'त्वचा की गांठों को साफ रखें ताकि कीड़े या द्वितीयक संक्रमण न हो, छाया में रखें, और साफ पानी व पौष्टिक नरम आहार दें।',
    spreadEn: 'Spreads via biting flies/mosquitoes and close contact. Isolate affected animals, use fly nets/repellents, and sanitize the shed.',
    spreadHi: 'मक्खी-मच्छरों व संपर्क से फैलता है। पशु को अलग रखें, मच्छरदानी/कीटनाशक स्प्रे का उपयोग करें और बाड़ा साफ रखें।',
    urgentEn: 'Contact a veterinarian immediately if nodules burst/ulcerate, breathing becomes noisy, or high fever persists.'
  },
  pinkeye: {
    aliases: ['pink eye', 'pinkeye', 'eye', 'corneal'],
    summaryEn: 'Pinkeye (Infectious Keratoconjunctivitis) causes watery eye discharge, redness, squinting, light sensitivity, and possible corneal cloudiness.',
    summaryHi: 'पिंकआई (आंखों का संक्रमण) में आंख से पानी आना, लालिमा, प्रकाश से चुंधियाना और कॉर्निया पर सफेदी आ सकती है।',
    careEn: 'Keep the animal in shaded/dust-free areas, gently wipe eye discharge with clean saline/boiled cooled water, and protect from flies.',
    careHi: 'पशु को छाया और धूल-मुक्त स्थान पर रखें, साफ उबले हुए ठंडे पानी से आंख की गंदगी पोंछें और मक्खियों से बचाएं।',
    spreadEn: 'Can spread via face flies and direct contact. Control flies and avoid wiping multiple animals with the same cloth.',
    spreadHi: 'मक्खियों और संपर्क से फैल सकता है। एक ही कपड़े से दूसरे पशु की आंख न पोंछें।',
    urgentEn: 'Consult a vet before applying eye drops/ointments, especially if the eye turns cloudy white or ulcerated.'
  },
  mcf: {
    aliases: ['malignant catarrhal', 'mcf'],
    summaryEn: 'Malignant Catarrhal Fever (MCF) causes high fever, eye cloudiness, nasal/mouth ulcers, and enlarged lymph nodes.',
    summaryHi: 'मैलिग्नेंट कैटरल फीवर (MCF) में तेज बुखार, आंखों में धुंधलापन, नाक-मुंह में घाव और कमजोरी होती है।',
    careEn: 'Provide immediate supportive care: shade, hydration, soft feed, and keep away from sheep/goats if present.',
    careHi: 'तुरंत छाया, साफ पानी व नरम आहार दें और पशु को भेड़/बकरी के संपर्क से अलग रखें।',
    spreadEn: 'Avoid mixing cattle with lambing sheep; isolate sick cattle and call a veterinarian right away.',
    spreadHi: 'गाय/भैंस को भेड़ों से अलग रखें और तुरंत पशु चिकित्सक को बुलाएं।',
    urgentEn: 'MCF is serious—urgent veterinary intervention is strongly recommended.'
  }
};

export function findKnowledgeEntry(nameOrText = '') {
  const lower = String(nameOrText).toLowerCase();
  for (const entry of Object.values(DISEASE_KNOWLEDGE)) {
    if (entry.aliases.some((alias) => lower.includes(alias))) {
      return entry;
    }
  }
  return null;
}

export function inferSymptomsAnalysis({ animalType = 'Cattle', fever = 'Medium', appetite = 'Normal', lesions = 'None', notes = '' }, language = 'en') {
  const text = `${lesions} ${notes}`.toLowerCase();
  const f = String(fever).toLowerCase();
  const a = String(appetite).toLowerCase();

  let disease = 'General Observation / Fever Complex';
  let confidence = 58;
  let severity = f === 'high' || a === 'not eating' ? 'High' : 'Medium';

  if (text.includes('eye') || text.includes('tear') || text.includes('cloud')) {
    disease = 'Pinkeye';
    confidence = 74;
  } else if (text.includes('mouth') || text.includes('drool') || text.includes('saliv') || (text.includes('hoof') && f === 'high')) {
    disease = 'Foot-and-Mouth Disease';
    confidence = 76;
  } else if (text.includes('udder') || text.includes('teat') || text.includes('milk')) {
    disease = 'Mastitis';
    confidence = 78;
  } else if (text.includes('skin') || text.includes('nodule') || text.includes('lump')) {
    disease = 'Lumpy Skin Disease';
    confidence = 75;
  } else if (text.includes('leg') || text.includes('lame') || text.includes('hoof')) {
    disease = 'Foot Rot / Lameness';
    confidence = 70;
  } else if (f === 'high' && (a === 'not eating' || a === 'very low')) {
    disease = 'Acute Febrile Infection (Needs Vet Exam)';
    confidence = 62;
    severity = 'High';
  }

  const isHi = language === 'hi';
  const entry = findKnowledgeEntry(disease);
  const analysis = isHi
    ? `लक्षण-आधारित प्रारंभिक मूल्यांकन (${animalType}): ${disease} (विश्वास स्तर ${confidence}%)`
    : `Symptom-based screening (${animalType}): ${disease} (${confidence}% estimated match)`;

  return {
    success: true,
    disease,
    confidence,
    severity,
    analysis,
    treatment: entry
      ? (isHi ? entry.careHi : entry.careEn)
      : (isHi ? 'पशु चिकित्सक से जांच कराकर ही विशिष्ट दवा शुरू करें।' : 'Confirm with a veterinarian before starting specific medication.'),
    recommendation: entry
      ? (isHi ? entry.spreadHi : entry.urgentEn)
      : (isHi ? 'नजदीकी पशु चिकित्सक से संपर्क करें।' : 'Contact a veterinarian if symptoms worsen.')
  };
}

export function buildChatReply({ query, caseContext = {}, dbDisease = null, language = 'en' }) {
  const isHi = language === 'hi';
  const q = String(query || '').toLowerCase();
  const diseaseName = caseContext.diseaseName || dbDisease?.name || (isHi ? 'संभावित रोग' : 'Reported Condition');
  const animalType = caseContext.animalType || (isHi ? 'पशु' : 'animal');
  const fever = caseContext.fever || 'Unknown';
  const appetite = caseContext.appetite || 'Unknown';
  const lesions = caseContext.lesions || 'None';
  const knowledge = findKnowledgeEntry(diseaseName) || findKnowledgeEntry(q);

  const hasNewSymptomIntent = /(new symptom|worse|worsen|swelling|diarrhea|cough|breathing|bloat|drool|limp|lame|bleed|not eating|vomiting|discharge|नया लक्षण|बढ़|सूजन|दस्त|खांसी|सांस|लार|लंगड़ा|नहीं खा)/i.test(q);
  const hasMedicineIntent = /(med|drug|medicine|tablet|injection|dose|treat|cure|antibiotic|cream|ointment|दवा|इलाज|टीका|इंजेक्शन|गोली|मलहम|उपचार)/i.test(q);
  const hasSpreadIntent = /(spread|contagious|other animal|isolate|milk|human|safe|फैल|संक्रम|अन्य पशु|अलग|दूध)/i.test(q);
  const hasEmergencyIntent = /(emergency|vet|doctor|serious|urgent|die|critical|डॉक्टर|चिकित्सक|गंभीर|तुरंत|खतरा)/i.test(q);

  const parts = [];

  if (hasNewSymptomIntent) {
    parts.push(
      isHi
        ? `${animalType} (${diseaseName}) में नए या बढ़ते लक्षण गंभीर बदलाव का संकेत हो सकते हैं।`
        : `New or worsening symptoms in your ${animalType} (currently screened as ${diseaseName}) should be evaluated promptly.`
    );
    if (knowledge) {
      parts.push(isHi ? knowledge.careHi : knowledge.urgentEn);
    }
    parts.push(
      isHi
        ? 'सुझाव: ऊपर फॉर्म में नए लक्षण (बुखार, भूख, घाव या नोट्स) बदलें और "लक्षण अपडेट करें और पुनः जांचें" बटन दबाएं ताकि केस अपडेट हो सके।'
        : 'Tip: Update the Fever, Appetite, Lesions, or Notes above and tap "Update Symptoms & Re-analyze" so your existing case is updated with the new symptoms without creating a duplicate.'
    );
  } else if (hasMedicineIntent) {
    if (dbDisease?.treatment) {
      parts.push(isHi ? `उपलब्ध उपचार जानकारी: ${dbDisease.treatment}` : `Recorded treatment guidance: ${dbDisease.treatment}`);
    } else if (knowledge) {
      parts.push(isHi ? knowledge.careHi : knowledge.careEn);
    }
    parts.push(
      isHi
        ? 'सुरक्षा चेतावनी: सटीक एंटीबायोटिक या इंजेक्शन की खुराक पशु के वजन और जांच के बाद केवल पशु चिकित्सक ही तय करें।'
        : 'Safety note: Exact antibiotic/injection dosages depend on body weight and clinical exam—please have a veterinarian confirm before medicating.'
    );
  } else if (hasSpreadIntent) {
    if (knowledge) {
      parts.push(isHi ? knowledge.spreadHi : knowledge.spreadEn);
    } else {
      parts.push(
        isHi
          ? 'संक्रमण फैलने से रोकने के लिए बीमार पशु को अन्य पशुओं से अलग रखें, अलग पानी-चारे के बर्तन उपयोग करें और बाड़े की सफाई रखें।'
          : 'To prevent spread, isolate the sick animal from healthy stock, use separate water/feed buckets, and disinfect the area.'
      );
    }
  } else if (hasEmergencyIntent) {
    parts.push(
      knowledge
        ? (isHi ? knowledge.summaryHi + '\n\n' + knowledge.careHi : knowledge.urgentEn)
        : (isHi
            ? 'यदि तेज बुखार, सांस लेने में कठिनाई, लगातार दस्त, या 24 घंटे से अधिक भूख न लगना दिखे तो तुरंत नजदीकी पशु चिकित्सक से मिलें।'
            : 'Contact a veterinarian immediately if there is high fever, breathing difficulty, severe diarrhea, inability to stand, or refusal to eat/drink for over 24 hours.')
    );
  } else {
    if (knowledge) {
      parts.push(isHi ? knowledge.summaryHi : knowledge.summaryEn);
      parts.push(isHi ? knowledge.careHi : knowledge.careEn);
    } else if (dbDisease?.description) {
      parts.push(dbDisease.description);
      if (dbDisease.treatment) parts.push(dbDisease.treatment);
    } else {
      parts.push(
        isHi
          ? `${animalType} की वर्तमान जांच "${diseaseName}" दिखाती है (बुखार: ${fever}, भूख: ${appetite}, घाव: ${lesions})।`
          : `For your ${animalType}, the current screening indicates "${diseaseName}" (Fever: ${fever}, Appetite: ${appetite}, Lesions: ${lesions}).`
      );
      parts.push(
        isHi
          ? 'आप मुझसे इस बीमारी के फैलने, देखभाल, दवा सुरक्षा, या नए लक्षणों के बारे में पूछ सकते हैं।'
          : 'You can ask me about care steps, whether it spreads to other animals, warning signs, or how to handle new symptoms.'
      );
    }
  }

  return parts.join('\n\n');
}
