import 'package:flutter/material.dart';

final List<Map<String, dynamic>> categories = const [
  {
    "title": "Morning remembrance",
    "icon": Icons.wb_sunny_rounded,
    "color": Color(0xFFFFA726),
    "l10nKey": "morning_azkar",
  },
  {
    "title": "Evening remembrances",
    "icon": Icons.nightlight_round,
    "color": Color(0xFF78909C),
    "l10nKey": "evening_azkar",
  },
  {
    "title": "Remembrance after prayer",
    "icon": Icons.mosque_rounded,
    "color": Color(0xFF43A047),
    "l10nKey": "after_prayer_azkar",
  },
  {
    "title": "Remembrances of waking up",
    "icon": Icons.alarm,
    "color": Color(0xFFEF5350),
    "l10nKey": "wake_up_azkar",
  },
  {
    "title": "Remembrances of ablution",
    "icon": Icons.water_drop,
    "color": Color(0xFF29B6F6),
    "l10nKey": "wudu_azkar",
  },
  {
    "title": "Prayers of the prophets",
    "icon": Icons.person,
    "color": Color(0xFF8E24AA),
    "l10nKey": "prophets_duas",
  },
  {
    "title": "Ruqyah Sharia (texts)",
    "icon": Icons.shield,
    "color": Color(0xFF6D4C41),
    "l10nKey": "ruqyah_sharia",
  },
  {
    "title": "Various supplications",
    "icon": Icons.list_alt,
    "color": Color(0xFF546E7A),
    "l10nKey": "various_duas",
  },
  {
    "title": "Remembrance of the evil eye and envy",
    "icon": Icons.remove_red_eye,
    "color": Color(0xFFFF7043),
    "l10nKey": "evil_eye_azkar",
  },
  {
    "title": "Adhan prayers",
    "icon": Icons.record_voice_over,
    "color": Color(0xFF5C6BC0),
    "l10nKey": "adhan_duas",
  },
  {
    "title": "Sleep ruqyah",
    "icon": Icons.bedtime,
    "color": Color(0xFF7E57C2),
    "l10nKey": "sleep_ruqyah",
  },
  {
    "title": "Remembrances of the mosque",
    "icon": Icons.location_city,
    "color": Color(0xFF26A69A),
    "l10nKey": "mosque_azkar",
  },
  {
    "title": "Prayers for the dead",
    "icon": Icons.grass,
    "color": Color(0xFF8D6E63),
    "l10nKey": "funeral_duas",
  },
  {
    "title": "Ruqyah for children",
    "icon": Icons.child_care,
    "color": Color(0xFFFFCA28),
    "l10nKey": "children_ruqyah",
  },
  {
    "title": "Home remembrances",
    "icon": Icons.home,
    "color": Color(0xFF66BB6A),
    "l10nKey": "home_azkar",
  },
  {
    "title": "Remembrances of food and drink",
    "icon": Icons.restaurant,
    "color": Color(0xFFEF9A9A),
    "l10nKey": "food_drink_azkar",
  },
  {
    "title": "Mosques of supplication",
    "icon": Icons.book,
    "color": Color(0xFF42A5F5),
    "l10nKey": "comprehensive_duas",
  },
  {
    "title": "Remembrances of free time",
    "icon": Icons.wc,
    "color": Color(0xFF78909C),
    "l10nKey": "toilet_azkar",
  },
  {
    "title": "Hajj and Umrah supplications",
    "icon": Icons.airplanemode_active,
    "color": Color(0xFF8BC34A),
    "l10nKey": "hajj_umrah_duas",
  },
  {
    "title": "The virtues of the Qur’an",
    "icon": Icons.menu_book,
    "color": Color(0xFF5E35B1),
    "l10nKey": "quran_virtues",
  },
  {
    "title": "Mosques of supplication - Part 2",
    "icon": Icons.bookmark,
    "color": Color(0xFF29B6F6),
    "l10nKey": "comprehensive_duas",
  },
  {
    "title": "General prayers",
    "icon": Icons.favorite,
    "color": Color(0xFFEF5350),
    "l10nKey": "general_duas",
  },
  {
    "title": "Remembrances and virtues of surahs",
    "icon": Icons.auto_stories,
    "color": Color(0xFF43A047),
    "l10nKey": "dhikr_and_surah_virtues",
  },
  {
    "title": "Prayers from the Holy Quran",
    "icon": Icons.volunteer_activism,
    "color": Color(0xFFFF7043),
    "l10nKey": "rabbana_duas",
  },
  {
    "title": "Meaning of supplication",
    "icon": Icons.info,
    "color": Color(0xFF78909C),
    "l10nKey": "meaning_of_dua",
  },
  {
    "title": "The virtues of remembrance",
    "icon": Icons.star,
    "color": Color(0xFF26A69A),
    "l10nKey": "dhikr_virtues",
  },
  {
    "title": "Detailed evening supplications",
    "icon": Icons.night_shelter,
    "color": Color(0xFF6A1B9A),
    "l10nKey": "evening_azkar",
  },
  {
    "title": "Remembrance of sleep",
    "icon": Icons.nights_stay,
    "color": Color(0xFF4CAF50),
    "l10nKey": "sleeping_azkar",
  },
  {
    "title": "Remembrances after prayer (detail)",
    "icon": Icons.how_to_reg,
    "color": Color(0xFF0288D1),
    "l10nKey": "after_prayer_azkar",
  },
];

Map<String, List<Map<String, dynamic>>> get azkarMapEn => {
  "morning_azkar": morningAzkarEn,
  "evening_azkar": eveningAzkarEn,
  "after_prayer_azkar": afterPrayerAzkarEn,
  "wake_up_azkar": wakeAzkarEn,
  "wudu_azkar": wuduAzkarEn,
  "prophets_duas": prophetsDuasEn,
  "ruqyah_sharia": ruqyaAzkarEn,
  "various_duas": miscellaneousDuasEn,
  "evil_eye_azkar": eyeAndEvilAzkarEn,
  "adhan_duas": adhanDuasEn,
  "sleep_ruqyah": sleepRuqyahEn,
  "mosque_azkar": mosqueDuasEn,
  "funeral_duas": funeralDuasEn,
  "children_ruqyah": childRuqyahEn,
  "home_azkar": homeDuasEn,
  "food_drink_azkar": foodAndDrinkDuasEn,
  "comprehensive_duas": jawamiDuaaEn,
  "toilet_azkar": khalaDuasEn,
  "hajj_umrah_duas": hajjDuasEn,
  "quran_virtues": quranVirtuesEn,
  "general_duas": generalDuasEn,
  "dhikr_and_surah_virtues": dhikrAndSurahVirtuesEn,
  "rabbana_duas": rabbanaDuasEn,
  "meaning_of_dua": meaningOfDuaEn,
  "dhikr_virtues": dhikrVirtuesEn,
  "sleeping_azkar": sleepAzkarEn,
};

/// ---------------- Azkar Data (Transferred as received) ----------------
/// ---------------- Azkar Data (Translated to English) ----------------
final List<Map<String, dynamic>> morningAzkarEn = [
  {
    "zekr":
        "I seek refuge in Allah from the accursed Satan.\nAllah - there is no deity except Him, the Ever-Living, the Sustainer of [all] existence. Neither drowsiness overtakes Him nor sleep. To Him belongs whatever is in the heavens and whatever is on the earth. Who is it that can intercede with Him except by His permission? He knows what is [presently] before them and what will be after them, and they encompass not a thing of His knowledge except for what He wills. His Kursi extends over the heavens and the earth, and their preservation tires Him not. And He is the Most High, the Most Great. [Al-Baqarah 255]",
    "desc":
        "Whoever recites it in the morning will be protected from the jinn until the evening, and whoever recites it in the evening will be protected from the jinn until the morning.",
    "repeat": 1,
  },
  {
    "zekr":
        "In the name of Allah, the Entirely Merciful, the Especially Merciful.\nSay, \"He is Allah, [who is] One, Allah, the Eternal Refuge. He neither begets nor is born, Nor is there to Him any equivalent.\"",
    "desc":
        "Whoever says it in the morning and in the evening is sufficient for everything (Al-Ikhlas and Al-Mu'awwidhatain).",
    "repeat": 3,
  },
  {
    "zekr":
        "In the name of Allah, the Entirely Merciful, the Especially Merciful.\nSay, \"I seek refuge in the Lord of daybreak, From the evil of that which He created, And from the evil of darkness when it settles, And from the evil of the blowers in knots, And from the evil of an envier when he envies.\"",
    "desc": "3 times",
    "repeat": 3,
  },
  {
    "zekr":
        "In the name of Allah, the Entirely Merciful, the Especially Merciful.\nSay, \"I seek refuge in the Lord of mankind, The Sovereign of mankind. The God of mankind, From the evil of the retreating whisperer - Who whispers [evil] into the breasts of mankind - From among the jinn and mankind.\"",
    "desc": "3 times",
    "repeat": 3,
  },
  {
    "zekr":
        "We have reached the morning and at this very time unto Allah belongs all sovereignty, and all praise is for Allah. None has the right to be worshipped except Allah, alone, without partner, to Him belongs all sovereignty and praise, and He is over all things omnipotent. My Lord, I ask You for the good of this day and the good of what follows it and I take refuge in You from the evil of this day and the evil of what follows it. My Lord, I take refuge in You from laziness and senility. My Lord, I take refuge in You from torment in the Fire and punishment in the grave.",
    "desc": "1 time",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, You are my Lord, there is none worthy of worship but You. You created me and I am Your slave. I keep Your covenant, and my pledge to You so far as I am able. I seek refuge in You from the evil of what I have done. I admit to Your blessings upon me, and I admit to my misdeeds. Forgive me, for there is none who may forgive sins but You.",
    "desc":
        "Whoever says it with certainty in the evening and dies that night will enter Paradise, and the same applies to when he says it in the morning.",
    "repeat": 1,
  },
  {
    "zekr":
        "I am pleased with Allah as my Lord, with Islam as my religion, and with Muhammad (peace and blessings be upon him) as my Prophet.",
    "desc":
        "Whoever recites it in the morning and in the evening will rightfully be pleased by God on the Day of Resurrection.",
    "repeat": 3,
  },
  {
    "zekr":
        "O Allah, as I enter this morning, I call upon You to bear witness, and I call upon the bearers of Your Throne to bear witness, and Your angels, and all of Your creation, that You are Allah, none has the right to be worshipped but You alone, with no partner or associate, and that Muhammad is Your slave and Your Messenger.",
    "desc": "Whoever says it, God will free him from Hell.",
    "repeat": 4,
  },
  {
    "zekr":
        "O Allah, whatever blessing has been received by me or anyone of Your creation this morning, is from You alone, You have no partner. All praise is for You and thanks is to You.",
    "desc": "Whoever says it in the morning has fulfilled his day’s gratitude.",
    "repeat": 1,
  },
  {
    "zekr":
        "Allah is sufficient for me. There is none worthy of worship but Him. I have placed my trust in Him, and He is the Lord of the Majestic Throne.",
    "desc":
        "Whoever says it, may God protect him from what concerns him about the affairs of this world and the hereafter.",
    "repeat": 7,
  },
  {
    "zekr":
        "In the Name of Allah, Who with His Name nothing can cause harm in the earth nor in the heavens, and He is the All-Hearing, the All-Knowing.",
    "desc": "Nothing from God harmed him.",
    "repeat": 3,
  },
  {
    "zekr":
        "O Allah, by Your leave we have reached the morning and by Your leave we have reached the evening, by Your leave we live and die and unto You is our resurrection.",
    "desc": "1 time",
    "repeat": 1,
  },
  {
    "zekr":
        "We have reached the morning on the fitrah of Islam, and the word of pure faith, and upon the religion of our Prophet Muhammad, peace and blessings be upon him, and the religion of our forefather Abraham, who was a Muslim of true faith and was not of those who associate partners with Allah.",
    "desc": "1 time",
    "repeat": 1,
  },
  {
    "zekr":
        "Glory is to Allah and praise is to Him, by the multitude of His creation, by His Pleasure, by the weight of His Throne, and by the extent of His Words.",
    "desc": "3 times",
    "repeat": 3,
  },
  {
    "zekr":
        "O Allah, make me healthy in my body. O Allah, preserve for me my hearing. O Allah, preserve for me my sight. There is none worthy of worship but You.",
    "desc": "3 times",
    "repeat": 3,
  },
  {
    "zekr":
        "O Allah, I seek refuge in You from disbelief and poverty and I seek refuge in You from the punishment of the grave. There is none worthy of worship but You.",
    "desc": "3 times",
    "repeat": 3,
  },
  {
    "zekr":
        "O Allah, I ask You for pardon and well-being in this world and the next. O Allah, I ask You for pardon and well-being in my religious and worldly affairs, and my family and my wealth. O Allah, veil my weaknesses and set at ease my dismay. O Allah, preserve me from the front and from behind and on my right and on my left and from above, and I seek refuge with You lest I be swallowed up by the earth.",
    "desc": "1 time",
    "repeat": 1,
  },
  {
    "zekr":
        "O Ever Living One, O Eternally Self-Sustaining One, by Your Mercy I call on You to set right all my affairs. Do not place me in charge of my soul even for the blinking of an eye.",
    "desc": "3 times",
    "repeat": 3,
  },
  {
    "zekr":
        "We have reached the morning and at this very time unto Allah belongs all sovereignty, Lord of the worlds. O Allah, I ask You for the good of this day, its victories and its conquests, its light and its blessings and its guidance, and I seek refuge in You from the evil of this day and the evil of what follows it.",
    "desc": "1 time",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, Knower of the unseen and the evident, Maker of the heavens and the earth, Lord of everything and its Master, I bear witness that there is none worthy of worship but You. I seek refuge in You from the evil of my soul and from the evil of Satan and his helpers, and from bringing evil upon my soul or committing it against another Muslim.",
    "desc": "1 time",
    "repeat": 1,
  },
  {
    "zekr":
        "I seek refuge in the perfect words of Allah from the evil of what He created.",
    "desc": "3 times",
    "repeat": 3,
  },
  {
    "zekr":
        "O Allah, bless and grant peace and blessings upon our Prophet Muhammad.",
    "desc":
        "Whoever prays in the morning and in the evening, My intercession will reach him on the Day of Resurrection.",
    "repeat": 10,
  },
  {
    "zekr":
        "O Allah, we seek refuge in You from associating anything with You knowingly, and we seek Your forgiveness for what we do not know.",
    "desc": "3 times",
    "repeat": 3,
  },
  {
    "zekr":
        "O Allah, I seek refuge in You from anxiety and sorrow, weakness and laziness, miserliness and cowardice, the burden of debts and from being overpowered by men.",
    "desc": "3 times",
    "repeat": 3,
  },
  {
    "zekr":
        "I seek forgiveness from Allah the Magnificent, the One besides Whom there is no deity, the Living, the Sustainer, and I repent to Him.",
    "desc": "3 times",
    "repeat": 3,
  },
  {
    "zekr":
        "O my Lord, all praise is to You as is befitting to Your glorious presence and Your great sovereignty.",
    "desc": "3 times",
    "repeat": 3,
  },
  {
    "zekr":
        "O Allah, I ask You for beneficial knowledge, goodly provision, and accepted deeds.",
    "desc": "1 time",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, You are my Lord, there is no deity except You, upon You I rely, and You are the Lord of the Magnificent Throne. What Allah wills happens, and what He does not will does not happen. There is no power or might except with Allah, the Most High, the Magnificent. I know that Allah is capable of all things, and that Allah has encompassed all things in knowledge.",
    "desc": "1 time",
    "repeat": 1,
  },
  {
    "zekr":
        "None has the right to be worshipped but Allah alone, Who has no partner. His is the dominion and His is the praise, and He is Able to do all things.",
    "desc":
        "He will receive the reward of freeing ten slaves, one hundred good deeds will be written for him, and one hundred bad deeds will be wiped away for him, and it will be a shield for him from Satan.",
    "repeat": 100,
  },
  {
    "zekr": "Glory be to Allah and praise be to Him.",
    "desc":
        "His sins will be forgiven even if they were like the foam of the sea. No one will come on the Day of Resurrection with anything better than what he brought, except for someone who said the same as what he said or more.",
    "repeat": 100,
  },
  {
    "zekr": "I ask forgiveness from Allah and repent to Him",
    "desc":
        "One hundred good deeds, and one hundred bad deeds were wiped from him, and it was a shield for him from the devil until the evening.",
    "repeat": 100,
  },
];


final List<Map<String, dynamic>> eveningAzkarEn = [
  {
    "zekr":
        "I seek refuge in Allah from the accursed Satan.\nAllah - there is no deity except Him, the Ever-Living, the Sustainer of [all] existence. Neither drowsiness overtakes Him nor sleep. To Him belongs whatever is in the heavens and whatever is on the earth. Who is it that can intercede with Him except by His permission? He knows what is [presently] before them and what will be after them, and they encompass not a thing of His knowledge except for what He wills. His Kursi extends over the heavens and the earth, and their preservation tires Him not. And He is the Most High, the Most Great. [Al-Baqarah 255]",
    "desc":
        "Whoever recites it in the morning will be protected from the jinn until the evening, and whoever recites it in the evening will be protected from the jinn until the morning.",
    "repeat": 1,
  },
  {
    "zekr":
        "The Messenger has believed in what was revealed to him from his Lord, and [so have] the believers. All of them have believed in Allah and His angels and His books and His messengers, [saying], \"We make no distinction between any of His messengers.\" And they say, \"We hear and we obey. [We seek] Your forgiveness, our Lord, and to You is the [final] destination.\" Allah does not charge a soul except [with that within] its capacity. It will have [the consequence of] what [good] it has gained, and it will bear [the consequence of] what [evil] it has earned. \"Our Lord, do not impose blame upon us if we have forgotten or erred. Our Lord, and lay not upon us a burden like that which You laid upon those before us. Our Lord, and burden us not with that which we have no ability to bear. And pardon us; and forgive us; and have mercy upon us. You are our protector, so give us victory over the disbelieving people.\" [Al-Baqarah 285-286]",
    "desc":
        "Whoever recites the last two verses from Surat Al-Baqarah at night, it will be sufficient for him.",
    "repeat": 1,
  },
  {
    "zekr":
        "In the name of Allah, the Entirely Merciful, the Especially Merciful.\nSay, \"He is Allah, [who is] One, Allah, the Eternal Refuge. He neither begets nor is born, Nor is there to Him any equivalent.\"",
    "desc":
        "Whoever says it in the morning and in the evening is sufficient for everything (Al-Ikhlas and Al-Mu'awwidhatain).",
    "repeat": 1,
  },
  {
    "zekr":
        "In the name of Allah, the Entirely Merciful, the Especially Merciful.\nSay, \"I seek refuge in the Lord of daybreak, From the evil of that which He created, And from the evil of darkness when it settles, And from the evil of the blowers in knots, And from the evil of an envier when he envies.\"",
    "desc": "3 times",
    "repeat": 3,
  },
  {
    "zekr":
        "In the name of Allah, the Entirely Merciful, the Especially Merciful.\nSay, \"I seek refuge in the Lord of mankind, The Sovereign of mankind. The God of mankind, From the evil of the retreating whisperer - Who whispers [evil] into the breasts of mankind - From among the jinn and mankind.\"",
    "desc": "3 times",
    "repeat": 3,
  },
  {
    "zekr":
        "We have reached the evening and at this very time unto Allah belongs all sovereignty, and all praise is for Allah. None has the right to be worshipped except Allah, alone, without partner; to Him belongs all sovereignty and praise and He is over all things omnipotent. My Lord, I ask You for the good of this night and the good of what follows it and I take refuge in You from the evil of this night and the evil of what follows it. My Lord, I take refuge in You from laziness and senility. My Lord, I take refuge in You from torment in the Fire and punishment in the grave.",
    "desc": "Once",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, You are my Lord, there is none worthy of worship but You. You created me and I am Your slave. I keep Your covenant, and my pledge to You so far as I am able. I seek refuge in You from the evil of what I have done. I admit to Your blessings upon me, and I admit to my misdeeds. Forgive me, for there is none who may forgive sins but You.",
    "desc":
        "Whoever says it with certainty in the evening and dies that night will enter Paradise, and the same applies to when he says it in the morning.",
    "repeat": 1,
  },
  {
    "zekr":
        "I am pleased with Allah as my Lord, with Islam as my religion, and with Muhammad (peace and blessings be upon him) as my Prophet.",
    "desc": "3 times",
    "repeat": 3,
  },
  {
    "zekr":
        "O Allah, as I enter this evening, I call upon You to bear witness, and I call upon the bearers of Your Throne to bear witness, and Your angels, and all of Your creation, that You are Allah, none has the right to be worshipped but You alone, with no partner or associate, and that Muhammad is Your slave and Your Messenger.",
    "desc": "Whoever says it, God will free him from Hell.",
    "repeat": 4,
  },
  {
    "zekr":
        "O Allah, whatever blessing has been received by me or anyone of Your creation this evening, is from You alone, You have no partner. All praise is for You and thanks is to You.",
    "desc": "Whoever says it in the evening has fulfilled his day’s gratitude.",
    "repeat": 1,
  },
  {
    "zekr":
        "Allah is sufficient for me. There is none worthy of worship but Him. I have placed my trust in Him, and He is the Lord of the Majestic Throne.",
    "desc":
        "Whoever says it, may God protect him from what concerns him about the affairs of this world and the hereafter.",
    "repeat": 7,
  },
  {
    "zekr":
        "In the Name of Allah, Who with His Name nothing can cause harm in the earth nor in the heavens, and He is the All-Hearing, the All-Knowing.",
    "desc": "3 times",
    "repeat": 3,
  },
  {
    "zekr":
        "O Allah, by Your leave we have reached the evening and by Your leave we have reached the morning, by Your leave we live and die and unto You is our return.",
    "desc": "Once",
    "repeat": 1,
  },
  {
    "zekr":
        "We have reached the evening on the fitrah of Islam, and the word of pure faith, and upon the religion of our Prophet Muhammad, peace and blessings be upon him, and the religion of our forefather Abraham, who was a Muslim of true faith and was not of those who associate partners with Allah.",
    "desc": "Once",
    "repeat": 1,
  },
  {
    "zekr":
        "Glory is to Allah and praise is to Him, by the multitude of His creation, by His Pleasure, by the weight of His Throne, and by the extent of His Words.",
    "desc": "3 times",
    "repeat": 3,
  },
  {
    "zekr":
        "O Allah, we seek refuge in You from associating anything with You knowingly, and we seek Your forgiveness for what we do not know.",
    "desc": "3 times",
    "repeat": 3,
  },
  {
    "zekr":
        "O Allah, I seek refuge in You from anxiety and sorrow, weakness and laziness, miserliness and cowardice, the burden of debts and from being overpowered by men.",
    "desc": "3 times",
    "repeat": 3,
  },
  {
    "zekr": "I ask forgiveness from God Almighty and I repent to Him.",
    "desc": "3 times",
    "repeat": 3,
  },
  {
    "zekr":
        "O my Lord, all praise is to You as is befitting to Your glorious presence and Your great sovereignty.",
    "desc": "3 times",
    "repeat": 3,
  },
  {
    "zekr":
        "None has the right to be worshipped but Allah alone, Who has no partner. His is the dominion and His is the praise, and He is Able to do all things.",
    "desc": "100 times",
    "repeat": 100,
  },
  {"desc": "Once", "repeat": 1, "zekr": "Glory be to Allah and praise be to Him."},
  {
    "zekr":
        "Glory be to Allah and praise be to Him. Whoever says it one hundred times, his sins will be forgiven even if they were like the foam of the sea.",
    "desc": "One time (or 100 depending on popular texts)",
    "repeat": 100,
  },
];


final List<Map<String, dynamic>> sleepAzkarEn = [
  {
    "zekr":
        "I seek refuge in Allah from the accursed Satan.\nAllah - there is no deity except Him, the Ever-Living, the Sustainer of [all] existence. Neither drowsiness overtakes Him nor sleep. To Him belongs whatever is in the heavens and whatever is on the earth. Who is it that can intercede with Him except by His permission? He knows what is [presently] before them and what will be after them, and they encompass not a thing of His knowledge except for what He wills. His Kursi extends over the heavens and the earth, and their preservation tires Him not. And He is the Most High, the Most Great. [Al-Baqarah 255]",
    "desc":
        "Ayat al-Kursi is one of the greatest verses for protection during sleep. Whoever recites it, nothing harmful will approach him.",
    "repeat": 1,
  },
  {
    "zekr":
        "The Messenger has believed in what was revealed to him from his Lord, and [so have] the believers. All of them have believed in Allah and His angels and His books and His messengers, [saying], \"We make no distinction between any of His messengers.\" And they say, \"We hear and we obey. [We seek] Your forgiveness, our Lord, and to You is the [final] destination.\" Allah does not charge a soul except [with that within] its capacity. It will have [the consequence of] what [good] it has gained, and it will bear [the consequence of] what [evil] it has earned. \"Our Lord, do not impose blame upon us if we have forgotten or erred. Our Lord, and lay not upon us a burden like that which You laid upon those before us. Our Lord, and burden us not with that which we have no ability to bear. And pardon us; and forgive us; and have mercy upon us. You are our protector, so give us victory over the disbelieving people.\" [Al-Baqarah 285-286]",
    "desc":
        "Reciting the last two verses from Al-Baqarah before sleeping brings protection and reassurance.",
    "repeat": 1,
  },
  {
    "zekr":
        "In the name of Allah, the Entirely Merciful, the Especially Merciful.\nSay, \"He is Allah, [who is] One...\" \nSay, \"I seek refuge in the Lord of daybreak...\" \nSay, \"I seek refuge in the Lord of mankind...\"",
    "desc":
        "Al-Mu'awwidhatain and Al-Ikhlas: The Prophet (peace and blessings be upon him) used to recite them three times, blow into his hands, and wipe over his body before sleeping.",
    "repeat": 3,
  },
  {
    "zekr": "In Your name, O Allah, I live and in Your name I die.",
    "desc":
        "An established supplication said when placing the head on the pillow before sleeping.",
    "repeat": 1,
  },
  {
    "zekr":
        "I seek refuge in the perfect words of Allah from the evil of what He has created.",
    "desc":
        "It is recommended to say it to prevent fear or obsessive thoughts before going to sleep.",
    "repeat": 1,
  },
  {
    "zekr": "Glory be to Allah (33), praise be to Allah (33), Allah is the Greatest (34)",
    "desc":
        "The famous praises before going to sleep (often 33, 33, 34 respectively as taught to Fatima).",
    "repeat": 33,
  },
  {
    "zekr":
        "O Allah, I surrender myself to You, and I turn my face to You. I entrust my affairs to You, and I rely on You. I surrender to Your decree this evening, and to You I reveal [my state].",
    "desc": "A famous supplication of submission before going to sleep.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, in Your name and by Your mercy, I entrust myself, my family, and my wealth to You.",
    "desc": "A farewell prayer of entrustment before going to sleep.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Ever Living One, O Eternally Self-Sustaining One, by Your Mercy I call on You for help. Forgive my sins and make my heart steadfast.",
    "desc": "A supplication for preservation and stability before sleep.",
    "repeat": 3,
  },
  {
    "zekr":
        "O Allah, I seek refuge in You from the evil of my own soul, and from the evil of every living creature whose forelock You hold.",
    "desc":
        "A supplication seeking protection from the evil of the soul and from every creature.",
    "repeat": 1,
  },
  {
    "zekr":
        "None has the right to be worshipped but Allah alone, Who has no partner. His is the dominion and His is the praise, and He is Able to do all things.",
    "desc":
        "A great dhikr that has many virtues; repeating it 100 times carries a massive reward as mentioned in hadiths.",
    "repeat": 100,
  },
];


final List<Map<String, dynamic>> afterPrayerAzkarEn = [
  {
    "zekr": "I ask Allah for forgiveness.",
    "desc": "Three times after the obligatory prayer.",
    "repeat": 3,
  },
  {
    "zekr":
        "O Allah, You are Peace and from You comes peace. Blessed are You, O Owner of majesty and honor.",
    "desc": "After the obligatory prayer.",
    "repeat": 1,
  },
  {
    "zekr":
        "I seek refuge in Allah from the accursed Satan.\nAllah - there is no deity except Him, the Ever-Living, the Sustainer of [all] existence. Neither drowsiness overtakes Him nor sleep. To Him belongs whatever is in the heavens and whatever is on the earth. Who is it that can intercede with Him except by His permission? He knows what is [presently] before them and what will be after them, and they encompass not a thing of His knowledge except for what He wills. His Kursi extends over the heavens and the earth, and their preservation tires Him not. And He is the Most High, the Most Great. [Al-Baqarah 255]",
    "desc":
        "It is recommended to read it after prayer; whoever recites it after every obligatory prayer, nothing prevents him from entering Paradise except death.",
    "repeat": 1,
  },
  {
    "zekr":
        "In the name of Allah, the Entirely Merciful, the Especially Merciful.\nSay, \"He is Allah, [who is] One...\" \nSay, \"I seek refuge in the Lord of daybreak...\" \nSay, \"I seek refuge in the Lord of mankind...\"",
    "desc":
        "Once after every prayer, but three times after Fajr and Maghrib prayers according to texts.",
    "repeat": 3,
  },
  {
    "zekr": "Glory be to Allah (33 times), praise be to Allah (33 times), Allah is the Greatest (33 or 34 times).",
    "desc":
        "Common praises after the obligatory prayers, completed to a hundred with the statement of Tawheed.",
    "repeat": 33,
  },
  {
    "zekr": "I ask forgiveness from Allah Almighty and repent to Him.",
    "desc": "Seeking forgiveness after prayer.",
    "repeat": 3,
  },
  {
    "zekr":
        "None has the right to be worshipped but Allah alone, Who has no partner. His is the dominion and His is the praise, and He is Able to do all things.",
    "desc": "To be recited after prayers, completing the hundred praises.",
    "repeat": 1,
  },
];


final List<Map<String, dynamic>> wakeAzkarEn = [
  {
    "zekr":
        "All praise is for Allah who gave us life after having taken it from us and unto Him is the resurrection.",
    "desc": "Remembrance upon waking up from sleep (narrated by Al-Bukhari).",
    "repeat": 1,
  },
  {
    "zekr":
        "None has the right to be worshipped but Allah alone, Who has no partner. His is the dominion and His is the praise, and He is Able to do all things. Glory is to Allah, and praise is to Allah, and there is none worthy of worship but Allah, and Allah is the Greatest. There is no power and no might except by Allah, the Most High, the Supreme.",
    "desc": "Supplications upon waking up for blessing and activity during the day.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, forgive me my sins, and open for me the doors of Your mercy.",
    "desc":
        "A supplication said upon waking up or when going to the mosque.",
    "repeat": 1,
  },
  {
    "zekr":
        "All praise is for Allah who restored to me my health and returned my soul and has allowed me to remember Him.",
    "desc":
        "Reported from the Prophet (peace be upon him) upon waking up (narrated by Al-Tirmidhi).",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, place light in my heart, and on my tongue light, and in my ears light, and in my sight light, and above me light, and below me light, and to my right light, and to my left light, and before me light, and behind me light. Place in my soul light, and magnify for me light.",
    "desc":
        "A supplication for light and guidance said upon waking up or in general.",
    "repeat": 1,
  },
];


final List<Map<String, dynamic>> wuduAzkarEn = [
  {
    "zekr": "In the name of Allah.",
    "desc":
        "It is recommended to say Bismillah when intending to begin ablution.",
    "repeat": 1,
  },
  {
    "zekr":
        "I bear witness that none has the right to be worshipped but Allah alone, Who has no partner, and I bear witness that Muhammad is His slave and His Messenger.",
    "desc":
        "It is recommended to pronounce the Shahada after completing ablution.",
    "repeat": 1,
  },
  {
    "zekr":
        "None has the right to be worshipped but Allah alone, Who has no partner. His is the dominion and His is the praise, and He is Able to do all things.",
    "desc":
        "Remembrance after purification as mentioned in hadiths regarding the virtue of ablution.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, make me of those who return to You often in repentance, and make me of those who remain clean and pure.",
    "desc": "General supplication after purification and ablution.",
    "repeat": 1,
  },
  {
    "zekr":
        "Glory be to Allah (33 times), praise be to Allah (33 times), Allah is the Greatest (34 times).",
    "desc":
        "Recommended supplications after ablution (or as the believer desires).",
    "repeat": 33,
  },
];


final List<Map<String, dynamic>> ruqyaAzkarEn = [
  {
    "zekr":
        "O Allah, Lord of mankind, remove the affliction. Heal, for You are the Healer. There is no healing but Your healing, a healing that leaves no disease behind.",
    "desc":
        "A prophetic supplication for healing and ruqyah (narrated by Al-Bukhari and Muslim).",
    "repeat": 1,
  },
  {
    "zekr":
        "I seek refuge in the perfect words of Allah from the evil of what He has created, from the evil of what descends from the sky and what ascends in it, from the evil of what is sown in the earth and what emerges from it, from the evil trials of night and day, and from the evil of every night visitor, except the night visitor who brings good, O Most Merciful.",
    "desc": "A famous ruqyah supplication (narrated by Al-Tirmidhi).",
    "repeat": 1,
  },
  {
    "zekr":
        "In the name of Allah, the Entirely Merciful, the Especially Merciful. O Allah, Owner of Sovereignty, there is no deity except You. Glory be to You, my God, and with Your praise. You are the Ever-Living, the Sustainer. There is no deity except You. I ask You for the good of this world and the Hereafter. I seek refuge in You from the evil of what You created, what You sowed, what descends from the sky and ascends in it, and from the evil trials of the night and day, and from the evil of every night visitor, except the one who comes with good, O Most Merciful.",
    "desc":
        "A comprehensive prayer for protection reported by some narrators (narrated by Ahmad).",
    "repeat": 1,
  },
  {
    "zekr":
        "I seek refuge in the perfect words of Allah from every devil and poisonous creature, from every disease and affliction, and from the evil of everyone with evil. There is no deity except Allah, the True and Manifest King.",
    "desc": "Ruqyah supplication against magic and envy.",
    "repeat": 1,
  },
  {
    "zekr":
        "In the Name of Allah I perform ruqyah for you, from everything that is harming you, from the evil of every soul or envious eye, may Allah heal you. In the Name of Allah I perform ruqyah for you.",
    "desc":
        "The Ruqyah formula established by the Prophet, peace and blessings be upon him (narrated by Muslim).",
    "repeat": 1,
  },
];


final List<Map<String, dynamic>> eyeAndEvilAzkarEn = [
  {
    "zekr":
        "In the name of Allah, the Entirely Merciful, the Especially Merciful.\n[All] praise is [due] to Allah, Lord of the worlds - The Entirely Merciful, the Especially Merciful, Sovereign of the Day of Recompense. It is You we worship and You we ask for help. Guide us to the straight path - The path of those upon whom You have bestowed favor, not of those who have evoked [Your] anger or of those who are astray.",
    "desc":
        "Read Al-Fatihah for ruqyah and memorization (can be repeated as needed).",
    "repeat": 7,
  },
  {
    "zekr":
        "I seek refuge in Allah from the accursed Satan.\nAllah - there is no deity except Him, the Ever-Living, the Sustainer of [all] existence. Neither drowsiness overtakes Him nor sleep. To Him belongs whatever is in the heavens and whatever is on the earth. Who is it that can intercede with Him except by His permission? He knows what is [presently] before them and what will be after them, and they encompass not a thing of His knowledge except for what He wills. His Kursi extends over the heavens and the earth, and their preservation tires Him not. And He is the Most High, the Most Great.",
    "desc": "Ayat al-Kursi is for preservation and protection during sleep and ruqyah.",
    "repeat": 1,
  },
  {
    "zekr":
        "The Messenger has believed in what was revealed to him from his Lord, and [so have] the believers. All of them have believed in Allah and His angels and His books and His messengers, [saying], \"We make no distinction between any of His messengers.\" And they say, \"We hear and we obey. [We seek] Your forgiveness, our Lord, and to You is the [final] destination.\" Allah does not charge a soul except [with that within] its capacity. It will have [the consequence of] what [good] it has gained, and it will bear [the consequence of] what [evil] it has earned. \"Our Lord, do not impose blame upon us if we have forgotten or erred. Our Lord, and lay not upon us a burden like that which You laid upon those before us. Our Lord, and burden us not with that which we have no ability to bear. And pardon us; and forgive us; and have mercy upon us. You are our protector, so give us victory over the disbelieving people.\"",
    "desc":
        "The last two verses of Surat Al-Baqarah for protection; one of its virtues is that it suffices the reader for the night.",
    "repeat": 1,
  },
  {
    "zekr":
        "In the name of Allah, the Entirely Merciful, the Especially Merciful.\nSay, \"He is Allah, [who is] One...\" \nSay, \"I seek refuge in the Lord of daybreak...\" \nSay, \"I seek refuge in the Lord of mankind...\"",
    "desc":
        "Al-Mu'awwidhatain and Al-Ikhlas: Read three times before going to sleep or as a ruqyah.",
    "repeat": 3,
  },
  {
    "zekr":
        "And indeed, those who disbelieve would almost make you slip with their eyes when they hear the message, and they say, \"Indeed, he is mad.\" But it is not except a reminder to the worlds. [Al-Qalam 51-52]",
    "desc":
        "Verses mentioned in the context of protection from envy and the evil eye.",
    "repeat": 1,
  },
  {
    "zekr":
        "I seek refuge in Allah, the All-Hearing, the All-Knowing, from the accursed Satan, from his madness, his arrogance, and his poetry.",
    "desc":
        "Seeking refuge to protect against the whispers of Satan and his influence.",
    "repeat": 1,
  },
];


final List<Map<String, dynamic>> sleepRuqyahEn = [
  {
    "zekr": "In Your name, O Allah, I live and in Your name I die.",
    "desc":
        "Dhikr is said when placing the head on the pillow before sleeping.",
    "repeat": 1,
  },
  {
    "zekr":
        "I seek refuge in the perfect words of Allah from the evil of what He has created.",
    "desc": "It is said when feeling afraid or obsessive before going to sleep.",
    "repeat": 1,
  },
  {
    "zekr": "Glory be to Allah (33), praise be to Allah (33), Allah is the Greatest (34)",
    "desc":
        "The famous praises before going to sleep (or as the believer wants).",
    "repeat": 33,
  },
  {
    "zekr":
        "O Allah, I surrender myself to You, and I turn my face to You. I entrust my affairs to You, and I rely on You. I surrender to Your decree this evening, and to You I reveal my state.",
    "desc":
        "A supplication of submission and surrender before going to sleep.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, in Your name and by Your mercy, I entrust myself, my family, and my wealth to You.",
    "desc":
        "A supplication to entrust oneself and one’s family before sleeping.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Ever Living One, O Eternally Self-Sustaining One, by Your Mercy I call on You for help. Forgive my sins and make my heart steadfast.",
    "desc": "A supplication for preservation and stability before sleep.",
    "repeat": 3,
  },
  {
    "zekr":
        "I seek refuge in the perfect words of Allah from the evil of what He has created.",
    "desc": "It is recited when afraid or as part of a sleep ruqyah.",
    "repeat": 1,
  },
];

final List<Map<String, dynamic>> childRuqyahEn = [
  {
    "zekr":
        "Ablution, then reciting Al-Fatihah, Ayat Al-Kursi, Al-Ikhlas, Al-Falaq and An-Nas over the child.",
    "desc":
        "The person performing ruqyah performs ablution, then reads Al-Fatihah, Ayat Al-Kursi, Al-Ikhlas, Al-Falaq, and An-Nas over the child, with light blowing.",
    "repeat": 1,
  },
  {
    "zekr":
        "In the Name of Allah I perform ruqyah for you, from everything that is harming you, from the evil of every soul or envious eye, may Allah heal you.",
    "desc":
        "A simple and well-known ruqyah formula that is said over the child while blowing lightly.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, Lord of mankind, remove the affliction. Heal, for You are the Healer. There is no healing but Your healing.",
    "desc": "A healing supplication for a child during ruqyah.",
    "repeat": 1,
  },
  {
    "zekr":
        "Tips: Ablution for the reciter, light blowing after reading, drinking water that has been recited over, or bathing with it if necessary.",
    "desc":
        "Practical instructions for performing ruqyah on a child in a legal and safe manner.",
    "repeat": 1,
  },
];

final List<Map<String, dynamic>> jawamiDuaaEn = [
  {
    "zekr":
        "O Allah, direct my affairs to a good conclusion in all matters, and protect us from the disgrace of this world and the torment of the Hereafter.",
    "desc":
        "A comprehensive supplication for a good outcome and salvation from disgrace in this world and torment in the Hereafter.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, I ask You for goodness in its entirety, sooner and later, that which I know of and that which I do not know. And I seek refuge in You from evil in its entirety, sooner and later, that which I know of and that which I do not know.",
    "desc":
        "A comprehensive supplication grouping all good of this world and the hereafter, reported on the authority of Aisha, may God be pleased with her.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, I ask You for Paradise and the words or deeds that bring one near to it. I seek refuge in You from Hell-fire and the words or deeds that bring one near to it.",
    "desc":
        "A direct request for Paradise and protection from the Fire and the actions leading to them.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, I ask You for the good that Your servant and Prophet Muhammad (peace be upon him) asked of You, and I seek refuge in You from the evil that Your servant and Prophet Muhammad (peace be upon him) sought refuge from.",
    "desc": "A concise and comprehensive supplication from the Prophet's guidance.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, whatever you have decreed for me, make its outcome sensible.",
    "desc": "A supplication for a righteous outcome in all decrees.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, I ask You to make me do good deeds, abandon evil deeds, and love the poor. I ask You to forgive me and have mercy on me. And if You intend to try a people, take me to You undefeated.",
    "desc":
        "A supplication for righteousness of heart, love for the poor, and salvation from trials.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, I ask You for Your love, the love of those who love You, and the love of a deed that brings me closer to Your love.",
    "desc": "A request for the highest levels of love for God and what brings it.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, apportion to us such fear of You as will come between us and acts of disobedience to You, such obedience to You as will bring us to Your Paradise, and such certainty as will make easy for us the calamities of the world.",
    "desc":
        "A comprehensive supplication for fear of God, obedience to Him, and certainty that makes worldly afflictions easy.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, let us enjoy our hearing, our sight, and our strength as long as You keep us alive, and make it inclusive of our heirs. Avenge us on those who have wronged us, and help us against those who bear animosity towards us.",
    "desc": "A supplication for the preservation of blessings and victory over oppressors.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, do not make our calamity to be in our religion, nor make this world our greatest concern or the limit of our knowledge. And do not impose upon us, due to our sins, those who have no mercy on us.",
    "desc":
        "A great supplication to protect the religion from afflictions and avoid making worldly life the greatest concern.",
    "repeat": 1,
  },
];

final List<Map<String, dynamic>> jawamiDuaaPart2En = [
  {
    "zekr":
        "O Allah, I seek refuge in You from cowardice, from miserliness, from being sent back to a feeble age, and from the trials of the world and the punishment of the grave.",
    "desc": "Seeking refuge from diseases of the heart, weaknesses of aging, and trials.",
    "repeat": 1,
  },
  {
    "zekr": "O Allah, grant my soul its piety and purify it, You are the best of those who purify it. You are its Guardian and Master.",
    "desc": "A supplication for piety and purification of the soul.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, I seek refuge in You from knowledge that does not benefit, from a heart that is not humble, from a soul that is never satisfied, and from a supplication that is not answered.",
    "desc": "Seeking refuge from four things that cause misery.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, guide me and give me rectitude. O Allah, I ask You for guidance and rectitude.",
    "desc": "A brief supplication for steadfastness upon the truth and sound guidance.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, I seek refuge in You from the loss of Your grace, the suddenness of Your vengeance, the change of the wellbeing You granted me, and all Your anger.",
    "desc":
        "A great supplication to preserve blessings and avoid the sudden onset of affliction.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Turner of hearts, keep my heart steadfast upon Your religion.",
    "desc": "A supplication for steadfastness in faith until death.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, I seek refuge in You from the evil of what I have done, and from the evil of what I have not yet done.",
    "desc": "Seeking refuge from the consequences of past and future sins.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, forgive me my sins, my ignorance, my transgressions in my affairs, and what You know better than I do.",
    "desc": "A comprehensive request for forgiveness for all transgressions and sins.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, forgive my intentional and unintentional sins, my inadvertent and deliberate actions, for all of these are in me.",
    "desc": "A comprehensive forgiveness request detailing types of mistakes and acknowledging them.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, I seek refuge in You from hardship of afflictions, from being overtaken by wretchedness, from a bad destiny, and from the malicious rejoicing of enemies.",
    "desc":
        "A major supplication for protection from severe affliction and the malicious joy of enemies.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, I ask You for guidance, piety, chastity, and independence (from people).",
    "desc":
        "A concise, four-word supplication that gathers the greatest religious and worldly demands.",
    "repeat": 1,
  },
];


final List<Map<String, dynamic>> rabbanaDuasEn = [
  {
    "zekr":
        "Our Lord, accept [this] from us. Indeed You are the Hearing, the Knowing.",
    "desc":
        "A supplication from Abraham and Ishmael upon building the Kaaba.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, and make us Muslims [in submission] to You and from our descendants a Muslim nation [in submission] to You. And show us our rites and accept our repentance. Indeed, You are the Accepting of repentance, the Merciful.",
    "desc": "A prayer for submission and acceptance of repentance.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, give us in this world [that which is] good and in the Hereafter [that which is] good and protect us from the punishment of the Fire.",
    "desc": "The most comprehensive supplication for the good of both worlds.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, pour upon us patience and plant firmly our feet and give us victory over the disbelieving people.",
    "desc":
        "A supplication at times of hardship and confrontation for patience and firmness.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, do not impose blame upon us if we have forgotten or erred.",
    "desc":
        "Seeking forgiveness for forgetfulness and unintentional mistakes.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, and lay not upon us a burden like that which You laid upon those before us.",
    "desc": "Asking to lighten the obligations and hardships.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, and burden us not with that which we have no ability to bear. And pardon us; and forgive us; and have mercy upon us. You are our protector, so give us victory over the disbelieving people.",
    "desc":
        "The conclusion of Surat Al-Baqarah, a supplication for pardon, mercy and victory.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, let not our hearts deviate after You have guided us and grant us from Yourself mercy. Indeed, You are the Bestower.",
    "desc": "A supplication for steadfastness upon guidance and truth.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, You will surely gather the people for a Day about which there is no doubt. Indeed, Allah does not fail in His promise.",
    "desc": "Belief in the Last Day and certainty in God's promise.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, indeed we have believed, so forgive us our sins and protect us from the punishment of the Fire.",
    "desc":
        "A supplication connecting faith with a request for forgiveness and protection from the Fire.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, we have believed in what You revealed and have followed the messenger, so register us among the witnesses [to truth].",
    "desc": "Following the messenger and bearing witness to the truth.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, forgive us our sins and the excess [committed] in our affairs and plant firmly our feet and give us victory over the disbelieving people.",
    "desc": "Seeking forgiveness and asking for steadfastness.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, You did not create this aimlessly; exalted are You [above such a thing]; then protect us from the punishment of the Fire.",
    "desc": "Contemplating the creation of the universe.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, indeed whoever You admit to the Fire - You have disgraced him, and for the wrongdoers there are no helpers.",
    "desc": "Fear of the disgrace of the Fire.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, indeed we have heard a caller calling to faith, [saying], 'Believe in your Lord,' and we have believed.",
    "desc": "Responding to the call of faith.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, so forgive us our sins and remove from us our misdeeds and cause us to die with the righteous.",
    "desc":
        "A comprehensive request for forgiveness and a good end with the righteous.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, and grant us what You promised us through Your messengers and do not disgrace us on the Day of Resurrection. Indeed, You do not fail in [Your] promise.",
    "desc": "A supplication for the fulfillment of the divine promise.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, we have wronged ourselves, and if You do not forgive us and have mercy upon us, we will surely be among the losers.",
    "desc":
        "The supplication of Adam and Eve in confessing their sin and asking for mercy.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, do not place us with the wrongdoing people.",
    "desc": "A prayer to avoid being grouped with the wrongdoers.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, pour upon us patience and let us die as Muslims [in submission to You].",
    "desc":
        "The supplication of the magicians of Pharaoh when they believed, asking for patience and a good ending.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, make us not [objects of] trial for the wrongdoing people.",
    "desc": "Seeking refuge from the trials of oppressors.",
    "repeat": 1,
  },
  {
    "zekr": "And save us by Your mercy from the disbelieving people.",
    "desc": "Asking for salvation from the disbelievers.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, You truly know what we conceal and what we declare. And nothing is hidden from Allah on the earth or in the heaven.",
    "desc": "A belief in the all-encompassing knowledge of God.",
    "repeat": 1,
  },
  {
    "zekr":
        "My Lord, make me an establisher of prayer, and [many] from my descendants. Our Lord, and accept my supplication.",
    "desc": "A supplication of Abraham for himself and his progeny.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, forgive me and my parents and the believers the Day the account is established.",
    "desc": "A supplication from Abraham for his parents and the believers.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, grant us from Yourself mercy and prepare for us from our affair right guidance.",
    "desc":
        "The supplication of the People of the Cave for mercy and guidance.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, avert from us the punishment of Hell. Indeed, its punishment is ever adhering.",
    "desc": "A supplication to avert the punishment of Hell.",
    "repeat": 1,
  },
  {
    "zekr":
        "Indeed, it is evil as a settlement and residence.",
    "desc": "Describing the dreadfulness of the Fire.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, grant us from among our wives and offspring comfort to our eyes and make us an example for the righteous.",
    "desc":
        "A supplication for righteous offspring who are a comfort to the eyes.",
    "repeat": 1,
  },
  {
    "zekr": "Our Lord, You have encompassed all things in mercy and knowledge, so forgive those who have repented and followed Your way and protect them from the punishment of Hellfire.",
    "desc": "The angels' supplication for the believers.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, and admit them to gardens of perpetual residence which You have promised them and whoever was righteous among their fathers, their spouses and their offspring. Indeed, it is You who is the Exalted in Might, the Wise.",
    "desc":
        "A supplication to unite families in the gardens of Eden.",
    "repeat": 1,
  },
  {
    "zekr":
        "And protect them from the evil consequences [of their deeds]. And he whom You protect from evil consequences that Day - You will have given him mercy. And that is the great attainment.",
    "desc": "Seeking protection from sins and misdeeds.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, forgive us and our brothers who preceded us in faith and put not in our hearts [any] resentment toward those who have believed. Our Lord, indeed You are Kind and Merciful.",
    "desc": "A supplication for the predecessors and purity of heart.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, upon You we have relied, and to You we have returned, and to You is the destination.",
    "desc": "Complete trust in God.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, make us not [objects of] torment for the disbelievers and forgive us, our Lord. Indeed, it is You who is the Exalted in Might, the Wise.",
    "desc":
        "Seeking refuge from being a trial for the disbelievers and asking for forgiveness.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, perfect for us our light and forgive us. Indeed, You are over all things competent.",
    "desc": "A supplication for light on the Day of Resurrection.",
    "repeat": 1,
  },
];

final List<Map<String, dynamic>> prophetsDuasEn = [
  {
    "zekr":
        "There is no deity except You; exalted are You. Indeed, I have been of the wrongdoers.",
    "desc": "The supplication of Yunus (Jonah) to relieve distress.",
    "repeat": 1,
  },
  {
    "zekr": "My Lord, do not leave me alone [with no heir], while You are the best of inheritors.",
    "desc": "The supplication of Zechariah for righteous offspring.",
    "repeat": 1,
  },
  {
    "zekr": "Indeed, adversity has touched me, and You are the Most Merciful of the merciful.",
    "desc": "The supplication of Ayoub (Job) for healing from distress.",
    "repeat": 1,
  },
  {
    "zekr": "My Lord, indeed I am, for whatever good You would send down to me, in need.",
    "desc": "The supplication of Moses seeking good and provision.",
    "repeat": 1,
  },
  {
    "zekr": "My Lord, expand for me my breast [with assurance].",
    "desc": "The supplication of Moses to ease his task.",
    "repeat": 1,
  },
  {
    "zekr": "And ease for me my task.",
    "desc": "A request for ease of task.",
    "repeat": 1,
  },
  {
    "zekr": "And untie the knot from my tongue.",
    "desc": "A request for eloquence.",
    "repeat": 1,
  },
  {
    "zekr": "That they may understand my speech.",
    "desc": "So that people may understand the call.",
    "repeat": 1,
  },
  {
    "zekr": "My Lord, judge [between us] in truth. And our Lord is the Most Merciful, the one whose help is sought against that which you describe.",
    "desc": "The supplication of the prophets for the victory of truth.",
    "repeat": 1,
  },
  {
    "zekr": "He said, \"I only complain of my suffering and my grief to Allah, and I know from Allah that which you do not know.\"",
    "desc": "The supplication of Jacob complaining of sadness to God alone.",
    "repeat": 1,
  },
  {
    "zekr": "My Lord, build for me near You a house in Paradise.",
    "desc": "The supplication of Pharaoh's wife for a house in Paradise.",
    "repeat": 1,
  },
  {
    "zekr": "And save me from Pharaoh and his deeds and save me from the wrongdoing people.",
    "desc": "A supplication for salvation from oppressors.",
    "repeat": 1,
  },
  {
    "zekr": "My Lord, grant me authority and join me with the righteous.",
    "desc": "A supplication of Abraham for wisdom and joining the righteous.",
    "repeat": 1,
  },
  {
    "zekr": "And grant me a reputation of honor among later generations.",
    "desc": "He asked for good remembrance among people.",
    "repeat": 1,
  },
  {
    "zekr": "And place me among the inheritors of the Garden of Pleasure.",
    "desc": "A prayer for entering the Garden of Bliss.",
    "repeat": 1,
  },
];

final List<Map<String, dynamic>> miscellaneousDuasEn = [
  {
    "zekr":
        "In the Name of Allah, the Most Beneficent, the Most Merciful.",
    "desc": "Pronouncing Bismillah before starting any action or eating.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, to You I have submitted, and in You I have believed, and upon You I rely, and to You I repent, and by You I dispute, and to You I have come for judgment. So forgive me what I have sent before me and what I have left behind, what I have concealed and what I have declared. You are the Advancer, and You are the Delayer. There is no deity except You.",
    "desc": "A comprehensive supplication of submission, faith, and seeking forgiveness for all sins.",
    "repeat": 1,
  },
  {
    "zekr": "All praise is for Allah.",
    "desc": "Praising Allah in all circumstances.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, I seek refuge in Your pleasure from Your anger, and in Your pardon from Your punishment. And I seek refuge in You from You. I cannot enumerate Your praise; You are as You have praised Yourself.",
    "desc": "Seeking refuge using God's attributes and acknowledging inability to fully praise Him.",
    "repeat": 1,
  },
  {
    "zekr": "There is no power and no strength except with Allah.",
    "desc": "A treasure from the treasures of Paradise, showing complete reliance on God.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, make in my heart light, and in my sight light, and in my hearing light, and to my right light, and to my left light, and above me light, and below me light, and before me light, and behind me light, and make for me light.",
    "desc": "The supplication for light for guidance and illumination of the path.",
    "repeat": 1,
  },
  {
    "zekr": "Allah is the Greatest.",
    "desc": "Exalting Allah above all things.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, I ask You for well-being in this world and the Hereafter.",
    "desc": "A comprehensive supplication for well-being which encompasses all goodness.",
    "repeat": 1,
  },
];

final List<Map<String, dynamic>> adhanDuasEn = [
  {
    "zekr": "Repeat exactly what the muezzin says.",
    "desc": "Repeating after the muezzin, except when he says 'Hayya 'ala salaa' and 'Hayya 'ala falah'.",
    "repeat": 1,
  },
  {
    "zekr": "There is no power and no strength except with Allah.",
    "desc": "Said after the muezzin says 'Hayya 'ala salaa' and 'Hayya 'ala falah'.",
    "repeat": 1,
  },
  {
    "zekr":
        "I bear witness that there is no deity except Allah alone, without partner, and that Muhammad is His slave and Messenger. I am pleased with Allah as my Lord, with Muhammad as my Messenger, and with Islam as my religion.",
    "desc": "Supplication immediately after the muezzin says the Shahada.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, Lord of this perfect call and established prayer, grant Muhammad the intercession and favor, and raise him to the honored station You have promised him.",
    "desc": "The supplication after the conclusion of the Adhan.",
    "repeat": 1,
  },
  {
    "zekr": "O Allah, send blessings and peace upon our Prophet Muhammad.",
    "desc": "Praying for the Prophet after completing the Adhan supplication.",
    "repeat": 1,
  },
];


final List<Map<String, dynamic>> mosqueDuasEn = [
  {
    "zekr":
        "O Allah, open for me the doors of Your mercy.",
    "desc": "Supplication when entering the mosque (narrated by Muslim).",
    "repeat": 1,
  },
  {
    "zekr":
        "In the name of Allah, and blessings and peace be upon the Messenger of Allah. O Allah, open for me the doors of Your mercy.",
    "desc": "A more complete formulation for entering the mosque.",
    "repeat": 1,
  },
  {
    "zekr":
        "I seek refuge in Allah, the Supreme, His Noble Face, and His Eternal Authority, from the accursed Satan.",
    "desc": "Seeking refuge from Satan when entering the mosque.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, I ask You from Your bounty.",
    "desc": "Supplication when leaving the mosque (narrated by Muslim).",
    "repeat": 1,
  },
  {
    "zekr":
        "In the name of Allah, and blessings and peace be upon the Messenger of Allah. O Allah, I ask You from Your bounty. O Allah, protect me from the accursed Satan.",
    "desc": "A more complete formulation for leaving the mosque.",
    "repeat": 1,
  },
];

final List<Map<String, dynamic>> homeDuasEn = [
  {
    "zekr":
        "In the name of Allah we enter, and in the name of Allah we leave, and upon our Lord we rely.",
    "desc": "Supplication when entering the home, followed by greeting one's family.",
    "repeat": 1,
  },
  {
    "zekr": "Peace be upon you.",
    "desc": "Greeting the family with peace when entering brings blessing to the house.",
    "repeat": 1,
  },
  {
    "zekr":
        "In the name of Allah, I place my trust in Allah, and there is no power and no strength except with Allah.",
    "desc":
        "Supplication when leaving the home (whoever says it is guided, sufficient, and protected).",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, I seek refuge in You lest I stray or be led astray, slip or be made to slip, oppress or be oppressed, act ignorantly or be acted ignorantly against.",
    "desc": "Supplication when leaving the home to seek refuge from deviation and oppression.",
    "repeat": 1,
  },
];

final List<Map<String, dynamic>> khalaDuasEn = [
  {
    "zekr": "In the name of Allah.",
    "desc": "Mentioning the name of God before uncovering the private parts blocks the eyes of the jinn.",
    "repeat": 1,
  },
  {
    "zekr": "O Allah, I seek refuge in You from the male and female evil devils.",
    "desc": "Before entering the toilet or washroom.",
    "repeat": 1,
  },
  {
    "zekr": "I ask Your forgiveness.",
    "desc": "Supplication upon exiting the toilet.",
    "repeat": 1,
  },
  {
    "zekr": "Praise be to Allah Who removed harm from me and gave me health.",
    "desc": "Praising God after exiting the toilet for relieving the need.",
    "repeat": 1,
  },
];

final List<Map<String, dynamic>> foodAndDrinkDuasEn = [
  {
    "zekr": "In the name of Allah.",
    "desc":
        "Supplication upon eating and drinking. If one forgets at the beginning, they should say: In the name of Allah, in its beginning and its end.",
    "repeat": 1,
  },
  {
    "zekr": "O Allah, bless it for us, and increase it for us.",
    "desc": "Supplication when drinking milk.",
    "repeat": 1,
  },
  {
    "zekr":
        "Praise be to Allah Who fed me this and provided it for me without any might or power on my part.\nPraise be to Allah, much, good, and blessed praise, praise that is neither insufficient, nor abandoned, nor unneeded, O our Lord.\nHis previous sins are forgiven.",
    "desc": "Supplication when one has finished eating and drinking.",
    "repeat": 1,
  },
  {
    "zekr":
        "May the fasting break their fast with you, may the righteous eat your food, and may the angels send blessings upon you.",
    "desc":
        "Guest supplications (what is said when breaking the fast or honoring a guest).",
    "repeat": 1,
  },
  {
    "zekr":
        "He (peace be upon him) used to take three breaths while drinking. When he brought the vessel to his mouth, he mentioned the name of Allah Almighty, and when he lowered it, he praised Allah Almighty. He would do this three times.",
    "desc":
        "The Prophet’s guidance on drinking (a Sunnah on how to drink and the supplications that accompany it).",
    "repeat": 1,
  },
];


final List<Map<String, dynamic>> hajjDuasEn = [
  {
    "zekr": "Glory be to Allah, praise be to Allah, and Allah is the Greatest.",
    "desc": "Dhikr during ihram.",
    "repeat": 1,
  },
  {
    "zekr":
        "Here I am, O Allah, here I am. Here I am, You have no partner, here I am. Verily all praise and grace is Yours, and all sovereignty. You have no partner.",
    "desc": "The Talbiyah supplication during Hajj and Umrah.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, You are Peace and from You comes peace, so greet us, our Lord, with peace.",
    "desc": "Supplication when seeing the Kaaba.",
    "repeat": 1,
  },
  {
    "zekr": "In the name of Allah and Allah is the Greatest.",
    "desc": "Supplication upon touching or kissing the Black Stone (short form).",
    "repeat": 1,
  },
  {
    "zekr":
        "There is no deity except Allah, and Allah is the Greatest. O Allah, in confirmation of Your book, and following the Sunnah of Your Prophet, peace be upon him.",
    "desc": "Supplication upon touching or kissing the Black Stone (long version).",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, give us in this world [that which is] good and in the Hereafter [that which is] good and protect us from the punishment of the Fire.",
    "desc":
        "Supplication between the Yemeni Corner and the Black Stone / during Tawaf.",
    "repeat": 1,
  },
  {
    "zekr":
        "None has the right to be worshipped but Allah alone, Who has no partner. His is the dominion and His is the praise, in His hand is all good, and He is Able to do all things.",
    "desc": "A general supplication during Tawaf.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, protect me with Your religion, and obedience to Your Messenger, peace be upon him. O Allah, keep me away from Your limits. O Allah, make me of those who love You, love Your Messenger, love Your angels, and love Your righteous servants. O Allah, grant me the best of what You give Your righteous servants in this world and the Hereafter. O Allah, ease me to the easy path, keep me away from the hard path, and forgive me.",
    "desc": "Supplications after the two rak'ahs of Tawaf.",
    "repeat": 1,
  },
  {
    "zekr":
        "None has the right to be worshipped but Allah alone, Who has no partner. His is the dominion, His is the praise, and He is Able to do all things. There is no deity except Allah alone. He fulfilled His promise, helped His servant, and defeated the allies alone.",
    "desc": "What is said when standing on Safa (takbir three times and dhikr).",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, You said: 'Call upon Me; I will respond to you,' and You do not break the promise. And I ask You, just as You guided me to Islam, not to strip it from me until You take me in death while I am a Muslim. O Allah, protect us with Your religion, and Your obedience, and the obedience of Your Messenger, and keep us away from Your limits. O Allah, ease us to the easy path, keep us away from the hard path, and forgive us in the Hereafter and the first [life].",
    "desc":
        "Supplications on Safa (texts quoted from the Prophet and the Companions).",
    "repeat": 1,
  },
  {
    "zekr":
        "My Lord, forgive and have mercy. Indeed, You are the Most Mighty, the Most Generous.",
    "desc": "Supplication during the journey between Safa and Marwah.",
    "repeat": 1,
  },
  {
    "zekr":
        "None has the right to be worshipped but Allah alone, Who has no partner. His is the dominion, His is the praise, and He is Able to do all things.",
    "desc": "Dhikr on Arafat (Remembrance of the Day of Arafat).",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, guide us with guidance, and adorn us with piety, and forgive us in the Hereafter and the first [life]. O Allah, whatever good You love, make us love it, and make it easy for us, and whatever thing You dislike, make us dislike it and keep us away from it, and do not remove Islam from us after You have given it to us.",
    "desc":
        "The supplication of the righteous predecessors in Arafat (quoted supplications and monologues).",
    "repeat": 1,
  },
  {
    "zekr":
        "Allah is the Greatest, Allah is the Greatest, Allah is the Greatest. O Allah, make it an accepted Hajj and a forgiven sin.",
    "desc": "Supplication when throwing Jamrat al-Aqaba at each pebble.",
    "repeat": 1,
  },
  {
    "zekr":
        "In the name of Allah, may Allah accept it from Muhammad and the family of Muhammad and from the nation of Muhammad.",
    "desc": "Dhikr when slaughtering sacrifices.",
    "repeat": 1,
  },
  {
    "zekr":
        "Allah is the Greatest, Allah is the Greatest, Allah is the Greatest. None has the right to be worshipped but Allah alone... Returning, repenting, worshipping, and prostrating to our Lord. O Allah, make it an accepted Hajj, a thanked effort, and a forgiven sin.",
    "desc":
        "Supplication for returning from Hajj or Umrah (supplication of return and supplication for acceptance).",
    "repeat": 1,
  },
];

final List<Map<String, dynamic>> generalDuasEn = [
  {
    "zekr":
        "O Allah, have mercy on me through the Qur’an, and make it an imam, light, guidance, and mercy for me.",
    "desc": "Seeking mercy and the Qur’an as a guide and light.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, remind me of what I have forgotten from it, and teach me what I am ignorant of from it, and grant me its recitation during the hours of the night and the edges of the day, and make it an argument for me, O Lord of the worlds.",
    "desc":
        "A request to memorize the Qur’an, teach it, recite it, and make it an argument.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, set right my religion which is the safeguard of my affairs, and set right my worldly affairs in which is my livelihood, and set right my Hereafter to which is my return, and make life an increase for me in every good, and make death a relief for me from every evil.",
    "desc":
        "A supplication for the reform of religion, this world and the afterlife, and a request for a good ending.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, make the best part of my life its end, the best of my deeds my final ones, and the best of my days the day I meet You.",
    "desc":
        "He asked that the best of life, the ending, and the day of meeting with God be the best of days.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, I ask You for a pleasant life, a peaceful death, and a return that is not disgraceful or scandalous.",
    "desc":
        "A supplication asking for a good life, a good death, and a non-shameful return.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, I ask You for the best request, the best supplication, the best success, the best knowledge, the best deed, the best reward, the best life, and the best death. And make me steadfast, make my scales heavy, verify my faith, raise my rank, accept my prayers, forgive my sins, and I ask You for the highest levels of Paradise.",
    "desc":
        "A comprehensive supplication for the best of all matters, success, reward, and elevation of grades.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, I ask You for the causes of Your mercy, the resolves of Your forgiveness, safety from every sin, a share of every righteousness, winning Paradise, and salvation from the Fire.",
    "desc":
        "Seeking what brings mercy, forgiveness, safety, and winning Paradise.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, make our end excellent in all matters, and protect us from the disgrace of this world and the torment of the Hereafter.",
    "desc":
        "A supplication for a good outcome and salvation from the shame of this world and the torment of the Hereafter.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, apportion to us such fear of You as will come between us and acts of disobedience to You, such obedience to You as will bring us to Your Paradise, and such certainty as will make easy for us the calamities of the world. Let us enjoy our hearing, our sight, and our strength as long as You keep us alive, and make it inclusive of our heirs. Avenge us on those who have wronged us, and help us against those who have shown enmity towards us. And do not make our calamity to be in our religion, nor make this world our greatest concern or the limit of our knowledge. And do not impose upon us those who have no mercy on us.",
    "desc":
        "A supplication requesting the fear of Allah, obedience leading to Paradise, empowerment, and salvation from oppression.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, leave no sin of ours unforgiven, no worry unrelieved, no debt unpaid, and no need of the needs of this world and the Hereafter unfulfilled, O Most Merciful of the merciful.",
    "desc":
        "A comprehensive supplication to eliminate sins, worries, debts, and needs.",
    "repeat": 1,
  },
  {
    "zekr":
        "Our Lord, give us in this world [that which is] good and in the Hereafter [that which is] good and protect us from the punishment of the Fire.",
    "desc":
        "A famous supplication asking for goodness in this world and the Hereafter and salvation from Hell.",
    "repeat": 1,
  },
  {
    "zekr":
        "May Allah send blessings upon our master and Prophet Muhammad, and upon his family and righteous companions, and grant him abundant peace.",
    "desc":
        "Prayers be upon the Prophet, may Allah bless him and grant him peace.",
    "repeat": 1,
  },
];

final List<Map<String, dynamic>> meaningOfDuaEn = [
  {
    "zekr":
        "Supplication means that the supplicant asks for what benefits him and removes harm from him. Its reality is showing dependence on Allah, distancing oneself from power and might, which is the hallmark of servitude and the feeling of human lowliness. It also contains the meaning of praising Allah Almighty and attributing generosity and magnanimity to Him.",
    "desc": "Definition of supplication and its reality.",
    "repeat": 1,
  },
  {
    "zekr":
        "Supplication is obedience to Allah and compliance with His command: 'And your Lord said, Call upon Me; I will respond to you...' [Ghafir: 60]",
    "desc": "A verse that encourages supplication and explains Allah's response.",
    "repeat": 1,
  },
  {
    "zekr": "Supplication is worship: 'Supplication is worship.'",
    "desc":
        "A prophetic hadith shows that supplication is one of the foundations of worship.",
    "repeat": 1,
  },
  {
    "zekr":
        "Supplication is the most honorable thing to Allah Almighty: 'There is nothing more honorable to Allah Almighty than supplication.'",
    "desc": "The virtue of supplication and its status with Allah.",
    "repeat": 1,
  },
  {
    "zekr":
        "Supplication is a cause to prevent the anger of Allah: 'Whoever does not ask Allah, He becomes angry with him.'",
    "desc":
        "A hadith that shows the effect of asking upon Allah's mercy.",
    "repeat": 1,
  },
  {
    "zekr":
        "Supplication is protection from helplessness and a sign of intelligence: 'The most helpless of people is the one who is unable to supplicate...'",
    "desc": "A hadith linking supplication to strength and intelligence.",
    "repeat": 1,
  },
  {
    "zekr":
        "Supplication is a cause for lifting affliction: 'Whoever among you has the door of supplication opened for him, the doors of mercy have been opened for him...'",
    "desc":
        "A hadith urging supplication to remove affliction and obtain mercy.",
    "repeat": 1,
  },
  {
    "zekr":
        "The supplicant is in the company of Allah: 'I am as My servant thinks I am, and I am with him when he calls upon Me.'",
    "desc": "A divine promise to be with the supplicant when he calls.",
    "repeat": 1,
  },
  {
    "zekr":
        "The virtue of supplication during prostration: 'The closest a servant gets to his Lord is [when he is in prostration]... so observe many supplications.'",
    "desc": "Encouragement to increase supplication during prostration.",
    "repeat": 1,
  },
  {
    "zekr":
        "The virtue of supplication at night: 'Indeed, in the night there is an hour... when Allah gives it to him.'",
    "desc":
        "Explaining the existence of an answered hour in the night for whoever asks Allah.",
    "repeat": 1,
  },
  {
    "zekr":
        "The virtue of praying for Muslims in their absence: 'No Muslim servant supplicates for his brother behind his back except that an angel says: And to you the same.'",
    "desc": "The virtue of praying for others without their knowledge.",
    "repeat": 1,
  },
];

final List<Map<String, dynamic>> dhikrVirtuesEn = [
  {
    "zekr": "And the remembrance of Allah is greater.",
    "desc": "A brief Quranic verse about the virtue of remembrance.",
    "repeat": 1,
  },
  {
    "zekr": "And glorify Him morning and evening.",
    "desc": "Command to remember Allah in the morning and evening.",
    "repeat": 1,
  },
  {
    "zekr":
        "So remember Me, and I will remember you, and be grateful to Me, and do not deny Me.",
    "desc": "Allah's promise to remember whoever remembers Him.",
    "repeat": 1,
  },
  {
    "zekr": "O you who have believed, remember Allah with much remembrance.",
    "desc": "Urging believers to remember Allah frequently.",
    "repeat": 1,
  },
  {
    "zekr":
        "And the men who remember Allah often and the women who do so - for them Allah has prepared forgiveness and a great reward.",
    "desc":
        "The virtue of remembrance for men and women and the great reward prepared for them.",
    "repeat": 1,
  },
  {
    "zekr":
        "Who remember Allah while standing or sitting or [lying] on their sides.",
    "desc": "Remembrance of Allah in all states of worship and life.",
    "repeat": 1,
  },
  {
    "zekr":
        "And when you have completed your rites, remember Allah like your [previous] remembrance of your fathers or with [much] greater remembrance.",
    "desc": "Command to remember Allah after performing the Hajj rites.",
    "repeat": 1,
  },
  {
    "zekr":
        "O you who have believed, let not your wealth and your children divert you from remembrance of Allah.",
    "desc": "Warning against being too busy with the world to remember Allah.",
    "repeat": 1,
  },
  {
    "zekr":
        "And remember your Lord much and exalt [Him with praise] in the evening and the morning.",
    "desc": "Remember Allah frequently in the morning and evening.",
    "repeat": 1,
  },
  {
    "zekr":
        "The example of the one who remembers his Lord and the one who does not remember his Lord is the example of the living and the dead.",
    "desc":
        "A prophetic hadith that explains the difference in the state of the one who remembers and the one who is heedless.",
    "repeat": 1,
  },
  {
    "zekr":
        "Shall I not inform you of the best of your deeds... the remembrance of Allah Almighty.",
    "desc": "A hadith that elevates the status of Dhikr over many deeds.",
    "repeat": 1,
  },
  {
    "zekr":
        "I am as My servant thinks of Me and I am with him when he remembers Me...",
    "desc":
        "Allah's promise to reward the servant’s remembrance with His remembrance and closeness.",
    "repeat": 1,
  },
  {
    "zekr":
        "Whoever sits in a gathering in which Allah is not mentioned, there will be a shortfall upon him [on the Day of Resurrection].",
    "desc":
        "A warning against gatherings of heedlessness and the virtue of gatherings of remembrance.",
    "repeat": 1,
  },
  {
    "zekr":
        "No people sit in a gathering in which they do not mention Allah... except that it will be a source of regret for them.",
    "desc":
        "Explaining the consequences of gatherings devoid of the remembrance of Allah.",
    "repeat": 1,
  },
  {
    "zekr":
        "No people stand from a gathering in which they do not remember Allah except that they stand up from something like the carcass of a donkey.",
    "desc":
        "The state of heedless people after sitting is likened to the state of a dead donkey.",
    "repeat": 1,
  },
  {
    "zekr": "Dhikr expels Satan, suppresses him, and breaks him.",
    "desc": "Among the benefits of Dhikr according to Ibn al-Qayyim.",
    "repeat": 1,
  },
  {
    "zekr":
        "Dhikr pleases the Most Merciful and removes worry and distress from the heart.",
    "desc":
        "Remembrance of Allah is a cause for tranquility, relief and happiness.",
    "repeat": 1,
  },
  {
    "zekr":
        "Dhikr brings sustenance and bestows reverence and sweetness upon the one who remembers.",
    "desc": "The effect of remembrance on souls and livelihood.",
    "repeat": 1,
  },
  {
    "zekr": "Dhikr brings about love, observation, and leads to benevolence.",
    "desc":
        "Constant remembrance results in the love of Allah and the station of Ihsan (benevolence).",
    "repeat": 1,
  },
  {
    "zekr": "Dhikr removes sins and wipes them away.",
    "desc": "Dhikr is one of the greatest good deeds that erases bad deeds.",
    "repeat": 1,
  },
  {
    "zekr":
        "Dhikr is a reason for the descent of tranquility, the envelopment by angels, and the covering of mercy.",
    "desc":
        "A prophetic promise that gatherings of remembrance will be surrounded by angels and mercy will descend upon them.",
    "repeat": 1,
  },
  {
    "zekr": "Dhikr protects the tongue from backbiting, gossiping, and lying.",
    "desc":
        "Occupying the tongue with the remembrance of Allah protects it from forbidden things.",
    "repeat": 1,
  },
  {
    "zekr": "Dhikr is the easiest act of worship and the heaviest in the scales.",
    "desc":
        "The lightness of the tongue's movement coupled with the massive weight of the reward of remembrance.",
    "repeat": 1,
  },
  {
    "zekr":
        "Whoever says: Glory be to Allah and praise be to Him, a palm tree will be planted for him in Paradise.",
    "desc": "A small amount of Dhikr yields a massive reward.",
    "repeat": 1,
  },
  {
    "zekr":
        "Whoever says there is no deity except Allah one hundred times... he will receive the reward of freeing ten slaves.",
    "desc": "A great reward for the continuous remembrance of monotheism.",
    "repeat": 1,
  },
  {
    "zekr":
        "Constant remembrance ensures safety from hypocrisy and prevents heedlessness.",
    "desc":
        "Dhikr is a sign of sincerity in faith and a protection against hypocrisy.",
    "repeat": 1,
  },
  {
    "zekr":
        "Dhikr is a light for the one who remembers in this world, in his grave, and on the Path (Sirat).",
    "desc":
        "Remembrance illuminates the path of the believer in all stations of the Afterlife.",
    "repeat": 1,
  },
  {
    "zekr":
        "Gatherings of Dhikr are gatherings of angels, and Allah boasts about them to His angels.",
    "desc":
        "The virtue of gatherings of remembrance and Allah’s boasting of them to the angels.",
    "repeat": 1,
  },
  {
    "zekr":
        "All acts of worship were legislated to establish the remembrance of Allah: 'And establish prayer for My remembrance.'",
    "desc": "The highest purpose of worship is the remembrance of Allah.",
    "repeat": 1,
  },
  {
    "zekr":
        "Dhikr facilitates difficulties, alleviates hardships, and dispels distress.",
    "desc": "Allah made it the reason for relief and ease after hardship.",
    "repeat": 1,
  },
  {
    "zekr":
        "Whoever remembers Allah to himself, Allah remembers him to Himself. And whoever remembers Him in an assembly, He remembers him in an assembly better than theirs.",
    "desc":
        "A promise of reciprocal remembrance between the servant and his Lord and elevation in status.",
    "repeat": 1,
  },
];


final List<Map<String, dynamic>> dhikrAndSurahVirtuesEn = [
  {
    "zekr": "And the remembrance of Allah is greater.",
    "desc": "A brief verse about the virtue of remembrance.",
    "repeat": 1,
  },
  {
    "zekr":
        "The example of the one who remembers his Lord and the one who does not remember his Lord is the example of the living and the dead.",
    "desc":
        "A hadith that illustrates the difference in the state of one who remembers and one who is heedless.",
    "repeat": 1,
  },
  {
    "zekr":
        "I am as My servant thinks of Me and I am with him when he remembers Me...",
    "desc":
        "Allah's promise to reward the servant’s remembrance with His remembrance and closeness.",
    "repeat": 1,
  },
  {
    "zekr": "Dhikr expels Satan, suppresses him, and breaks him.",
    "desc": "Among the benefits of Dhikr according to Ibn al-Qayyim.",
    "repeat": 1,
  },
  {
    "zekr": "Dhikr removes worry and distress and brings joy and pleasure.",
    "desc": "The effect of remembrance on the heart and soul.",
    "repeat": 1,
  },
  {
    "zekr": "Dhikr brings about love, observation, and leads to benevolence.",
    "desc":
        "Constant remembrance results in the love of Allah and the station of Ihsan (benevolence).",
    "repeat": 1,
  },
  {
    "zekr": "Dhikr removes sins and wipes them away.",
    "desc": "Dhikr is one of the greatest good deeds that erases bad deeds.",
    "repeat": 1,
  },
  {
    "zekr":
        "Gatherings of remembrance are surrounded by angels and mercy descends upon them.",
    "desc":
        "A prophetic promise that assemblies of Dhikr will be surrounded by angels and bring tranquility.",
    "repeat": 1,
  },
  {
    "zekr": "Dhikr is the easiest act of worship and the heaviest in the scales.",
    "desc":
        "The lightness of the tongue's movement coupled with the massive weight of the reward of remembrance.",
    "repeat": 1,
  },
  {
    "zekr":
        "Whoever says: Glory be to Allah and praise be to Him, a palm tree will be planted for him in Paradise.",
    "desc": "A small amount of Dhikr yields a massive reward.",
    "repeat": 1,
  },
  {
    "zekr": "Reciting Surat Al-Fatihah.",
    "desc":
        "The virtue of Al-Fatihah: The seven oft-repeated verses and the Great Qur’an, a healing and of immense virtue.",
    "repeat": 1,
  },
  {
    "zekr": "Reciting Surat Al-Baqarah.",
    "desc":
        "The virtue of Al-Baqarah: Taking it is a blessing, and it repels Satan from the house in which it is recited.",
    "repeat": 1,
  },
  {
    "zekr": "Ayat al-Kursi (The Verse of the Throne).",
    "desc":
        "The virtue of Ayat al-Kursi: The greatest verse in the Book; reciting it after prayers provides protection.",
    "repeat": 1,
  },
  {
    "zekr": "The last two verses of Surat Al-Baqarah.",
    "desc":
        "Whoever reads them in one night, they will suffice for him. A tremendous virtue of preservation and prevention.",
    "repeat": 1,
  },
  {
    "zekr": "Reciting the two bright ones: Al-Baqarah and Ali 'Imran.",
    "desc":
        "Al-Baqarah and Ali 'Imran will intercede for their companions on the Day of Resurrection, like two clouds.",
    "repeat": 1,
  },
  {
    "zekr": "Whoever memorizes ten verses from the beginning of Al-Kahf.",
    "desc":
        "The virtue of Al-Kahf: Memorizing ten verses from its beginning protects against the trial of the Antichrist, and reading it on Friday provides light between the two Fridays.",
    "repeat": 1,
  },
  {
    "zekr": "Blessed is He in whose hand is dominion (Surat Al-Mulk).",
    "desc":
        "The virtue of Surat Al-Mulk: Thirty verses that intercede for their companion until he is forgiven; the Prophet used to read it before sleeping.",
    "repeat": 1,
  },
  {
    "zekr": "Say, 'O disbelievers' (Surat Al-Kafirun).",
    "desc":
        "The Virtue of Al-Kafirun: A disavowal of polytheism. The Prophet recommended reading it before sleeping.",
    "repeat": 1,
  },
  {
    "zekr": "Say: 'He is Allah, [who is] One' (Surat Al-Ikhlas).",
    "desc":
        "The virtue of Al-Ikhlas: Equals a third of the Qur’an in pure monotheism, and its recurrent reading is beloved and enters one into Paradise.",
    "repeat": 1,
  },
  {
    "zekr":
        "Say, 'I seek refuge in the Lord of daybreak,' and say, 'I seek refuge in the Lord of mankind.'",
    "desc":
        "The virtue of Al-Mu'awwidhatain: Protection and defense; the Prophet always recommended reading them. Nothing like them has been revealed in previous scriptures.",
    "repeat": 1,
  },
  {
    "zekr": "Surah Hud and its sisters.",
    "desc":
        "The Prophet mentioned that Surah Hud and its sisters were among those that whitened his hair (affected his heart); Surahs that have a profound impact in admonition.",
    "repeat": 1,
  },
];

final List<Map<String, dynamic>> quranVirtuesEn = [
  {
    "zekr": "The people of the Qur’an are the people of Allah.",
    "desc":
        "The virtue of the people of the Qur’an and their high status with Allah.",
    "repeat": 1,
  },
  {
    "zekr":
        "The reward for reciting the Qur’an is greater than the most valuable wealth in this world.",
    "desc":
        "The superior reward of reciting the Qur’an compared to all worldly benefits.",
    "repeat": 1,
  },
  {
    "zekr": "Every letter contains ten good deeds.",
    "desc": "The reward for every single letter of reciting the Qur’an.",
    "repeat": 1,
  },
  {
    "zekr":
        "The Qur’an provides a person with comfort and a good reputation in the heavens and the earth.",
    "desc":
        "The impact of the Qur’an in comforting the heart and ensuring one is mentioned in the heavens and the earth.",
    "repeat": 1,
  },
  {
    "zekr":
        "For every verse that a Muslim memorizes, Allah will raise him one degree in Paradise.",
    "desc":
        "The virtue of memorizing verses and increasing in ranks in the Afterlife.",
    "repeat": 1,
  },
  {
    "zekr":
        "The one who is skilled in the Qur’an is with the noble, righteous scribes (angels).",
    "desc": "The status of those skilled in the Qur’an before Allah.",
    "repeat": 1,
  },
  {
    "zekr": "The best of you are those who learn the Qur’an and teach it.",
    "desc": "The virtue of learning and teaching the Qur’an.",
    "repeat": 1,
  },
  {
    "zekr":
        "Allah Almighty does not punish a person who has memorized the Qur’an and acted upon it.",
    "desc":
        "Memorizing the Qur’an and acting upon it is a cause for salvation from punishment.",
    "repeat": 1,
  },
  {
    "zekr":
        "The Qur’an comes as an intercessor on the Day of Resurrection for its companions who acted according to it in this world.",
    "desc":
        "The role of the Qur’an as an intercessor on the Day of Resurrection for those who act upon it.",
    "repeat": 1,
  },
  {
    "zekr":
        "The companion of the Qur’an was raised by the Prophet, may Allah bless him and grant him peace, to the ranks of scholars.",
    "desc":
        "The status of the companion of the Qur’an among the scholars and virtuous people.",
    "repeat": 1,
  },
  {
    "zekr":
        "The companion of the Qur’an will be honored by Allah, as well as his parents, on the Day of Resurrection.",
    "desc":
        "Allah honors the companion of the Qur’an and crowns his family on the Day of Resurrection.",
    "repeat": 1,
  },
  {
    "zekr":
        "The Qur’an is the greatest means of bringing a servant closer to Allah.",
    "desc": "The Qur’an serves as drawing close to Allah.",
    "repeat": 1,
  },
  {
    "zekr":
        "All of creation is recorded every night as heedless, except for those who read the Qur’an.",
    "desc":
        "The reciter of the Qur’an is distinguished from the heedless during the nightly reckoning.",
    "repeat": 1,
  },
  {
    "zekr":
        "The house in which the Qur’an is recited gains goodness and blessings, and Allah protects the people of this house from all evil.",
    "desc":
        "The blessing of reciting the Qur’an at home and protecting its inhabitants.",
    "repeat": 1,
  },
  {
    "zekr":
        "And when the Qur'an is recited, listen to it and pay attention that you may receive mercy.",
    "desc":
        "A verse urging people to listen attentively to the recitation of the Qur’an (Al-A’raf: 204).",
    "repeat": 1,
  },
  {
    "zekr":
        "And We send down of the Qur'an that which is healing and mercy for the believers.",
    "desc":
        "A verse explaining the healing and mercy of the Qur’an for believers (Al-Isra: 82).",
    "repeat": 1,
  },
  {
    "zekr": "Indeed, this Qur'an guides to that which is most suitable.",
    "desc":
        "The Qur’an is guidance to that which is most upright (Al-Isra: 9).",
    "repeat": 1,
  },
  {
    "zekr":
        "[This is] a blessed Book which We have revealed to you, [O Muhammad], that they might reflect upon its verses.",
    "desc": "An invitation to contemplate the verses of the Qur’an (Sad: 29).",
    "repeat": 1,
  },
  {
    "zekr": "And recite the Qur'an with measured recitation.",
    "desc":
        "A command to recite the Qur’an with Tarteel (measured recitation) (Al-Muzzammil: 4).",
    "repeat": 1,
  },
  {
    "zekr": "And if there was any Qur'an by which the mountains would be removed...",
    "desc":
        "Explaining the greatness of the Qur’an and its impact (Ar-Ra'd: 31).",
    "repeat": 1,
  },
  {
    "zekr": "Then do they not reflect upon the Qur'an...",
    "desc":
        "Encouragement to contemplate the Qur’an and not turn away from it (An-Nisa: 82).",
    "repeat": 1,
  },
  {
    "zekr":
        "Say, 'What thing is greatest in testimony?' ... 'And this Qur'an was revealed to me...'",
    "desc":
        "Confirming that the Qur’an is a revelation from Allah and explaining its message (Al-An’am: 19).",
    "repeat": 1,
  },
  {
    "zekr":
        "And We have certainly given you, [O Muhammad], seven of the often repeated [verses] and the great Qur'an.",
    "desc":
        "The virtue of Al-Fatihah and it being one of the seven repeated verses (Al-Hijr: 87).",
    "repeat": 1,
  },
  {
    "zekr":
        "So when you recite the Qur'an, [first] seek refuge in Allah from Satan, the expelled [from His mercy].",
    "desc": "Seeking refuge when beginning to recite the Qur’an (An-Nahl: 98).",
    "repeat": 1,
  },
  {
    "zekr":
        "And We have certainly made the Qur'an easy for remembrance, so is there any who will remember?",
    "desc":
        "The Qur’an is made easy for remembrance and invites contemplation (Al-Qamar: 17).",
    "repeat": 1,
  },
  {
    "zekr":
        "Indeed, Allah raises some people by this Book and lowers others by it.",
    "desc":
        "A hadith about the effect of the Qur’an in raising nations up and humiliating others.",
    "repeat": 1,
  },
  {
    "zekr": "The best of you are those who learn the Qur’an and teach it.",
    "desc": "A hadith showing the massive virtue of learning and teaching the Qur’an.",
    "repeat": 1,
  },
  {
    "zekr":
        "Whoever reads a letter from the Book of Allah will have a good deed for it.",
    "desc":
        "A hadith regarding the reward for every single letter of the Qur’an (a good deed is multiplied by ten).",
    "repeat": 1,
  },
  {
    "zekr":
        "Whoever recites the Qur’an while he is skilled in it will be with the noble and righteous scribes (angels).",
    "desc":
        "An example of the proficient reciters of the Qur’an and their elevation with the honorable angels.",
    "repeat": 1,
  },
  {
    "zekr": "Learn the Qur’an and ask Allah for Paradise through it.",
    "desc": "Encouragement to learn the Qur’an and seek Paradise through it.",
    "repeat": 1,
  },
  {
    "zekr":
        "Indeed, Allah has His own people among mankind... They are the people of the Qur’an, the people of Allah and His special ones.",
    "desc":
        "A hadith explaining that the people of the Qur’an are Allah’s people and His closest ones.",
    "repeat": 1,
  },
  {
    "zekr":
        "It will be said to the companion of the Qur’an, 'Read, elevate, and recite.'",
    "desc":
        "A promise that the reciter of the Qur’an will ascend on the Day of Resurrection in accordance with the last verse he recites.",
    "repeat": 1,
  },
  {
    "zekr":
        "The Qur’an will come on the Day of Resurrection and say: 'O Lord, adorn him.' So he is given a crown of honor to wear. Then it says: 'O Lord, give him more.' So he is given a garment of honor. Then it says: 'O Lord, be pleased with him.' So He becomes pleased with him. Then it will be said to him: 'Recite and advance in status,' and for every verse, he will gain one more good deed.",
    "desc":
        "A beautiful description of the Day of Resurrection and how the reciter will be honored and his reward will multiply.",
    "repeat": 1,
  },
];

final List<Map<String, dynamic>> funeralDuasEn = [
  {
    "zekr":
        "O Allah, replace his home with a better home, and his family with a better family, and admit him to Paradise, and protect him from the torment of the grave and the torment of the Fire.",
    "desc":
        "A general prayer for the dead for a better home and salvation from torment.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, treat him with what You are worthy of, and do not treat him with what he is worthy of.",
    "desc":
        "He asked that Allah treat him with His mercy, not according to his sins.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, reward him for doing good with goodness, and for doing bad with forgiveness and pardon.",
    "desc": "A prayer for good reward and pardon for bad deeds.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, if he was a doer of good, then increase his good deeds, and if he was an evildoer, then overlook his bad deeds.",
    "desc": "Asking for an increase in good deeds and overlooking bad deeds.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, admit him to Paradise without discussing his account or precedent of torment.",
    "desc":
        "A prayer for admission into Paradise without painful accountability.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, make his grave a garden from the gardens of Paradise, and do not make it a pit from the pits of the Fire.",
    "desc":
        "He asked that the grave be a haven from the gardens of Paradise, not a pit of torment.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, make his grave spacious, extend his sight, and spread his grave from the bed of Paradise.",
    "desc": "A prayer for expansiveness and comfort in the grave.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, protect him from the torment of the grave, and the dryness of the earth from its sides.",
    "desc": "Seeking protection from the torment and hardships of the grave.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, fill his grave with contentment, light, spaciousness, and pleasure.",
    "desc": "A supplication to fill the grave with light, joy and comfort.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, facilitate his record, make his reckoning easy, make his scales heavy with good deeds, and make his feet firm on the Bridge.",
    "desc":
        "A supplication to facilitate reckoning, weigh the scales heavily, and make one steadfast on the path.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, make him reassured in the belly of the grave, safe when the witnesses stand, and confident in the generosity of Your pleasure.",
    "desc": "Seeking reassurance in the grave and on the Day of Resurrection.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, move him from the dwelling of worms and the narrowness of the graves to the gardens of eternity.",
    "desc":
        "A supplication for moving from the narrowness of the grave to the gardens of eternity.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, look at him with a look of pleasure, for whoever You look at with a look of pleasure, You will never torment him.",
    "desc": "Asking Allah for mercy and satisfaction for the deceased.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, make him of those who are happy in Paradise, abiding therein as long as the heavens and the earth endure.",
    "desc": "A prayer for eternity in the bliss of Heaven.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, make our Prophet and Chosen One intercede for him, gather him under his banner, and give him to drink out of his honorable hand a pleasant drink.",
    "desc":
        "Requesting the intercession of the Prophet, may Allah bless him and grant him peace, and bringing the deceased under his banner.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, have mercy on us when certainty comes to us, have mercy on us when we are covered with dirt, and gather us with him in the Gardens of Bliss.",
    "desc":
        "A general prayer for the dead and for the living for mercy and a meeting in Paradise.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, forgive our living and our dead, those present among us and those absent, our young and our old, our males and our females.",
    "desc":
        "A comprehensive prayer for forgiveness for all loved ones and the nation.",
    "repeat": 1,
  },
];

final List<Map<String, dynamic>> ruqyahDuasEn = [
  {
    "zekr":
        "The legitimate ruqyah are legitimate means for treatment, seeking healing, and recovery from Allah Almighty, and no one from creation possesses the power to harm or benefit.",
    "desc":
        "An explanatory introduction to the nature of ruqyah and its monotheistic foundation.",
    "repeat": 1,
  },
  {
    "zekr":
        "The performer of ruqyah must not believe that the ruqyah takes effect by itself, but rather by the will of Allah Almighty.",
    "desc": "Monotheistic guidance: Influence is in the hands of Allah alone.",
    "repeat": 1,
  },
  {
    "zekr":
        "The performer of ruqyah and the one receiving it must completely adhere to purity.",
    "desc": "The condition of purity for both parties during ruqyah.",
    "repeat": 1,
  },
  {
    "zekr": "Facing the person receiving the ruqyah towards the Qiblah, if possible.",
    "desc": "It is desirable to face the Qiblah while reading.",
    "repeat": 1,
  },
  {
    "zekr":
        "It is necessary for the person performing ruqyah to reflect on the texts of ruqyah and show humility while reading.",
    "desc":
        "The importance of contemplation and presence of heart during ruqyah.",
    "repeat": 1,
  },
  {
    "zekr":
        "It is permissible to limit oneself to Quranic verses or to prophetic supplications, but it is more complete to combine them.",
    "desc":
        "Option to use the Qur’an alone or with the Prophet’s supplications.",
    "repeat": 1,
  },
  {
    "zekr":
        "Choosing the appropriate ruqyah texts according to the time and condition of the sick person, and the possibility of reading it in stages.",
    "desc":
        "The flexibility of the ruqyah performer to shorten or lengthen it with rest periods.",
    "repeat": 1,
  },
  {
    "zekr":
        "Light blowing (with slight saliva) during and after reading is permissible, and there is nothing wrong with skipping it.",
    "desc": "Ruling on blowing (gentle blowing with saliva) in ruqyah.",
    "repeat": 1,
  },
  {
    "zekr":
        "It is recommended to place the hand during reading on the forehead or the site of pain, ensuring not to touch non-mahram women.",
    "desc": "Etiquette of placing the hand during ruqyah.",
    "repeat": 1,
  },
  {
    "zekr":
        "Repeating the impactful verses three, five, or seven times depending on the need and the response of the recipient.",
    "desc": "The rule of repetition when an effect is observed.",
    "repeat": 1,
  },
  {
    "zekr":
        "The intention of the performer should be to benefit his brother and love his guidance, and striving to guide any possessing jinn if possible.",
    "desc":
        "The intention of guidance and healing, and eagerness to guide the jinn, if any.",
    "repeat": 1,
  },
  {
    "zekr":
        "Using the appropriate wording for ruqyah based on the context: (I perform ruqyah on myself), (I perform ruqyah on you [m]), (I perform ruqyah on you [f]), (I perform ruqyah on you [pl]).",
    "desc": "Formulating the word ruqyah according to the addressee.",
    "repeat": 1,
  },
  {
    "zekr":
        "The duration of the ruqyah may last a week, less, or more depending on the person's condition and response.",
    "desc": "The duration of ruqyah is flexible depending on the situation.",
    "repeat": 1,
  },
  {
    "zekr":
        "When magic is suspected, the performer of ruqyah focuses on the verses referring to magic and the Mu'awwidhatain, repeating them over the bewitched person.",
    "desc": "A special procedure when witchcraft is suspected.",
    "repeat": 1,
  },
  {
    "zekr":
        "Reading loudly or silently, although reading loudly with a moderate voice is better so the person can hear and be affected.",
    "desc": "Guidance on how to voice the ruqyah.",
    "repeat": 1,
  },
  {
    "zekr": "Surat Al-Fatihah complete.",
    "desc":
        "Fatihah Al-Kitab: Supplication, healing, and the opening of Ruqyah.",
    "repeat": 1,
  },
  {
    "zekr": "Al-Baqarah: Verses 1-5.",
    "desc": "The beginning of Surat Al-Baqarah is for blessing and guidance.",
    "repeat": 1,
  },
  {
    "zekr": "Ayat Al-Kursi: Al-Baqarah 255.",
    "desc": "The verse of preservation, greatness and protection.",
    "repeat": 1,
  },
  {
    "zekr": "Al-Baqarah: The last two verses.",
    "desc":
        "The final verses of Al-Baqarah for preservation and sufficiency at night.",
    "repeat": 1,
  },
  {
    "zekr": "Surat Al-Ikhlas complete.",
    "desc": "Confirming Allah's Oneness and Divinity in Ruqyah.",
    "repeat": 1,
  },
  {
    "zekr": "Surat Al-Falaq complete.",
    "desc":
        "Seeking refuge from the evil of creation, darkness, and envious people.",
    "repeat": 1,
  },
  {
    "zekr": "Surat An-Nas complete.",
    "desc": "Seeking refuge from the whispers of mankind and jinn.",
    "repeat": 1,
  },
  {
    "zekr": "Surat Al-Kafirun.",
    "desc": "Disavowal from polytheism and protection before going to sleep.",
    "repeat": 1,
  },
  {
    "zekr": "Surat Al-Mulk.",
    "desc": "A Surah to memorize and read before sleeping.",
    "repeat": 1,
  },
  {
    "zekr": "Surah Al-Kahf: the first ten verses.",
    "desc":
        "Protection from the trial of the Antichrist and light between the two Fridays.",
    "repeat": 1,
  },
  {
    "zekr":
        "I seek refuge in Allah, the Magnificent, His Noble Face, and His Eternal Authority, from the accursed Satan.",
    "desc": "A prophetic invocation for protection from Satan.",
    "repeat": 1,
  },
  {
    "zekr":
        "I seek refuge with Allah from the accursed Satan, from his madness, his arrogance, and his poetry.",
    "desc": "A detailed refuge from the madness and whispering of Satan.",
    "repeat": 1,
  },
  {
    "zekr":
        "I seek refuge in the perfect words of Allah from every devil and poisonous creature, and from every evil eye.",
    "desc":
        "A comprehensive formula seeking refuge with the perfect words of Allah.",
    "repeat": 1,
  },
  {
    "zekr":
        "In the Name of Allah I perform ruqyah for you, from everything that is harming you, from the evil of every soul or envious eye, may Allah heal you.",
    "desc": "A short prophetic ruqyah formula with wiping and blowing.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, Lord of mankind, remove the affliction. Heal, for You are the Healer. There is no healing but Your healing.",
    "desc":
        "The healing supplication taught by the Prophet, peace and blessings be upon him.",
    "repeat": 1,
  },
  {
    "zekr":
        "In the name of Allah, with whose name nothing on earth or in the heavens can cause harm (three times).",
    "desc": "A statement of protection from harm.",
    "repeat": 1,
  },
  {
    "zekr":
        "I ask Allah the Magnificent, Lord of the Magnificent Throne, to heal you (three or seven times).",
    "desc":
        "A supplication seeking wellness and healing from the Magnificent Lord.",
    "repeat": 1,
  },
  {
    "zekr":
        "O Allah, bless Muhammad and his family, and grant healing to the person receiving the ruqyah.",
    "desc":
        "Sending blessings upon the Prophet at the end of the ruqyah and praying for recovery.",
    "repeat": 1,
  },
  {
    "zekr":
        "Sincere intention, reliance on Allah, confidentiality, and respect for the privacy of the person receiving the ruqyah.",
    "desc": "General ethics: intention, reliance, and privacy.",
    "repeat": 1,
  },
  {
    "zekr":
        "Integration with medicine: Consult a doctor immediately for emergencies or acute symptoms.",
    "desc":
        "A reminder about the necessity of combining ruqyah with medical care when needed.",
    "repeat": 1,
  },
  {
    "zekr":
        "Summoning a trusted and qualified ruqyah performer when jinn possession or magic is suspected, while continuing medical examination.",
    "desc": "Procedure when possession or magic is suspected.",
    "repeat": 1,
  },
  {
    "zekr":
        "Patience and follow-up: Healing may take time, so follow-up and persistence in supplication and ruqyah are important.",
    "desc": "A reminder to be patient and follow up during ruqyah sessions.",
    "repeat": 1,
  },
];

