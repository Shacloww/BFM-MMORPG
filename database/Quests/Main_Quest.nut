
 Quest({
  description =  {
    eng =  "The conversation with the mayor.",
    pl =  "Rozmowa z burmistrzem."
  },
  index =  "BURMISTRZ_POWITANIE",
  name =  {
    eng =  "WELCOME TO MYRKHOLOS!",
    pl =  "WITAMY W MYRKHOLOS!"
  },
  source =  "NPC_WIOSKA_BURMISTRZ_RODRIEGER",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Witaj! Jesteœ tutaj burmistrzem?",
            "XXX.WAV",
            "XAR_LAUGHING_01",
            1,
            "Hello! Are you the mayor here?",
            "XXX.WAV",
            1
          ],
          [
            "Dobrze, przepraszam.",
            "XXX.WAV",
            "XAR_CROSSARMS_01RP1",
            1,
            "Okay, sorry.",
            "XXX.WAV",
            2
          ],
          [
            "Przyp³yn¹³em tutaj w interesach. Potrzebujê dostaæ siê do miasta. Czy mo¿esz mi pomóc?",
            "XXX.WAV",
            12,
            1,
            "I arrived here on business. I need to get to the city. Can you help me?",
            "XXX.WAV",
            3
          ],
          [
            "Jak mam to zrobiæ? Przecie¿ nikt mnie nie zna.",
            "XXX.WAV",
            "XAR_COMEON_01",
            1,
            "How can I do that? After all, nobody knows me.",
            "XXX.WAV",
            4
          ],
          [
            "A co, gdybym chcia³ od razu udaæ siê do miasta?",
            "XXX.WAV",
            "XAR_BLOWNOSE_01",
            1,
            "What if I want to head straight to the city?",
            "XXX.WAV",
            5
          ],
          [
            "Czyli mam ci zap³aciæ?",
            12,
            12,
            1,
            "So I have to pay you?",
            12,
            6
          ],
          [
            "Wrócê wiêc, gdy bêdê potrzebny.",
            12,
            12,
            1,
            "I will come back when needed then.",
            12,
            7
          ]
        ],
        target =  [
          [
            "Twoje maniery mnie rani¹. Tak, jestem tutaj burmistrzem. Jednak podczas drugiej rozmowy proszê o zastosowanie wy¿szej etykiety i kultury osobistej. ",
            "XXX.WAV",
            "XAR_CROSSARMS_01RP1",
            1,
            "Your manners wound me. Yes, I am the mayor here. However, during our second conversation, I kindly ask you to apply a higher level of etiquette and personal culture.",
            "XXX.WAV",
            1
          ],
          [
            "Co ciê do mnie sprowadza? Wygl¹dasz jakbyœ przep³yn¹³ ca³e morze na tratwie, nie wspominaj¹c o tym, ¿e cuchniesz zanieczyszczon¹ wod¹.",
            "XXX.WAV",
            "XAR_CONFUSED_01",
            1,
            "What brings you to me? You look as if you have sailed the entire sea on a raft, not to mention that you reek of polluted water.",
            "XXX.WAV",
            2
          ],
          [
            "Oczywiœcie, ¿e mogê ci pomóc. Jednak nic tutaj nie ma za darmo. Popracuj trochê dla nas, pomó¿ zdobyæ poparcie ludzi we wiosce, a nastêpnie porozmawiamy o twoim dostaniu siê do miasta.",
            "XXX.WAV",
            "XAR_SCRATCHHEAD_01",
            1,
            "Of course, I can help you. However, nothing comes for free here. Work for us a bit, help gain the support of the people in the village, and then we can discuss your entry into the city.",
            "XXX.WAV",
            3
          ],
          [
            "Tym lepiej dla ciebie. Jesteœ incognito, nie masz ¿adnych brudów za sob¹. Popytaj we wiosce, myœlê, ¿e z pewnoœci¹ znajdziesz tutaj coœ dla siebie.",
            "XXX.WAV",
            "XAR_NODYES_01",
            1,
            "Well, that is even better for you. You are incognito, without any skeletons in your closet. Ask around in the village. I am sure you wll find something for yourself here.",
            "XXX.WAV",
            4
          ],
          [
            "Abyœ móg³ dostaæ siê do miasta, potrzebujesz mojej osobistej aprobaty. Nie dostaniesz jej jednak za darmo.",
            "XXX.WAV",
            "XAR_FRONTSLAP_01",
            1,
            "In order for you to get to the city, you need my personal approval. However, you will not get it for free.",
            "XXX.WAV",
            5
          ],
          [
            "Nie próbuj przekupstwa. Jestem by³ym wojskowym, znam prawo, a za obrazê mego majestatu równie dobrze mogê ciê straciæ.",
            12,
            12,
            1,
            "Do not attempt bribery. I am a former military man, familiar with the law, and for disrespecting my authority, I could just as easily turn you away.",
            12,
            6
          ],
          [
            "Byæ mo¿e znajdê coœ dla ciebie póŸniej. A teraz zostaw mnie samego!",
            12,
            12,
            1,
            "Perhaps I will find something for you later. Now, leave me be!",
            12,
            7
          ]
        ]
      },
      [QuestAction.SET] =  [
        {
          amount =  10,
          name =  "learnpoints",
          type =  "giveStatistics"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Damn, I crashed into a rock out in the open sea. I have nothing with me, everything is lost. I have no choice but to start everything anew in the name of the King! In the name of Innos! I should talk to the mayor of this village and work out new details.",
          tittle =  "WELCOME TO MYRKOLOS!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Cholera, rozbi³em siê o p³ytê skaln¹ na pe³nym morzu. Nie mam przy sobie nic, wszystko przepad³o. Nie pozosta³o mi nic, jak rozpocz¹æ wszystko od nowa w imiê Króla! W imiê Innosa! Powinienem porozmawiaæ z burmistrzem tej wioski i ustaliæ nowe szczegó³y",
          tittle =  "WITAMY W MYRKOLOS!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to steal the mayor casket.",
    pl =  "Mam ukraœæ szkatu³kê burmistrza."
  },
  index =  "SEDZIA_SZKATULKA",
  name =  {
    eng =  "To steal the casket!",
    pl =  "Ukraœæ szkatu³kê!"
  },
  source =  "NPC_WIOSKA_SEDZIABALTHASAR",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej! Kim jesteœ?",
            12,
            12,
            1,
            "Hey! Who are you?",
            12,
            1
          ],
          [
            "Nie wiedzia³em, kim jesteœ...",
            12,
            12,
            1,
            "I did not know who you are...",
            12,
            2
          ],
          [
            "Wybacz, chcia³bym zapytaæ, czy nie masz dla mnie jakiegoœ zlecenia do wykonania?",
            12,
            12,
            1,
            "Sorry, I would like to ask if you have any tasks for me to do?",
            12,
            3
          ],
          [
            "O co chodzi?",
            12,
            12,
            1,
            "What is it about?",
            12,
            4
          ],
          [
            "Próbowa³eœ j¹ odkupiæ?",
            12,
            12,
            1,
            "Have you tried buying it?",
            12,
            5
          ],
          [
            "Wiêc co mam zrobiæ, ukraœæ j¹?",
            12,
            12,
            1,
            "So what do I have to do, steal it?",
            12,
            6
          ],
          [
            "I co dalej?",
            12,
            12,
            1,
            "And what next?",
            12,
            7
          ],
          [
            "Oczywiœcie, bêdê cicho. Zabieram siê do pracy.",
            12,
            12,
            1,
            "Of course, I will be quiet. I am getting to work.",
            12,
            8
          ]
        ],
        target =  [
          [
            "Jak œmiesz siê do mnie zwracaæ w ten sposób!",
            12,
            12,
            1,
            "How dare you address me like that!",
            12,
            1
          ],
          [
            "Jestem jednym z sêdziów. Masz odnosiæ siê do mnie z szacunkiem, inaczej postawiê ci zarzuty za uprzykrzanie mi ¿ycia!",
            12,
            12,
            1,
            " I am one of the judges. You better show me some respect, or I will charge you for making my life difficult!",
            12,
            2
          ],
          [
            "Hmm, nigdy ciê tu wczeœniej nie widzia³em. Byæ mo¿e rzeczywiœcie mo¿esz mi siê przydaæ. Jednak to bêdzie bardzo delikatna sprawa.",
            12,
            12,
            1,
            "Hmm, I have never seen you around here before. Perhaps you could indeed be of use to me. However, it will be a very delicate matter.",
            12,
            3
          ],
          [
            "Burmistrz posiada w swojej szkatu³ce cenn¹ bi¿uteriê, któr¹ chcia³bym pozyskaæ. Do tej pory nie uda³o mi siê z tym starym capem dogadaæ.",
            12,
            12,
            1,
            "The mayor has valuable jewelry in his casket that I would like to acquire. So far, I have not been able to negotiate with that old rascal.",
            12,
            4
          ],
          [
            "Nie chcia³ odsprzedaæ mi tej bi¿uterii! Nie mam wiêc innego wyjœcia, jak samemu j¹ sobie wzi¹æ, oczywiœcie za poœrednictwem twoich r¹k.",
            12,
            12,
            1,
            "He refused to sell me the jewelry! Therefore, I have no other option but to take it myself, of course, through your hands.",
            12,
            5
          ],
          [
            "Bystry jesteœ, w³aœnie tak. Musisz j¹ ukraœæ z jego domu, gdy go nie bêdzie.",
            12,
            12,
            1,
            "You are sharp, exactly. You must steal it from his house when he is not there.",
            12,
            6
          ],
          [
            "Zawartoœæ oddasz mi, a z pude³eczkiem zrób sobie, co chcesz. Tylko pamiêtaj, nikomu ani s³owa, albo po¿a³ujesz, ¿e siê tu pojawi³eœ!",
            12,
            12,
            1,
            "You will give me the contents, and with the little box, you can do as you please. Just remember, not a word to anyone, or you will regret showing up here!",
            12,
            7
          ],
          [
            "Mam nadziejê, powodzenia.",
            12,
            12,
            1,
            "I hope you succeed.",
            12,
            8
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  2,
          type =  "level"
        }
      ],
      [QuestAction.SET] =  [
        {
          index =  "ITQU_QUEST3",
          position =  {
            x =  5279,
            y =  1606,
            z =  4210
          },
          syncmode =  "USYNC",
          type =  "addItemGround",
          value =  1,
          world =  "V11X.ZEN"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The judge ordered me to acquire a valuable box that is in the possession of the mayor. From his words, I can infer that this assignment is not entirely legal, nevertheless, I have no choice. Without his support, I will never gain access to the city. He is a very influential man. The mayor box should be located near his house, which is at the very top of our village!",
          tittle =  "To steal the casket!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Sêdzia kaza³ pozyskaæ mi cenn¹ szkatu³kê, która jest w posiadaniu burmistrza. Z jego s³ów mogê wywnioskowaæ, ¿e to zlecenie nie jest zbyt legalne, niemniej jednak nie mam odwrotu. Bez jego poparcia nigdy nie uzyskam dostêpu do miasta. To bardzo wp³ywowy cz³owiek. Szkatu³ka burmistrza powinna znajdowaæ siê niedaleko jego domu, który jest na samej górze naszej wioski!",
          tittle =  "Ukraœæ szkatu³kê!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Proszê, o to szkatu³ka dla pana.",
            12,
            12,
            1,
            "Please, here is the casket for you.",
            12,
            1
          ],
          [
            "A co z nagrod¹ dla mnie?",
            12,
            12,
            1,
            "What about my reward?",
            12,
            2
          ],
          [
            "Gdy bêdzie mnie pan potrzebowa³. Wie pan, gdzie mnie znaleŸæ. Do widzenia!",
            12,
            12,
            1,
            "n you need me again, you know where to find me. Goodbye!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ. A teraz siê tego pozb¹dŸ, mo¿esz to sprzedaæ u najbli¿szego handlarza!",
            12,
            12,
            1,
            "You have done well. Now get rid of it; you can sell it to the nearest merchant!",
            12,
            1
          ],
          [
            "Pazerny idiota! Dostaniesz swoje z³oto za sprzedanie szkatu³ki.",
            12,
            12,
            1,
            "Greedy fool! You will get your gold for selling the casket.",
            12,
            2
          ],
          [
            "Tak, tak... Znikaj ju¿!",
            12,
            12,
            1,
            "Yes, yes... Just go away already!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST3",
          type =  "item"
        },
        {
          mode =  "NPC",
          questIndex =  "SEDZIA_SZKATULKA",
          questSource =  "NPC_WIOSKA_SEDZIABALTHASAR",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST4",
          type =  "giveItem"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST3",
          type =  "removeItem"
        },
        {
          amount =  200,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I have got the casket back, now I need to sell it to the trader in the village who deals with various items.",
          tittle =  "To steal the casket!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Dosta³em spowrotem szkatu³kê, mam j¹ teraz sprzedaæ handlarzowi we wiosce, który zajmuje siê handlem ró¿nymi przedmiotami.",
          tittle =  "Ukraœæ szkatu³kê!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to collect a herbs.",
    pl =  "Mam zebraæ zio³a."
  },
  index =  "ZBIERANIE_I",
  name =  {
    eng =  "Collecting I",
    pl =  "Zbieranie I"
  },
  source =  "NPC_WIOSKA_ZIELARKA",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, mogê ci jakoœ pomóc?",
            12,
            12,
            1,
            "Hey, can I help you with something?",
            12,
            1
          ],
          [
            "Jaki to eksperyment?",
            12,
            12,
            1,
            "What kind of experiment?",
            12,
            2
          ],
          [
            "O jakie zio³a chodzi konkretnie?",
            12,
            12,
            1,
            "Which herbs do you need specifically?",
            12,
            3
          ],
          [
            "Zabieram siê do pracy.",
            12,
            12,
            1,
            "I am on it.",
            12,
            4
          ]
        ],
        target =  [
          [
            "Czemu nie! Mo¿esz pomóc mi przy eksperymencie.",
            12,
            12,
            1,
            "Why not! You can assist me with an experiment.",
            12,
            1
          ],
          [
            "To nic takiego, po prostu potrzebujê odpowiednich zió³ do swojej pracy.",
            12,
            12,
            1,
            "It is nothing special, I just need the right herbs for my work.",
            12,
            2
          ],
          [
            "Potrzebuje: 2 leœny i polnych jagód.",
            12,
            12,
            1,
            "I need: 2 Meadow and Woodland berry.",
            12,
            3
          ],
          [
            "Ruszaj.",
            12,
            12,
            1,
            "Go for it.",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  2,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I met a herbalist named Vanessa. She is very kind and pleasant, so helping her will be a pure pleasure. The herbalist needs some plants, specifically meadow and woodland berries, to complete her experiments. Deliver: Meadow Berry - 2x ,Woodland Berry - 2x",
          tittle =  "Collecting I"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Pozna³em zielarkê o imieniu Vanessa. Jest bardzo mi³a i sympatyczna, dlatego te¿ pomoc jej bêdzie dla mnie czyst¹ przyjemnoœci¹. Zielarka potrzebuje roœlin, dok³adnie polnej jak i leœnej jagody, aby móc dokoñczyæ swoje eksperymenty.. Dostarcz: Polna jagoda - 2x, Leœna jagoda - 2x",
          tittle =  "Zbieranie I"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto wszystko, co mia³em ci przynieœæ!",
            12,
            12,
            1,
            "Here is everything I had to bring you!",
            12,
            1
          ],
          [
            "Jakaœ nagroda za mój trud?",
            12,
            12,
            1,
            "Any reward for my effort?",
            12,
            2
          ],
          [
            "Dziêki!",
            12,
            12,
            1,
            "Thanks!",
            12,
            3
          ]
        ],
        target =  [
          [
            "To wszystko, rzeczywiœcie. Bardzo ci dziêkujê.",
            12,
            12,
            1,
            "That is it indeed. Thank you very much.",
            12,
            1
          ],
          [
            "Ah, tak. Proszê, oto twoja nagroda.",
            12,
            12,
            1,
            "Ah, yes. Here are your reward.",
            12,
            2
          ],
          [
            "Zajrzyj do mnie jeszcze.",
            12,
            12,
            1,
            "Take another look at me.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          amount =  2,
          instance =  "ITHERB_JADODAP",
          type =  "item"
        },
        {
          amount =  2,
          instance =  "ITHERB_JAGODAL",
          type =  "item"
        },
        {
          mode =  "NPC",
          questIndex =  "ZBIERANIE_I",
          questSource =  "NPC_WIOSKA_ZIELARKA",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  2,
          instance =  "ITHERB_JADODAP",
          type =  "removeItem"
        },
        {
          amount =  2,
          instance =  "ITHERB_JAGODAL",
          type =  "removeItem"
        },
        {
          amount =  50,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  200,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Delivered the plants to Vanessa.",
          tittle =  "Collecting I"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em roœliny Vanessie.",
          tittle =  "Zbieranie I"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I need to pray at the Shrine of Innos.",
    pl =  "Mam siê pomodliæ do Chramu Innosa."
  },
  index =  "RINUS_BLOGO",
  name =  {
    eng =  "Blessing of Innos!",
    pl =  "B³ogos³awieñstwo Innosa!"
  },
  source =  "NPC_WIOSKA_MAG_RINUS",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Wyrazy szacunku, magu ognia!",
            12,
            12,
            12,
            "Respectful greetings, Magician of Fire!",
            1,
            1
          ],
          [
            "Bardziej szukam zajêcia. Burmistrz nakaza³ mi pomagaæ wszystkim, aby móc dostaæ siê do miasta.",
            12,
            12,
            12,
            "I am more looking for something to do. The mayor ordered me to help everyone to gain access to the city.",
            1,
            2
          ],
          [
            "Pomodliæ siê?",
            12,
            12,
            12,
            "Pray?",
            1,
            3
          ],
          [
            "Tak w³aœnie zrobiê. A jak mam tego dokonaæ?",
            12,
            12,
            12,
            "That is what I will do. How do I go about it?",
            1,
            4
          ],
          [
            "Ale ja nie znam tej modlitwy. Mo¿esz mi pomóc?",
            " 12",
            12,
            1,
            "But I do not know that prayer. Can you help me?",
            12,
            5
          ],
          [
            "Dobrze mistrzu.",
            " 12",
            12,
            1,
            "Okay, master.",
            12,
            6
          ],
          [
            " 12",
            12,
            1,
            12,
            7
          ],
          [
            " 12",
            12,
            1,
            12,
            8
          ],
          [
            12,
            12,
            1,
            12,
            9
          ],
          [
            "Tak w³aœnie zrobiê. Dziêkujê za pomoc!",
            12,
            12,
            1,
            "That is what I will do. Thank you for your help!",
            12,
            10
          ]
        ],
        target =  [
          [
            "Innos z tob¹, przybyszu! Co ciê do mnie sprowadza? Potrzebujesz duchowego ojca? Czy mo¿e chcesz z³o¿yæ konkretn¹ sumkê na nasz œwiêty koœció³?",
            12,
            12,
            12,
            "Innos be with you, newcomer! What brings you to me? Do you need a spiritual guide, or perhaps you want to contribute a specific sum to our holy church?",
            1,
            1
          ],
          [
            "A wiêc chcesz siê czymœ zaj¹æ. No, niech pomyœlê... Na razie nie mam nic konkretnego dla ciebie do roboty, ale mo¿esz pomodliæ siê za paladynów.",
            12,
            12,
            12,
            "So you want to keep yourself occupied. Well, let me think... Currently, I do not have anything specific for you to do.",
            1,
            2
          ],
          [
            "Innos z pewnoœci¹ spojrzy na ciebie w ten sposób przychylniejszym okiem.",
            12,
            12,
            12,
            "But you can pray for the paladins. Innos will surely look upon you more favorably that way.",
            1,
            3
          ],
          [
            "Nieopodal mojego domu znajdziesz chram. Uklêknij przy nim, a nastêpnie zmów modlitwê.",
            12,
            12,
            12,
            "Near my house, you will find a shrine. Kneel at it, then recite a prayer.",
            1,
            4
          ],
          [
            "Zacznij swoj¹ modlitwê tymi w³aœnie s³owami:",
            12,
            12,
            12,
            "Start your prayer with these words:",
            1,
            5
          ],
          [
            "... Innosie, przyjmij do siebie swe s³ugi ...",
            12,
            12,
            12,
            "... Innos, accept your servants ...",
            1,
            6
          ],
          [
            "... bless them with your fire and send strength upon them ...",
            12,
            12,
            12,
            "... b³ogos³aw je swym ogniem i zeœlij na nie si³ê ...",
            1,
            7
          ],
          [
            "... by w imiê twe dzielnie walczyæ mog³y ...",
            12,
            12,
            12,
            "... so that in your name, they may bravely fight ...",
            1,
            8
          ],
          [
            "... a¿ po zwyciêstwo lub œmieræ, którekolwiek ci milsze bêdzie.",
            12,
            12,
            1,
            "... until victory or death, whichever you deem more favorable.",
            12,
            9
          ],
          [
            "Gdy bêdê ciê potrzebowa³, dam ci znaæ.",
            12,
            12,
            1,
            "When I need you, I will let you know.",
            12,
            10
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  4,
          type =  "level"
        }
      ],
      [QuestAction.SET] =  [
        {
          action =  "objInterStart",
          index =  "O_119",
          type =  "insertCondition",
          value =  1
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Magician Rinus instructed me to pray to Innos and recite a prayer for the paladins who are fighting orcs on the front lines. I need to find a shrine and then recite the prayer in interaction with it!",
          tittle =  "Blessing of Innos!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Mag Rinus nakaza³ mi pomodliæ siê do Innosa i odmówiæ modlitwê za paladynów, którzy tocz¹ bój z orkami na pierwszej linii frontu. Muszê poszukaæ kapliczki, a nastêpnie odmówiæ modlitwê w interakcji z ni¹!",
          tittle =  "B³ogos³awieñstwo Innosa!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Magu, pomodli³em siê za paladynów.",
            12,
            12,
            1,
            "Magician, I have prayed for the paladins",
            12,
            1
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ synu, przyjmij to za swe oddanie.",
            12,
            12,
            1,
            "You have done well, my son. Accept this for your devotion.",
            12,
            1
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          action =  "objInterStart",
          index =  "O_119",
          type =  "condition"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  3,
          instance =  "ITPO_HEALTH_01",
          type =  "giveItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Rinus was pleased with my prayer.",
          tittle =  "Blessing of Innos!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Rinus by³ zadowolony z mojej modlitwy.",
          tittle =  "B³ogos³awieñstwo Innosa!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I need to pray at the Shrine of Innos.",
    pl =  "Mam siê pomodliæ do Chramu Innosa."
  },
  index =  "RINUS_BLOGO_CHRAM",
  name =  {
    eng =  "Blessing of Innos! (2/2)",
    pl =  "B³ogos³awieñstwo Innosa! (2/2)"
  },
  source =  "NPC_WIOSKA_CHRAM",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "... Innosie, przyjmij do siebie swe s³ugi ...",
            12,
            12,
            1,
            "... Innos, accept your servants ...",
            12,
            1
          ],
          [
            "... b³ogos³aw je swym ogniem i zeœlij na nie si³ê ...",
            12,
            12,
            1,
            "... bless them with your fire and send strength upon them ...",
            12,
            2
          ],
          [
            "... by w imiê twe dzielnie walczyæ mog³y ...",
            12,
            12,
            1,
            "... so that in your name, they may bravely fight ...",
            12,
            3
          ],
          [
            "... a¿ po zwyciêstwo lub œmieræ, którekolwiek ci milsze bêdzie.",
            12,
            12,
            1,
            "... until victory or death, whichever you deem more favorable.",
            12,
            4
          ]
        ],
        target =  [
          [
            "#s³ucha uwa¿nie#",
            12,
            12,
            1,
            "#listens attentively#",
            12,
            1
          ],
          [
            "#s³ucha uwa¿nie#",
            12,
            12,
            1,
            "#listens attentively#",
            12,
            2
          ],
          [
            "#s³ucha uwa¿nie#",
            12,
            12,
            1,
            "#listens attentively#",
            12,
            3
          ],
          [
            "#s³ucha uwa¿nie#",
            12,
            12,
            1,
            "#listens attentively#",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "RINUS_BLOGO",
          questSource =  "NPC_WIOSKA_MAG_RINUS",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Prayed for the paladins as Rinus wanted",
          tittle =  "Blessing of Innos! (2)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Pomodli³em siê za paladynów, tak jak chcia³ Rinnus.",
          tittle =  "B³ogos³awieñstwo Innosa! (2)"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to bring materials for the boat.",
    pl =  "Mam przynieœæ materia³y na ³ódŸ."
  },
  index =  "TOM_MATERIALY",
  name =  {
    eng =  "Materials for a boat!",
    pl =  "Materia³y na ³ódŸ!"
  },
  source =  "NPC_WIOSKA_RYBAK_TOM",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Czy mogê ci jakoœ pomóc?",
            12,
            12,
            1,
            "Can I help you in any way?",
            12,
            1
          ],
          [
            "Jestem tu nowy! Dopiero co tutaj przyp³yn¹³em.",
            12,
            12,
            1,
            "I am new here! Just arrived.",
            12,
            2
          ],
          [
            "Dziêki. To jak mogê ci w czymœ pomóc?",
            12,
            12,
            1,
            "Thanks. So, how can I help you?",
            12,
            3
          ],
          [
            "Nie znam siê na budowaniu takich konstrukcji.",
            12,
            12,
            1,
            "I am not skilled in building such structures.",
            12,
            4
          ],
          [
            "A co takiego mam ci dostarczyæ?",
            12,
            12,
            1,
            "What do I need to bring you?",
            12,
            5
          ],
          [
            "Nie wygl¹da na skomplikowane. Zajmê siê tym!",
            12,
            12,
            1,
            "Does not look too complicated. I will take care of it!",
            12,
            6
          ]
        ],
        target =  [
          [
            "Kim jesteœ? Nigdy ciê tu nie widzia³em.",
            12,
            12,
            1,
            "Who are you? I have never seen you around here.",
            12,
            1
          ],
          [
            "A, czyli to znowu jakaœ tragedia. Wspó³czujê...",
            12,
            12,
            1,
            "Ah, so it is another tragedy. My condolences...",
            12,
            2
          ],
          [
            "Moja stara ³ódka uleg³a zniszczeniu, i potrzebujê zbudowaæ now¹.",
            12,
            12,
            1,
            "My old boat got wrecked, and I need to build a new one.",
            12,
            3
          ],
          [
            "Sam j¹ sobie zbudujê. Ty jedynie dostarcz mi potrzebne materia³y.",
            12,
            12,
            1,
            "I will build it myself. You just need to bring me the necessary materials.",
            12,
            4
          ],
          [
            "Potrzebuje:  15 sztuk Drewna i 6 Kory drzewnej.",
            12,
            12,
            1,
            "I need 15 pieces of wood and 6 tree barks.",
            12,
            5
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            6
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  4,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Fisherman Tom asked me to deliver materials for building a new boat, which he will use to sail out to sea. For this task, I need wood and bark. Deliver: Wood - 15x, Tree bark (I) - 6x",
          tittle =  "Materials for a boat!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Rybak Tom poprosi³ mnie, abym dostarczy³ mu materia³y na zbudowanie nowej ³ódki, któr¹ wykorzysta do wp³yniêcia na morze. Do tego zadania potrzebujê drewna oraz kory. Dostarcz: Drewno - 15x, Kora drzewna (I) - 6x",
          tittle =  "Materia³y na ³ódŸ!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto wszystkie potrzebne ci materia³y.",
            12,
            12,
            1,
            "Here are all the materials you need.",
            12,
            1
          ],
          [
            "Dostanê jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I get some reward?",
            12,
            2
          ],
          [
            "Jak bêdê jeszcze potrzebny, daj mi znaæ!",
            12,
            12,
            1,
            "If you need me again, let me know!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Dziêki za pomoc, naprawdê mi pomog³eœ.",
            12,
            12,
            1,
            "Thanks for the help. You really assisted me.",
            12,
            1
          ],
          [
            "A, tak proszê. Oto z³oto.",
            12,
            12,
            1,
            "Ah, yes, please. Here is the gold.",
            12,
            2
          ],
          [
            "Oczywiœcie, tak zrobiê.",
            12,
            12,
            1,
            "Of course, I will.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "TOM_MATERIALY",
          questSource =  "NPC_WIOSKA_RYBAK_TOM",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  15,
          instance =  "ITMI_WOOD1",
          type =  "item"
        },
        {
          amount =  6,
          instance =  "ITMI_KORA",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  15,
          instance =  "ITMI_WOOD1",
          type =  "removeItem"
        },
        {
          amount =  6,
          instance =  "ITMI_KORA",
          type =  "removeItem"
        },
        {
          amount =  100,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  600,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Delivered the necessary materials to Tom.",
          tittle =  "Materials for a boat!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em potrzebne materia³y Tomowi.",
          tittle =  "Materia³y na ³ódŸ!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to find the courier.",
    pl =  "Mam odnaleŸæ kuriera."
  },
  index =  "SEDZIA_KURIER",
  name =  {
    eng =  "Courier from the city!",
    pl =  "Kurier z miasta!"
  },
  source =  "NPC_WIOSKA_SEDZIABALTHASAR",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Wzywa³eœ mnie, panie?",
            12,
            12,
            1,
            "You summoned me, sir?",
            12,
            1
          ],
          [
            "Przecie¿ ja nic nie wiem na jego temat?",
            12,
            12,
            1,
            "But I know nothing about him?",
            12,
            2
          ],
          [
            "owiedz mu, aby siê poœpieszy³. To bardzo pilna sprawa!",
            12,
            12,
            1,
            "What should I do if I find him?",
            12,
            3
          ],
          [
            "Gdzie konkretnie mam siê udaæ?",
            12,
            12,
            1,
            "Where exactly should I go?",
            12,
            4
          ],
          [
            "Gdy go znajdê, od razu pana powiadomiê.",
            12,
            12,
            1,
            "When I find him, I will notify you immediately.",
            12,
            5
          ]
        ],
        target =  [
          [
            "Czekam na pilne dokumenty z miasta. Do tej pory kurier nie pojawi³ siê u mnie. Zaczynam siê niepokoiæ. Musisz go poszukaæ!",
            12,
            12,
            1,
            "I am waiting for urgent documents from the city. The courier has not shown up at my place yet. I am getting worried. You must find him!",
            12,
            1
          ],
          [
            "Poznasz go po zbroi stra¿nika. Gubernatorzy g³ównie wysy³aj¹ stra¿ników w celu dostarczania przesy³ki do wioski. Albo siê zgubi³, w co w¹tpiê, albo znowu wyst¹pi³y komplikacje.",
            12,
            12,
            1,
            "You will recognize him by the guards armor. Governors mainly send guards to deliver parcels to the village. Either he got lost, which I doubt, or there are complications again.",
            12,
            2
          ],
          [
            "Co zrobiæ, jak go spotkam?",
            12,
            12,
            1,
            "ell him to hurry up. It is a very urgent matter!",
            12,
            3
          ],
          [
            "Nie mam pojêcia, gdzie siê obecnie znajduje, ale wyruszy³bym na twoim miejscu w kierunku latarni morskiej.",
            12,
            12,
            1,
            "I have no idea where he is right now, but I had head towards the lighthouse if I were you.",
            12,
            4
          ],
          [
            "Ruszaj wiêc i nie marnuj mojego czasu.",
            12,
            12,
            1,
            "Then go and do not waste my time.",
            12,
            5
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "SEDZIA_SZKATULKA",
          questSource =  "NPC_WIOSKA_SEDZIABALTHASAR",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  99,
          min =  5,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The courier from the city is in possession of very important documents that must reach the judge hands. I have to locate him and then retrieve the package and deliver it to the recipient. The courier should be near the mine, which is controlled by bandits. I need to head towards the lighthouse. Let just hope nothing happened to him!",
          tittle =  "Courier from the city!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Kurier z miasta jest w posiadaniu bardzo wa¿nych dokumentów, które musz¹ trafiæ do r¹k w³asnych sêdziego. Mam go odszukaæ, a nastêpnie odebraæ przesy³kê i dostarczyæ do adresata. Kurier powinien znajdowaæ siê niedaleko kopalni, która jest w posiadaniu bandytów. Muszê kierowaæ siê w stronê latarni morskiej. Miejmy tylko nadziejê, ¿e nic siê mu nie sta³o!",
          tittle =  "Kurier z miasta!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Wróci³em! Poinformowa³em go, aby nieco przyspieszy³, jak kaza³eœ.",
            12,
            12,
            1,
            "I am back! Informed him to speed up a bit, as you ordered.",
            12,
            1
          ],
          [
            "Bandyci... Ale to ju¿ nic powa¿nego. Kurier da³ mi ten list.",
            12,
            12,
            1,
            "Bandits... But it is nothing serious. The courier gave me this letter.",
            12,
            2
          ],
          [
            "Gdy bêdê potrzebny, wie pan, gdzie mnie szukaæ.",
            12,
            12,
            1,
            "When you need me, you know where to find me.",
            12,
            3
          ]
        ],
        target =  [
          [
            "No w koñcu... Co siê sta³o?",
            12,
            12,
            1,
            " Finally... What happened?",
            12,
            1
          ],
          [
            "Masz to dla ciebie za wykonanie zadania i poka¿ mi ten list.",
            12,
            12,
            1,
            "Here is something for completing the task and show me this letter.",
            12,
            2
          ],
          [
            "Tak tak... Znikaj ju¿.",
            12,
            12,
            1,
            "Yes yes... Now leave.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "SEDZIA_KURIER_KURIER",
          questSource =  "NPC_WIOSKA_KURIER",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST16",
          type =  "item"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  50,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  500,
          type =  "giveExperience"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST16",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Delivered the good news to the judge.",
          tittle =  "Courier from the city!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Przekaza³em dobre nowiny do sêdziego.",
          tittle =  "Kurier z miasta!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to collect a herbs.",
    pl =  "Mam zebraæ zio³a."
  },
  index =  "ZBIERANIE_II",
  name =  {
    eng =  "Collecting II",
    pl =  "Zbieranie II"
  },
  source =  "NPC_WIOSKA_ZIELARKA",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, mogê ci jakoœ pomóc?",
            12,
            12,
            1,
            "Hey, can I help you with something?",
            12,
            1
          ],
          [
            "Jaki to eksperyment?",
            12,
            12,
            1,
            "What kind of experiment?",
            12,
            2
          ],
          [
            "O jakie zio³a chodzi konkretnie?",
            12,
            12,
            1,
            "Which herbs do you need specifically?",
            12,
            3
          ],
          [
            "Zabieram siê do pracy.",
            12,
            12,
            1,
            " I am on it.",
            12,
            4
          ]
        ],
        target =  [
          [
            "Czemu nie! Mo¿esz pomóc mi przy eksperymencie.",
            12,
            12,
            1,
            "Why not! You can assist me with an experiment.",
            12,
            1
          ],
          [
            "To nic takiego, po prostu potrzebujê odpowiednich zió³ do swojej pracy.",
            12,
            12,
            1,
            "It is nothing special, I just need the right herbs for my work.",
            12,
            2
          ],
          [
            "Potrzebuje: 5 leœnych i polnych jagód i serafisów.",
            12,
            12,
            1,
            "I need: 5 Meadow and Woodland berry and Seraphis",
            12,
            3
          ],
          [
            "Ruszaj.",
            12,
            12,
            1,
            "Go for it.",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  6,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "ZBIERANIE_I",
          questSource =  "NPC_WIOSKA_ZIELARKA",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The second task from the herbalist. This time she needs meadow and woodland berries, as well as some seraphis. Apparently, her research has progressed, and she has achieved the desired effect.. Deliver: Woodland berry - 5x, Meadow Berry - 5x, Seraphis - 5x",
          tittle =  "Collecting II"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Drugie zadanie od zielarki. Tym razem potrzebuje ona leœnej, polnej jagody oraz serafisu. Widocznie jej badania posz³y w górê i uzyska³a efekt, jaki zamierza³a. Dostarcz: Polna jagoda - 5x, Leœna jagoda - 5x, Sefaris - 5x",
          tittle =  "Zbieranie II"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto wszystko, co mia³em ci przynieœæ!",
            12,
            12,
            1,
            "Here is everything I had to bring you!",
            12,
            1
          ],
          [
            "Jakaœ nagroda za mój trud?",
            12,
            12,
            1,
            "Any reward for my effort?",
            12,
            2
          ],
          [
            "Dziêki!",
            12,
            12,
            1,
            "Thanks!",
            12,
            3
          ]
        ],
        target =  [
          [
            "To wszystko, rzeczywiœcie. Bardzo ci dziêkujê.",
            12,
            12,
            1,
            "That is it indeed. Thank you very much.",
            12,
            1
          ],
          [
            "Ah, tak. Proszê, oto twoja nagroda.",
            12,
            12,
            1,
            "Ah, yes. Here are your reward.",
            12,
            2
          ],
          [
            "Zajrzyj do mnie jeszcze.",
            12,
            12,
            1,
            "Take another look at me.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          amount =  5,
          instance =  "ITHERB_JAGODAL",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITHERB_JADODAP",
          type =  "item"
        },
        {
          mode =  "NPC",
          questIndex =  "ZBIERANIE_II",
          questSource =  "NPC_WIOSKA_ZIELARKA",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  5,
          instance =  "ITHERB_SERAFIS",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  5,
          instance =  "ITHERB_JADODAP",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITHERB_JAGODAL",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITHERB_SERAFIS",
          type =  "removeItem"
        },
        {
          amount =  100,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  380,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Delivered the plants to Vanessa.",
          tittle =  "Collecting II"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em roœliny Vanessie.",
          tittle =  "Zbieranie II"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to bring specific trophies to the hunter.",
    pl =  "mam przynieœæ okreœlone trofea myœliwemu."
  },
  index =  "RANDALF_WYPRAWA",
  name =  {
    eng =  "Forest expedition!",
    pl =  "Wyprawa w las!"
  },
  source =  "NPC_WIOSKA_MYSLIWY_RANDALF",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Jesteœ myœliwym?",
            12,
            12,
            1,
            "Are you the hunter?",
            12,
            1
          ],
          [
            "Szukam jakiegoœ zajêcia, mam siê na coœ przydaæ.",
            12,
            12,
            1,
            "I am looking for something to do, I can be useful for something.",
            12,
            2
          ],
          [
            "Tak, umiem. A co konkretnie mia³bym zrobiæ?",
            12,
            12,
            1,
            "Yes, I can. What specifically should I do?",
            12,
            3
          ],
          [
            "Co mam przynieœæ?",
            12,
            12,
            1,
            "What should I bring?",
            12,
            4
          ],
          [
            "Dobrze, nie wygl¹da to zbyt skomplikowanie.",
            12,
            12,
            1,
            "Alright, it does not look too complicated.",
            12,
            5
          ]
        ],
        target =  [
          [
            "Tak, jestem Rudolf. Co ciê do mnie sprowadza?",
            12,
            12,
            1,
            "Yes, I am Rudolf. What brings you to me?",
            12,
            1
          ],
          [
            "Umiesz oprawiaæ zwierzynê?",
            12,
            12,
            1,
            "Do you know how to obtain animal trophies?",
            12,
            2
          ],
          [
            "Wyœlê ciê w las, a ty zdobêdziesz dla mnie kilka trofeów.",
            12,
            12,
            1,
            "I will send you into the forest, and you will gather some trophies for me.",
            12,
            3
          ],
          [
            "Potrzebuje: 15 œciêgien i 5 sierœci szczura.",
            12,
            12,
            1,
            "I need: 15 Tendon and 5 Rat Fur",
            12,
            4
          ],
          [
            "Wróæ gdy zbierzesz ju¿ wszystko. ",
            12,
            12,
            1,
            "Come back when you have everything.",
            12,
            5
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  5,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Time for my first major hunt! Rudolf sent me into the forest to deliver him rat fur and tendons. Deliver:  Tendon - 15x,  Rat Fur - 5x",
          tittle =  "Forest expedition!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Czas na moje pierwsze wiêksze polowanie! Rudolf wys³a³ mnie w las, abym dostarczy³ mu futra szczura oraz œciêgna. Dostarcz:  Œciêgno - 15x,  Sierœæ szczura - 5x",
          tittle =  "Wyprawa w las!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto trofea, które mia³em ci dostarczyæ!",
            12,
            12,
            1,
            "Here are the trophies I was supposed to bring you!",
            12,
            1
          ],
          [
            "Jestem jeszcze potrzebny?",
            12,
            12,
            1,
            "Do you still need me?",
            12,
            2
          ],
          [
            "W takim razie, bywaj!",
            12,
            12,
            1,
            "Alright then, farewell!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ! Oto twoja nagroda.",
            12,
            12,
            1,
            "You did well! Here is your reward.",
            12,
            1
          ],
          [
            "W chwili obecnej nie, niemniej jednak, gdy bêdziesz potrzebny, zawo³am ciê.",
            12,
            12,
            1,
            "At the moment, no. However, when you are needed, I will call for you.",
            12,
            2
          ],
          [
            "bywaj!",
            12,
            12,
            1,
            "Farewell!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          amount =  5,
          instance =  "ITAT_RATFUR",
          type =  "item"
        },
        {
          amount =  15,
          instance =  "ITAT_TENDON",
          type =  "item"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  5,
          instance =  "ITAT_RATFUR",
          type =  "removeItem"
        },
        {
          amount =  15,
          instance =  "ITAT_TENDON",
          type =  "removeItem"
        },
        {
          amount =  100,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  200,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I brought the trophies to Randalf.",
          tittle =  "Forest expedition!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em trofea Randalfowi.",
          tittle =  "Wyprawa w las!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I need to find a lost ram.",
    pl =  "Mam znaleŸæ zaginionego barana."
  },
  index =  "BILL_FAFIK",
  name =  {
    eng =  "Lost Fafik!",
    pl =  "Zaginiony Fafik!"
  },
  source =  "NPC_WIOSKA_PASTERZ_BILL",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Wygl¹dasz, jakbyœ kogoœ szuka³?",
            12,
            12,
            1,
            " You look like you are looking for someone?",
            12,
            1
          ],
          [
            "Kim jest Fafik?",
            12,
            12,
            1,
            "Who is Fafik?",
            12,
            2
          ],
          [
            "Uciek³ ci z zagrody?",
            12,
            12,
            1,
            "Did he escape from your pen?",
            12,
            3
          ],
          [
            "Mo¿e go poszukam?",
            12,
            12,
            1,
            "Maybe I will look for him?",
            12,
            4
          ],
          [
            "Wiesz, gdzie mogê go znaleŸæ?",
            12,
            12,
            1,
            "Do you know where I can find him?",
            12,
            5
          ],
          [
            "No nic, nie pozostaje mi nic innego, jak go poszukaæ.",
            12,
            12,
            1,
            "Well, there is nothing left for me to do but look for him.",
            12,
            6
          ]
        ],
        target =  [
          [
            "I szukam do cholery! Zagin¹³ mój Fafik!",
            12,
            12,
            1,
            "And I am, damn it! My Fafik has gone missing!",
            12,
            1
          ],
          [
            "To mój baran.",
            12,
            12,
            1,
            "That is my ram.",
            12,
            2
          ],
          [
            "Na to wygl¹da, raczej nie odfrun¹³.",
            12,
            12,
            1,
            "It seems so, he probably did not fly away.",
            12,
            3
          ],
          [
            "Je¿eli ci siê chcê, to czemu nie.",
            12,
            12,
            12,
            "If you feel like it, why not.",
            12,
            4
          ],
          [
            "Fafik lubi chodziæ po górach i wysokoœciach. Myœlê, ¿e to ci wystarczy.",
            12,
            12,
            1,
            "Fafik likes to walk in the mountains and high places. I think that should be enough for you.",
            12,
            5
          ],
          [
            "¯yczê powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            6
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  7,
          type =  "level"
        }
      ],
      [QuestAction.SET] =  [
        {
          angle =  278,
          index =  "BARAN_FAFIK_QUEST",
          position =  {
            x =  2177,
            y =  3360,
            z =  13823
          },
          type =  "addCreature",
          world =  "V11X.ZEN"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Bill tasked me with finding his ram, which escaped from the pen this morning. From the shepherd words, I can infer that Fafik likes to roam the mountainous terrain and disregards dangers. There is certainty I will not find him in the village, so the search should begin outside its area, near the exit gates!",
          tittle =  "Lost Fafik!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Bill zleci³ mi odnalezienie barana, który uciek³ mu rano z zagrody. Ze s³ów pasterza jestem w stanie wywnioskowaæ, ¿e Fafik lubi chodziæ po górzystych ternach i nie zwa¿a na niebezpieczeñstwa. Istnieje pewnoœæ, ¿e nie znajdê go w wiosce, wiêc poszukiwania powinny zostaæ rozpoczête poza jej obszarem, niedaleko bram wyjœciowych!",
          tittle =  "Zaginiony Fafik!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Znalaz³em barana, ten jednak nie chce za mn¹ iœæ!",
            12,
            12,
            1,
            "I found the ram, but he does not want to follow me!",
            12,
            1
          ],
          [
            "Baran jest nad wiosk¹ za p³ytami skalnymi, blisko przepaœci.",
            12,
            12,
            1,
            "The ram is above the village, near the cliffs.",
            12,
            2
          ],
          [
            "Co z moj¹ nagrod¹?",
            12,
            12,
            1,
            "What about my reward?",
            12,
            3
          ],
          [
            "Do zobaczenia.",
            12,
            12,
            1,
            "Goodbye.",
            12,
            4
          ]
        ],
        target =  [
          [
            "Tak, Fafik jest nieufany, ale dziêkujê w ka¿dym razie za pomoc. Gdzie obecnie siê znajdujê?",
            12,
            12,
            1,
            "Yes, Fafik is distrustful, but thanks anyway for your help. Where is he currently?",
            12,
            1
          ],
          [
            "Dziêki za pomoc!",
            12,
            12,
            1,
            "Thanks for your help!",
            12,
            2
          ],
          [
            "A tak, proszê, oto twoja nagroda...",
            12,
            12,
            1,
            "Oh, right, here is your reward...",
            12,
            3
          ],
          [
            "Dziêki jeszcze raz!",
            12,
            12,
            1,
            "Thanks again!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "BILL_FAFIK_FAFIK",
          questSource =  "BARAN_FAFIK_QUEST",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  50,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  300,
          type =  "giveExperience"
        },
        {
          amount =  5,
          instance =  "ITFO_FARMERMEAL",
          type =  "giveItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I hae provided Bill with information about Fafik whereabouts.",
          tittle =  "Lost Fafik!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Przekaza³em informacje gdzie jest Fafik Billowi.",
          tittle =  "Zaginiony Fafik!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  classify =  "BILL_FAFIK",
  description =  {
    eng =  "I need to find a lost ram.",
    pl =  "mam znaleŸæ zaginionego barana."
  },
  index =  "BILL_FAFIK_FAFIK",
  name =  {
    eng =  "Lost Fafik!",
    pl =  "Zaginiony Fafik!"
  },
  source =  "BARAN_FAFIK_QUEST",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Tu jesteœ!",
            12,
            12,
            1,
            "Here you are!",
            12,
            1
          ],
          [
            "ChodŸ ze mn¹!",
            12,
            12,
            1,
            "Come with me!",
            12,
            2
          ],
          [
            "Chyba nie chce ze mn¹ iœæ, no nic, przynajmniej przeka¿ê pastrzowi, gdzie siê znajdujê.",
            12,
            12,
            1,
            "I guess he does not want to come with me. Well, at least I will let the shepherd know where he is.",
            12,
            3
          ]
        ],
        target =  [
          [
            "Bee! beeee!",
            12,
            12,
            1,
            "Bee! beeee!",
            12,
            1
          ],
          [
            "Bee!",
            12,
            12,
            1,
            "Bee!",
            12,
            2
          ],
          [
            "Bee!",
            12,
            12,
            1,
            "Bee!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "BILL_FAFIK",
          questSource =  "NPC_WIOSKA_PASTERZ_BILL",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I found the ram, but it does not want to follow me. I better go back to Bill and tell him about it.",
          tittle =  "Lost Fafik!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Znalaz³em barana, jednak ten nie chce za mn¹ pójœæ, lepiej wrócê do Billa i mu o tym powiem.",
          tittle =  "Zaginiony Fafik!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "Julian assigned me to kill monsters.",
    pl =  "Julian zleci³ mi zabicie potworów."
  },
  index =  "JULIAN_SCIERWOJADY",
  name =  {
    eng =  "First hunt!",
    pl =  "Pierwsze polowanie!"
  },
  source =  "NPC_WIOSKA_WARTOWNIK_JULIAN",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, masz dla mnie jak¹œ pracê?",
            12,
            12,
            1,
            "Hey, do you have any job for me?",
            12,
            1
          ],
          [
            "Tak, umiem. A co konkretnie mam wykonaæ?",
            12,
            12,
            1,
            "Yes, I can. What specifically do I need to do?",
            12,
            2
          ],
          [
            "A o kogo konkretnie ci chodzi?",
            12,
            12,
            1,
            "Who exactly are you talking about?",
            12,
            3
          ],
          [
            "Tak zrobiê, bywaj!",
            12,
            12,
            1,
            " I will do that, farewell!",
            12,
            4
          ]
        ],
        target =  [
          [
            "Umiesz prawid³owo trzymaæ broñ?",
            12,
            12,
            1,
            "Can you handle a weapon properly?",
            12,
            1
          ],
          [
            "Trzeba zlikwidowaæ potwory, które kr¹¿¹ blisko naszej wioski.",
            12,
            12,
            1,
            "We need to eliminate the monsters that roam near our village.",
            12,
            2
          ],
          [
            "Trzeba zabiæ: 15 kretoszczurów i wilków.",
            12,
            12,
            1,
            "Need to kill: 15 Molerat and Wolf.",
            12,
            3
          ],
          [
            "Bywaj!",
            12,
            12,
            1,
            "Farewell!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  3,
          type =  "level"
        }
      ],
      [QuestAction.SET] =  [
        {
          action =  "killed",
          index =  "MOLERAT_00",
          type =  "insertCondition",
          value =  15
        },
        {
          action =  "killed",
          index =  "WOLF_05",
          type =  "insertCondition",
          value =  15
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The village is threatened by wildlife. I need to eliminate it before it gets closer to us and poses a direct threat to our residents. I have to deal with wolves and molerats",
          tittle =  "First hunt!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Wiosce zagra¿a zwierzyna. Muszê j¹ wyeliminowaæ, zanim zbli¿y siê bli¿ej nas i bêdzie stanowiæ bezpoœrednie zagro¿enie dla naszych mieszkañców. Mam zaj¹æ siê wilkami oraz kretoszczurami.",
          tittle =  "Pierwsze polowanie!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Zagro¿enie zosta³o za¿egnane!",
            12,
            12,
            1,
            "The threat has been eliminated!",
            12,
            1
          ],
          [
            "Mo¿e jakaœ materialna nagroda?",
            12,
            12,
            1,
            "Maybe some material reward?",
            12,
            2
          ],
          [
            "Gdy bêdê potrzebny, wiesz gdzie mnie znaleŸæ.",
            12,
            12,
            1,
            "When I am needed, you know where to find me.",
            12,
            3
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ.",
            12,
            12,
            1,
            "You did well.",
            12,
            1
          ],
          [
            "Oto twoje z³oto.",
            12,
            12,
            1,
            "Here is your gold.",
            12,
            2
          ],
          [
            "Tak, jeszcze siê spotkamy.",
            12,
            12,
            1,
            "Yes, we will meet again.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          action =  "killed",
          index =  "MOLERAT_00",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "WOLF_05",
          type =  "condition"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  50,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  200,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Julian was pleased with my efforts.",
          tittle =  "First hunt!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Julian by³ zadowolony z moich starañ.",
          tittle =  "Pierwsze polowanie!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "Julian assigned me to kill monsters.",
    pl =  "Julian zleci³ mi zabicie potworów."
  },
  index =  "JULIAN_WILKI",
  name =  {
    eng =  "Hunt down forest creatures!",
    pl =  "Upolowaæ leœne stwory!"
  },
  source =  "NPC_WIOSKA_WARTOWNIK_JULIAN",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, do you have a task for me?",
            12,
            1
          ],
          [
            "Co trzeba zrobiæ?",
            12,
            12,
            1,
            "What needs to be done?",
            12,
            2
          ],
          [
            "A o kogo konkretnie ci chodzi?",
            12,
            12,
            1,
            "Who exactly are you talking about?",
            12,
            3
          ],
          [
            "Tak zrobiê, bywaj!",
            12,
            12,
            1,
            " I will do that, farewell!",
            12,
            4
          ]
        ],
        target =  [
          [
            "Z poprzednim sobie poradzi³eœ, wiêc mam dla ciebie pracê.",
            12,
            12,
            1,
            "You managed the previous one, so I have a job for you.",
            12,
            1
          ],
          [
            "Trzeba zlikwidowaæ potwory, które kr¹¿¹ blisko naszej wioski.",
            12,
            12,
            1,
            "We need to eliminate the monsters that roam near our village.",
            12,
            2
          ],
          [
            "Trzeba zabiæ: 20 zielonych goblinów i leœnych krwiopijców.",
            12,
            12,
            1,
            "Need to kill: 20 Green Goblin and Forest Bloodfly",
            12,
            3
          ],
          [
            "Bywaj!",
            12,
            12,
            1,
            "Farewell!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  6,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "JULIAN_SCIERWOJADY",
          questSource =  "NPC_WIOSKA_WARTOWNIK_JULIAN",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          action =  "killed",
          index =  "GOBBO_GREEN_003",
          type =  "insertCondition",
          value =  20
        },
        {
          action =  "killed",
          index =  "BLO_00",
          type =  "insertCondition",
          value =  20
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Julian has called upon me once again to rid the area of another batch of beasts threatening our community. This time there are many more of them and several types, making the task much more challenging than before. This time, I am to get rid of green goblins, and forest bloodfly.",
          tittle =  "Hunt down forest creatures!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Julian ponownie wezwa³ mnie, aby pozbyæ siê nastêpnej partii bestii, która zagra¿a naszej okolicy. Tym razem pojawi³o siê ich du¿o wiêcej oraz kilka rodzai, przez co zadanie wydaje siê byæ du¿o trudniejsze ni¿ poprzednio. Tym razem mam pozbyæ siê zielonych goblinów oraz leœnych krwiopijców.",
          tittle =  "Upolowaæ leœne stwory!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Zagro¿enie zosta³o za¿egnane!",
            12,
            12,
            1,
            "The threat has been eliminated!",
            12,
            1
          ],
          [
            "Mo¿e jakaœ materialna nagroda?",
            12,
            12,
            1,
            "Maybe some material reward?",
            12,
            2
          ],
          [
            "Gdy bêdê potrzebny, wiesz gdzie mnie znaleŸæ.",
            12,
            12,
            1,
            "When I am needed, you know where to find me.",
            12,
            3
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ.",
            12,
            12,
            1,
            "You did well.",
            12,
            1
          ],
          [
            "Oto twoje z³oto.",
            12,
            12,
            1,
            "Here is your gold.",
            12,
            2
          ],
          [
            "Tak, jeszcze siê spotkamy.",
            12,
            12,
            1,
            "Yes, we will meet again.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          action =  "killed",
          index =  "GOBBO_GREEN_003",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "BLO_00",
          type =  "condition"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  70,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  300,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Julian was pleased with my efforts.",
          tittle =  "Hunt down forest creatures!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Julian by³ zadowolony z moich starañ.",
          tittle =  "Upolowaæ leœne stwory!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I need to solve an issue with a drunkard.",
    pl =  "Mam rozwi¹zaæ problem z pijakiem."
  },
  index =  "ERICA_WET",
  name =  {
    eng =  "Wet face!",
    pl =  "Moczymorda!"
  },
  source =  "NPC_KUCHARKA_ERICA",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Wygl¹dasz bardzo niespokojnie. Co siê dzieje?",
            12,
            12,
            1,
            "You look very uneasy. What is happening?",
            12,
            1
          ],
          [
            "Mam go pobiæ?",
            12,
            12,
            1,
            "Should I beat him up?",
            12,
            2
          ],
          [
            "Postaram siê tutaj coœ zaradziæ.",
            12,
            12,
            1,
            "I will try to handle it here.",
            12,
            3
          ],
          [
            "Spokojnie, ju¿ ja sobie z nim pogadam. Bywaj!",
            12,
            12,
            1,
            "Relax, I will talk to him. Goodbye!",
            12,
            4
          ]
        ],
        target =  [
          [
            "Do karczmy przychodzi co jakiœ czas taki obwieœ i odstrasza mi klientów. Trzeba w koñcu coœ z nim zrobiæ, bo chyba splajtuje.",
            12,
            12,
            1,
            "There is a drunkard who comes to the tavern from time to time and scares away my customers. Something needs to be done about him, or I will go out of business.",
            12,
            1
          ],
          [
            "Nie wiem, co z nim zrobisz. Po prostu niech przestanie opowiadaæ te g³upkowate historie i chlaæ na okr¹g³o.",
            12,
            12,
            1,
            "I do not know what you will do with him. Just make sure he stops telling those silly stories and drinking all the time.",
            12,
            2
          ],
          [
            "Tylko pamiêtaj, to co zrobisz, musi byæ skuteczne, inaczej mo¿e siê zemœciæ.",
            12,
            12,
            1,
            "Just remember, whatever you do, it has to be effective, or he might retaliate.",
            12,
            3
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "POMOC_KUCHENNA_I",
          questSource =  "NPC_KUCHARKA_ERICA",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  99,
          min =  6,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Erica informed me that a certain drunkard from the village has become very intrusive. He often drinks excessively, scares away customers, and as a result, the inn loses its daily earnings. It is time to put an end to this! It is time someone finally gave him what he deserved. The drunkard should be close to the entrance of the village, so I will head there!",
          tittle =  "Wet face!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Erica poinformowa³a mnie, ¿e pewien moczymorda z wioski sta³ siê bardzo natrêtny. Czêsto pije, odstrasza klientów, przez co karczma traci na codziennym zarobku. Mam po³o¿yæ temu kres! Przysz³a pora, aby ktoœ w koñcu da³ mu to na co zas³u¿y³. Pijak powinien znajdowaæ siê blisko wejœcia do wioski, wiêc tam siê udam!",
          tittle =  "Moczymorda!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Wydaje mi siê, ¿e on wiêcej siê ju¿ tutaj nie poka¿e.",
            12,
            12,
            1,
            "I think he will not show up here anymore.",
            12,
            1
          ],
          [
            "Co z moj¹ nagrod¹?",
            12,
            12,
            1,
            "What about my reward?",
            12,
            2
          ],
          [
            "Jak to wszystko, to bywaj!",
            12,
            12,
            1,
            "If that is all, then goodbye!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Nie wchodzê w szczegó³y, ale to rzeczywiœcie dobra wiadomoœæ.",
            12,
            12,
            1,
            "I will not go into details, but that is indeed good news.",
            12,
            1
          ],
          [
            "Oh, tak proszê, twoje z³oto.",
            12,
            12,
            1,
            "Oh, yes, your gold.",
            12,
            2
          ],
          [
            "Bywaj!",
            12,
            12,
            1,
            "Goodbye!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "ERICA_WET_FACE",
          questSource =  "NPC_WIOSKA_QUEST",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          action =  "killed",
          index =  "NPC_WIOSKA_QUEST",
          questIndex =  "ERICA_WET_FACE",
          questSource =  "NPC_WIOSKA_QUEST",
          type =  "condition"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  50,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  400,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I resolved the issue with the cook.",
          tittle =  "Wet face!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Rozwi¹za³em problem kucharki.",
          tittle =  "Moczymorda!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  classify =  "ERICA_WET",
  description =  {
    eng =  "I need to solve an issue with a drunkard.",
    pl =  "Mam rozwi¹zaæ problem z pijakiem."
  },
  index =  "ERICA_WET_FACE",
  name =  {
    eng =  "Wet face!",
    pl =  "Moczymorda!"
  },
  source =  "NPC_WIOSKA_QUEST",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Musimy porozmawiaæ.",
            12,
            12,
            1,
            "We need to talk.",
            12,
            1
          ],
          [
            "Mo¿e póŸniej. Móg³byœ siê uspokoiæ? Robisz niepotrzebne zamieszanie i odstraszasz klientów.",
            12,
            12,
            1,
            "Maybe later. Could you calm down? You are causing unnecessary trouble and scaring away customers.",
            12,
            2
          ],
          [
            "Ostatni raz mówiê. Uspokój siê, zanim coœ siê komuœ stanie.",
            12,
            12,
            1,
            "I am telling you for the last time. Calm down before something happens to you.",
            12,
            3
          ],
          [
            "Ahh, szkoda mi ju¿ na ciebie czasu.",
            12,
            12,
            1,
            "Oh, forget it. It is not worth my time.",
            12,
            4
          ]
        ],
        target =  [
          [
            "No, no... A ty co siê tak gapisz? Chcesz w mordê?",
            12,
            12,
            1,
            "Well, well... What are you staring at? Want to fight?",
            12,
            1
          ],
          [
            "Zamieszanie? Kto ci tak powiedzia³? Czy¿by to ta ³adna paniusia zza lady w karczmie?",
            12,
            12,
            1,
            "Trouble? Who told you that? Was it that pretty lady behind the counter in the tavern?",
            12,
            2
          ],
          [
            "Co? Chcesz siê biæ?!",
            12,
            12,
            1,
            "What? You want to fight?!",
            12,
            3
          ],
          [
            "Mo¿esz mi co najwy¿ej podskoczyæ!",
            12,
            12,
            1,
            "You can not even handle me!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "ERICA_WET",
          questSource =  "NPC_KUCHARKA_ERICA",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          action =  "killed",
          index =  "NPC_WIOSKA_QUEST",
          type =  "insertCondition",
          value =  1
        },
        {
          index =  2480,
          now =  true,
          type =  "setFocus"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I just talked to him, and it escalated into a brawl. Well, maybe it is for the better. I can go back to the cook now.",
          tittle =  "Wet face!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Tylko z nim porozmawia³em a ju¿ dosz³o do rêkoczynów, mo¿e to i lepiej, mogê wróciæ do kucharki.",
          tittle =  "Moczymorda!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  " I have to hunt down a goblin berserker.",
    pl =  "Mam upolowaæ goblina berserka."
  },
  index =  "ERICA_GOBLIN",
  name =  {
    eng =  "Hunt the goblin!",
    pl =  "Upolowaæ goblina!"
  },
  source =  "NPC_KUCHARKA_ERICA",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, do you have a task for me?",
            12,
            1
          ],
          [
            "A o jakiego konkretnie goblina masz na myœli?",
            12,
            12,
            1,
            "Which goblin are you specifically talking about?",
            12,
            2
          ],
          [
            "A wiesz, gdzie mogê go spotkaæ?",
            12,
            12,
            1,
            "Do you know where I can find him?",
            12,
            3
          ],
          [
            "Dobra, poradzê sobie jakoœ. Do zobaczenia póŸniej.",
            12,
            12,
            1,
            "Alright, I will manage somehow. See you later.",
            12,
            4
          ]
        ],
        target =  [
          [
            "Musisz mi pomóc z tym cholernym goblinem!",
            12,
            12,
            1,
            "You have to help me with this damn goblin!",
            12,
            1
          ],
          [
            "Taki jeden szczególnie uprzykrza nam ¿ycie. Napada na konwoje z dostaw¹, rabuje, a nastêpnie ucieka, a najemnicy s¹ nieskuteczni.",
            12,
            12,
            1,
            "One, in particular, is making our lives miserable. It attacks convoys with deliveries, robs, and then escapes, and the mercenaries are ineffective.",
            12,
            2
          ],
          [
            "Doniesiono mi, ¿e by³ ostatnio widziany gdzieœ na jakimœ wzgórzu niedaleko naszej wioski, ale gdzie konkretnie, to nie mogê ci powiedzieæ.",
            12,
            12,
            1,
            "I was told that he was recently seen somewhere on a hill near our village, but exactly where, I can not tell you.",
            12,
            3
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "ERICA_WET",
          questSource =  "NPC_KUCHARKA_ERICA",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  99,
          min =  7,
          type =  "level"
        }
      ],
      [QuestAction.SET] =  [
        {
          action =  "killed",
          index =  "GOBBO_QUEST",
          type =  "insertCondition",
          value =  1
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Erica asked me to hunt down a goblin. She was informed that this goblin has been raiding convoys from the city for some time, plundering food supplies and causing her to lose more deliveries. I am to kill it to put an end to this snowball effect once and for all. The goblin should be high above our village. So, I will start searching from the mayor house!",
          tittle =  "Hunt the goblin!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Erica poprosi³a mnie o upolowanie goblina. Doniesiono jej, ¿e ów goblin od d³u¿szego czasu napada na konwoje z miasta i rabuje po¿ywienie, przez co ona traci kolejne dostawy. Mam go zabiæ, aby nasta³ wreszcie koniec tego efektu kuli œnie¿nej. Goblin powinien znajdowaæ siê wysoko nad nasz¹ wiosk¹. Poszukiwania rozpocznê wiêc od domu burmistrza!",
          tittle =  "Upolowaæ goblina!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Ubi³em tego goblina, mo¿esz ju¿ spaæ spokojnie.",
            12,
            12,
            1,
            " I killed that goblin. You can sleep peacefully now.",
            12,
            1
          ],
          [
            "Otrzymam jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I get some reward?",
            12,
            2
          ],
          [
            "Potrzebujesz czegoœ jeszcze?",
            12,
            12,
            1,
            "Do you need anything else?",
            12,
            3
          ]
        ],
        target =  [
          [
            "Na prawdê, kamieñ spad³ mi z serca.",
            12,
            12,
            1,
            "Really, a weight has been lifted off my heart.",
            12,
            1
          ],
          [
            "Tak, proszê. Oto twoje z³oto.",
            12,
            12,
            1,
            "Yes, please. Here is your gold.",
            12,
            2
          ],
          [
            "Nie, wróæ do mnie póŸniej.",
            12,
            12,
            1,
            "No, come back to me later.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          action =  "killed",
          index =  "GOBBO_QUEST",
          type =  "condition"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  70,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  500,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I dealt with the goblin, Erica was pleased with my services.",
          tittle =  "Hunt the goblin!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Rozprawi³em siê z goblinem, Erica by³a zadowolona z moich us³ug.",
          tittle =  "Upolowaæ goblina!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "Mayor needs a food delivery",
    pl =  "Burmistrz potrzebuje dostawy jedzenia"
  },
  index =  "BURMISTRZ_JEDZENIE",
  name =  {
    eng =  "Food for the Poor!",
    pl =  "Jedzenie dla ubogich!"
  },
  source =  "NPC_WIOSKA_BURMISTRZ_RODRIEGER",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Wzywa³eœ mnie, ponownie. Co tym razem jest do zrobienia?",
            12,
            12,
            1,
            "You called me again. What needs to be done this time?",
            12,
            1
          ],
          [
            "Kolejni rozbitkowie?",
            12,
            12,
            1,
            "More survivors?",
            12,
            2
          ],
          [
            "Moje interesy s¹ wa¿ne, wiêc i tak dopnê swego. Co konkretnie trzeba dostarczyæ?",
            12,
            12,
            1,
            "My interests are important, so I will get to it. What specifically needs to be delivered?",
            12,
            3
          ],
          [
            "Tak zrobiê, bywaj!",
            12,
            12,
            1,
            "I will do that, farewell!",
            12,
            4
          ]
        ],
        target =  [
          [
            "Jak widaæ, nasza wioska nie ma siê zbyt dobrze. Potrzebujemy dodatkowego jedzenia dla nowych ubogich, którzy pojawili siê niedawno.",
            12,
            12,
            1,
            "As you can see, our village is not doing well. We need additional food for the new poor residents who have recently appeared.",
            12,
            1
          ],
          [
            "Myœlê, ¿e pojawili siê z miasta, co oznaczaæ mo¿e, ¿e nie jest tam tak¿e dobrze, jak myœla³em.",
            12,
            12,
            1,
            "I think they came from the city, which might mean things are not going well there either.",
            12,
            2
          ],
          [
            "Bêdziemy potrzebowaæ 5 serów, mleka oraz sma¿onego miêsa.",
            12,
            12,
            1,
            "We will need 5 cheese, milk and fried meat.",
            12,
            3
          ],
          [
            "bywaj!",
            12,
            12,
            1,
            "farewell!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "BURMISTRZ_SZKATULKA(Z)",
          questSource =  "NPC_WIOSKA_BURMISTRZ_RODRIEGER",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  99,
          min =  9,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The poorest villagers are increasingly tormenting the mayor due to their daily life shortages. I must help them by delivering food so that they can survive the next few days. Deliver: Cheese - 5x, Milk - 5x, Fried Meat - 5x",
          tittle =  "Food for the Poor!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Najubo¿si z wioski coraz bardziej zaczynaj¹ drêczyæ burmistrza poprzez swoje braki w codziennym ¿yciu. Muszê im pomóc i dostarczyæ jedzenie, aby ci byli w stanie przetrwaæ kilka nastêpnych dni. Dostarcz: Ser - 5x, Mleko - 5x, Sma¿one miêso - 5x",
          tittle =  "Jedzenie dla ubogich!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Wróci³em! Oto produkty.",
            12,
            12,
            1,
            "I am back! Here are the products.",
            12,
            1
          ],
          [
            "I to tyle? To tyle za tyle zachodu?",
            12,
            12,
            1,
            "Is that it? That is all for all the trouble?",
            12,
            2
          ],
          [
            "Przepraszam, bêdê do pañskiej dyspozycji.",
            12,
            12,
            1,
            "Sorry, I will be at your disposal.",
            12,
            3
          ]
        ],
        target =  [
          [
            "Bardzo dobrze siê spisa³eœ, takich ludzi nam potrzeba! Oto twoja zap³ata.",
            12,
            12,
            1,
            "You did very well, we need people like you! Here is your payment.",
            12,
            1
          ],
          [
            "Nie pozwalaj sobie na za du¿o.",
            12,
            12,
            1,
            "Do not push your luck too much.",
            12,
            2
          ],
          [
            "Na razie to wszystko, ¿egnaj.",
            12,
            12,
            1,
            "For now, that is all, goodbye.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          amount =  5,
          instance =  "ITFO_CHEESE",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITFO_MILK",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITFOMUTTON",
          type =  "item"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  5,
          instance =  "ITFO_CHEESE",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITFO_MILK",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITFOMUTTON",
          type =  "removeItem"
        },
        {
          amount =  100,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  800,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered the food for the mayor.",
          tittle =  "Food for the Poor!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Dostarczy³em jedzenie dla burmistrza.",
          tittle =  "Jedzenie dla ubogich!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "Julian assigned me to kill monsters.",
    pl =  "Julian zleci³ mi zabicie potworów."
  },
  index =  "JULIAN_KRETOSZCZURY",
  name =  {
    eng =  "Water creatures!",
    pl =  "Wodne stworzenia!"
  },
  source =  "NPC_WIOSKA_WARTOWNIK_JULIAN",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, do you have a task for me?",
            12,
            1
          ],
          [
            "Co trzeba zrobiæ?",
            12,
            12,
            1,
            "What needs to be done?",
            12,
            2
          ],
          [
            "A o kogo konkretnie ci chodzi?",
            12,
            12,
            1,
            "Who exactly are you talking about?",
            12,
            3
          ],
          [
            "Tak zrobiê, bywaj!",
            12,
            12,
            1,
            " I will do that, farewell!",
            12,
            4
          ]
        ],
        target =  [
          [
            "Z poprzednim sobie poradzi³eœ, wiêc mam dla ciebie pracê.",
            12,
            12,
            1,
            "You managed the previous one, so I have a job for you.",
            12,
            1
          ],
          [
            "Trzeba zlikwidowaæ potwory, które kr¹¿¹ blisko naszej wioski.",
            12,
            12,
            1,
            "We need to eliminate the monsters that roam near our village.",
            12,
            2
          ],
          [
            "Trzeba zabiæ: 25 jaszczurek i topielców.",
            12,
            12,
            1,
            "Need to kill: 25 Lizard and Lurker.",
            12,
            3
          ],
          [
            "Bywaj!",
            12,
            12,
            1,
            "Farewell!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  9,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "JULIAN_WILKI",
          questSource =  "NPC_WIOSKA_WARTOWNIK_JULIAN",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          action =  "killed",
          index =  "LURKER_00",
          type =  "insertCondition",
          value =  25
        },
        {
          action =  "killed",
          index =  "WARAN_00",
          type =  "insertCondition",
          value =  25
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The threat persists, with more and more animals appearing, attempting to attack our village. It will not be easy here either, as there are more of them again, and we are dealing with different species, which complicates the task. Therefore, we need to get rid lurkers and lizards to complete the task.",
          tittle =  "Water creatures!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zagro¿enie nie mija, pojawia siê coraz wiêcej zwierz¹t, które próbuj¹ zaatakowaæ nasz¹ wioskê. Tutaj te¿ nie bêdzie ³atwo, ponownie pojawi³o siê ich wiêcej oraz mamy do czynienia z ró¿nymi gatunkami, co utrudnia wykonanie zadania. Nale¿y pozbyæ siê wiêc topielców oraz jaszczurów, aby zadanie zosta³o wykonane.",
          tittle =  "Wodne stworzenia!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Zagro¿enie zosta³o za¿egnane!",
            12,
            12,
            1,
            "The threat has been eliminated!",
            12,
            1
          ],
          [
            "Mo¿e jakaœ materialna nagroda?",
            12,
            12,
            1,
            "Maybe some material reward?",
            12,
            2
          ],
          [
            "Gdy bêdê potrzebny, wiesz gdzie mnie znaleŸæ.",
            12,
            12,
            1,
            "When I am needed, you know where to find me.",
            12,
            3
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ.",
            12,
            12,
            1,
            "You did well.",
            12,
            1
          ],
          [
            "Oto twoje z³oto.",
            12,
            12,
            1,
            "Here is your gold.",
            12,
            2
          ],
          [
            "Tak, jeszcze siê spotkamy.",
            12,
            12,
            1,
            "Yes, we will meet again.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          action =  "killed",
          index =  "LURKER_00",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "WARAN_00",
          type =  "condition"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  150,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  1000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Julian was pleased with my efforts.",
          tittle =  "Water creatures!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Julian by³ zadowolony z moich starañ.",
          tittle =  "Wodne stworzenia!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "The hunter sent me to bring him trophies.",
    pl =  "Myœliwy wys³a³ mnie bym przyniós³ mu trofea."
  },
  index =  "RANDALF_TROFEA",
  name =  {
    eng =  "More Trophies!",
    pl =  "Jeszcze wiêcej trofeów!"
  },
  source =  "NPC_WIOSKA_MYSLIWY_RANDALF",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Masz dla mnie jak¹œ pracê?",
            12,
            12,
            1,
            "Do you have any tasks for me?",
            12,
            1
          ],
          [
            "Co tym razem mam ci dostarczyæ?",
            12,
            12,
            1,
            "What do I need to deliver this time?",
            12,
            2
          ],
          [
            "Dobrze, dam sobie z tym radê.",
            12,
            12,
            1,
            "Alright, I will manage.",
            12,
            3
          ]
        ],
        target =  [
          [
            "Tak, mam dla ciebie kolejne zlecenie.",
            12,
            12,
            1,
            "Yes, I have another assignment for you.",
            12,
            1
          ],
          [
            "Potrzebuje: 20 œciêgien, 5 skór topielca i jaszczura, pazurów topielca i skrzyde³.",
            12,
            12,
            1,
            "I need: 20 Tendon, 5 Lurker and Lizard Skin, Lurker Claw and Wings.",
            12,
            2
          ],
          [
            "¯yczê ci powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  10,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "RANDALF_WYPRAWA",
          questSource =  "NPC_WIOSKA_MYSLIWY_RANDALF",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The second hunt turned out to be a success, and now it is time to tackle the second one. The second hunt seems to be much harder than the previous one because I have to hunt down a larger number of monsters. This time, I need to deliver tendons, kelpie skins, kelpie claws, lizard skins, and wings. Deliver: Tendon - 20x, Lurker Skin - 5x, Lurker Claw - 5x, Lizard Skin - 5x, Wings - 5x",
          tittle =  "More Trophies!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Pierwsze polowanie okaza³o siê sukcesem, teraz przysz³a pora na zajêcie siê drugim. Drugie polowanie wydaje siê byæ du¿o ciê¿sze ni¿ poprzednie, przez to ¿e muszê zapolowaæ na wiêksz¹ iloœæ potworów. Tym razem dostarczyæ mam œciêgna, skóry topielca, pazury topielca, skóry jaszczura oraz skrzyd³a. Dostarcz: Œciêgno - 20x, Skóra topielca - 5x, Pazur topielca - 5x, Skóra jaszczura - 5x, Skrzyd³a - 5x",
          tittle =  "Jeszcze wiêcej trofeów!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto trofea, które mia³em ci dostarczyæ!",
            12,
            12,
            1,
            "Here are the trophies you wanted me to deliver!",
            12,
            1
          ],
          [
            "Jestem jeszcze potrzebny?",
            12,
            12,
            1,
            "Do you still need me?",
            12,
            2
          ],
          [
            "W takim razie, bywaj!",
            12,
            12,
            1,
            "Alright then, farewell!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ! Oto twoja nagroda.",
            12,
            12,
            1,
            "You did well! Here is your reward.",
            12,
            1
          ],
          [
            "W chwili obecnej nie, niemniej jednak, gdy bêdziesz potrzebny, zawo³am ciê.",
            12,
            12,
            1,
            "Not at the moment, but when I need you, I will call for you.",
            12,
            2
          ],
          [
            "Bywaj!",
            12,
            12,
            1,
            "Farewell!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          amount =  20,
          instance =  "ITAT_TENDON",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITAT_LURKERSKIN",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITAT_LIZARSKIN",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITAT_LURKERCLAW",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITAT_WING",
          type =  "item"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  20,
          instance =  "ITAT_TENDON",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITAT_LURKERSKIN",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITAT_LIZARSKIN",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITAT_LURKERCLAW",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITAT_WING",
          type =  "removeItem"
        },
        {
          amount =  180,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  2000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I brought the trophies to Randalf.",
          tittle =  "More Trophies!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em trofea Randalfowi.",
          tittle =  "Jeszcze wiêcej trofeów!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to bring ingredients for the cook.",
    pl =  "Mam przynieœæ dla kucharki sk³adniki."
  },
  index =  "POMOC_KUCHENNA_II",
  name =  {
    eng =  "Kitchen Aid II",
    pl =  "Pomoc Kuchenna II"
  },
  source =  "NPC_KUCHARKA_ERICA",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Witaj! Potrzebujesz mo¿e pomocy?",
            12,
            12,
            1,
            "Hello! Do you need any help?",
            12,
            1
          ],
          [
            "Co konkretnie mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do specifically?",
            12,
            2
          ],
          [
            "Zajmê siê tym!",
            12,
            12,
            1,
            "I will take care of it!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli jesteœ zainteresowany, to mam dla ciebie zlecenie.",
            12,
            12,
            1,
            "If you are interested, I have a task for you.",
            12,
            1
          ],
          [
            "Potrzebujê dodatkowych sk³adników, mianowicie: 25 surowego miêsa i 15 sma¿onego miêsa.",
            12,
            12,
            1,
            "I need additional ingredients, namely: 25 Raw Meat and 15 Fried Meat.",
            12,
            2
          ],
          [
            "Powodzenia! Bêdê czekaæ a¿ wrócisz!",
            12,
            12,
            1,
            "Good luck! I will be waiting until you return!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  10,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "ERICA_GOBLIN",
          questSource =  "NPC_KUCHARKA_ERICA",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Time for the second task related to the kitchen. This time, Erica requires me to deliver both raw and cooked meat to her. Deliver: Raw meat - 25x, Fried meat - 15x.",
          tittle =  "Kitchen Aid II"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Pora na drugie zadanie powi¹zane z kuchni¹. Tym razem Erica wymaga ode mnie dostarczenia jej surowego, jak i sma¿onego miêsa. Dostarcz: Surowe miêso - 25x, Sma¿one miêso - 15x.",
          tittle =  "Pomoc Kuchenna II"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto sk³adniki, jakie mia³em ci dostarczyæ!",
            12,
            12,
            1,
            "Here are the ingredients I was supposed to deliver!",
            12,
            1
          ],
          [
            "Mo¿e jakaœ nagroda?",
            12,
            12,
            1,
            "Maybe a reward?",
            12,
            2
          ]
        ],
        target =  [
          [
            "Tak, to rzeczywiœcie wszystko. Bardzo dziêkujê za pomoc.",
            12,
            12,
            1,
            " Yes, these are indeed everything. Thank you very much for your help.",
            12,
            1
          ],
          [
            "Tak, proszê. To za pomoc.",
            12,
            12,
            1,
            "Yes, please. This is for your help.",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          amount =  25,
          instance =  "ITFOMUTTONRAW",
          type =  "item"
        },
        {
          amount =  15,
          instance =  "ITFOMUTTON",
          type =  "item"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  25,
          instance =  "ITFOMUTTONRAW",
          type =  "removeItem"
        },
        {
          amount =  15,
          instance =  "ITFOMUTTON",
          type =  "removeItem"
        },
        {
          amount =  70,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  950,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered the ingredients to Erica.",
          tittle =  "Kitchen Aid II"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em sk³adniki Erice.",
          tittle =  "Pomoc Kuchenna II"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to find Tom medallion.",
    pl =  "Mam odnaleŸæ medalion Toma."
  },
  index =  "TOM_MEDALION",
  name =  {
    eng =  "Lost medallion!",
    pl =  "Zagubiony medalion!"
  },
  source =  "NPC_WIOSKA_RYBAK_TOM",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej! Czy coœ siê sta³o?",
            12,
            12,
            1,
            "Hey! Is something wrong?",
            12,
            1
          ],
          [
            "Wiesz, mo¿e gdzie ostatnio przebywa³eœ?",
            12,
            12,
            1,
            "Do you know where you were last?",
            12,
            2
          ],
          [
            "Mia³eœ wtedy medalion przy sobie?",
            12,
            12,
            1,
            "Did you have the medallion with you then?",
            12,
            3
          ],
          [
            "Wiêc mo¿e wypad³ ci za burtê?",
            12,
            1,
            1,
            "So, maybe it fell overboard?",
            12,
            4
          ],
          [
            "To mo¿e poszukaæ go dla ciebie?",
            12,
            12,
            1,
            "How about I go look for it for you?",
            12,
            5
          ],
          [
            "Masz mo¿e dla mnie jakieœ wskazówki?",
            12,
            12,
            1,
            "Do you have any clues for me?",
            12,
            6
          ],
          [
            "W takim razie idê to sprawdziæ.",
            12,
            12,
            1,
            "Alright, I will go check it out.",
            12,
            7
          ]
        ],
        target =  [
          [
            "Zgubi³em swój stary medalion po ojcu!",
            12,
            12,
            1,
            "I have lost my old medallion, a family heirloom!",
            12,
            1
          ],
          [
            "No, by³em na morzu, a gdzie indziej mogê byæ, ³owi³em ryby.",
            12,
            12,
            1,
            "Well, I was at sea, where else could I be, fishing.",
            12,
            2
          ],
          [
            "Oczywiœcie, ¿e tak, zawsze biorê go ze sob¹.",
            12,
            12,
            1,
            "Of course, I always take it with me.",
            12,
            3
          ],
          [
            "Nie jestem w stanie tego jednoznacznie stwierdziæ.",
            12,
            12,
            1,
            "I can not say for sure.",
            12,
            4
          ],
          [
            "Czemu nie? Odwdziêczê ci siê, gdy go znajdziesz!",
            12,
            12,
            1,
            "Why not? I will reward you once you find it!",
            12,
            5
          ],
          [
            "Poszukaj przy nabrze¿u, wydaje mi siê, ¿e amulet móg³ podp³yn¹æ a¿ tutaj.",
            12,
            12,
            1,
            "Check around the docks, I think the amulet might have floated over here.",
            12,
            6
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            7
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  10,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "TOM_MATERIALY",
          questSource =  "NPC_WIOSKA_RYBAK_TOM",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          index =  "ITQU_QUEST25",
          position =  {
            x =  3285,
            y =  "-463",
            z =  "-2444"
          },
          syncmode =  "USYNC",
          type =  "addItemGround",
          value =  1,
          world =  "V11X.ZEN"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The fisherman lost his old medallion, a family heirloom. From his words, it seems that before it went missing, the fisherman was out on the open sea. I can deduce that it might have fallen into the water and is lying somewhere at the bottom of the sea. I will have to search a lot of ground, but I always sail with my boat, so first, I will check it and the area around the dock.",
          tittle =  "Lost medallion!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Rybakowi zagin¹³ jego stary medalion po ojcu. Z jego s³ów wynika, ¿e przed zaginiêciem rybak przebywa³ na otwartym morzu. Jestem w stanie wywnioskowaæ, ¿e byæ mo¿e wypad³ mu on do wody i le¿y gdzieœ na dnie morza. Bêdê musia³ przeszukaæ sporo terenu, jednak zawsze wyp³ywa swoj¹ lódk¹, wiêc najpierw sprawdzê j¹ i okolice nabrze¿a.",
          tittle =  "Zagubiony medalion!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Mam twój medalion!",
            12,
            12,
            1,
            "I have your medallion!",
            12,
            1
          ],
          [
            "Na dnie morza obok miejsca odp³ywu.",
            12,
            12,
            1,
            "At the bottom of the sea near the outflow area.",
            12,
            2
          ],
          [
            "Proszê, oto on.",
            12,
            12,
            1,
            "Here it is.",
            12,
            3
          ]
        ],
        target =  [
          [
            "Uda³o siê go odnaleŸæ, chwa³a Innosowi! Gdzie by³?",
            12,
            12,
            1,
            "You managed to find it, praise be to Innos! Where was it?",
            12,
            1
          ],
          [
            "Ah, tak faktycznie, móg³ mi on wtedy wypaœæ.",
            12,
            12,
            1,
            "Ah, indeed, it might have fallen out then.",
            12,
            2
          ],
          [
            "A oto twoja nagroda.",
            12,
            12,
            1,
            "And here is your reward.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST25",
          type =  "item"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST25",
          type =  "removeItem"
        },
        {
          amount =  100,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  2000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I returned Tom his family medallion..",
          tittle =  "Lost medallion!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Odda³em Tomowi jego rodzinny medalion.",
          tittle =  "Zagubiony medalion!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "Zulfur told me about an ancient cult.",
    pl =  "Zulfur opowiedzia³ mi o staro¿ytnym kulcie."
  },
  index =  "ATREUS_OPOWIADANIE",
  name =  {
    eng =  "Ancient tales!",
    pl =  "Opowieœci staro¿ytnych!"
  },
  source =  "NPC_WIOSKA_ZULFUR",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Dlaczego nic nie mówisz? Kim jesteœ?",
            12,
            12,
            1,
            "Why are not you saying anything? Who are you?",
            12,
            1
          ],
          [
            "Sk¹d wiesz o tym, ¿e chcê siê tam dostaæ?",
            12,
            12,
            1,
            "How do you know I want to get there?",
            12,
            2
          ],
          [
            "Co takiego? Kim ty jesteœ!",
            12,
            12,
            1,
            "What is going on? Who are you?",
            12,
            3
          ],
          [
            "Jest w tym jakiœ haczyk, czy¿ nie?",
            12,
            12,
            1,
            "Is there a catch to this?",
            12,
            4
          ],
          [
            "Co konkretnie muszê zrobiæ?",
            12,
            12,
            1,
            "What do I need to do specifically?",
            12,
            5
          ]
        ],
        target =  [
          [
            "Kim kogoœ potrzebujesz, aby móc dostaæ siê do miasta.",
            12,
            12,
            1,
            "You need someone help to get into the city.",
            12,
            1
          ],
          [
            "Wiemy wszystko, wiemy równie¿ z jakiego powodu tutaj przyp³yn¹³eœ.",
            12,
            12,
            1,
            "We know everything, including why you sailed here.",
            12,
            2
          ],
          [
            "Osob¹, która ci pomo¿e, dostaæ siê do miasta.",
            12,
            12,
            1,
            "Someone who will help you get into the city.",
            12,
            3
          ],
          [
            "Odwdziêczysz siê nam póŸniej, jak dotrzesz do miasta.",
            12,
            12,
            1,
            "You will repay us later when you reach the city.",
            12,
            4
          ],
          [
            "Pozwól, ¿e opowiem ci nieco o kulcie Azurii.",
            12,
            12,
            1,
            "Let me tell you a bit about the Azuria cult.",
            12,
            5
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  12,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Zulfur wants to tell me about some cult.",
          tittle =  "Ancient tales!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zulfur chce mi opowiedzieæ o jakiœ kulcie ",
          tittle =  "Opowieœci staro¿ytnych!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "W takim razie zamieniam siê w s³uch. Chocia¿ nie wiem nawet, co to za kult.",
            12,
            12,
            1,
            "Well, I am all ears. Although I do not even know what kind of cult it is.",
            12,
            1
          ],
          [
            12,
            1,
            12,
            12,
            2
          ],
          [
            12,
            1,
            12,
            12,
            3
          ],
          [
            12,
            1,
            12,
            12,
            4
          ],
          [
            12,
            1,
            12,
            12,
            5
          ],
          [
            12,
            1,
            12,
            12,
            6
          ],
          [
            12,
            12,
            1,
            12,
            7
          ],
          [
            12,
            12,
            1,
            12,
            8
          ],
          [
            12,
            12,
            1,
            12,
            9
          ],
          [
            12,
            12,
            1,
            12,
            10
          ],
          [
            "To ju¿ ca³a historia?",
            12,
            12,
            1,
            "Is that the whole story?",
            12,
            11
          ]
        ],
        target =  [
          [
            "W historii stworzenia œwiata rozró¿niamy trzy podstawowe bóstwa: Innosa, Adanosa oraz Beliara.",
            12,
            12,
            1,
            "In the history of the world creation, we distinguish three primary deities: Innos, Adanos, and Beliar.",
            12,
            1
          ],
          [
            "Ka¿de to bóstwo ma swoich wys³anników, wiernych oraz magów, jak równie¿ ka¿dy z nich pe³ni swoje przydzielone funkcje w szegeru.",
            12,
            12,
            1,
            "Each deity has its messengers, followers, and mages, and each of them fulfills their assigned functions in the balance.",
            12,
            2
          ],
          [
            "Azuria jest czwartym mniejszym bóstwem, coœ w rodzaju pó³-boga. Jest to matka ¿ycia i urodzaju, która stworzy³a was ludzi na swoje podobieñstwo.",
            12,
            12,
            1,
            "Azuria is the fourth minor deity, a sort of demigod. She is the mother of life and fertility, who created you humans in her likeness.",
            12,
            3
          ],
          [
            "Azuria zosta³a wygnana ze swojej wyspy, gdy¿ znajdujemy siê obecnie na jej wyspie, a jej wp³ywy zosta³y utracone.",
            12,
            12,
            1,
            "Azuria was exiled from her island, as we are currently on her island, and her influence has been lost.",
            12,
            4
          ],
          [
            "Kult Azurii znajduje siê w mieœcie oraz w obrêbach bagien, gdy¿ tylko tam mamy spokój od problemów codziennych.",
            12,
            12,
            1,
            "The Azuria cult is located in the city and the swamp areas, as only there do we find peace from everyday troubles.",
            12,
            5
          ],
          [
            "Naszym zadaniem jest przywrócenie wp³ywów Azurii na jej wyspie oraz doprowadzenie do tego, aby ta ponownie rozkwit³a niczym kwiat lotosu.",
            12,
            12,
            1,
            "Our task is to restore Azuria influence on her island and bring it back to bloom like a lotus flower.",
            12,
            6
          ],
          [
            "Istnieje trzech stra¿ników: ja oraz moi dwaj kompani. Jeden jest wys³annikiem Innosa, drugi zaœ Adanosa.",
            12,
            12,
            1,
            "There are three guardians: myself and my two companions. One is a messenger of Innos, and the other of Adanos.",
            12,
            7
          ],
          [
            "Oboje braci sprzeciwi³o siê swoim stwórc¹ i dzia³aj¹ teraz na w³asn¹ rêkê, chc¹c doprowadziæ do œmierci niewinnych istnieñ.",
            12,
            12,
            1,
            "Both brothers have defied their creator and now act on their own, seeking to bring death to innocent beings.",
            12,
            8
          ],
          [
            "Beliarowi oczywiœcie podoba siê to, jednak nie mam zamiaru przeci¹gaæ ich na swoj¹ stronê. Naszym zadaniem jest wyeliminowanie ich, zanim ci dopuszcz¹ do œmierci osoby, które nawet nie wiedz¹, ¿e istniej¹.",
            12,
            12,
            1,
            "Beliar, of course, enjoys this, but I have no intention of dragging them to our side. Our task is to eliminate them before they cause the death of beings who do not even know they exist.",
            12,
            9
          ],
          [
            "I tutaj w³aœnie wkraczasz ty, który pomo¿e mi w dokonaniu tego celu. Muszê jeszcze namierzyæ drugiego stra¿nika. Do tego czasu zajmuj siê swoimi sprawami.",
            12,
            12,
            1,
            "And here is where you come in, to help me achieve this goal. I still need to locate the second guardian. Until then, tend to your own affairs.",
            12,
            10
          ],
          [
            "Gdy bêdziesz mi potrzebny, poinformujê ciê, i byæ mo¿e jeszcze do nas do³¹czysz.",
            12,
            12,
            1,
            "When I need you, I will inform you, and perhaps you will join us.",
            12,
            11
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Zulfur told me the story of the creation of the world. I remember reading something about it in books, but I have never heard of this whole like Azuria. Supposedly, there are three guardians who are messengers of the Gods, and two of them rebelled, and they need to be... Eliminated... It all sounds quite absurd... Unfortunately, I need his support to get into the city, but I will take his story with a grain of salt...",
          tittle =  "Ancient tales!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zulfur opowiedzia³ mi historiê powstania œwiata. Pamiêtam, ¿e czyta³em coœ o tym w ksi¹¿kach, jednak nigdy nie s³ysza³em o tej ca³ej Azurii. Ponoæ istnieje trzech stra¿ników, którzy s¹ wys³annikami Bogów, dwóch z nich siê zbuntowa³o i trzeba ich... Wyeliminowaæ... Brzmi to wszystko doœæ niedorzecznie... Niestety potrzebujê jego poparcia, aby dostaæ siê do miasta, jednak wezmê z dystansem jego opowieœæ...",
          tittle =  "Opowieœci staro¿ytnych!"
        }
      }
    },
    [3] =  {
      Dialog =  {
        character =  [
          [
            "Nic z tego nie rozumiem, ale dobrze, skoro to ma mi pomóc dostaæ siê do miasta, to zgadzam siê.",
            12,
            12,
            1,
            "I do not understand any of this, but fine. If it helps me get into the city, I agree.",
            12,
            1
          ],
          [
            "Zaraz przecie¿ nic nie mówi³em o do³¹czeniu do niego?",
            12,
            12,
            1,
            "Hold on, I never said anything about joining.",
            12,
            2
          ],
          [
            "Przemyœlê to wszystko jeszcze, czy to wszystko?",
            12,
            12,
            1,
            "I will think it over, is that all?",
            12,
            3
          ]
        ],
        target =  [
          [
            "Œwietnie przyda nam siê dodatkowa osoba w naszym kulcie.",
            12,
            12,
            1,
            "An extra person in our cult will be useful.",
            12,
            1
          ],
          [
            "Tak, jednak z pewnoœci¹ tak bêdzie, gdy¿ jesteœ tutaj ze swoj¹ misj¹, czy¿ nie?",
            12,
            12,
            1,
            "Yes, but surely you will, as you are here on your mission, are not you?",
            12,
            2
          ],
          [
            "Tak, to wszystko. Gdy bêdê ciê potrzebowa³, po prostu ciê poinformujê.",
            12,
            12,
            1,
            "Yes, that is all. When I need you, I will just inform you.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  700,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Zulfur told me about an ancient cult.",
          tittle =  "Ancient tales!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zulfur opowiedzia³ mi o staro¿ytnym kulcie.",
          tittle =  "Opowieœci staro¿ytnych!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "Julian assigned me to kill monsters.",
    pl =  "Julian zleci³ mi zabicie potworów."
  },
  index =  "JULIAN_SZCZURY",
  name =  {
    eng =  "An expedition to the forest!",
    pl =  "Wyprawa w las!"
  },
  source =  "NPC_WIOSKA_WARTOWNIK_JULIAN",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, do you have a task for me?",
            12,
            1
          ],
          [
            "Co trzeba zrobiæ?",
            12,
            12,
            1,
            "What needs to be done?",
            12,
            2
          ],
          [
            "A o kogo konkretnie ci chodzi?",
            12,
            12,
            1,
            "Who exactly are you talking about?",
            12,
            3
          ],
          [
            "Tak zrobiê, bywaj!",
            12,
            12,
            1,
            " I will do that, farewell!",
            12,
            4
          ]
        ],
        target =  [
          [
            "Z poprzednim sobie poradzi³eœ, wiêc mam dla ciebie pracê.",
            12,
            12,
            1,
            "You managed the previous one, so I have a job for you.",
            12,
            1
          ],
          [
            "Trzeba zlikwidowaæ potwory, które kr¹¿¹ blisko naszej wioski.",
            12,
            12,
            1,
            "We need to eliminate the monsters that roam near our village.",
            12,
            2
          ],
          [
            "Trzeba zabiæ: 30 dzików i preriowych œcierwojadów.",
            12,
            12,
            1,
            "Need to kill: 30 Boar and Grassland Scavanger.",
            12,
            3
          ],
          [
            "Bywaj!",
            12,
            12,
            1,
            "Farewell!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  12,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "JULIAN_KRETOSZCZURY",
          questSource =  "NPC_WIOSKA_WARTOWNIK_JULIAN",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          action =  "killed",
          index =  "KEILER_00",
          type =  "insertCondition",
          value =  30
        },
        {
          action =  "killed",
          index =  "SCAVENGER_DEMON_00",
          type =  "insertCondition",
          value =  30
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "It was clear that the enemy would return, but that it would happen so quickly, it was hard to anticipate. Once again, the wildlife threatens the villagers, and it must be eliminated before it is too late. In this hunt, I am to rid the area of Grassland Scavengers and boars.",
          tittle =  "An expedition to the forest!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "By³o jasne, ¿e wróg powróci, ale ¿e tak szybko, trudno by³o siê domyœliæ. Zwierzyna znowu zagra¿a mieszkañcom wioski i nale¿y j¹ wyeliminowaæ, zanim bêdzie za póŸno. W tym polowaniu mam pozbyæ siê pierwotnych œcierwojadów oraz dzików.",
          tittle =  "Wyprawa w las!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Zagro¿enie zosta³o za¿egnane!",
            12,
            12,
            1,
            "The threat has been eliminated!",
            12,
            1
          ],
          [
            "Mo¿e jakaœ materialna nagroda?",
            12,
            12,
            1,
            "Maybe some material reward?",
            12,
            2
          ],
          [
            "Gdy bêdê potrzebny, wiesz gdzie mnie znaleŸæ.",
            12,
            12,
            1,
            "When I am needed, you know where to find me.",
            12,
            3
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ.",
            12,
            12,
            1,
            "You did well.",
            12,
            1
          ],
          [
            "Oto twoje z³oto.",
            12,
            12,
            1,
            "Here is your gold.",
            12,
            2
          ],
          [
            "Tak, jeszcze siê spotkamy.",
            12,
            12,
            1,
            "Yes, we will meet again.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          action =  "killed",
          index =  "KEILER_00",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "SCAVENGER_DEMON_00",
          type =  "condition"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  170,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  2000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Julian was pleased with my efforts.",
          tittle =  "An expedition to the forest!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Julian by³ zadowolony z moich starañ.",
          tittle =  "Wyprawa w las!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to collect a herbs.",
    pl =  "Mam zebraæ zio³a."
  },
  index =  "ZBIERANIE_III",
  name =  {
    eng =  "Collecting III",
    pl =  "Zbieranie III"
  },
  source =  "NPC_WIOSKA_ZIELARKA",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, mogê ci jakoœ pomóc?",
            12,
            12,
            1,
            "Hey, can I help you with something?",
            12,
            1
          ],
          [
            "Jaki to eksperyment?",
            12,
            12,
            1,
            "What kind of experiment?",
            12,
            2
          ],
          [
            "O jakie zio³a chodzi konkretnie?",
            12,
            12,
            1,
            "Which herbs do you need specifically?",
            12,
            3
          ],
          [
            "Zabieram siê do pracy.",
            12,
            12,
            1,
            " I am on it.",
            12,
            4
          ]
        ],
        target =  [
          [
            "Czemu nie! Mo¿esz pomóc mi przy eksperymencie.",
            12,
            12,
            1,
            "Why not! You can assist me with an experiment.",
            12,
            1
          ],
          [
            "To nic takiego, po prostu potrzebujê odpowiednich zió³ do swojej pracy.",
            12,
            12,
            1,
            "It is nothing special, I just need the right herbs for my work.",
            12,
            2
          ],
          [
            "Potrzebuje: 8 roœlin leczniczych, ognistych pokrzyw, serafisów i bagiennego ziela.",
            12,
            12,
            1,
            "I need: 8 Healing Plants, Fire Nettle, Seraphis and Swampweed",
            12,
            3
          ],
          [
            "Ruszaj.",
            12,
            12,
            1,
            "Go for it.",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  13,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "ZBIERANIE_II",
          questSource =  "NPC_WIOSKA_ZIELARKA",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "It is time for the third task from Vanessa. Her research has been successful, so now she requires more plants from me than before. I need to deliver her some healing plant, fire nettle, seraphis, and swampweed. All these plants should be available here on our island, so there should not be a problem with them. Deliver: Healing Plant - 8x, Fire Nettle - 8x, Seraphis - 8x, Swampweed - 8x",
          tittle =  "Collecting III"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Przysz³a pora na trzecie zadanie od Vanessy. Jej badania zakoñczy³y siê sukcesem, dlatego teraz wymaga ode mnie nieco wiêcej roœlin ni¿ poprzednio. Mam jej dostarczyæ roœlinê lecznicz¹, ognist¹ pokrzywê, serafis oraz bagienne ziele. Wszystkie te roœliny powinny znajdowaæ siê tutaj na naszej wyspie, dlatego nie powinno byæ z nimi problemu. Dostarcz: Roœlina lecznicza - 8x, Ognista pokrzywa - 8x, Sefaris - 8x, Bagienne ziele - 8x",
          tittle =  "Zbieranie III"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto wszystko, co mia³em ci przynieœæ!",
            12,
            12,
            1,
            "Here is everything I had to bring you!",
            12,
            1
          ],
          [
            "Jakaœ nagroda za mój trud?",
            12,
            12,
            1,
            "Any reward for my effort?",
            12,
            2
          ],
          [
            "Dziêki!",
            12,
            12,
            1,
            "Thanks!",
            12,
            3
          ]
        ],
        target =  [
          [
            "To wszystko, rzeczywiœcie. Bardzo ci dziêkujê.",
            12,
            12,
            1,
            "That is it indeed. Thank you very much.",
            12,
            1
          ],
          [
            "Ah, tak. Proszê, oto twoja nagroda.",
            12,
            12,
            1,
            "Ah, yes. Here are your reward.",
            12,
            2
          ],
          [
            "Zajrzyj do mnie jeszcze.",
            12,
            12,
            1,
            "Take another look at me.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          amount =  8,
          instance =  "ITHERB_OGNISTAP",
          type =  "item"
        },
        {
          amount =  8,
          instance =  "ITHERB_ROSLINAL",
          type =  "item"
        },
        {
          mode =  "NPC",
          questIndex =  "ZBIERANIE_III",
          questSource =  "NPC_WIOSKA_ZIELARKA",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  8,
          instance =  "ITHERB_SERAFIS",
          type =  "item"
        },
        {
          amount =  8,
          instance =  "ITHERB_SWAMP",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  8,
          instance =  "ITHERB_OGNISTAP",
          type =  "removeItem"
        },
        {
          amount =  8,
          instance =  "ITHERB_ROSLINAL",
          type =  "removeItem"
        },
        {
          amount =  8,
          instance =  "ITHERB_SERAFIS",
          type =  "removeItem"
        },
        {
          amount =  8,
          instance =  "ITHERB_SWAMP",
          type =  "removeItem"
        },
        {
          amount =  150,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  1540,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Delivered the plants to Vanessa.",
          tittle =  "Collecting III"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em roœliny Vanessie.",
          tittle =  "Zbieranie III"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  classify =  "SEDZIA_SZKATULKA",
  description =  {
    eng =  "I have to steal the mayor casket.",
    pl =  "Mam ukraœæ szkatu³kê burmistrza."
  },
  index =  "SEDZIA_SZKATULKA_HANDLARZ",
  name =  {
    eng =  "To steal the casket!",
    pl =  "Ukraœæ szkatu³kê!"
  },
  source =  "NPC_WIOSKA_HANDLARZ",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Niechcia³byœ kupiæ takiej szkatu³ki?",
            12,
            12,
            1,
            "Would you like to buy a casket like this?",
            12,
            1
          ]
        ],
        target =  [
          [
            "Wygl¹da dobrze, dam ci za ni¹ 50 sztuk z³ota.",
            12,
            12,
            1,
            "It looks good. I will give you 50 gold coins for it.",
            12,
            1
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "SEDZIA_SZKATULKA",
          questSource =  "NPC_WIOSKA_SEDZIABALTHASAR",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST4",
          type =  "item"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I can sell the casket for 50 gold coins.",
          tittle =  "To steal the casket!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Mogê sprzedaæ szkatu³kê za 50 z³otych monet.",
          tittle =  "Ukraœæ szkatu³kê!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Chce sprzedaæ szkatu³kê.",
            12,
            12,
            1,
            "I want to sell the casket.",
            12,
            1
          ]
        ],
        target =  [
          [
            "Dobrze, oto twoje z³oto.",
            12,
            12,
            1,
            "Alright, here is your gold.",
            12,
            1
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST4",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST4",
          type =  "removeItem"
        },
        {
          amount =  50,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  300,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I have sold the casket, which ultimately concludes my mission.",
          tittle =  "To steal the casket!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Sprzeda³em szkatu³kê, to finalnie koñczy moj¹ misjê.",
          tittle =  "Ukraœæ szkatu³kê!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  classify =  "BURMISTRZ_SZKATULKA",
  description =  {
    eng =  "The mayor wants to retrieve the casket.",
    pl =  "Burmistrz chce odzyskaæ szkatu³kê."
  },
  index =  "BURMISTRZ_SZKATULKA_HANDLARZ",
  name =  {
    eng =  "Jewelry box!",
    pl =  "Szkatu³ka z klejnotami!"
  },
  source =  "NPC_WIOSKA_HANDLARZ",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Masz jeszcze szkatu³kê, któr¹ ci sprzeda³em?",
            12,
            12,
            1,
            "Do you still have the casket I sold you?",
            12,
            1
          ]
        ],
        target =  [
          [
            "Oczywiœcie, jeœli chcesz j¹ spowrotem dam ci j¹ za 200 sztuk z³ota",
            12,
            12,
            1,
            "Certainly, if you want it back, I will give it to you for 200 gold coins.",
            12,
            1
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "BURMISTRZ_SZKATULKA(Z)",
          questSource =  "NPC_WIOSKA_BURMISTRZ_RODRIEGER",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I can buy back the casket for 200 gold coins.",
          tittle =  "Jewelry box!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Mogê odkupiæ szkatu³kê za 200 sztuk z³ota.",
          tittle =  "Szkatu³ka z klejnotami!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Chce kupiæ tê szkatu³kê, oto twoje z³oto",
            12,
            12,
            1,
            "I want to buy this casket. Here is your gold.",
            12,
            1
          ]
        ],
        target =  [
          [
            "Dziêkujê, oto twoja szkatu³ka",
            12,
            12,
            1,
            "Thank you. Here is your casket.",
            12,
            1
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  200,
          instance =  "ITMI_GOLD",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST4",
          type =  "giveItem"
        },
        {
          amount =  200,
          instance =  "ITMI_GOLD",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I bought the casket. I can go back to the mayor now.",
          tittle =  "Jewelry box!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Kupi³em szkatu³kê, mogê wróciæ do burmistrza",
          tittle =  "Szkatu³ka z klejnotami!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "The mage needs supplies before the expedition.",
    pl =  "Mag potrzebuje zapasów przed wypraw¹."
  },
  index =  "RINUS_WYPRAWA",
  name =  {
    eng =  "Food for the Mage",
    pl =  "Jedzenie dla Maga"
  },
  source =  "NPC_WIOSKA_MAG_RINUS",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Dosz³y mnie s³uchy, ¿e szykuje siê mistrz do jakiejœ wyprawy. Czy to prawda?",
            12,
            12,
            1,
            "I have heard rumors that a master is preparing for an expedition. Is that true?",
            12,
            1
          ],
          [
            "Co konkretnie trzeba przynieœæ?",
            12,
            12,
            1,
            "What exactly do I need to bring?",
            12,
            2
          ],
          [
            "Chyba sobie z tym poradzê. Czy to wszystko?",
            12,
            12,
            1,
            " I think I can handle that. Is that all?",
            12,
            3
          ],
          [
            "Wrócê, gdy bêdê mia³ ju¿ wszystko!",
            12,
            12,
            1,
            "I will be back when I have everything!",
            12,
            4
          ]
        ],
        target =  [
          [
            "Tak, i dobrze ¿e ciê widzê. Potrzebujê sk³adników, aby móc przetrwaæ w dziczy i wykonaæ magiczny rytua³. Czy zechcesz mi pomóc?",
            12,
            12,
            1,
            "Yes, and I am glad to see you. I need ingredients to survive in the wilderness and perform a magical ritual. Would you like to help me?",
            12,
            1
          ],
          [
            "S¹ to codzienne rzeczy, ale potrzebujê: 15 kawa³ków surowego miêsa, 10 butelek mleka, 5 sztuk chleba i szynki. dodatkowo potrzebujê 3 menzurki.",
            12,
            12,
            1,
            "These are usual items, but i need: 15 piece of raw meat, 10 milk, 5 bread and ham additionaly i need 3 flask..",
            12,
            2
          ],
          [
            "Na razie tak, resztê przedmiotów mam ju¿ u siebie.",
            12,
            12,
            1,
            "For now, yes. I already have the rest of the items with me.",
            12,
            3
          ],
          [
            "W takim razie powodzenia.",
            12,
            12,
            1,
            "Good luck then.",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "RINUS_RUNA(Z)",
          questSource =  "NPC_WIOSKA_MAG_RINUS",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  99,
          min =  14,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "A mage is getting ready for an expedition and needs supplies to survive in the wilderness for a few days alone. Deliver: Raw meat - 15x, Milk - 10x, Ham - 5x, Bread - 5x, Flask - 3x",
          tittle =  "Food for the Mage"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Mag szykuje siê na wyprawê i potrzebuje zapasów, aby móc przetrwaæ w dziczy kilka dni w samotnoœci. Dostarcz: Surowe miêso - 15x, Mleko - 10x, Szynka - 5x, Chleb - 5x, Menzurka - 3x",
          tittle =  "Jedzenie dla Maga"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto sk³adniki potrzebne do wyprawy.",
            12,
            12,
            1,
            "Here are the ingredients needed for the expedition.",
            12,
            1
          ],
          [
            "To mo¿e jakaœ nagroda? I o co chodzi z tym rytua³em...",
            12,
            12,
            1,
            " So, maybe some reward? And what is this ritual all about...",
            12,
            2
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ. Przyby³eœ szybciej, ni¿ siê spodziewa³em.",
            12,
            12,
            1,
            "You did well. You arrived faster than I expected.",
            12,
            1
          ],
          [
            "To za twój trud. Co do rytua³u, jeszcze nie przysz³a na niego pora, ale bêdê ciê potrzebowa³ niebawem. Na razie zajmij siê swoimi sprawami.",
            12,
            12,
            1,
            "This is for your effort. As for the ritual, its time has not come yet, but I will need you soon. For now, attend to your own affairs.",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  15,
          instance =  "ITFOMUTTONRAW",
          type =  "item"
        },
        {
          amount =  10,
          instance =  "ITFO_MILK",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITFO_BACON",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITFO_BREAD",
          type =  "item"
        },
        {
          amount =  3,
          instance =  "ITMI_FLASK",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  15,
          instance =  "ITFOMUTTONRAW",
          type =  "removeItem"
        },
        {
          amount =  10,
          instance =  "ITFO_MILK",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITFO_BACON",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITFO_BREAD",
          type =  "removeItem"
        },
        {
          amount =  3,
          instance =  "ITMI_FLASK",
          type =  "removeItem"
        },
        {
          amount =  1000,
          type =  "giveExperience"
        },
        {
          amount =  150,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I brought everything Rinus needed.",
          tittle =  "Food for the Mage"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em wszystko Rinusowi co potrzebowa³.",
          tittle =  "Jedzenie dla Maga"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "The hunter sent me to bring him trophies.",
    pl =  "Myœliwy wys³a³ mnie bym przyniós³ mu trofea."
  },
  index =  "RANDALF_POLOWANIE",
  name =  {
    eng =  "Endless hunt!",
    pl =  "Niekoñcz¹ce siê polowanie!"
  },
  source =  "NPC_WIOSKA_MYSLIWY_RANDALF",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Masz dla mnie jak¹œ pracê?",
            12,
            12,
            1,
            "Do you have any tasks for me?",
            12,
            1
          ],
          [
            "Co tym razem mam ci dostarczyæ?",
            12,
            12,
            1,
            "What do I need to deliver this time?",
            12,
            2
          ],
          [
            "Dobrze, dam sobie z tym radê.",
            12,
            12,
            1,
            "Alright, I will manage.",
            12,
            3
          ]
        ],
        target =  [
          [
            "Tak, mam dla ciebie kolejne zlecenie.",
            12,
            12,
            1,
            "Yes, I have another assignment for you.",
            12,
            1
          ],
          [
            "Potrzebuje: 10 k³ów zêbacza, preriowych piór, skór dzika i 4 ³by dzika, ogony jaszczura, skóry zêbacza.",
            12,
            12,
            1,
            "I need: 10 Razor Teeth, Prarie Feather, Boar Skin and 4 Boar Head, Lizard Tail, Snipper Skin.",
            12,
            2
          ],
          [
            "¯yczê ci powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  15,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "RANDALF_TROFEA",
          questSource =  "NPC_WIOSKA_MYSLIWY_RANDALF",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The third hunt and more challenges ahead. As usual, the forest area has expanded, and I must hunt much stronger monsters than before. It is not easy, but I will always manage. Rudolf expects lizard tails, prairie feathers, boar skins, boar skulls, tusks from a snappers, and snapper skins from me. Deliver: Razor Teeth - 10x, Prarie Feather - 10x, Boar skin - 10x, Boar head - 4x, Lizard Tail - 4x, Snipper Skin - 4x",
          tittle =  "Endless hunt!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Trzecie polowanie i kolejne wyzwania. Jak zwykle obszar lasu powiêkszy³ siê, i muszê polowaæ na du¿o silniejsze potwory ni¿ wczeœniej. Nie jest ³atwo, jednak zawsze dam sobie radê. Rudolf oczekuje ode mnie ogonów jaszczura, preriowych piór, skór dzika, ³bów dzika, k³ów zêbacza oraz skór zêbacza. Dostarcz: K³y zêbacza - 10x, Preriowe pióro - 10x,  Skóra dzika - 10x,  £eb dzika - 4x, Ogon jaszczura - 4x, Skóra zêbacza - 4x",
          tittle =  "Niekoñcz¹ce siê polowanie!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto trofea, które mia³em ci dostarczyæ!",
            12,
            12,
            1,
            "Here are the trophies you wanted me to deliver!",
            12,
            1
          ],
          [
            "Jestem jeszcze potrzebny?",
            12,
            12,
            1,
            "Do you still need me?",
            12,
            2
          ],
          [
            "W takim razie, bywaj!",
            12,
            12,
            1,
            "Alright then, farewell!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ! Oto twoja nagroda.",
            12,
            12,
            1,
            "You did well! Here is your reward.",
            12,
            1
          ],
          [
            "W chwili obecnej nie, niemniej jednak, gdy bêdziesz potrzebny, zawo³am ciê.",
            12,
            12,
            1,
            "Not at the moment, but when I need you, I will call for you.",
            12,
            2
          ],
          [
            "Bywaj!",
            12,
            12,
            1,
            "Farewell!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          amount =  10,
          instance =  "ITAT_TEETH",
          type =  "item"
        },
        {
          amount =  10,
          instance =  "ITAT_PRARIEFEATHER",
          type =  "item"
        },
        {
          amount =  10,
          instance =  "ITAT_ADDON_KEILERFUR",
          type =  "item"
        },
        {
          amount =  4,
          instance =  "ITAT_BOARHEAD",
          type =  "item"
        },
        {
          amount =  4,
          instance =  "ITAT_LIZARDTAIL",
          type =  "item"
        },
        {
          amount =  4,
          instance =  "ITAT_SNAPPERSKIN",
          type =  "item"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  10,
          instance =  "ITAT_TEETH",
          type =  "removeItem"
        },
        {
          amount =  10,
          instance =  "ITAT_PRARIEFEATHER",
          type =  "removeItem"
        },
        {
          amount =  10,
          instance =  "ITAT_ADDON_KEILERFUR",
          type =  "removeItem"
        },
        {
          amount =  4,
          instance =  "ITAT_BOARHEAD",
          type =  "removeItem"
        },
        {
          amount =  4,
          instance =  "ITAT_LIZARDTAIL",
          type =  "removeItem"
        },
        {
          amount =  4,
          instance =  "ITAT_SNAPPERSKIN",
          type =  "removeItem"
        },
        {
          amount =  250,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  4000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I brought the trophies to Randalf.",
          tittle =  "Endless hunt!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em trofea Randalfowi.",
          tittle =  "Niekoñcz¹ce siê polowanie!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "The Mayor needs materials.",
    pl =  "Burmistrz potrzebuje materia³ów."
  },
  index =  "BURMISTRZ_MATERIALY",
  name =  {
    eng =  "Materials for the Mayor!",
    pl =  "Materia³y dla Burmistrza!"
  },
  source =  "NPC_WIOSKA_BURMISTRZ_RODRIEGER",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Witaj! Co tym razem?",
            12,
            12,
            1,
            "Hello! What is up this time?",
            12,
            1
          ],
          [
            "Do czego wam moja pomoc?",
            12,
            12,
            1,
            "What do you need my help for?",
            12,
            2
          ],
          [
            "Dlaczego akurat ja?",
            12,
            12,
            1,
            "Why me specifically?",
            12,
            3
          ],
          [
            "Co w takim razie jest potrzebne?",
            12,
            12,
            1,
            "what do you need?",
            12,
            4
          ],
          [
            "No dobra, dobra, ju¿ mnie nie ma.",
            12,
            12,
            1,
            "Alright, alright, I am on it.",
            12,
            5
          ]
        ],
        target =  [
          [
            "Nasz magazyn jest za ma³y, nie pomieœcimy wszystkich zbiorów, jakie uda³o nam siê do tej pory pozyskaæ.",
            12,
            12,
            1,
            "Our warehouse is too small. We will not be able to accommodate all the crops we have managed to harvest so far.",
            12,
            1
          ],
          [
            "Potrzebujemy twojej pomocy w zdobyciu odpowiednich materia³ów, aby móc wybudowaæ nowy, wiêkszy spichlerz.",
            12,
            12,
            1,
            "We need your help in acquiring the necessary materials to build a new, larger granary.",
            12,
            2
          ],
          [
            "Bo to ty z tego, co wiem, chcesz dostaæ siê do miasta. A to jest jedno z moich zleceñ, abyœ móg³ tego dokonaæ. ",
            12,
            12,
            1,
            "Because, as far as I know, you want to get into the city. And this is one of my tasks for you to accomplish that. ",
            12,
            3
          ],
          [
            "Potrzebujemy: 20 gwoŸdzi, drewna, kory i oleju rzemieœlniczego",
            12,
            12,
            1,
            "We need: 20 Nail, Wood, Tree Bark and  Artisanal Oil ",
            12,
            4
          ],
          [
            "Bierz siê do roboty!",
            12,
            12,
            1,
            "Get to work!",
            12,
            5
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "BURMISTRZ_JEDZENIE",
          questSource =  "NPC_WIOSKA_BURMISTRZ_RODRIEGER",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  99,
          min =  15,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The Mayor needs materials to build a pantry for the annual harvest. His current granary does not meet the requirements and is simply too small. Deliver:  Nail - 20x, Tree bark (I) - 20x, Wood - 20x, Artisanal Oil - 20x",
          tittle =  "Materials for the Mayor!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Burmistrz potrzebuje materia³ów do zbudowania spi¿arni na coroczne zbiory. Jego obecny spichlerz nie spe³nia wymagañ i jest po prostu za ma³y. Dostarcz: GwóŸdŸ - 20x, Kora drzewa (I) - 20x, Drewno - 20x, Olej rzemieœlniczy - 20x",
          tittle =  "Materia³y dla Burmistrza!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto wszystkie materia³y, jakie mia³em dostarczyæ.",
            12,
            12,
            1,
            "Here are all the materials I was supposed to deliver.",
            12,
            1
          ],
          [
            "Co z moj¹ nagrod¹?",
            12,
            12,
            1,
            "What about my reward?",
            12,
            2
          ],
          [
            "Z pewnoœci¹, dziêkujê.",
            12,
            12,
            1,
            "Certainly, thank you.",
            12,
            3
          ]
        ],
        target =  [
          [
            "Rzeczywiœcie, jest wszystko, co potrzebne. Dobrze siê spisa³eœ.",
            12,
            12,
            1,
            "Indeed, everything we need is here. You have done well.",
            12,
            1
          ],
          [
            "Proszê, oto twoja nagroda, zas³u¿y³eœ.",
            12,
            12,
            1,
            "Here is your reward, you deserve it.",
            12,
            2
          ],
          [
            "Gdy bêdê ciê potrzebowa³, wezwê ciê.",
            12,
            12,
            1,
            "When I need you, I will call for you.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  20,
          instance =  "ITMI_NAIL",
          type =  "item"
        },
        {
          amount =  20,
          instance =  "ITMI_KORA",
          type =  "item"
        },
        {
          amount =  20,
          instance =  "ITMI_WOOD1",
          type =  "item"
        },
        {
          amount =  20,
          instance =  "ITMI_ARTISANALOIL",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  20,
          instance =  "ITMI_NAIL",
          type =  "removeItem"
        },
        {
          amount =  20,
          instance =  "ITMI_KORA",
          type =  "removeItem"
        },
        {
          amount =  20,
          instance =  "ITMI_WOOD1",
          type =  "removeItem"
        },
        {
          amount =  20,
          instance =  "ITMI_ARTISANALOIL",
          type =  "removeItem"
        },
        {
          amount =  200,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  4000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered all the materials to the Mayor.",
          tittle =  "Materials for the Mayor!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em wszystkie materia³y dla Burmistrza.",
          tittle =  "Materia³y dla Burmistrza!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to bring ingredients for the cook.",
    pl =  "Mam przynieœæ dla kucharki sk³adniki."
  },
  index =  "POMOC_KUCHENNA_III",
  name =  {
    eng =  "Kitchen Aid III",
    pl =  "Pomoc Kuchenna III"
  },
  source =  "NPC_KUCHARKA_ERICA",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Witaj! Potrzebujesz mo¿e pomocy?",
            12,
            12,
            1,
            "Hello! Do you need any help?",
            12,
            1
          ],
          [
            "Co konkretnie mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do specifically?",
            12,
            2
          ],
          [
            "Zajmê siê tym!",
            12,
            12,
            1,
            "I will take care of it!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli jesteœ zainteresowany, to mam dla ciebie zlecenie.",
            12,
            12,
            1,
            "If you are interested, I have a task for you.",
            12,
            1
          ],
          [
            "Potrzebujê dodatkowych sk³adników, mianowicie: 20 sma¿onego miêsa, 10 sera i szynki, 5 tart grzybowych i posi³ków farmera.",
            12,
            12,
            1,
            "I need additional ingredients, namely: 20 Fried Meat, 10 Cheese and Ham, 5 Mushroom Tart and Farmer Meal",
            12,
            2
          ],
          [
            "Powodzenia! Bêdê czekaæ a¿ wrócisz!",
            12,
            12,
            1,
            "Good luck! I will be waiting until you return!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  15,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "POMOC_KUCHENNA_II",
          questSource =  "NPC_KUCHARKA_ERICA",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The third task in a row seems to be a bit heavier. This time, I have to deliver to her roasted meat, ham, cheese, farmer meal, and mushroom tart. Deliver: Fried meat - 20x, Cheese - 10x, Ham - 10x, Farmer Meal - 5x, Mushroom Tart - 5x",
          tittle =  "Kitchen Aid III"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Trzecie z kolei zadanie wydaje siê byæ nieco ciê¿sze. Tym razem mam dostarczyæ jej sma¿one miêso, szynkê, ser, posi³ek farmera i tartê grzybow¹. Dostarcz: Sma¿one miêso - 20x, Ser - 10x, Szynka - 10x, Posi³ek farmera - 5x, Tarta grzybowa - 5x",
          tittle =  "Pomoc Kuchenna III"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto sk³adniki, jakie mia³em ci dostarczyæ!",
            12,
            12,
            1,
            "Here are the ingredients I was supposed to deliver!",
            12,
            1
          ],
          [
            "Mo¿e jakaœ nagroda?",
            12,
            12,
            1,
            "Maybe a reward?",
            12,
            2
          ]
        ],
        target =  [
          [
            "Tak, to rzeczywiœcie wszystko. Bardzo dziêkujê za pomoc.",
            12,
            12,
            1,
            " Yes, these are indeed everything. Thank you very much for your help.",
            12,
            1
          ],
          [
            "Tak, proszê. To za pomoc.",
            12,
            12,
            1,
            "Yes, please. This is for your help.",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  20,
          instance =  "ITFOMUTTON",
          type =  "item"
        },
        {
          amount =  10,
          instance =  "ITFO_CHEESE",
          type =  "item"
        },
        {
          amount =  10,
          instance =  "ITFO_BACON",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITFO_MUSHROOMTART",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITFO_FARMERMEAL",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  20,
          instance =  "ITFOMUTTON",
          type =  "removeItem"
        },
        {
          amount =  10,
          instance =  "ITFO_CHEESE",
          type =  "removeItem"
        },
        {
          amount =  10,
          instance =  "ITFO_BACON",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITFO_MUSHROOMTART",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITFO_FARMERMEAL",
          type =  "removeItem"
        },
        {
          amount =  100,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  2000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered the ingredients to Erica.",
          tittle =  "Kitchen Aid III"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em sk³adniki Erice.",
          tittle =  "Pomoc Kuchenna III"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "Julian assigned me to kill monsters.",
    pl =  "Julian zleci³ mi zabicie potworów."
  },
  index =  "JULIAN_GOBLINY",
  name =  {
    eng =  "Chasing forest animals!",
    pl =  "Pogoñ za leœn¹ zwierzyn¹!"
  },
  source =  "NPC_WIOSKA_WARTOWNIK_JULIAN",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, do you have a task for me?",
            12,
            1
          ],
          [
            "Co trzeba zrobiæ?",
            12,
            12,
            1,
            "What needs to be done?",
            12,
            2
          ],
          [
            "A o kogo konkretnie ci chodzi?",
            12,
            12,
            1,
            "Who exactly are you talking about?",
            12,
            3
          ],
          [
            "Tak zrobiê, bywaj!",
            12,
            12,
            1,
            " I will do that, farewell!",
            12,
            4
          ]
        ],
        target =  [
          [
            "Z poprzednim sobie poradzi³eœ, wiêc mam dla ciebie pracê.",
            12,
            12,
            1,
            "You managed the previous one, so I have a job for you.",
            12,
            1
          ],
          [
            "Trzeba zlikwidowaæ potwory, które kr¹¿¹ blisko naszej wioski.",
            12,
            12,
            1,
            "We need to eliminate the monsters that roam near our village.",
            12,
            2
          ],
          [
            "Trzeba zabiæ: 40 preriowych œcierwojadów, dzików i zêbaczy oraz dwóch goblinów zwiadowców.",
            12,
            12,
            1,
            "Need to kill: 40 Grassland Scavanger, Boar and Snapper and two Goblin Scout.",
            12,
            3
          ],
          [
            "Bywaj!",
            12,
            12,
            1,
            "Farewell!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  15,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "JULIAN_SZCZURY",
          questSource =  "NPC_WIOSKA_WARTOWNIK_JULIAN",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          action =  "killed",
          index =  "SCAVENGER_DEMON_00",
          type =  "insertCondition",
          value =  40
        },
        {
          action =  "killed",
          index =  "KEILER_00",
          type =  "insertCondition",
          value =  40
        },
        {
          action =  "killed",
          index =  "SNAPPERO_12",
          type =  "insertCondition",
          value =  40
        },
        {
          action =  "killed",
          index =  "GRD_00",
          type =  "insertCondition",
          value =  2
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Julian has summoned me once again, as he noticed that more and more goods are being damaged by wild boars, which hungry attack the convoy in search of food. The village is losing out because of this, so we need to get rid of the threat as soon as possible before it causes even more damage. This time, I am to rid the area of Grassland Scavengers, boars, snappers, and Scout Goblins.",
          tittle =  "Chasing forest animals!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Julian ponownie wezwa³ mnie do siebie, gdy¿ zauwa¿y³, ¿e coraz wiêcej towarów jest nadszarpniêtych przez dziki, które g³odne atakuj¹ konwój w poszukiwaniu ¿ywnoœci. Wioska na tym traci, dlatego trzeba jak najszybciej pozbyæ siê zagro¿enia, zanim narobi jeszcze wiêcej szkód. Tym razem mam pozbyæ siê pierwotnych œcierwojadów, dzików, zêbaczy oraz goblinów zwiadowców.",
          tittle =  "Pogoñ za leœn¹ zwierzyn¹!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Zagro¿enie zosta³o za¿egnane!",
            12,
            12,
            1,
            "The threat has been eliminated!",
            12,
            1
          ],
          [
            "Mo¿e jakaœ materialna nagroda?",
            12,
            12,
            1,
            "Maybe some material reward?",
            12,
            2
          ],
          [
            "Gdy bêdê potrzebny, wiesz gdzie mnie znaleŸæ.",
            12,
            12,
            1,
            "When I am needed, you know where to find me.",
            12,
            3
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ.",
            12,
            12,
            1,
            "You did well.",
            12,
            1
          ],
          [
            "Oto twoje z³oto.",
            12,
            12,
            1,
            "Here is your gold.",
            12,
            2
          ],
          [
            "Tak, jeszcze siê spotkamy.",
            12,
            12,
            1,
            "Yes, we will meet again.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          action =  "killed",
          index =  "SCAVENGER_DEMON_00",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "KEILER_00",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "SNAPPERO_12",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "GRD_00",
          type =  "condition"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  250,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  4000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Julian was pleased with my efforts.",
          tittle =  "Chasing forest animals!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Julian by³ zadowolony z moich starañ.",
          tittle =  "Pogoñ za leœn¹ zwierzyn¹!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "Fisherman Tom needs fish.",
    pl =  "Rybak Tom potrzebuje ryb."
  },
  index =  "TOM_POLOW",
  name =  {
    eng =  "Fishing!",
    pl =  "Po³ów!"
  },
  source =  "NPC_WIOSKA_RYBAK_TOM",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Wygl¹dasz na przygnêbionego, co siê dzieje?",
            12,
            12,
            1,
            "You look gloomy, what is wrong?",
            12,
            1
          ],
          [
            "To wy macie jakieœ zasady odnoœnie rybo³ówstwa?",
            12,
            12,
            1,
            "Do you have any rules regarding fishing?",
            12,
            2
          ],
          [
            "To mo¿e mogê ci pomóc?",
            12,
            12,
            1,
            "Maybe I can help you then?",
            12,
            3
          ],
          [
            "Co konkretnie potrzebujesz?",
            12,
            12,
            1,
            "What exactly do you need?",
            12,
            4
          ],
          [
            "No có¿, pomogê ci. Zawsze by³eœ hojny wobec mnie.",
            12,
            12,
            1,
            "Well, I will help you. You have always been generous to me.",
            12,
            5
          ]
        ],
        target =  [
          [
            "Nie uda mi siê wy³owiæ odpowiedniej iloœci ryb, aby zakoñczyæ pomyœlnie ten miesi¹c.",
            12,
            12,
            1,
            "I will not be able to catch the right amount of fish to successfully end this month.",
            12,
            1
          ],
          [
            "Oczywiœcie, ¿e nie, ale ja sobie zawsze wyliczam ile i czego mam.",
            12,
            12,
            1,
            "Of course not, but I always calculate how much and what I need.",
            12,
            2
          ],
          [
            "Je¿eli nie masz zajêcia i umiesz ³owiæ, to proszê bardzo.",
            12,
            12,
            1,
            "If you are not busy and you know how to fish, then please do.",
            12,
            3
          ],
          [
            "Obecnie 15 sztuk ³ososia.",
            12,
            12,
            1,
            "Currently, 15 pieces of Salmon.",
            12,
            4
          ],
          [
            "W takim razie ¿yczê ci powodzenia!",
            12,
            12,
            1,
            "Then I wish you good luck!",
            12,
            5
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "TOM_MEDALION",
          questSource =  "NPC_WIOSKA_RYBAK_TOM",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  99,
          min =  16,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The fisherman has tasked me with helping him during the fishing. I need to catch 15 of a fish called salmon and deliver it to him personally after completing the task! Deliver: Salmon - 15x",
          tittle =  "Fishing!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Rybak zleci³ mi, abym pomóg³ mu podczas po³owu. Mam wy³owiæ 15 sztuk ryby zwanej ³osoœ i dostarczyæ mu j¹ osobiœcie po wykonaniu zadania! Dostarcz: £osoœ - 15x",
          tittle =  "Po³ów!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto twoje ryby.",
            12,
            12,
            1,
            "Here are your fish.",
            12,
            1
          ],
          [
            "Nie by³o to wcale takie ³atwe przy moich umiejêtnoœciach, ale jednak jakoœ posz³o.",
            12,
            12,
            1,
            "It was not that easy with my skills, but somehow it worked out.",
            12,
            2
          ],
          [
            "Nagrod¹ nigdy nie pogardzê.",
            12,
            12,
            1,
            "I will never turn down a reward.",
            12,
            3
          ],
          [
            "Masz jeszcze dla mnie coœ do roboty?",
            12,
            12,
            1,
            "Do you have anything else for me to do?",
            12,
            4
          ]
        ],
        target =  [
          [
            "Rzeczywiœcie powiod³o ci siê!",
            12,
            12,
            1,
            "Indeed, you succeeded!",
            12,
            1
          ],
          [
            "Oczekujesz nagrody, jak mniemam?",
            12,
            12,
            1,
            "Expecting a reward, I presume?",
            12,
            2
          ],
          [
            "Wiêc proszê, oto twoje z³oto.",
            12,
            12,
            1,
            "Well then, here is your gold.",
            12,
            3
          ],
          [
            "Nie, ju¿ nie ale jestem pewny, ¿e siê jeszcze kiedyœ spotkamy!",
            12,
            12,
            1,
            "No, not anymore, but I am sure we will meet again someday!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  15,
          instance =  "ITFO_FISH1",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  15,
          instance =  "ITFO_FISH1",
          type =  "removeItem"
        },
        {
          amount =  150,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  4000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I have brought all the fish to the fisherman.",
          tittle =  "Fishing!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em wszystkie ryby rybakowi.",
          tittle =  "Po³ów!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "The ram escaped again.",
    pl =  "Baran znowu uciek³."
  },
  index =  "BILL_FAFIK_2",
  name =  {
    eng =  "Continued Search!",
    pl =  "Poszukiwañ ci¹g dalszy!"
  },
  source =  "NPC_WIOSKA_PASTERZ_BILL",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Nawet mi nie mów, ¿e znowu ci uciek³?",
            12,
            12,
            1,
            "Do not tell me he escaped again?",
            12,
            1
          ],
          [
            "Trochê wiêcej uwagi, proszê ciê.",
            12,
            12,
            1,
            "Pay a bit more attention, please.",
            12,
            2
          ],
          [
            "Wiesz, gdzie tym razem móg³ siê udaæ?",
            12,
            12,
            1,
            "Do you know where he might have gone this time?",
            12,
            3
          ],
          [
            "Poszukam go, byæ mo¿e za daleko nie uciek³.",
            12,
            12,
            1,
            "I will search for him. Maybe he did not wander too far.",
            12,
            4
          ],
          [
            "Biorê siê do roboty.",
            12,
            12,
            1,
            "I am on it.",
            12,
            5
          ]
        ],
        target =  [
          [
            "Tak, nawet nie zauwa¿y³em, kiedy to siê sta³o!",
            12,
            12,
            1,
            "Yes, I did not even notice when it happened!",
            12,
            1
          ],
          [
            "Dziêki za rady, ale musisz go odszukaæ.",
            12,
            12,
            1,
            "Thanks for the advice, but you need to find him.",
            12,
            2
          ],
          [
            "Nie mam zielonego pojêcia. ZnajdŸ go, proszê ciê!",
            12,
            12,
            1,
            "I have no clue. Please find him!",
            12,
            3
          ],
          [
            "Bardzo dziêkujê!",
            12,
            12,
            1,
            "Thank you very much!",
            12,
            4
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            5
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "BILL_FAFIK",
          questSource =  "NPC_WIOSKA_PASTERZ_BILL",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  99,
          min =  16,
          type =  "level"
        }
      ],
      [QuestAction.SET] =  [
        {
          angle =  65,
          index =  "BARAN_FAFIK_QUEST2",
          position =  {
            x =  4938,
            y =  4200,
            z =  15286
          },
          type =  "addCreature",
          world =  "V11X.ZEN"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The shepherd informed me that his ram escaped again and needs to be found before it gets hurt. As we know from previous searches, Fafik chooses hard-to-reach places and is where danger lurks. I will not find him in the village for sure, but I have a feeling I should head towards the mayor hut and far beyond!",
          tittle =  "Continued Search!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Pasterz poinformowa³ mnie, ¿e jego baran ponownie uciek³ i nale¿y go odszukaæ, zanim zrobi sobie krzywdê. Jak wiemy z poprzednich poszukiwañ, Fafik wybiera trudno dostêpne miejsca i znajduje siê tam, gdzie czyha niebezpieczeñstwo. W wiosce na pewno go nie znajdê, ale coœ czujê, ¿e trzeba udaæ siê przed chatê burmistrza, i daleko przed siebie!",
          tittle =  "Poszukiwañ ci¹g dalszy!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Wiem, gdzie jest Fafik!",
            12,
            12,
            1,
            "I know where Fafik is!",
            12,
            1
          ],
          [
            "By³ w jednej z jaskiñ, chyba goni³ go wilk i schowa³ siê tam, aby nie zostaæ zjedzonym.",
            12,
            12,
            1,
            "He was in one of the caves. I think he was being chased by a wolf and hid there to avoid being eaten.",
            12,
            2
          ],
          [
            "Co z moj¹ nagrod¹?",
            12,
            12,
            1,
            "What about my reward?",
            12,
            3
          ],
          [
            "Dziêki i do zobaczenia.",
            12,
            12,
            1,
            "Thank you, and goodbye.",
            12,
            4
          ]
        ],
        target =  [
          [
            "Gdzie tym razem siê schowa³?",
            12,
            12,
            1,
            "Where did he hide this time?",
            12,
            1
          ],
          [
            "Mój dzielny Fafik! Dziêki za pomoc!",
            12,
            12,
            1,
            "My brave Fafik! Thank you for your help!",
            12,
            2
          ],
          [
            "O tak, proszê, o to z³oto dla ciebie.",
            12,
            12,
            1,
            "Oh yes, here you go, gold for you.",
            12,
            3
          ],
          [
            "Do zobaczenia!",
            12,
            12,
            1,
            "Goodbye!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "BILL_FAFIK_2_FAFIK",
          questSource =  "BARAN_FAFIK_QUEST2",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  100,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  1500,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I informed Bill where the ram is.",
          tittle =  "Continued Search!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Przekaza³em Billowi gdzie jest baran.",
          tittle =  "Poszukiwañ ci¹g dalszy!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  classify =  "BILL_FAFIK_2",
  description =  {
    eng =  "The ram escaped again.",
    pl =  "Baran znowu uciek³."
  },
  index =  "BILL_FAFIK_2_FAFIK",
  name =  {
    eng =  "Continued Search!",
    pl =  "Poszukiwañ ci¹g dalszy!"
  },
  source =  "BARAN_FAFIK_QUEST2",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Tu jesteœ!",
            12,
            12,
            1,
            "Here you are!",
            12,
            1
          ],
          [
            "ChodŸ ze mn¹!",
            12,
            12,
            1,
            "Come with me!",
            12,
            2
          ],
          [
            "Chyba nie chce ze mn¹ iœæ, no nic, przynajmniej przeka¿ê pastrzowi, gdzie siê znajdujê.",
            12,
            12,
            1,
            "I guess he does not want to come with me. Well, at least I will let the shepherd know where he is.",
            12,
            3
          ]
        ],
        target =  [
          [
            "Bee! beeee!",
            12,
            12,
            1,
            "Bee! beeee!",
            12,
            1
          ],
          [
            "Bee!",
            12,
            12,
            1,
            "Bee!",
            12,
            2
          ],
          [
            "Bee!",
            12,
            12,
            1,
            "Bee!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "BILL_FAFIK_2",
          questSource =  "NPC_WIOSKA_PASTERZ_BILL",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I found the ram, but once again, he refuses to follow me. It is time to return to Bill.",
          tittle =  "Continued Search!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Znalaz³em barana, jednak znowu nie chce za mn¹ iœæ. Czas wróciæ do Billa.",
          tittle =  "Poszukiwañ ci¹g dalszy!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I need to deliver food.",
    pl =  "Mam dostarczyæ jedzenie."
  },
  index =  "SEDZIA_BIESIADA",
  name =  {
    eng =  "Feast!",
    pl =  "Biesiada!"
  },
  source =  "NPC_WIOSKA_SEDZIABALTHASAR",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Co tym razem trzeba zrobiæ?",
            12,
            12,
            1,
            "What do I need to do this time?",
            12,
            1
          ],
          [
            "Przecie¿ ja siê nie znam na gotowaniu?",
            12,
            12,
            1,
            "But I do not know anything about cooking?",
            12,
            2
          ],
          [
            "Wszystko razem, jak rozumiem?",
            12,
            12,
            1,
            "All together, I understand?",
            12,
            3
          ],
          [
            "Czyli czeka mnie ³owienie ryb?",
            12,
            12,
            1,
            "So, I am going fishing?",
            12,
            4
          ]
        ],
        target =  [
          [
            "Szykuje siê biesiada dla rolników i ich ¿on. Potrzebujemy odpowiednich sk³adników, aby ukoñczyæ przygotowania do uczty. Jak ju¿ jesteœ, to mo¿esz mi z tym pomóc?",
            12,
            12,
            1,
            "A feast is being prepared for the farmers and their wives. We need the right ingredients to complete the preparations for the feast. Since you are here, can you help me with this?",
            12,
            1
          ],
          [
            "Nie bêdziesz gotowaæ, tylko masz mi dostarczyæ: 50 surowego miêsa, oraz 15 ³ososi i tuñczyków.",
            12,
            12,
            1,
            "You will not be cooking, just delivering to me: 50 Raw Meat, 15 salmon and tuna.",
            12,
            2
          ],
          [
            "Zgadza siê, najlepiej by³oby, gdybyœ dostarczy³ mi to wszystko za jednym razem.",
            12,
            12,
            1,
            "Thats right, it would be best if you delivered everything to me at once.",
            12,
            3
          ],
          [
            "Na to wygl¹da, ale g³owa do góry, jeszcze mnie nie zawiod³eœ. Oby ci siê to nie przytrafi³o.",
            12,
            12,
            1,
            "It looks like it, but chin up, you have not let me down yet. Hopefully, it will not happen now.",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "SEDZIA_KURIER",
          questSource =  "NPC_WIOSKA_SEDZIABALTHASAR",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  99,
          min =  17,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The judge is organizing the annual feast, which will take place for important personalities from the city. However, to successfully complete the preparations, he needs my help. I must deliver him salmon, tuna, and raw meat so that there is something to welcome the guests. Deliver: Raw Meat - 50x, Salmon - 15x, Tuna - 15x",
          tittle =  "Feast!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Sêdzia organizuje coroczn¹ biesiadê, która odbêdzie siê dla wa¿nych osobistoœci z miasta. Aby móg³ jednak ukoñczyæ przygotowania z powodzeniem, potrzebuje mojej pomocy. Muszê dostarczyæ mu ³ososia, tuñczynka oraz surowego miêsa, aby by³o czym powitaæ goœci.  Dostarcz: Surowe miêso - 50x, £osoœ - 15x, Tuñczyk - 15x",
          tittle =  "Biesiada!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Mam wszystko, o co prosi³eœ!",
            12,
            12,
            1,
            "I have everything you asked for!",
            12,
            1
          ],
          [
            "Co z moj¹ nagrod¹?",
            12,
            12,
            1,
            "What about my reward?",
            12,
            2
          ]
        ],
        target =  [
          [
            "Chyba jest wszystko dobrze, zadanie uznaje za wykonane.",
            12,
            12,
            1,
            "It seems everything is in order, I consider the task completed.",
            12,
            1
          ],
          [
            "Trzymaj to dla ciebie. Zajrzyj do mnie potem.",
            12,
            12,
            1,
            "Keep this for yourself. Come back to me later.",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  50,
          instance =  "ITFOMUTTONRAW",
          type =  "item"
        },
        {
          amount =  15,
          instance =  "ITFO_FISH1",
          type =  "item"
        },
        {
          amount =  15,
          instance =  "ITFO_FISH2",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  50,
          instance =  "ITFOMUTTONRAW",
          type =  "removeItem"
        },
        {
          amount =  15,
          instance =  "ITFO_FISH1",
          type =  "removeItem"
        },
        {
          amount =  15,
          instance =  "ITFO_FISH2",
          type =  "removeItem"
        },
        {
          amount =  150,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  7000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I brought everything to the Judge.",
          tittle =  "Feast!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em wszystko do Sêdziego.",
          tittle =  "Biesiada!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to collect a herbs.",
    pl =  "Mam zebraæ zio³a."
  },
  index =  "ZBIERANIE_IV",
  name =  {
    eng =  "Collecting IV",
    pl =  "Zbieranie IV"
  },
  source =  "NPC_WIOSKA_ZIELARKA",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, mogê ci jakoœ pomóc?",
            12,
            12,
            1,
            "Hey, can I help you with something?",
            12,
            1
          ],
          [
            "Jaki to eksperyment?",
            12,
            12,
            1,
            "What kind of experiment?",
            12,
            2
          ],
          [
            "O jakie zio³a chodzi konkretnie?",
            12,
            12,
            1,
            "Which herbs do you need specifically?",
            12,
            3
          ],
          [
            "Zabieram siê do pracy.",
            12,
            12,
            1,
            " I am on it.",
            12,
            4
          ]
        ],
        target =  [
          [
            "Czemu nie! Mo¿esz pomóc mi przy eksperymencie.",
            12,
            12,
            1,
            "Why not! You can assist me with an experiment.",
            12,
            1
          ],
          [
            "To nic takiego, po prostu potrzebujê odpowiednich zió³ do swojej pracy.",
            12,
            12,
            1,
            "It is nothing special, I just need the right herbs for my work.",
            12,
            2
          ],
          [
            "Potrzebuje: 12 serafisów, roœlin leczniczych, polnych jagód i ciemnych grzybów.",
            12,
            12,
            1,
            "I need: 12 Seraphis, Healing Plant, Woodland Berry and Dark Mushroom.",
            12,
            3
          ],
          [
            "Ruszaj.",
            12,
            12,
            1,
            "Go for it.",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  18,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "ZBIERANIE_III",
          questSource =  "NPC_WIOSKA_ZIELARKA",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The fourth task and a new challenge... The number of required ingredients is increasing, but I am also learning something new. This time, it is time for another batch of plants that I need to deliver to her. She needs seraphis, healing plant, woodland berry, and dark mushrooms. Deliver: Seraphis - 12x, Healing Plant - 12x, Woodland Berry - 12x, Dark Mushroom - 12x",
          tittle =  "Collecting IV"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Czwarte zadanie i nowe wyzwanie... Iloœæ potrzebnych sk³adników roœnie, ale i ja dowiadujê siê czegoœ nowego. Tym razem przysz³a pora na kolejn¹ partiê roœlin, któr¹ muszê jej dostarczyæ. Potrzebuje ona serafisu, roœliny leczniczej, polnej jagody oraz ciemnych grzybów. Dostarcz: Sefaris - 12x, Roœlina lecznicza - 12x, Polna jagoda - 12x, Ciemny grzyb - 12x",
          tittle =  "Zbieranie IV"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto wszystko, co mia³em ci przynieœæ!",
            12,
            12,
            1,
            "Here is everything I had to bring you!",
            12,
            1
          ],
          [
            "Jakaœ nagroda za mój trud?",
            12,
            12,
            1,
            "Any reward for my effort?",
            12,
            2
          ],
          [
            "Dziêki!",
            12,
            12,
            1,
            "Thanks!",
            12,
            3
          ]
        ],
        target =  [
          [
            "To wszystko, rzeczywiœcie. Bardzo ci dziêkujê.",
            12,
            12,
            1,
            "That is it indeed. Thank you very much.",
            12,
            1
          ],
          [
            "Ah, tak. Proszê, oto twoja nagroda.",
            12,
            12,
            1,
            "Ah, yes. Here are your reward.",
            12,
            2
          ],
          [
            "Zajrzyj do mnie jeszcze.",
            12,
            12,
            1,
            "Take another look at me.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          amount =  12,
          instance =  "ITHERB_SERAFIS",
          type =  "item"
        },
        {
          amount =  12,
          instance =  "ITHERB_ROSLINAL",
          type =  "item"
        },
        {
          mode =  "NPC",
          questIndex =  "ZBIERANIE_IV",
          questSource =  "NPC_WIOSKA_ZIELARKA",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  12,
          instance =  "ITHERB_JADODAP",
          type =  "item"
        },
        {
          amount =  12,
          instance =  "ITHERB_CIEMNYGRZYB",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  12,
          instance =  "ITHERB_SERAFIS",
          type =  "removeItem"
        },
        {
          amount =  12,
          instance =  "ITHERB_ROSLINAL",
          type =  "removeItem"
        },
        {
          amount =  12,
          instance =  "ITHERB_JADODAP",
          type =  "removeItem"
        },
        {
          amount =  12,
          instance =  "ITHERB_CIEMNYGRZYB",
          type =  "removeItem"
        },
        {
          amount =  200,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  3000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Delivered the plants to Vanessa.",
          tittle =  "Collecting IV"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em roœliny Vanessie.",
          tittle =  "Zbieranie IV"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "Julian assigned me to kill monsters.",
    pl =  "Julian zleci³ mi zabicie potworów."
  },
  index =  "JULIAN_ZEBACZE",
  name =  {
    eng =  "Dangerous hunting!",
    pl =  "Niebezpieczne polowanie!"
  },
  source =  "NPC_WIOSKA_WARTOWNIK_JULIAN",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, do you have a task for me?",
            12,
            1
          ],
          [
            "Co trzeba zrobiæ?",
            12,
            12,
            1,
            "What needs to be done?",
            12,
            2
          ],
          [
            "A o kogo konkretnie ci chodzi?",
            12,
            12,
            1,
            "Who exactly are you talking about?",
            12,
            3
          ],
          [
            "Tak zrobiê, bywaj!",
            12,
            12,
            1,
            " I will do that, farewell!",
            12,
            4
          ]
        ],
        target =  [
          [
            "Z poprzednim sobie poradzi³eœ, wiêc mam dla ciebie pracê.",
            12,
            12,
            1,
            "You managed the previous one, so I have a job for you.",
            12,
            1
          ],
          [
            "Trzeba zlikwidowaæ potwory, które kr¹¿¹ blisko naszej wioski.",
            12,
            12,
            1,
            "We need to eliminate the monsters that roam near our village.",
            12,
            2
          ],
          [
            "Trzeba zabiæ: 45 Czarnych wilków, Modliszek i Polnych bestii, oraz jednego Przywódca stada.",
            12,
            12,
            1,
            "Need to kill: 45 Black Wolf, Mantis and Field Raider And one Leader of the Pack.",
            12,
            3
          ],
          [
            "Bywaj!",
            12,
            12,
            1,
            "Farewell!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  18,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "JULIAN_GOBLINY",
          questSource =  "NPC_WIOSKA_WARTOWNIK_JULIAN",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          action =  "killed",
          index =  "BLACKWOLF_00",
          type =  "insertCondition",
          value =  45
        },
        {
          action =  "killed",
          index =  "GIANT_BUG_RESKIN_00",
          type =  "insertCondition",
          value =  45
        },
        {
          action =  "killed",
          index =  "POLNY_PELZACZ_00",
          type =  "insertCondition",
          value =  45
        },
        {
          action =  "killed",
          index =  "SNAPPERO_04",
          type =  "insertCondition",
          value =  1
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The next batch of game to kill. Tuskers are quite demanding opponents, so I need to prepare well to be able to handle them. Venturing into the forest without proper preparation with such a fast opponent can end disastrously for me. In this task, I am to get rid of snappers, Mantises, Field Beasts, and the pack leader.",
          tittle =  "Dangerous hunting!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Nastêpna partia zwierzyny do zabicia. Zêbacze to ca³kiem wymagaj¹cy przeciwnicy, muszê siê dobrze przygotowaæ, aby móc sobie z nimi poradziæ. Zapuszczanie siê w las bez odpowiedniego przygotowania z tak szybkim przeciwnikiem mo¿e skoñczyæ siê dla mnie katastrofalnie. W tym zadaniu mam pozbyæ siê zêbaczy, modliszek, polnych bestii oraz przywódcy stada.",
          tittle =  "Niebezpieczne polowanie!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Zagro¿enie zosta³o za¿egnane!",
            12,
            12,
            1,
            "The threat has been eliminated!",
            12,
            1
          ],
          [
            "Mo¿e jakaœ materialna nagroda?",
            12,
            12,
            1,
            "Maybe some material reward?",
            12,
            2
          ],
          [
            "Gdy bêdê potrzebny, wiesz gdzie mnie znaleŸæ.",
            12,
            12,
            1,
            "When I am needed, you know where to find me.",
            12,
            3
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ.",
            12,
            12,
            1,
            "You did well.",
            12,
            1
          ],
          [
            "Oto twoje z³oto.",
            12,
            12,
            1,
            "Here is your gold.",
            12,
            2
          ],
          [
            "Tak, jeszcze siê spotkamy.",
            12,
            12,
            1,
            "Yes, we will meet again.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          action =  "killed",
          index =  "BLACKWOLF_00",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "GIANT_BUG_RESKIN_00",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "POLNY_PELZACZ_00",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "SNAPPERO_14",
          type =  "condition"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  270,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  6000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Julian was pleased with my efforts.",
          tittle =  "Dangerous hunting!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Julian by³ zadowolony z moich starañ.",
          tittle =  "Niebezpieczne polowanie!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "The Mayor needs ore.",
    pl =  "Burmistrz potrzebuje rudy."
  },
  index =  "BURMISTRZ_RUDA",
  name =  {
    eng =  "Ore for the Mayor!",
    pl =  "Ruda dla Burmistrza!"
  },
  source =  "NPC_WIOSKA_BURMISTRZ_RODRIEGER",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Witaj! S³ysza³em, ¿e dozbrajamy wieœ. Jak mniemam, jestem wezwany tutaj w³aœnie z tego powodu?",
            12,
            12,
            1,
            "Hello! I heard we are arming the village. I assume I am summoned here precisely for that reason?",
            12,
            1
          ],
          [
            "Czego wiêc potrzeba?",
            12,
            12,
            1,
            "So, what is needed then?",
            12,
            2
          ],
          [
            "Nie zadajê zbêdnych pytañ, zabieram siê do pracy.",
            12,
            12,
            1,
            "I will not ask unnecessary questions, I will get to work.",
            12,
            3
          ]
        ],
        target =  [
          [
            "Widzê, ¿e wiele nauczy³eœ siê od swojego pojawienia siê na naszej wyspie. Tak w³aœnie w tym celu wezwa³em ciê do siebie.",
            12,
            12,
            1,
            "I see you have learned a lot since your arrival on our island. Indeed, that is why I have called upon you.",
            12,
            1
          ],
          [
            "Potrzebujemy 5 sztabek ¿elaza, aby móc wzmocniæ nasz dotychczasowy sprzêt.",
            12,
            12,
            1,
            "We need 5 iron ingot to reinforce our current equipment.",
            12,
            2
          ],
          [
            "Ruszaj, te sztabki s¹ nam potrzebne.",
            12,
            12,
            1,
            "Off you go, that ingots is crucial for us.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "BURMISTRZ_MATERIALY",
          questSource =  "NPC_WIOSKA_BURMISTRZ_RODRIEGER",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  99,
          min =  19,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "This time, I am tasked with fortifying the village. I have to deliver ore to the mayor, which we will use to strengthen our equipment. Deliver: Ingot of Iron Ore - 5x",
          tittle =  "Ore for the Mayor!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Tym razem czeka mnie dozbrajanie wsi. Mam dostarczyæ dla burmistrza rudê, któr¹ wykorzystamy do wzmocnienia naszego wyposa¿enia. Dostarcz: Sztabka ¿elaza - 5x",
          tittle =  "Ruda dla Burmistrza!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Mam przy sobiê potrzebne nam sztabki!",
            12,
            12,
            1,
            "I have the ingots we need!",
            12,
            1
          ],
          [
            "Zrobi³em, co w mojej mocy, aby tak w³aœnie by³o.",
            12,
            12,
            1,
            "I did what I could to make it so.",
            12,
            2
          ],
          [
            "Czy jestem jeszcze Panu potrzebny?",
            12,
            12,
            1,
            "Do you still need me?",
            12,
            3
          ]
        ],
        target =  [
          [
            "Dziêki temu nasza wioska bêdzie o wiele lepiej chroniona. Dobrze siê spisa³eœ.",
            12,
            12,
            1,
            "Thanks to this, our village will be much better protected. You have done well.",
            12,
            1
          ],
          [
            "Trzymaj, zas³u¿y³eœ na swoj¹ nagrodê.",
            12,
            12,
            1,
            "Here you go, you deserve a reward.",
            12,
            2
          ],
          [
            "Obecnie nie, gdy bêdê ciê potrzebowa³, wezwê ciê do siebie.",
            12,
            12,
            1,
            "Not for now, when I need you, I will summon you.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  5,
          instance =  "ITMI_IRONOREINGOT",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  5,
          instance =  "ITMI_IRONOREINGOT",
          type =  "removeItem"
        },
        {
          amount =  150,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  4000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered the ingots to the mayor, and in return, I received a pickaxe from him.",
          tittle =  "Ore for the Mayor!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em sztabki burmistrzowi, w zamian za to dosta³em od niego kilof.",
          tittle =  "Ruda dla Burmistrza!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "The hunter sent me to bring him trophies.",
    pl =  "Myœliwy wys³a³ mnie bym przyniós³ mu trofea."
  },
  index =  "RANDALF_LOWY",
  name =  {
    eng =  "Time for hunting!",
    pl =  "Czas na ³owy!"
  },
  source =  "NPC_WIOSKA_MYSLIWY_RANDALF",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Masz dla mnie jak¹œ pracê?",
            12,
            12,
            1,
            "Do you have any tasks for me?",
            12,
            1
          ],
          [
            "Co tym razem mam ci dostarczyæ?",
            12,
            12,
            1,
            "What do I need to deliver this time?",
            12,
            2
          ],
          [
            "Dobrze, dam sobie z tym radê.",
            12,
            12,
            1,
            "Alright, I will manage.",
            12,
            3
          ]
        ],
        target =  [
          [
            "Tak, mam dla ciebie kolejne zlecenie.",
            12,
            12,
            1,
            "Yes, I have another assignment for you.",
            12,
            1
          ],
          [
            "Potrzebuje: 15 toksycznego jadu, 10 pancerzy i ¿uwaczek polnej bestii, goblinich tasaków oraz 5 wilczych k³ów i kawa³ków kolczug.",
            12,
            12,
            1,
            "I need: 15 Toxic Venom, 10 Armor and Mandibles of Field Raider, Goblin Cleaver, and 5 Wolf Fang, Piece of Chainmail. ",
            12,
            2
          ],
          [
            "¯yczê ci powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  20,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "RANDALF_POLOWANIE",
          questSource =  "NPC_WIOSKA_MYSLIWY_RANDALF",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The number of trophies Rudolf demands from me is increasing. Apparently, there is a growing demand for these trophies, and it is worth doing business with them. This is the fourth hunt in a row, and this time it is time to head back into the forest. I need to bring him pieces of chainmail, wolf fangs, armor from field beasts, toxic venoms, goblin hatchets, and field beast mandibles. Deliver: Toxic Venom - 15x, Armor from Field Raider - 10x, Field Raider Mandibles - 10x, Goblin Cleaver - 10x, Wolf Fang - 5x, Piece of Chainmail - 5x",
          tittle =  "Time for hunting!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Iloœæ trofeów, które ¿¹da ode mnie Rudolf, wzrasta. Najwidoczniej popyt na te trofea roœnie, i warto krêciæ na nich biznes. To czwarte z kolei polowanie, i tym razem czas udaæ siê ponownie w las. Mam dostarczyæ mu kawa³ki kolczugi, wilcze k³y, pancerze polnych bestii, toksyczne jady, goblinie tasaki oraz ¿uwaczki polnej bestii. Dostarcz: Toksyczny jad - 15x, Pancerz polnej bestii - 10x, ¯uwaczka polnej bestii - 10x, Goblini tasak - 10x, Wilczy kie³ - 5x, Kawa³ek kolczugi - 5x",
          tittle =  "Czas na ³owy!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto trofea, które mia³em ci dostarczyæ!",
            12,
            12,
            1,
            "Here are the trophies you wanted me to deliver!",
            12,
            1
          ],
          [
            "Jestem jeszcze potrzebny?",
            12,
            12,
            1,
            "Do you still need me?",
            12,
            2
          ],
          [
            "W takim razie, bywaj!",
            12,
            12,
            1,
            "Alright then, farewell!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ! Oto twoja nagroda.",
            12,
            12,
            1,
            "You did well! Here is your reward.",
            12,
            1
          ],
          [
            "W chwili obecnej nie, niemniej jednak, gdy bêdziesz potrzebny, zawo³am ciê.",
            12,
            12,
            1,
            "Not at the moment, but when I need you, I will call for you.",
            12,
            2
          ],
          [
            "Bywaj!",
            12,
            12,
            1,
            "Farewell!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          amount =  15,
          instance =  "ITAT_TOXICVENOM",
          type =  "item"
        },
        {
          amount =  10,
          instance =  "ITAT_BEASTARMOR",
          type =  "item"
        },
        {
          amount =  10,
          instance =  "ITAT_BUGMANDIBLES",
          type =  "item"
        },
        {
          amount =  10,
          instance =  "ITAT_GOBLINCLEAVER",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITAT_WOLFANG",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITAT_CHAINMAIL",
          type =  "item"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  15,
          instance =  "ITAT_TOXICVENOM",
          type =  "removeItem"
        },
        {
          amount =  10,
          instance =  "ITAT_BEASTARMOR",
          type =  "removeItem"
        },
        {
          amount =  10,
          instance =  "ITAT_BUGMANDIBLES",
          type =  "removeItem"
        },
        {
          amount =  10,
          instance =  "ITAT_GOBLINCLEAVER",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITAT_WOLFANG",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITAT_CHAINMAIL",
          type =  "removeItem"
        },
        {
          amount =  300,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  6000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I brought the trophies to Randalf.",
          tittle =  "Time for hunting!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em trofea Randalfowi.",
          tittle =  "Czas na ³owy!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to bring ingredients for the cook.",
    pl =  "Mam przynieœæ dla kucharki sk³adniki."
  },
  index =  "POMOC_KUCHENNA_IV",
  name =  {
    eng =  "Kitchen Aid IV",
    pl =  "Pomoc Kuchenna IV"
  },
  source =  "NPC_KUCHARKA_ERICA",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Witaj! Potrzebujesz mo¿e pomocy?",
            12,
            12,
            1,
            "Hello! Do you need any help?",
            12,
            1
          ],
          [
            "Co konkretnie mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do specifically?",
            12,
            2
          ],
          [
            "Zajmê siê tym!",
            12,
            12,
            1,
            "I will take care of it!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli jesteœ zainteresowany, to mam dla ciebie zlecenie.",
            12,
            12,
            1,
            "If you are interested, I have a task for you.",
            12,
            1
          ],
          [
            "Potrzebujê dodatkowych sk³adników, mianowicie: 5 ³ososi, 5 zup rybnych i 5 zup zio³owych.",
            12,
            12,
            1,
            "I need additional ingredients, namely: 5 Salmon, 5 Fish Soup and 5 Herbal Soup.",
            12,
            2
          ],
          [
            "Powodzenia! Bêdê czekaæ a¿ wrócisz!",
            12,
            12,
            1,
            "Good luck! I will be waiting until you return!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  20,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "POMOC_KUCHENNA_III",
          questSource =  "NPC_KUCHARKA_ERICA",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The fourth task in a row, and we are not slowing down. This time, Erica asked me to deliver her salmon, fish soup and herb soup. Deliver: Salmon - 5x, Fish Soup - 5x, Herbal Soup - 5x",
          tittle =  "Kitchen Aid IV"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Czwarte z kolei zadanie tego cyklu i nie zwalniamy tempa. Tym razem Erica poprosi³a mnie o dostarczenie jej ³ososia, zupy rybnej oraz zupy zio³owej.. Dostarcz: £osoœ - 5x, Zupa rybna - 5x, Zupa zio³owa - 5x ",
          tittle =  "Pomoc Kuchenna IV"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto sk³adniki, jakie mia³em ci dostarczyæ!",
            12,
            12,
            1,
            "Here are the ingredients I was supposed to deliver!",
            12,
            1
          ],
          [
            "Mo¿e jakaœ nagroda?",
            12,
            12,
            1,
            "Maybe a reward?",
            12,
            2
          ]
        ],
        target =  [
          [
            "Tak, to rzeczywiœcie wszystko. Bardzo dziêkujê za pomoc.",
            12,
            12,
            1,
            " Yes, these are indeed everything. Thank you very much for your help.",
            12,
            1
          ],
          [
            "Tak, proszê. To za pomoc.",
            12,
            12,
            1,
            "Yes, please. This is for your help.",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  5,
          instance =  "ITFO_FISH1",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITFO_FISHSOUP",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITFO_HERBALSOUP",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  5,
          instance =  "ITFO_FISH1",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITFO_FISHSOUP",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITFO_HERBALSOUP",
          type =  "removeItem"
        },
        {
          amount =  120,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  3000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered the ingredients to Erica.",
          tittle =  "Kitchen Aid IV"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em sk³adniki Erice.",
          tittle =  "Pomoc Kuchenna IV"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "Rinus needs help with a ritual.",
    pl =  "Rinus potrzebuje pomocy z rytua³em."
  },
  index =  "RINUS_RYTUAL",
  name =  {
    eng =  "Magic ritual!",
    pl =  "Magiczny rytua³!"
  },
  source =  "NPC_WIOSKA_MAG_RINUS",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Przyby³em w sam¹ porê. To jak, opowie mi mistrz o co chodzi teraz z tym rytua³em?",
            12,
            12,
            1,
            "I arrived just in time. So, will the master tell me what this ritual is about now?",
            12,
            1
          ],
          [
            "A co ze mn¹?",
            12,
            12,
            1,
            "And what about me?",
            12,
            2
          ],
          [
            "No nic, muszê siê tam dostaæ!",
            12,
            12,
            1,
            "Well, I need to get there!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Jak najbardziej, nadesz³a ju¿ pora na jego wykonanie. Na³adowa³em runê sk³adnikami, którymi mi dostarczy³eœ, i mogê siê tam teleportowaæ.",
            12,
            12,
            1,
            "Absolutely, it is time to perform it. I have charged the rune with the ingredients you provided me, and I can teleport there now.",
            12,
            1
          ],
          [
            "Bêdê ciê oczekiwa³ obok kamiennego krêgu. Tam wszystkiego siê dowiesz ju¿ na miejscu, a teraz ¿egnaj. Bêdê na ciebie czeka³ obok miejsca docelowego.",
            12,
            12,
            1,
            "I will be waiting for you next to the stone circle. You will learn everything there on the spot, and now farewell. I will be waiting for you next to the destination.",
            12,
            2
          ],
          [
            "Bêdê na ciebie czekaæ na miejscu.",
            12,
            12,
            1,
            "I will be waiting for you at the location",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "RINUS_RUNA(Z)",
          questSource =  "NPC_WIOSKA_MAG_RINUS",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  99,
          min =  21,
          type =  "level"
        }
      ],
      [QuestAction.SET] =  [
        {
          angle =  115,
          index =  "MAG_RINUS_QUEST",
          position =  {
            x =  "-29175",
            y =  3852,
            z =  11662
          },
          type =  "addCreature",
          world =  "V11X.ZEN"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The mage expects me near the stone circle near the old lantern. I must assist him with some ritual. It is time to finally demonstrate my knowledge and skills",
          tittle =  "Magic ritual!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Mag oczekuje mnie blisko kamiennego krêgu niedaleko starej latarni. Muszê pomóc mu z jakimœ rytua³em. Chyba pora wreszcie wykazaæ siê swoj¹ wiedz¹ i umiejêtnoœciami!",
          tittle =  "Magiczny rytua³!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  classify =  "RINUS_RYTUAL",
  description =  {
    eng =  "Rinus needs help with a ritual.",
    pl =  "Rinus potrzebuje pomocy z rytua³em."
  },
  index =  "RINUS_RYTUAL_LAST",
  name =  {
    eng =  "Magic ritual!",
    pl =  "Magiczny rytua³!"
  },
  source =  "MAG_RINUS_QUEST",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Ju¿ jestem! Co konkretnie bêdziemy robiæ?",
            12,
            12,
            1,
            "I am here! What exactly are we going to do?",
            12,
            1
          ],
          [
            "A co tym razem siê sta³o?",
            12,
            12,
            1,
            "What happened this time?",
            12,
            2
          ],
          [
            "W takim razie biorê siê do roboty!",
            12,
            12,
            1,
            "Alright, I will get to it then!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Wszystko ju¿ przygotowa³em! Bêdê odprawia³ magiczny rytua³ maj¹cy na celu wyeliminowanie wp³ywu Beliara na terenie, w którym obecnie siê znajdujemy. Tylko ¿e widzê, ¿e mamy pewien problem...",
            12,
            12,
            1,
            "Everything is prepared! I will be conducting a magical ritual aimed at eliminating Beliar influence in the area where we currently are. But I see we have a problem...",
            12,
            1
          ],
          [
            "Spogl¹daj¹c na moje materia³y jestem zmuszony wys³aæ ciê, abyœ dostarczy³ mi bry³ek. Dok³adnie potrzebujemy 25 bry³ek ¿elaza.",
            12,
            12,
            1,
            "Looking at my materials, I am forced to send you to fetch me ore nuggets. Specifically, we need 25 Nuggets of Iron Ore.",
            12,
            2
          ],
          [
            "Bez nich nie jestem w stanie przeprowadziæ rytua³u.",
            12,
            12,
            1,
            "Without them, I would not be able to perform the ritual.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "RINUS_RYTUAL",
          questSource =  "NPC_WIOSKA_MAG_RINUS",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Upon arrival, it turned out that Rinus lacks ingredients to perform the ritual. Deliver: Nugget of Iron Ore - 25x",
          tittle =  "Magic ritual!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Po dotarciu na miejsce okaza³o siê, ¿e Rinusowi brakuje sk³adników do przeprowadzenia rytua³u. Dostarcz: Bry³ka ¿elaza - 25x",
          tittle =  "Magiczny rytua³!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Mam wszystko, czego mistrz potrzebowa³!",
            12,
            12,
            1,
            "I have everything the master needed!",
            12,
            1
          ],
          [
            "Czy mo¿emy ju¿ zaczynaæ?",
            12,
            12,
            1,
            "Can we start now?",
            12,
            2
          ]
        ],
        target =  [
          [
            "Œwietnie, tego w³aœnie by³o mi trzeba...",
            12,
            12,
            1,
            "Excellent, this is exactly what I needed...",
            12,
            1
          ],
          [
            "Tak, stój uwa¿nie za mn¹ i nie zbli¿aj siê za bardzo. Si³a rytua³u mo¿e zniszczyæ ciê w mgnieniu oka. A chyba nie chcemy, aby coœ ci siê sta³o?",
            12,
            12,
            1,
            "Yes, stand closely behind me and do not get too close. The power of the ritual can destroy you in an instant. And I suppose we do not want anything to happen to you?",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  25,
          instance =  "ITMI_IRONORE",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  25,
          instance =  "ITMI_IRONORE",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Rinus has all the materials now, he is ready to perform the ritual.",
          tittle =  "Magic ritual!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Rinus ma ju¿ wszystkie materia³y, jest gotowy do przeprowadzenia rytua³u. ",
          tittle =  "Magiczny rytua³!"
        }
      }
    },
    [3] =  {
      Dialog =  {
        character =  [
          [
            "Bêdê uwa¿aæ, miejmy ju¿ to za sob¹.",
            12,
            12,
            1,
            "I will be careful. Let is just get it over with.",
            12,
            1
          ],
          [
            12,
            12,
            1,
            12,
            2
          ],
          [
            12,
            12,
            1,
            12,
            3
          ],
          [
            12,
            12,
            1,
            12,
            4
          ]
        ],
        target =  [
          [
            "W takim razie rozpoczynam rytua³. Niech Innos ma nas w swojej opiece.",
            12,
            12,
            1,
            "In that case, I am starting the ritual. May Innos watch over us.",
            12,
            1
          ],
          [
            "Innos, ignis Domine, divulgetur potestas Tua super terram hanc et illam Sanctificet!",
            12,
            "T_PRACTICEMAGIC4",
            1,
            "Innos, ignis Domine, divulgetur potestas Tua super terram hanc et illam Sanctificet!",
            12,
            2
          ],
          [
            "Benedíctio tua dirigat servos tuos et det eis virtútem ad bellandum malum!",
            12,
            "T_PRACTICEMAGIC4",
            5,
            "Benedíctio tua dirigat servos tuos et det eis virtútem ad bellandum malum!",
            12,
            3
          ],
          [
            "Circumda hanc terram praesidio Tuo, ardeat ignis Tuus et non egrediaris in saecula!",
            12,
            "T_PRACTICEMAGIC4",
            1,
            "Circumda hanc terram praesidio Tuo, ardeat ignis Tuus et non egrediaris in saecula!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Rinus performed a magical ritual.",
          tittle =  "Magic ritual!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Rinus przeprowadzi³ magiczny rytua³.",
          tittle =  "Magiczny rytua³!"
        }
      }
    },
    [4] =  {
      Dialog =  {
        character =  [
          [
            "Ju¿ po wszystkim?",
            12,
            12,
            1,
            "Is it all over?",
            12,
            1
          ],
          [
            "Czy dostanê jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I get any reward?",
            12,
            2
          ],
          [
            "A czy mo¿e mistrz pomóc mi siê dostaæ do miasta?",
            12,
            12,
            1,
            "Can the master help me get to the city?",
            12,
            3
          ],
          [
            "Bardzo dziêkujê...",
            12,
            12,
            1,
            "Thank you very much...",
            12,
            4
          ]
        ],
        target =  [
          [
            "Tak, to by by³o na tyle.",
            12,
            12,
            1,
            "Yes, that is it.",
            12,
            1
          ],
          [
            "Tak, proszê oto twoja nagroda.",
            12,
            12,
            1,
            "Yes, here is your reward.",
            12,
            2
          ],
          [
            "Pomog³eœ mi w wielu sprawach, jesteœ cz³owiekiem honorowym i s³ug¹ naszego pana Innosa. Tak, pomogê ci i poœwiadczê o twoich dokonaniach burmistrzowi.",
            12,
            12,
            1,
            "You have helped me in many matters, you are an honorable man and a servant of our lord Innos. Yes, I will help you and attest to your achievements to the mayor.",
            12,
            3
          ],
          [
            "Równie¿ dziêkujê za ca³¹ twoj¹ pomoc.",
            12,
            12,
            1,
            "You are welcome. Thank you for all your help as well.",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              3,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  300,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  5400,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "It is all done, the task is completed, Rinus will not need my help anymore.",
          tittle =  "Magic ritual!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Ju¿ po wszystkich, zadanie jest wykonane, Rinus ju¿ wiêcej nie bêdzie potrzebowaæ mojej pomocy.",
          tittle =  "Magiczny rytua³!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to bring ingredients for the cook.",
    pl =  "Mam przynieœæ dla kucharki sk³adniki."
  },
  index =  "POMOC_KUCHENNA_I",
  name =  {
    eng =  "Kitchen Aid I",
    pl =  "Pomoc Kuchenna I"
  },
  source =  "NPC_KUCHARKA_ERICA",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Witaj! Potrzebujesz mo¿e pomocy?",
            12,
            12,
            1,
            "Hello! Do you need any help?",
            12,
            1
          ],
          [
            "Co konkretnie mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do specifically?",
            12,
            2
          ],
          [
            "Zajmê siê tym!",
            12,
            12,
            1,
            "I will take care of it!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli jesteœ zainteresowany, to mam dla ciebie zlecenie.",
            12,
            12,
            1,
            "If you are interested, I have a task for you.",
            12,
            1
          ],
          [
            "Potrzebujê dodatkowych sk³adników, mianowicie: 15 surowego miêsa.",
            12,
            12,
            1,
            "I need additional ingredients, namely: 15 Raw meat.",
            12,
            2
          ],
          [
            "Powodzenia! Bêdê czekaæ a¿ wrócisz!",
            12,
            12,
            1,
            "Good luck! I will be waiting until you return!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  5,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The cook assigned me to acquire food ingredients for the tavern.I have to deliver the ingredients in specified quantities! Deliver: Raw meat - 15x",
          tittle =  "Kitchen Aid I"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Kucharka zleci³a mi zdobycie sk³adników spo¿ywczych dla knajpy. Mam dostarczyæ sk³adniki w okreœlonych iloœciach! Dostarcz: Surowe miêso - 15x",
          tittle =  "Pomoc Kuchenna I"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto sk³adniki, jakie mia³em ci dostarczyæ!",
            12,
            12,
            1,
            "Here are the ingredients I was supposed to deliver!",
            12,
            1
          ],
          [
            "Mo¿e jakaœ nagroda?",
            12,
            12,
            1,
            "Maybe a reward?",
            12,
            2
          ]
        ],
        target =  [
          [
            "Tak, to rzeczywiœcie wszystko. Bardzo dziêkujê za pomoc.",
            12,
            12,
            1,
            " Yes, these are indeed everything. Thank you very much for your help.",
            12,
            1
          ],
          [
            "Tak, proszê. To za pomoc.",
            12,
            12,
            1,
            "Yes, please. This is for your help.",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          amount =  15,
          instance =  "ITFOMUTTONRAW",
          type =  "item"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  15,
          instance =  "ITFOMUTTONRAW",
          type =  "removeItem"
        },
        {
          amount =  50,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  400,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered the ingredients to Erica.",
          tittle =  "Kitchen Aid I"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em sk³adniki Erice.",
          tittle =  "Pomoc Kuchenna I"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "The mayor wants to retrieve the casket.",
    pl =  "Burmistrz chce odzyskaæ szkatu³kê."
  },
  index =  "BURMISTRZ_SZKATULKA",
  name =  {
    eng =  "Jewelry box!",
    pl =  "Szkatu³ka z klejnotami!"
  },
  source =  "NPC_WIOSKA_BURMISTRZ_RODRIEGER2",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Wzywa³ mnie pan do siebie?",
            12,
            12,
            1,
            "You summoned me, sir?",
            12,
            1
          ],
          [
            "Ma pan jakieœ wskazówki co do pope³nionego przestêpstwa?",
            12,
            12,
            1,
            "Do you have any clues about the crime?",
            12,
            2
          ],
          [
            "Co zrobiæ ze z³odziejem?",
            12,
            12,
            1,
            "What should I do with the thief?",
            12,
            3
          ],
          [
            "W takim razie ruszam w drogê.",
            12,
            12,
            1,
            "In that case, I will set out on the journey.",
            12,
            4
          ]
        ],
        target =  [
          [
            "Zgadza siê, ch³opcze. Trzy dni temu dosz³o do z³odziejstwa, zaginê³a moja pami¹tka rodzinna jeszcze z czasów wojny z orkami. Ktoœ dopuœci³ siê kradzie¿y, musisz siê dowiedzieæ, kto ukrad³ moj¹ szkatu³kê!",
            12,
            12,
            1,
            "That is correct, lad. Three days ago, a theft occurred, my family heirloom from the times of the war with orcs has gone missing. Someone committed the theft. You must find out who took my casket!",
            12,
            1
          ],
          [
            "Ma pan jakieœ wskazówki co do pope³nionego przestêpstwa? Burmistrz: Niestety, nie wiem, jednak¿e dopuœci³ siê tego ktoœ mieszkaj¹cy tutaj we wiosce. Jest to bardzo drogi przedmiot, sprawdzi³bym u handlarzy, to taki pierwszy trop.",
            12,
            12,
            1,
            "Unfortunately, I do not, but someone living here in the village must be responsible. It is a very valuable item. I had check with the merchants first, that is your initial lead.",
            12,
            2
          ],
          [
            "Nic, masz tylko odzyskaæ skradziony przedmiot, z³odziejem zajmê siê osobiœcie.",
            12,
            12,
            1,
            "Nothing, your task is only to recover the stolen item. I will personally deal with the thief.",
            12,
            3
          ],
          [
            "Przynieœ mi moj¹ szkatu³kê.",
            12,
            12,
            1,
            "Bring me my casket back",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "SEDZIA_SZKATULKA2",
          questSource =  "NPC_WIOSKA_HANDLARZ",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  99,
          min =  3,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The mayor family jewelry box was stolen from his own residence. But it was me who did it! Damn,  I have gotten myself into a mess, but I have to recover it. I got rid of the casket at the merchant. I need to pay him a visit!",
          tittle =  "Jewelry box!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Burmistrzowi ktoœ podwêdzi³ jego rodzinn¹ szkatu³kê z klejnotami w jego w³asnej rezydencji. Ale to przecie¿ ja zrobi³em! Cholera, wpl¹ta³em siê w niez³e bagno, nie mniej jednak muszê j¹ odzyskaæ. Szkatu³ki pozby³em siê u handlarza, muszê do niego zajrzeæ!",
          tittle =  "Szkatu³ka z klejnotami"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Proszê, oto pañska szkatu³ka!",
            12,
            12,
            1,
            "Please, here is your casket!",
            12,
            1
          ],
          [
            "Dziêkujê za hojnoœæ.",
            12,
            12,
            1,
            "Thank you for your generosity.",
            12,
            2
          ]
        ],
        target =  [
          [
            "Bardzo dobrze siê spisa³eœ, trzymaj to twoja nagroda. #Wrêcza ciê¿ki mieszek ze z³otem#",
            12,
            12,
            1,
            "You have done very well, keep this it is your reward. #He hands you a heavy pouch of gold#",
            12,
            1
          ],
          [
            "Gdy bêdê ciê potrzebowa³, wezwê ciê za poœrednictwem wartowników.",
            12,
            12,
            1,
            "When I need you, I will summon you through the sentinels.",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "BURMISTRZ_SZKATULKA",
          questSource =  "NPC_WIOSKA_HANDLARZ",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST4",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST4",
          type =  "removeItem"
        },
        {
          amount =  150,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  300,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I brought the casket back to the mayor, but it cost me a bit.",
          tittle =  "Jewelry box!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Odnios³em burmistrzowi szkatu³kê, jednak trochê mnie to kosztowa³o.",
          tittle =  "Szkatu³ka z klejnotami!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "Rinus needs ingredients for the rune.",
    pl =  "Rinus potrzebuje sk³adników na runê."
  },
  index =  "RINUS_RUNA(Z)",
  name =  {
    eng =  "Ingredients for the rune!",
    pl =  "Sk³adniki na runê!"
  },
  source =  "NPC_WIOSKA_MAG_RINUS",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Wzywa³eœ mnie, magu?",
            12,
            12,
            1,
            "You summoned me, mage?",
            12,
            1
          ],
          [
            "Mogê pomóc! Co konkretnie potrzeba?",
            12,
            12,
            1,
            "I can help! What exactly is needed?",
            12,
            2
          ],
          [
            "Sk¹d mam to wszystko pozyskaæ?",
            12,
            12,
            1,
            "Where do I get all of this?",
            12,
            3
          ],
          [
            "Tak w³aœnie zrobiê. Gdy bêdê mia³ wszystko, poinformujê natychmiast.",
            12,
            12,
            1,
            "That is exactly what I will do. I will inform you as soon as I have everything.",
            12,
            4
          ]
        ],
        target =  [
          [
            "Z pism dowiedzia³em siê, ¿e mo¿na stworzyæ runê teleportacji, która pozwoli na szybsze poruszanie siê po naszej wyspie. Potrzebujê odpowiednich sk³adników.",
            12,
            12,
            1,
            "From the scrolls, I learned that we can create a teleportation rune, which will allow for faster movement around our island. I need the right ingredients.",
            12,
            1
          ],
          [
            "Bêdê potrzebowaæ: 30 siarki i 15 bry³ek ¿elaza",
            12,
            12,
            1,
            "I will need: 30 Sulfur and 15 Nuggets of Iron Ore",
            12,
            2
          ],
          [
            "Gdybym wiedzia³, sam ju¿ dawno bym to sobie za³atwi³. Bry³ki najprawdopodobniej z kopalni, a resztê popytaj u handlarzy.",
            12,
            12,
            1,
            "If I knew, I would have taken care of it myself long ago. Most likely, the nuggets can be obtained from the mine, and the rest, inquire with the traders.",
            12,
            3
          ],
          [
            "Bywaj, zdrowy!",
            12,
            12,
            1,
            "Farewell, stay healthy!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "RINUS_BLOGO",
          questSource =  "NPC_WIOSKA_MAG_RINUS",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  99,
          min =  7,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I need to acquire items so that the mage can create a teleportation rune. This rune is supposed to have special properties. Perhaps the mage will share with me some knowledge about how it works. Deliver: Sulfur - 30x, Nugget of Iron Ore - 15x",
          tittle =  "Ingredients for the rune!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Mam pozyskaæ przedmioty, aby mag móg³ stworzyæ runê teleportacyjn¹. Runa ta ma posiadaæ specjalne w³aœciwoœci. Byæ mo¿e mag podzieli siê ze mn¹ wiedz¹ na temat jej dzia³ania. Dostarcz: Siarka - 30x Bry³ka ¿elaza - 15x",
          tittle =  "Sk³adniki na runê!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Mam wszystkie sk³adniki!",
            12,
            12,
            1,
            "I have all the ingredients!",
            12,
            1
          ],
          [
            "Mo¿e jakaœ nagroda?",
            12,
            12,
            1,
            "Perhaps a reward?",
            12,
            2
          ]
        ],
        target =  [
          [
            "Rzeczywiœcie jest tutaj wszystko, czego potrzebowa³em! Dobrze siê spisa³eœ.",
            12,
            12,
            1,
            "Indeed, everything I needed is here! You did well.",
            12,
            1
          ],
          [
            "A tak, proszê. Przyjmij to jako swoj¹ nagrodê.",
            12,
            12,
            1,
            "Ah yes, here you go. Take this as your reward.",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  30,
          instance =  "ITMI_SULFUR",
          type =  "item"
        },
        {
          amount =  15,
          instance =  "ITMI_IRONORE",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  30,
          instance =  "ITMI_SULFUR",
          type =  "removeItem"
        },
        {
          amount =  15,
          instance =  "ITMI_IRONORE",
          type =  "removeItem"
        },
        {
          amount =  3,
          instance =  "ITPO_EXTRAVITALITY",
          type =  "giveItem"
        },
        {
          amount =  400,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered all the ingredients to Rinus.",
          tittle =  "Ingredients for the rune!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Dostarczy³em wszystkie sk³adniki Rinusowi.",
          tittle =  "Sk³adniki na runê!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  classify =  "SEDZIA_KURIER",
  description =  {
    eng =  "I have to find the courier.",
    pl =  "Mam odnaleŸæ kuriera."
  },
  index =  "SEDZIA_KURIER_KURIER",
  name =  {
    eng =  "Courier from the city!",
    pl =  "Kurier z miasta!"
  },
  source =  "NPC_WIOSKA_KURIER",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Tutaj jesteœ, szuka³em ciê!",
            12,
            12,
            1,
            "There you are, I have been looking for you!",
            12,
            1
          ],
          [
            "Co siê sta³o?",
            12,
            12,
            1,
            "What happened?",
            12,
            2
          ]
        ],
        target =  [
          [
            "Nareszcie ktoœ! Jestem ranny, potrzebujê twojej pomocy!",
            12,
            12,
            1,
            "Finally, someone! I am injured, I need your help!",
            12,
            1
          ],
          [
            "Napadli mnie bandyci! Potrzebujê esencji leczniczej, aby zredukowaæ krwawienie. Masz coœ takiego przy sobie?",
            12,
            12,
            1,
            "Bandits attacked me! I need a healing essence to stop the bleeding. Do you have anything like that with you?",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "SEDZIA_KURIER",
          questSource =  "NPC_WIOSKA_SEDZIABALTHASAR",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I found the courier. He was attacked by bandits. I need to find a healing esssence elixir for him.",
          tittle =  "Courier from the city!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Znalaz³em kuriera. Zosta³ zaatakowany przez bandytów. Muszê znaleŸæ dla niego esencjê lecznicz¹.",
          tittle =  "Kurier z miasta!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Tak, proszê o to. Potrzebny ci eliksir.",
            12,
            12,
            1,
            "Yes, here you go. You need this elixir.",
            12,
            1
          ],
          [
            "Sêdzia z wioski. Masz podobno dla niego jakieœ wa¿ne dokumenty, czy¿ nie?",
            12,
            12,
            1,
            "The judge from the village. You supposedly have some important documents for him, right?",
            12,
            2
          ],
          [
            "Mo¿e dostarczê je za ciebie? W tym stanie lepiej abyœ wróci³ do miasta.",
            12,
            12,
            1,
            "Maybe I can deliver them for you? In your condition, it is better if you return to the city.",
            12,
            3
          ]
        ],
        target =  [
          [
            "Dziêki, o wiele lepiej. Kto ciê przys³a³?",
            12,
            12,
            1,
            "Thanks, much better now. Who sent you?",
            12,
            1
          ],
          [
            "Zgadza siê, musz¹ one pilnie trafiæ do r¹k w³asnych.",
            12,
            12,
            1,
            "That is correct. They need to reach him urgently.",
            12,
            2
          ],
          [
            "Masz racjê, weŸ te dokumenty, tylko ich nie otwieraj!",
            12,
            12,
            1,
            "You are right, take these documents, just do not open them!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  1,
          instance =  "ITPO_HEALTH_01",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1,
          instance =  "ITPO_HEALTH_01",
          type =  "removeItem"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST16",
          type =  "giveItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I gave the courier the elixir, but he is too weak to reach the judge. He gave me a letter to deliver to the judge.",
          tittle =  "Courier from the city!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Da³em kurierowi eliksir, jednak jest zbyt s³aby aby dojœæ do sêdziego, dosta³em od niego list aby przekazaæ go sêdziemu.",
          tittle =  "Kurier z miasta!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to find the courier.",
    pl =  "Mam odnaleŸæ kuriera."
  },
  index =  "SEDZIA_KURIER(ZAPAS)",
  name =  {
    eng =  "Courier from the city!",
    pl =  "Kurier z miasta!"
  },
  source =  "NPC_WIOSKA_KURIER2",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Tutaj jesteœ, szuka³em ciê!",
            12,
            12,
            1,
            "There you are, I have been looking for you!",
            12,
            1
          ],
          [
            "Co siê sta³o?",
            12,
            12,
            1,
            "What happened?",
            12,
            2
          ]
        ],
        target =  [
          [
            "Nareszcie ktoœ! Jestem ranny, potrzebujê twojej pomocy!",
            12,
            12,
            1,
            "Finally, someone! I am injured, I need your help!",
            12,
            1
          ],
          [
            "Napadli mnie bandyci! Potrzebujê silnego eliksiru, aby zredukowaæ krwawienie. Masz coœ takiego przy sobie?",
            12,
            12,
            1,
            "Bandits attacked me! I need a strong elixir to stop the bleeding. Do you have anything like that with you?",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "SEDZIA_KURIER",
          questSource =  "NPC_WIOSKA_SEDZIABALTHASAR",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I found the courier. He was attacked by bandits. I need to find a strong healing elixir for him.",
          tittle =  "Courier from the city!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Znalaz³em kuriera. Zosta³ zaatakowany przez bandytów. Muszê znaleŸæ dla niego silny eliksir leczniczy.",
          tittle =  "Kurier z miasta!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Tak, proszê o to. Potrzebny ci eliksir. #Podaje go kurierowi#",
            12,
            12,
            1,
            "Yes, here you go. You need this elixir. #Hands it to the courier#",
            12,
            1
          ],
          [
            "Sêdzia z wioski. Masz podobno dla niego jakieœ wa¿ne dokumenty, czy¿ nie?",
            12,
            12,
            1,
            "The judge from the village. You supposedly have some important documents for him, right?",
            12,
            2
          ],
          [
            "Mo¿e dostarczê je za ciebie? W tym stanie lepiej abyœ wróci³ do miasta.",
            12,
            12,
            1,
            "Maybe I can deliver them for you? In your condition, it is better if you return to the city.",
            12,
            3
          ]
        ],
        target =  [
          [
            "Dziêki, o wiele lepiej. Kto ciê przys³a³?",
            12,
            12,
            1,
            "Thanks, much better now. Who sent you?",
            12,
            1
          ],
          [
            "Zgadza siê, musz¹ one pilnie trafiæ do r¹k w³asnych.",
            12,
            12,
            1,
            "That is correct. They need to reach him urgently.",
            12,
            2
          ],
          [
            "Masz racjê, weŸ te dokumenty, tylko ich nie otwieraj!",
            12,
            12,
            1,
            "You are right, take these documents, just do not open them!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  1,
          instance =  "ITPO_HEALTH_03",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1,
          instance =  "ITPO_HEALTH_03",
          type =  "removeItem"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST16",
          type =  "giveItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I gave the courier the elixir, but he is too weak to reach the judge. He gave me a letter to deliver to the judge.",
          tittle =  "Courier from the city!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Da³em kurierowi eliksir, jednak jest zbyt s³aby aby dojœæ do sêdziego, dosta³em od niego list aby przekazaæ go sêdziemu.",
          tittle =  "Kurier z miasta!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "Julian assigned me to kill monsters.",
    pl =  "Julian zleci³ mi zabicie potworów."
  },
  index =  "JULIAN_MODLISZKI",
  name =  {
    eng =  "A visit to the forest again!",
    pl =  "Ponowna wizyta w lesie!"
  },
  source =  "NPC_WIOSKA_WARTOWNIK_JULIAN",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, do you have a task for me?",
            12,
            1
          ],
          [
            "Co trzeba zrobiæ?",
            12,
            12,
            1,
            "What needs to be done?",
            12,
            2
          ],
          [
            "A o kogo konkretnie ci chodzi?",
            12,
            12,
            1,
            "Who exactly are you talking about?",
            12,
            3
          ],
          [
            "Tak zrobiê, bywaj!",
            12,
            12,
            1,
            " I will do that, farewell!",
            12,
            4
          ]
        ],
        target =  [
          [
            "Z poprzednim sobie poradzi³eœ, wiêc mam dla ciebie pracê.",
            12,
            12,
            1,
            "You managed the previous one, so I have a job for you.",
            12,
            1
          ],
          [
            "Trzeba zlikwidowaæ potwory, które kr¹¿¹ blisko naszej wioski.",
            12,
            12,
            1,
            "We need to eliminate the monsters that roam near our village.",
            12,
            2
          ],
          [
            "Trzeba zabiæ: 50 K¹saczy, Leœnych goblinów i Goblinów wojaków oraz jedn¹ Nocn¹ bestiê.",
            12,
            12,
            1,
            "Need to kill: 50 Orcbitter, Forest Goblin and Goblin Soldier and one Night Beast.",
            12,
            3
          ],
          [
            "Bywaj!",
            12,
            12,
            1,
            "Farewell!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  21,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "JULIAN_ZEBACZE",
          questSource =  "NPC_WIOSKA_WARTOWNIK_JULIAN",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          action =  "killed",
          index =  "ORCBITER_00",
          type =  "insertCondition",
          value =  50
        },
        {
          action =  "killed",
          index =  "GOBBO_02",
          type =  "insertCondition",
          value =  50
        },
        {
          action =  "killed",
          index =  "GOBBO_30",
          type =  "insertCondition",
          value =  50
        },
        {
          action =  "killed",
          index =  "DEMON_BUG_00",
          type =  "insertCondition",
          value =  1
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The time has come to deal with more goblins who are attacking our deliveries. Their numbers have suddenly increased, which could result in their colony appearing on the island. We need to get rid of them before they multiply too much. We need to eliminate Biters, Night Beasts, Forest Goblins, and Goblin Soldiers.",
          tittle =  "A visit to the forest again!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Przysz³a pora na zajêcie siê kolejnymi goblinami, którzy napadaj¹ na nasze dostawy. Ich liczebnoœæ nagle wzros³a, co mo¿e skutkowaæ pojawieniem siê ich kolonii na wyspie. Nale¿y siê ich pozbyæ, zanim namno¿y siê ich za du¿o. Nale¿y pozbyæ siê k¹saczy, nocnych bestii, leœnych goblinów oraz goblinów wojaków.",
          tittle =  "Ponowna wizyta w lesie!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Zagro¿enie zosta³o za¿egnane!",
            12,
            12,
            1,
            "The threat has been eliminated!",
            12,
            1
          ],
          [
            "Mo¿e jakaœ materialna nagroda?",
            12,
            12,
            1,
            "Maybe some material reward?",
            12,
            2
          ],
          [
            "Gdy bêdê potrzebny, wiesz gdzie mnie znaleŸæ.",
            12,
            12,
            1,
            "When I am needed, you know where to find me.",
            12,
            3
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ.",
            12,
            12,
            1,
            "You did well.",
            12,
            1
          ],
          [
            "Oto twoje z³oto.",
            12,
            12,
            1,
            "Here is your gold.",
            12,
            2
          ],
          [
            "Tak, jeszcze siê spotkamy.",
            12,
            12,
            1,
            "Yes, we will meet again.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          action =  "killed",
          index =  "ORCBITER_00",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "GOBBO_02",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "GOBBO_30",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "DEMON_BUG_00",
          type =  "condition"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  300,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  9000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Julian was pleased with my efforts.",
          tittle =  "A visit to the forest again!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Julian by³ zadowolony z moich starañ.",
          tittle =  "Ponowna wizyta w lesie!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "Zulfur has tasked me with killing a demon.",
    pl =  "Zulfur zleci³ mi zabicie demona."
  },
  index =  "ATREUS_ZGUBA",
  name =  {
    eng =  "Defeat Myrkholos!",
    pl =  "Zguba Myrkholos!"
  },
  source =  "NPC_WIOSKA_ZULFUR",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Mam dziwne odczucie, ¿e coœ niedobrego zaraz ma siê staæ w obrêbie wyspy.",
            12,
            12,
            1,
            "I have a strange feeling that something bad is about to happen on the island.",
            12,
            1
          ],
          [
            "A czym konkretnie i kiedy?",
            12,
            12,
            1,
            "What exactly and when?",
            12,
            2
          ],
          [
            "SMOKI! BY£Y TUTAJ...",
            12,
            12,
            1,
            "DRAGONS! THEY WERE HERE...",
            12,
            3
          ],
          [
            "Co mo¿emy zrobiæ, aby temu zapobiec?",
            12,
            12,
            1,
            "What can we do to prevent this?",
            12,
            4
          ],
          [
            "Ale przecie¿ mnie do niego teraz nie dopuszcz¹!",
            12,
            12,
            1,
            "But they will not let me in right now!",
            12,
            5
          ],
          [
            "Dobra, to co robimy z tym demonem? Mam go zabiæ?",
            12,
            12,
            1,
            "Alright, so what do we do about this demon? Do I kill it?",
            12,
            6
          ],
          [
            "A gdzie on siê znajduje?",
            12,
            12,
            1,
            "Where is it located?",
            12,
            7
          ]
        ],
        target =  [
          [
            "To prawda, te¿ to odczu³em. NajwyraŸniej bêdziemy musieli siê tym zaj¹æ.",
            12,
            12,
            1,
            "That is true, I have sensed it too. It seems we will have to deal with it.",
            12,
            1
          ],
          [
            "Staro¿ytny demon, który niegdyœ s³u¿y³ smokom, przebudzi³ siê i planuje zniszczyæ ca³¹ wyspê.",
            12,
            12,
            1,
            "An ancient demon, once serving the dragons, has awakened and is planning to destroy the entire island.",
            12,
            2
          ],
          [
            "Oczywiœcie, ¿e tak. Nie zdziwi³bym siê nawet, gdyby istnia³y do tej pory.",
            12,
            12,
            1,
            "Indeed they were. I would not be surprised if they still existed.",
            12,
            3
          ],
          [
            "W tym celu musisz dostaæ siê do miasta i poinformowaæ odpowiednie organy.",
            12,
            12,
            1,
            "You need to get to the city and inform the authorities.",
            12,
            4
          ],
          [
            "Teraz nie, ale gdy uzyskasz poparcie wszystkich wp³ywowych ludzi, na pewno ciê wpuszcz¹.",
            12,
            12,
            1,
            "Not now, but once you gain the support of all influential people, they will surely let you in.",
            12,
            5
          ],
          [
            "Nie ma innego wyjœcia, to jedyne s³uszne rozwi¹zanie.",
            12,
            12,
            1,
            "There is no other way, it is the only right solution.",
            12,
            6
          ],
          [
            "Czujê jego obecnoœæ tutaj, na wyspie niedaleko wioski. Rozejrzyj siê, a znajdziesz to, czego szukasz.",
            12,
            12,
            1,
            " sense its presence here, on the island, near the village. Look around, and you will find what you are looking for.",
            12,
            7
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "ATREUS_OPOWIADANIE",
          questSource =  "NPC_WIOSKA_ZULFUR",
          steps =  [
            [
              3,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  99,
          min =  22,
          type =  "level"
        }
      ],
      [QuestAction.SET] =  [
        {
          angle =  248,
          index =  "ARCYDEMON_00",
          position =  {
            x =  7492,
            y =  4476,
            z =  15687
          },
          type =  "addCreature",
          world =  "V11X.ZEN"
        },
        {
          action =  "killed",
          index =  "ARCYDEMON_00",
          type =  "insertCondition",
          value =  1
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "In this task, I am to vanquish an ancient demon born from the evil that has been manifesting more prominently on the island lately. The first guard informed me that the demon should be close to the village, as it prepares to attack its inhabitants. I must find it as quickly as possible before it is too late. I will head straight past the village, through the mayor hut. There is a certainty that our evil has hidden somewhere there!",
          tittle =  "Defeat Myrkholos!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "W tym zadaniu mam zg³adziæ staro¿ytnego demona, który zrodzi³ siê ze z³a, które od pewnego czasu pojawia siê w wiêkszym stadium na wyspie. Pierwszy stra¿nik poinformowa³ mnie, ¿e demon powinien znajdowaæ siê blisko wioski, gdy¿ szykuje siê do ataku na ich mieszkañców. Muszê odszukaæ go jak najszybciej, zanim bêdzie za póŸno. Udam siê czym prêdzej za wioskê przez chatê burmistrza. Istnieje bowiem pewnoœæ, ¿e gdzieœ tam ukry³o siê nasze z³o!",
          tittle =  "Zguba Myrkholos!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Uda³o mi siê, wyspa jest uratowana!",
            12,
            12,
            1,
            "I did it, the island is saved!",
            12,
            1
          ],
          [
            "Ca³y czas dowiadujê siê coraz to nowych rzeczy.",
            12,
            12,
            1,
            "I keep learning new things all the time.",
            12,
            2
          ],
          [
            "Co mam teraz robiæ?",
            12,
            12,
            1,
            "What should I do now?",
            12,
            3
          ]
        ],
        target =  [
          [
            "Jeden problem z g³owy. Wiedz tylko, ¿e nie ka¿dy s³uga Beliara jest z³y.",
            12,
            12,
            1,
            "One problem down. Just know that not every servant of Beliar is evil.",
            12,
            1
          ],
          [
            "I bardzo dobrze, jednak teraz to wszystko z mojej strony.",
            12,
            12,
            1,
            "And that is very good, but for now, I am done.",
            12,
            2
          ],
          [
            "To, co robi³eœ do tej pory. Gdy bêdê mia³ nowe informacje, z pewnoœci¹ ciê powiadomiê.",
            12,
            12,
            1,
            "Keep doing what you have been doing so far. When I have new information, I will definitely let you know.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          action =  "killed",
          index =  "ARCYDEMON_00",
          type =  "condition"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  4000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I killed the demon that was threatening the village. Everything should be fine now.",
          tittle =  "Defeat Myrkholos!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zabi³em demona, który zagra¿a³ wiosce. Teraz wszystko powinno byæ ju¿ w porz¹dku.",
          tittle =  "Zguba Myrkholos!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to collect a herbs.",
    pl =  "Mam zebraæ zio³a."
  },
  index =  "ZBIERANIE_V",
  name =  {
    eng =  "Collecting V",
    pl =  "Zbieranie V"
  },
  source =  "NPC_WIOSKA_ZIELARKA",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, mogê ci jakoœ pomóc?",
            12,
            12,
            1,
            "Hey, can I help you with something?",
            12,
            1
          ],
          [
            "Jaki to eksperyment?",
            12,
            12,
            1,
            "What kind of experiment?",
            12,
            2
          ],
          [
            "O jakie zio³a chodzi konkretnie?",
            12,
            12,
            1,
            "Which herbs do you need specifically?",
            12,
            3
          ],
          [
            "Zabieram siê do pracy.",
            12,
            12,
            1,
            " I am on it.",
            12,
            4
          ]
        ],
        target =  [
          [
            "Czemu nie! Mo¿esz pomóc mi przy eksperymencie.",
            12,
            12,
            1,
            "Why not! You can assist me with an experiment.",
            12,
            1
          ],
          [
            "To nic takiego, po prostu potrzebujê odpowiednich zió³ do swojej pracy.",
            12,
            12,
            1,
            "It is nothing special, I just need the right herbs for my work.",
            12,
            2
          ],
          [
            "Potrzebuje: 15 Roœlin leczniczych, Sefarisów, Polnych i Leœnych jagody oraz Rdestów polnych.",
            12,
            12,
            1,
            "I need: 30 Healing Plants, Seraphis, Woodland and Meadow Berry, Meadow Knotweed.",
            12,
            3
          ],
          [
            "Ruszaj.",
            12,
            12,
            1,
            "Go for it.",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  23,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "ZBIERANIE_IV",
          questSource =  "NPC_WIOSKA_ZIELARKA",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "This is the penultimate task of this cycle. We are getting closer to achieving Vanessa intended research outcome. The assignment, as usual, is larger, but let focus on finding what she needs from us. I need to deliver to her healing plant, seraphis, woodland and meadow berries, and meadow knotweed. Deliver: Healing Plant - 15x, Seraphis - 15x, Woodland Berry - 15x, Meadow Berry - 15x, Meadow Knotweed - 15x",
          tittle =  "Collecting V"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "To ju¿ przedostatnie zadanie z tego cyklu. Jesteœmy coraz bli¿ej uzyskania zamierzonego efektu w badaniach Vanessy. Zlecenie, jak zwykle, jest wiêksze, ale skupmy siê na odnalezieniu tego, czego od nas potrzebuje. Mam dostarczyæ jej roœliny leczniczej, serafisu, leœnej jak i polnej jagody oraz rdestu polnego. Dostarcz: Roœlina lecznicza - 15x, Sefaris - 15x, Leœna jagoda - 15x, Polna jagoda - 15x, Rdest polny - 15x",
          tittle =  "Zbieranie V"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto wszystko, co mia³em ci przynieœæ!",
            12,
            12,
            1,
            "Here is everything I had to bring you!",
            12,
            1
          ],
          [
            "Jakaœ nagroda za mój trud?",
            12,
            12,
            1,
            "Any reward for my effort?",
            12,
            2
          ],
          [
            "Dziêki!",
            12,
            12,
            1,
            "Thanks!",
            12,
            3
          ]
        ],
        target =  [
          [
            "To wszystko, rzeczywiœcie. Bardzo ci dziêkujê.",
            12,
            12,
            1,
            "That is it indeed. Thank you very much.",
            12,
            1
          ],
          [
            "Ah, tak. Proszê, oto twoja nagroda.",
            12,
            12,
            1,
            "Ah, yes. Here are your reward.",
            12,
            2
          ],
          [
            "Zajrzyj do mnie jeszcze.",
            12,
            12,
            1,
            "Take another look at me.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          amount =  15,
          instance =  "ITHERB_ROSLINAL",
          type =  "item"
        },
        {
          mode =  "NPC",
          questIndex =  "ZBIERANIE_V",
          questSource =  "NPC_WIOSKA_ZIELARKA",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  15,
          instance =  "ITHERB_SERAFIS",
          type =  "item"
        },
        {
          amount =  15,
          instance =  "ITHERB_JAGODAL",
          type =  "item"
        },
        {
          amount =  15,
          instance =  "ITHERB_JADODAP",
          type =  "item"
        },
        {
          amount =  15,
          instance =  "ITHERB_RDEST",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  15,
          instance =  "ITHERB_ROSLINAL",
          type =  "removeItem"
        },
        {
          amount =  15,
          instance =  "ITHERB_SERAFIS",
          type =  "removeItem"
        },
        {
          amount =  15,
          instance =  "ITHERB_JAGODAL",
          type =  "removeItem"
        },
        {
          amount =  15,
          instance =  "ITHERB_JADODAP",
          type =  "removeItem"
        },
        {
          amount =  15,
          instance =  "ITHERB_RDEST",
          type =  "removeItem"
        },
        {
          amount =  250,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  4750,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Delivered the plants to Vanessa.",
          tittle =  "Collecting V"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em roœliny Vanessie.",
          tittle =  "Zbieranie V"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "Julian assigned me to kill monsters.",
    pl =  "Julian zleci³ mi zabicie potworów."
  },
  index =  "JULIAN_WOJOWNICY",
  name =  {
    eng =  "Orc beasts!",
    pl =  "Bestie orków!"
  },
  source =  "NPC_WIOSKA_WARTOWNIK_JULIAN",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, do you have a task for me?",
            12,
            1
          ],
          [
            "Co trzeba zrobiæ?",
            12,
            12,
            1,
            "What needs to be done?",
            12,
            2
          ],
          [
            "A o kogo konkretnie ci chodzi?",
            12,
            12,
            1,
            "Who exactly are you talking about?",
            12,
            3
          ],
          [
            "Tak zrobiê, bywaj!",
            12,
            12,
            1,
            " I will do that, farewell!",
            12,
            4
          ]
        ],
        target =  [
          [
            "Z poprzednim sobie poradzi³eœ, wiêc mam dla ciebie pracê.",
            12,
            12,
            1,
            "You managed the previous one, so I have a job for you.",
            12,
            1
          ],
          [
            "Trzeba zlikwidowaæ potwory, które kr¹¿¹ blisko naszej wioski.",
            12,
            12,
            1,
            "We need to eliminate the monsters that roam near our village.",
            12,
            2
          ],
          [
            "Trzeba zabiæ: 50 Brzytwiaków, Pó³wargów, Wargów i Niebieskich topieleców oraz dwa Zgni³e k¹sacze.",
            12,
            12,
            1,
            "Need to kill: 50 Razor, Half warg, Warg and Blue Lurker and two Rotten Biter.",
            12,
            3
          ],
          [
            "Bywaj!",
            12,
            12,
            1,
            "Farewell!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  24,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "JULIAN_MODLISZKI",
          questSource =  "NPC_WIOSKA_WARTOWNIK_JULIAN",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          action =  "killed",
          index =  "RAZOR_00",
          type =  "insertCondition",
          value =  50
        },
        {
          action =  "killed",
          index =  "WOLF_07",
          type =  "insertCondition",
          value =  50
        },
        {
          action =  "killed",
          index =  "WARG_00",
          type =  "insertCondition",
          value =  50
        },
        {
          action =  "killed",
          index =  "LURKER_05",
          type =  "insertCondition",
          value =  50
        },
        {
          action =  "killed",
          index =  "POSSESEDBITER_00",
          type =  "insertCondition",
          value =  2
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The appearance of wargs on our island? That is a very bad sign... The presence of wargs only means one thing: orcs, and more orcs. If we have to deal with orcs, we will lose a lot. I need to eliminate them as soon as possible before hordes reach us. My list is more extensive this time, and I need to get rid of Rotten Biters, Blue Lurkers, Razors, Half Wargs, and Wargs.",
          tittle =  "Orc beasts!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Wartownik Julian otrzyWargi na naszej wyspie? To bardzo z³y znak... Pojawienie siê wargów oznacza tylko jedno: orkowie, i jeszcze raz orkowie. Je¿eli bêdziemy mieæ do czynienia z orkami, bardzo wiele stracimy. Muszê je jak najszybciej wyeliminowaæ, zanim dotr¹ do nas hordy. Moja lista jest obszerniejsza, a pozbyæ siê mam zgni³ych k¹saczy, niebieskich topielców, brzytwiaków, pó³-wargów oraz wargów.",
          tittle =  "Bestie orków!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Zagro¿enie zosta³o za¿egnane!",
            12,
            12,
            1,
            "The threat has been eliminated!",
            12,
            1
          ],
          [
            "Mo¿e jakaœ materialna nagroda?",
            12,
            12,
            1,
            "Maybe some material reward?",
            12,
            2
          ],
          [
            "Gdy bêdê potrzebny, wiesz gdzie mnie znaleŸæ.",
            12,
            12,
            1,
            "When I am needed, you know where to find me.",
            12,
            3
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ.",
            12,
            12,
            1,
            "You did well.",
            12,
            1
          ],
          [
            "Oto twoje z³oto.",
            12,
            12,
            1,
            "Here is your gold.",
            12,
            2
          ],
          [
            "Tak, jeszcze siê spotkamy.",
            12,
            12,
            1,
            "Yes, we will meet again.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          action =  "killed",
          index =  "RAZOR_00",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "WOLF_07",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "WARG_00",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "LURKER_05",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "POSSESEDBITER_00",
          type =  "condition"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  320,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  10000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Julian was pleased with my efforts.",
          tittle =  "Orc beasts!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Julian by³ zadowolony z moich starañ.",
          tittle =  "Bestie orków!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I am to deliver a letter to the Mayor.",
    pl =  "Mam przekazaæ list Burmistrzowi."
  },
  index =  "SEDZIA_LIST",
  name =  {
    eng =  "Contract!",
    pl =  "Kontrakt!"
  },
  source =  "NPC_WIOSKA_SEDZIABALTHASAR",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Mogê siê jeszcze na coœ przydaæ?",
            12,
            12,
            1,
            "Can I be of any further assistance?",
            12,
            1
          ],
          [
            "A co jest takiego w tym liœcie?",
            12,
            12,
            1,
            "What is so special about this letter?",
            12,
            2
          ],
          [
            "I to wszystko, tylko mam to dostarczyæ?",
            12,
            12,
            1,
            "So, all I have to do is deliver it?",
            12,
            3
          ],
          [
            "No dobrze, ju¿ dobrze, nie denerwuj siê tak.",
            12,
            12,
            1,
            "Alright, alright, no need to get worked up.",
            12,
            4
          ]
        ],
        target =  [
          [
            "W sumie to tak. Proszê o to wa¿ny dokument, który musi trafiæ w rêce burmistrza.",
            12,
            12,
            1,
            "Actually, yes. I need you to deliver this important document to the Mayor. #Hands over a sealed letter#",
            12,
            1
          ],
          [
            "Nie mogê zdradzaæ szczegó³ów. Ale mogê powiedzieæ jedynie, ¿e od tego zale¿y jego stanowisko na najbli¿sze lata.",
            12,
            12,
            1,
            "I can not disclose the details. But I can only say that his position for the next few years depends on it.",
            12,
            2
          ],
          [
            "Tak, tylko masz to dostarczyæ. Tylko pamiêtaj, do r¹k w³asnych nikomu innemu tego nie dawaj!",
            12,
            12,
            1,
            "Yes, just deliver it. But remember, do not give it to anyone else hands except his own!",
            12,
            3
          ],
          [
            "Nagrodê dostaniesz po wykonanej robocie, a teraz ruszaj!",
            12,
            12,
            1,
            "You will get your reward after the job is done. Now, off you go!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "SEDZIA_BIESIADA",
          questSource =  "NPC_WIOSKA_SEDZIABALTHASAR",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  99,
          min =  25,
          type =  "level"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST26",
          type =  "giveItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "This time, I am to deliver some contract into the hands of the Mayor. The task seems straightforward, so I do not foresee any problems along the way!",
          tittle =  "Contract!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Tym razem mam przekazaæ jakiœ kontrakt do r¹k burmistrza. Zadanie wygl¹da na proste, wiêc nie widzê tutaj ¿adnych problemów po drodze!",
          tittle =  "Kontrakt!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Dostarczy³em dokument do r¹k burmistrza.",
            12,
            12,
            1,
            "I delivered the document to the mayor.",
            12,
            1
          ],
          [
            "Tylko tyle?",
            12,
            12,
            1,
            "Is that all?",
            12,
            2
          ],
          [
            "W sumie to potrzebujê dostaæ siê do miasta, czy mo¿e pan mi pomóc?",
            12,
            12,
            1,
            "Actually, I need to get into the city. Can you help me with that?",
            12,
            3
          ],
          [
            "Dziêkujê za pomoc!",
            12,
            12,
            1,
            "Thank you for your help!",
            12,
            4
          ]
        ],
        target =  [
          [
            "Dobrze, o to twoja nagroda.",
            12,
            12,
            1,
            "Good, here is your reward.",
            12,
            1
          ],
          [
            "A czego siê spodziewa³eœ po tak ³atwym zleceniu?",
            12,
            12,
            1,
            "What were you expecting from such an easy task?",
            12,
            2
          ],
          [
            "Nie wiem, co takiego masz tam do za³atwienia, jednak trochê mi siê przys³u¿y³eœ podczas klasyfikacji. Wstawiê siê za tob¹ u burmistrza.",
            12,
            12,
            1,
            "I am not sure what you need to do there, but you have helped me a bit with the workload. I will put in a good word for you with the mayor.",
            12,
            3
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "SEDZIA_LIST_BURMISTRZ",
          questSource =  "NPC_WIOSKA_BURMISTRZ_RODRIEGER",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  7000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I will receive the Judge support.",
          tittle =  "Contract!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Dostanê poparcie Sêdziego.",
          tittle =  "Kontrakt!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  classify =  "SEDZIA_LIST",
  description =  {
    eng =  "I am to deliver a letter to the Mayor.",
    pl =  "Mam przekazaæ list Burmistrzowi."
  },
  index =  "SEDZIA_LIST_BURMISTRZ",
  name =  {
    eng =  "Contract!",
    pl =  "Kontrakt!"
  },
  source =  "NPC_WIOSKA_BURMISTRZ_RODRIEGER",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Przysy³a mnie Sêdzia, mam dla ciebie list.",
            12,
            12,
            1,
            "The Judge sends me. He has a letter for you.",
            12,
            1
          ],
          [
            "Tak, do r¹k w³asnych.",
            12,
            12,
            1,
            "Yes, for your eyes only.",
            12,
            2
          ]
        ],
        target =  [
          [
            "List? Od Sêdziego?",
            12,
            12,
            1,
            "A letter? From the Judge?",
            12,
            1
          ],
          [
            "Dziêkujê, mo¿esz mu przekazaæ, ¿e odebra³em list.",
            12,
            12,
            1,
            "Thank you. You can tell him I received the letter.",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "SEDZIA_LIST",
          questSource =  "NPC_WIOSKA_SEDZIABALTHASAR",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST26",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST26",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered the letter to the Mayor. I can return to the Judge now.",
          tittle =  "Contract!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Przekaza³em list Burmistrzowi, mogê wróciæ do Sêdziego.",
          tittle =  "Kontrakt!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "The mayor needs Nuggets of black ore.",
    pl =  "Burmistrz potrzebuje Bry³ek czarnej rudy."
  },
  index =  "BURMISTRZ_WZMOCNIENIE",
  name =  {
    eng =  "Village Reinforcement!",
    pl =  "Wzmocnienie wioski!"
  },
  source =  "NPC_WIOSKA_BURMISTRZ_RODRIEGER",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Wzywa³ mnie pan do siebie?",
            12,
            12,
            1,
            "Did you summon me, sir?",
            12,
            1
          ],
          [
            "Co tym razem trzeba dostarczyæ?",
            12,
            12,
            1,
            "What do we need to deliver this time?",
            12,
            2
          ],
          [
            "Rozumiem, w takim razie czego potrzeba?",
            12,
            12,
            1,
            "I understand, so what is needed then?",
            12,
            3
          ],
          [
            "Oczywiœcie przyniosê wszystko, czego pan ode mnie oczekuje.",
            12,
            12,
            1,
            "Of course, I will bring you everything you expect from me.",
            12,
            4
          ]
        ],
        target =  [
          [
            "Potrzebujê twojej pomocy.",
            12,
            12,
            1,
            "I need your help.",
            12,
            1
          ],
          [
            "Musimy wzmocniæ nasz¹ wioskê na dalsze czasy. Szpicle z miasta donieœli nam listownie, ¿e pojawia siê coraz wiêcej zwierzyny, a to mo¿e zagroziæ naszej pozycji na tej wyspie. ",
            12,
            12,
            1,
            "We need to reinforce our village for the times ahead. Reports from the city scouts have informed us that more and more wildlife is appearing, which could threaten our position on this island.",
            12,
            2
          ],
          [
            "Musisz dostarczyæ mi 20 sztuk drewna, 10 ¿elaznych sztabek oraz 5 ¿elaznych p³yt, to pomo¿e nam uporaæ siê z problemem.",
            12,
            12,
            1,
            "You must bring me 20 pieces of woods and 10 iron ingot and 5 iron plates, that will help us deal with the problem.",
            12,
            3
          ],
          [
            "Te materia³y s¹ nam na wagê z³ota!",
            12,
            12,
            1,
            "This materials is worth its weight in gold to us!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "BURMISTRZ_RUDA",
          questSource =  "NPC_WIOSKA_BURMISTRZ_RODRIEGER",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  99,
          min =  27,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The village is starting to experience strange things... Since when does the village arm itself as if it were going to war with the whole world? I do not know what is happening here, but I am getting closer to achieving my goal, so I will probably complete this task. The mayor requires from me ingot of iron, wood, and plates. Deliver: Wood - 20x, Ingot of Iron Ore - 10x Iron Plate - 5x",
          tittle =  "Village Reinforcement!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "W wiosce zaczynaj¹ dziaæ siê dziwne rzeczy... Od kiedy to wioska zbroi siê, jakby sz³a na wojnê z ca³ym œwiatem. Nie wiem, co tu siê dzieje, jednak jestem coraz bli¿ej osi¹gniêcia celu, wiêc raczej wykonam to zadanie. Burmistrz wymaga ode mnie sztabek ¿elaza, drewna oraz p³yt. Dostarcz: Drewno - 20x Sztabka ¿elaza - 10x ¯elazna p³yta - 5x",
          tittle =  "Wzmocnienie wioski!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto wszystko, co mia³em panu dostarczyæ!",
            12,
            12,
            1,
            "Here is everything I had to deliver to you!",
            12,
            1
          ],
          [
            "Mogê udaæ siê ju¿ do miasta?",
            12,
            12,
            1,
            "Can I head to the city now?",
            12,
            2
          ],
          [
            "Zrobiê co w mojej mocy, aby dopi¹æ swego!",
            12,
            12,
            1,
            "I will do everything in my power to prove myself!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Bardzo dobrze siê spisa³eœ. Wykaza³eœ siê têgim umys³em, wspomog³eœ wioskê i jej mieszkañców, dlatego nie pozostaje mi nic innego, jak poœwiadczyæ za ciebie podczas decyzji udania siê do miasta.",
            12,
            12,
            1,
            "You have done very well. You have shown a sharp mind, supported the village and its inhabitants, so I have no choice but to vouch for you when the decision is made to go to the city.",
            12,
            1
          ],
          [
            "Tak ³atwo to tutaj nie ma. Uzyska³eœ moje poparcie, ale dopóki nie otrzymam nowych wieœci na twój temat, nie otrzymasz przepustki.",
            12,
            12,
            1,
            "It is not that easy here. You have gained my support, but until I receive new information about you, you will not receive a pass.",
            12,
            2
          ],
          [
            "W takim razie powodzenia.",
            12,
            12,
            1,
            "Well then, good luck.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  20,
          instance =  "ITMI_WOOD1",
          type =  "item"
        },
        {
          amount =  10,
          instance =  "ITMI_IRONOREINGOT",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITMI_IRONPLATE",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  20,
          instance =  "ITMI_WOOD1",
          type =  "removeItem"
        },
        {
          amount =  10,
          instance =  "ITMI_IRONOREINGOT",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITMI_IRONPLATE",
          type =  "removeItem"
        },
        {
          amount =  300,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  10000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I brought the materials to the Mayor. I can count on his support.",
          tittle =  "Village Reinforcement!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em burmistrzowi materia³y, mogê liczyæ na jego poparcie.",
          tittle =  "Wzmocnienie wioski!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "Zulfur needs items to restore balance.",
    pl =  "Zulfur potrzebuje przedmiotów by przywróciæ równowagê."
  },
  index =  "ATREUS_RYTUAL",
  name =  {
    eng =  "Reverse the Ritual!",
    pl =  "Odwróciæ rytua³!"
  },
  source =  "NPC_WIOSKA_ZULFUR",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Szuka³eœ mnie, o co chodzi?",
            12,
            12,
            1,
            "You were looking for me, what is going on?",
            12,
            1
          ],
          [
            "Tak, i co z tego? Poprosi³ mnie o pomoc, to mu pomog³em.",
            12,
            12,
            1,
            "Yes, and what about it? He asked for my help, so I helped him.",
            12,
            2
          ],
          [
            "I co znowu mam w tym uczestniczyæ?",
            12,
            12,
            1,
            "And do I have to participate in this again?",
            12,
            3
          ],
          [
            "Sk¹d mam to wszystko wzi¹æ? Nigdy czegoœ takiego nie widzia³em.",
            12,
            12,
            1,
            "Where am I supposed to get all this from? I have never seen anything like it.",
            12,
            4
          ],
          [
            "W takim razie zabieram siê do roboty!",
            12,
            12,
            1,
            "Alright, then I will get to work!",
            12,
            5
          ]
        ],
        target =  [
          [
            "Wiem, ¿e pomaga³eœ Rinusowi podczas rytua³u przy kamiennym krêgu.",
            12,
            12,
            1,
            "I know you helped Rinus during the ritual at the stone circle.",
            12,
            1
          ],
          [
            "Równowaga musi zostaæ zachowana pomiêdzy dobrem a z³em. Dlatego muszê odwróciæ dzia³anie rytua³u, aby by³o tak jak wczeœniej.",
            12,
            12,
            1,
            "Balance must be maintained between good and evil. That is why I need to reverse the effects of the ritual to restore the previous state.",
            12,
            2
          ],
          [
            "Tym razem nie musisz, dostarcz mi 25 bry³ek ¿elaza oraz 10 koœci szkieletu, a sobie poradzê.",
            12,
            12,
            1,
            "This time you do not have to, just bring me 25 Nugget of Iron Ore and 10 Skeleton Bone, and I will manage.",
            12,
            3
          ],
          [
            "Popytaj handlarzy. Myœlê, ¿e maj¹ per³y na swoim stanie.",
            12,
            12,
            1,
            "Ask the merchants. I think they have pearls in stock.",
            12,
            4
          ],
          [
            "Bêdê tu na ciebie czeka³.",
            12,
            12,
            1,
            "I will be waiting for you here.",
            12,
            5
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "ATREUS_ZGUBA",
          questSource =  "NPC_WIOSKA_ZULFUR",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  99,
          min =  29,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I do not understand any of this. First, I assist in performing the ritual, and now I am supposed to take part in reversing it? Oh well, I will do what I must. My mission is crucial, and I need to get to the city. I must deliver the appropriate materials to the guard so that he can reverse the magical effects of the ritual! Deliver: Nugget of Iron Ore - 25x, Skeleton Bone - 10x",
          tittle =  "Reverse the Ritual!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Nic z tego nie rozumiem. Najpierw pomagam przy realizacji rytua³u, a teraz mam braæ udzia³ w jego odwróceniu? No nic, robiê to, co muszê. Moja misja jest bardzo wa¿na, i muszê dostaæ siê do miasta. Mam dostarczyæ stra¿nikowi odpowiednie materia³y, aby ten by³ w stanie odwróciæ magiczne dzia³anie rytua³u! Dostarcz: Bry³ka ¿elaza - 25x, Koœæ szkieletu - 10x",
          tittle =  "Odwróciæ rytua³!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Mam wszystko, o co mnie prosi³eœ!",
            12,
            12,
            1,
            "I have everything you asked for!",
            12,
            1
          ],
          [
            "Co z moj¹ nagrod¹?",
            12,
            12,
            1,
            "What about my reward?",
            12,
            2
          ],
          [
            "Dziêkujê za pomoc!",
            12,
            12,
            1,
            "Thank you for your help!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Rzeczywiœcie jest wszystko.",
            12,
            12,
            1,
            "Indeed, everything seems to be here.",
            12,
            1
          ],
          [
            "Wychodzi na to, ¿e wystarczaj¹co mi pomog³eœ. Wstawie siê za tob¹ u burmistrza, je¿eli zajdzie taka potrzeba.",
            12,
            12,
            1,
            "It seems you have helped me enough. I will put in a good word for you with the mayor if necessary.",
            12,
            2
          ],
          [
            "Podziêkujesz bêd¹c ju¿ w mieœcie.",
            12,
            12,
            1,
            "Thank me when you are in the city.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  25,
          instance =  "ITMI_IRONORE",
          type =  "item"
        },
        {
          amount =  10,
          instance =  "ITAT_SKELETONBONE",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  25,
          instance =  "ITMI_IRONORE",
          type =  "removeItem"
        },
        {
          amount =  10,
          instance =  "ITAT_SKELETONBONE",
          type =  "removeItem"
        },
        {
          amount =  8000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered all the items to Zulfur. He no longer needs my help to reverse Rinus ritual.",
          tittle =  "Reverse the Ritual!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em wszystkie przedmioty Zulfurowi, nie potrzebuje mojej pomoc aby odwróciæ dzia³anie rytua³u Rinusa.",
          tittle =  "Odwróciæ rytua³!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  classify =  "ATREUS_RYTUAL",
  description =  {
    eng =  "Zulfur needs items to restore balance.",
    pl =  "Zulfur potrzebuje przedmiotów by przywróciæ równowagê."
  },
  index =  "ATREUS_RYTUAL_ZIELARKA",
  name =  {
    eng =  "Reverse the Ritual!",
    pl =  "Odwróciæ rytua³!"
  },
  source =  "NPC_WIOSKA_ZIELARKA",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Czeœæ! Masz mo¿e koœci na sprzeda¿?",
            12,
            12,
            1,
            "Hey there! Do you happen to have any bones for sale?",
            12,
            1
          ],
          [
            "Nie, sk¹d¿e, ale wiem, ¿e interesujesz siê alchemi¹ i na pewno mia³aœ do czynienia z tego typu przedmiotami.",
            12,
            12,
            1,
            "No, of course not, but I know you are interested in alchemy and you must have dealt with such items before.",
            12,
            2
          ],
          [
            "To jak dostanê od ciebie koœci, przecie¿ ju¿ tyle ci pomog³em?",
            12,
            12,
            1,
            "So, can I get some bones from you? I have helped you so much already.",
            12,
            3
          ],
          [
            "Dziêki za wszystko!",
            12,
            12,
            1,
            "Thanks for everything!",
            12,
            4
          ]
        ],
        target =  [
          [
            "Co?! Myœlisz, ¿e jestem nekromantk¹?!",
            12,
            12,
            1,
            "What?! Do you think I am a necromancer?!",
            12,
            1
          ],
          [
            "Tak, mia³am, i byæ mo¿e mogê ci pomóc.",
            12,
            12,
            1,
            "Yes, I have, and perhaps I can help you.",
            12,
            2
          ],
          [
            "Proszê, o to worek.",
            12,
            12,
            1,
            "Here, take this bag.",
            12,
            3
          ],
          [
            "Proszê",
            12,
            12,
            1,
            "You are welcome.",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "ATREUS_RYTUAL",
          questSource =  "NPC_WIOSKA_ZULFUR",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  10,
          instance =  "ITAT_SKELETONBONE",
          type =  "giveItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I got bones from Vanessa, it was worth helping her!",
          tittle =  "Reverse the Ritual!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Dosta³em od Vanessy koœci, warto by³o jej pomagaæ!",
          tittle =  "Odwróciæ rytua³!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I need items to activate the portal.",
    pl =  "Potrzebujê przedmiotów do aktywacji portalu."
  },
  index =  "ATREUS_PORTAL",
  name =  {
    eng =  "Portal!",
    pl =  "Portal!"
  },
  source =  "NPC_WIOSKA_ZULFUR",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Jak mam siê dostaæ do miasta? ",
            12,
            12,
            1,
            "How can I get to the city?",
            12,
            1
          ],
          [
            "Masz na myœli to coœ œwiec¹cego na pagórku?",
            12,
            12,
            1,
            "Do you mean that glowing thing on the hill?",
            12,
            1
          ],
          [
            "Co mam zrobiæ, aby móc go zasiliæ? ",
            12,
            12,
            1,
            "What do I need to do to power it up?",
            12,
            3
          ],
          [
            "Jaki rdzeñ masz na myœli?",
            12,
            12,
            1,
            "What core are you referring to?",
            12,
            4
          ],
          [
            "A jakieœ konkretne miejsca, gdzie mogê szukaæ?",
            12,
            12,
            1,
            "Are there any specific places where I can look?",
            12,
            5
          ],
          [
            "Co jeszcze mam przynieœæ? ",
            12,
            12,
            1,
            "What else do I need to bring?",
            12,
            6
          ],
          [
            "Postaram siê to odnaleŸæ jak najszybciej, bywaj!",
            12,
            12,
            1,
            "I will try to find it as soon as possible, goodbye!",
            12,
            7
          ]
        ],
        target =  [
          [
            "Jedynym szybkim sposobem jest uaktywnienie portalu. ",
            12,
            12,
            1,
            "The only quick way is to activate the portal.",
            12,
            1
          ],
          [
            "Tak, to jest portal, jednak nieaktywny. Aby móc z niego skorzystaæ, trzeba go zasiliæ. ",
            12,
            12,
            1,
            "Yes, that is the portal, but it is inactive. To use it, it needs to be powered up.",
            12,
            2
          ],
          [
            "To nie bêdzie takie proste, poniewa¿ nie wiem dok³adnie, gdzie s¹ czêœci rdzenia. ",
            12,
            12,
            1,
            "It will not be easy because I do not know exactly where the core parts are.",
            12,
            3
          ],
          [
            "Ornament zosta³ rozdzielony na cztery mniejsze czêœci, aby nikt nie by³ w stanie uaktywniæ portalu na nowo. Od razu uprzedzam twoje pytanie: nie wiem, po co tak siê sta³o, jednak trzeba to odnaleŸæ.",
            12,
            12,
            1,
            "The ornament has been divided into four smaller parts so that no one can reactivate the portal. Let me answer your next question right away. I do not know why it happened, but we need to find them.",
            12,
            4
          ],
          [
            "Z pewnoœci¹ ornamenty s¹ tutaj na wyspie. Na twoim miejscu szuka³bym w trudno dostêpnych miejscach i przygotowa³ siê na zebranie odpowiednich materia³ów do zasilenia rdzenia portalu. ",
            12,
            12,
            1,
            "The ornaments are definitely here on the island. I had search in hard-to-reach places if I were you and prepare to gather the appropriate materials to power up the portal core.",
            12,
            5
          ],
          [
            "Bêdziemy te¿ potrzebowaæ 30 bry³ek ¿elaza.",
            12,
            12,
            1,
            "We will need too 30 Nugget of Iron Ore",
            12,
            6
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            7
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "ATREUS_RYTUAL",
          questSource =  "NPC_WIOSKA_ZULFUR",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  99,
          min =  30,
          type =  "level"
        }
      ],
      [QuestAction.SET] =  [
        {
          index =  "ITQU_QUEST27",
          position =  {
            x =  "-20197",
            y =  1566,
            z =  11565
          },
          syncmode =  "USYNC",
          type =  "addItemGround",
          value =  1,
          world =  "V11X.ZEN"
        },
        {
          index =  "ITQU_QUEST28",
          position =  {
            x =  6003,
            y =  2865,
            z =  28967
          },
          syncmode =  "USYNC",
          type =  "addItemGround",
          value =  1,
          world =  "V11X.ZEN"
        },
        {
          index =  "ITQU_QUEST29",
          position =  {
            x =  "-10737",
            y =  7331,
            z =  19011
          },
          syncmode =  "USYNC",
          type =  "addItemGround",
          value =  1,
          world =  "V11X.ZEN"
        },
        {
          index =  "ITQU_QUEST30",
          position =  {
            x =  "-34324",
            y =  1920,
            z =  6376
          },
          syncmode =  "USYNC",
          type =  "addItemGround",
          value =  1,
          world =  "V11X.ZEN"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I am to locate the missing parts of a magical ornament, which, according to the guard words, have been scattered across the island to prevent anyone from reaching the other side. The key fragments should be on large pedestals, as the key collapse must have drawn them there. So the matter is simple: where there are pedestals, there will be fragments of the ornament. In addition, I must deliver nuggets of iron to recharge its magical properties. Deliver: Nugget of Iron Ore - 30x, Ornament - 4x",
          tittle =  "Portal!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Mam odszukaæ zaginione czêœci magicznego ornamentu, które wed³ug s³ów stra¿nika zosta³y porozrzucane po wyspie, aby nikt nie by³ w stanie dostaæ siê na drug¹ stronê. Fragmenty klucza powinny znajdowaæ siê na wielkich piedesta³ach, gdy¿ za³amanie klucza musia³o je tam przyci¹gn¹æ. Sprawa jest wiêc prosta: tam, gdzie znajduj¹ siê piedesta³y, tam bêd¹ fragmenty ornamentu. Przy okazji muszê dostarczyæ bry³ek ¿elaza, aby móc na³adowaæ ponownie jego magiczne w³aœciwoœci. Dostarcz: Bry³ka ¿elaza - 30x Ornament - 4x",
          tittle =  "Portal!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto wszystko, co mia³em przynieœæ!",
            12,
            12,
            1,
            "Here is everything I was supposed to bring!",
            12,
            1
          ],
          [
            "Jaki pierœcieñ?",
            12,
            12,
            1,
            "What ring?",
            12,
            2
          ],
          [
            "To ile mam czekaæ?",
            12,
            12,
            1,
            "How long do I have to wait?",
            12,
            3
          ],
          [
            "Spotkamy siê jeszcze, czy¿ nie?",
            12,
            12,
            1,
            "We will meet again, will not we?",
            12,
            4
          ]
        ],
        target =  [
          [
            "Dobrze, rzeczywiœcie jest wszystko. Za chwilê stworzê dla ciebie pierœcieñ.",
            12,
            12,
            1,
            "Alright, indeed, everything is here. I will create a ring for you in a moment.",
            12,
            1
          ],
          [
            "Pierœcieñ, który w³o¿ysz do œrodka portalu, aby ten siê otworzy³.",
            12,
            12,
            1,
            "A ring that you will insert into the portal to open it.",
            12,
            2
          ],
          [
            "Wcale nie musisz czekaæ, oto twój pierœcieñ!",
            12,
            12,
            1,
            "You do not have to wait at all, here is your ring!",
            12,
            3
          ],
          [
            "Z pewnoœci¹, bêdê czeka³ na ciebie przed bram¹ wejœciow¹. Pamiêtaj tylko, aby odebraæ przepustkê do miasta od Burmistrza.",
            12,
            12,
            1,
            "Certainly, I will be waiting for you at the entrance gate. Just remember to collect the pass to the city from the Mayor.",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  30,
          instance =  "ITMI_IRONORE",
          type =  "item"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST27",
          type =  "item"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST28",
          type =  "item"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST29",
          type =  "item"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST30",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  30,
          instance =  "ITMI_IRONORE",
          type =  "removeItem"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST27",
          type =  "removeItem"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST28",
          type =  "removeItem"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST29",
          type =  "removeItem"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST30",
          type =  "removeItem"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST15",
          type =  "giveItem"
        },
        {
          amount =  500,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  10000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered all the items to the mage. Now I should be able to use the portal, but to get to the city, I still need to pick up the pass from the Mayor.",
          tittle =  "Portal!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em wszystkie przedmioty do maga,  teraz powinienem móg³ korzystaæ z portalu, jednak aby dostaæ siê do miasta muszê jeszcze odebraæ od Burmistrza przepustkê.",
          tittle =  "Portal!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "The hunter sent me to bring him trophies.",
    pl =  "Myœliwy wys³a³ mnie bym przyniós³ mu trofea."
  },
  index =  "RANDALF_WYPRAWA_LAST",
  name =  {
    eng =  "The final expedition!",
    pl =  "Ostatnia wyprawa!"
  },
  source =  "NPC_WIOSKA_MYSLIWY_RANDALF",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Masz dla mnie jak¹œ pracê?",
            12,
            12,
            1,
            "Do you have any tasks for me?",
            12,
            1
          ],
          [
            "Co tym razem mam ci dostarczyæ?",
            12,
            12,
            1,
            "What do I need to deliver this time?",
            12,
            2
          ],
          [
            "Dobrze, dam sobie z tym radê.",
            12,
            12,
            1,
            "Alright, I will manage.",
            12,
            3
          ]
        ],
        target =  [
          [
            "Tak, mam dla ciebie kolejne zlecenie.",
            12,
            12,
            1,
            "Yes, I have another assignment for you.",
            12,
            1
          ],
          [
            "Potrzebuje: 15 skór brzytwiaka i warga oraz obró¿, 6 pazurów, kawa³ków materia³u i wydzielin pe³zacza.",
            12,
            12,
            1,
            "I need: 15 Skin of Razor and Warg, Collar and 6 Claw, Piece of Material, Minecrawler Madibles",
            12,
            2
          ],
          [
            "¯yczê ci powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  25,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "RANDALF_LOWY",
          questSource =  "NPC_WIOSKA_MYSLIWY_RANDALF",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "This is my final hunt for Rudolf. As it is known, the last hunt tends to be the most difficult, as it is the ultimate test to determine whether we are fit to be a hunter. This expedition is very challenging, the most challenging of all, but somehow I will manage. Rudolf expects me to bring back razorback skins, claws, warg skins, collars, pieces of fabric, and Minecrawler Mandibles. It is time to set out and show him what I am capable of! Deliver: Razor Skin - 15x, Warg Skin - 15x, Collar - 15x, Claw - 6x, Piece of Material- 6x, Minecrawler Mandibles- 6x",
          tittle =  "The final expedition!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "To ju¿ moje ostatnie polowanie u Rudolfa. Jak wiadomo, ostatnie polowanie bywa najtrudniejsze, gdy¿ to ostateczny egzamin, który jednoznacznie stwierdzi, czy nadajemy siê na myœliwego. Ta wyprawa jest bardzo ciê¿ka, najciê¿sza ze wszystkich, ale jakoœ sobie poradzê. Rudolf oczekuje ode mnie skór brzytwiaka, pazurów, skór warga, obro¿y, kawa³ków materia³u oraz wydzielin pe³zacza. Czas ruszaæ w drogê i pokazaæ mu, na co mnie staæ! Skóra brzytwiaka - 15x, Skóra warga - 15x, Obro¿a - 15x, Pazur - 6x, Kawa³ek materia³u - 6x, Wydzielina pe³zacza - 6x",
          tittle =  "Ostatnia wyprawa!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto trofea, które mia³em ci dostarczyæ!",
            12,
            12,
            1,
            "Here are the trophies you wanted me to deliver!",
            12,
            1
          ],
          [
            "Jestem jeszcze potrzebny?",
            12,
            12,
            1,
            "Do you still need me?",
            12,
            2
          ],
          [
            "W takim razie, bywaj!",
            12,
            12,
            1,
            "Alright then, farewell!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ! Oto twoja nagroda.",
            12,
            12,
            1,
            "You did well! Here is your reward.",
            12,
            1
          ],
          [
            "W chwili obecnej nie, niemniej jednak, gdy bêdziesz potrzebny, zawo³am ciê.",
            12,
            12,
            1,
            "Not at the moment, but when I need you, I will call for you.",
            12,
            2
          ],
          [
            "Bywaj!",
            12,
            12,
            1,
            "Farewell!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          amount =  15,
          instance =  "ITAT_RAZORSKIN",
          type =  "item"
        },
        {
          amount =  15,
          instance =  "ITAT_WARGFUR",
          type =  "item"
        },
        {
          amount =  15,
          instance =  "ITAT_COLLAR",
          type =  "item"
        },
        {
          amount =  6,
          instance =  "ITAT_PIECEFABRIC",
          type =  "item"
        },
        {
          amount =  6,
          instance =  "ITAT_CLAW",
          type =  "item"
        },
        {
          amount =  6,
          instance =  "ITAT_CREEPERSECRET",
          type =  "item"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  15,
          instance =  "ITAT_RAZORSKIN",
          type =  "removeItem"
        },
        {
          amount =  15,
          instance =  "ITAT_WARGFUR",
          type =  "removeItem"
        },
        {
          amount =  15,
          instance =  "ITAT_COLLAR",
          type =  "removeItem"
        },
        {
          amount =  6,
          instance =  "ITAT_PIECEFABRIC",
          type =  "removeItem"
        },
        {
          amount =  6,
          instance =  "ITAT_CLAW",
          type =  "removeItem"
        },
        {
          amount =  6,
          instance =  "ITAT_CREEPERSECRET",
          type =  "removeItem"
        },
        {
          amount =  370,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  10000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I brought the trophies to Randalf.",
          tittle =  "The final expedition!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em trofea Randalfowi.",
          tittle =  "Ostatnia wyprawa!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "Julian assigned me to kill monsters.",
    pl =  "Julian zleci³ mi zabicie potworów."
  },
  index =  "JULIAN_BRZYTWIAKI",
  name =  {
    eng =  "Kill the arachnids!",
    pl =  "Zg³adziæ pajêczaki!"
  },
  source =  "NPC_WIOSKA_WARTOWNIK_JULIAN",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, do you have a task for me?",
            12,
            1
          ],
          [
            "Co trzeba zrobiæ?",
            12,
            12,
            1,
            "What needs to be done?",
            12,
            2
          ],
          [
            "A o kogo konkretnie ci chodzi?",
            12,
            12,
            1,
            "Who exactly are you talking about?",
            12,
            3
          ],
          [
            "Tak zrobiê, bywaj!",
            12,
            12,
            1,
            " I will do that, farewell!",
            12,
            4
          ]
        ],
        target =  [
          [
            "Z poprzednim sobie poradzi³eœ, wiêc mam dla ciebie pracê.",
            12,
            12,
            1,
            "You managed the previous one, so I have a job for you.",
            12,
            1
          ],
          [
            "Trzeba zlikwidowaæ potwory, które kr¹¿¹ blisko naszej wioski.",
            12,
            12,
            1,
            "We need to eliminate the monsters that roam near our village.",
            12,
            2
          ],
          [
            "Trzeba zabiæ: 55 orkowych psów, Zbójów szermierzy i tarantul, oraz dwóch Goblinich szamanów i dwa NiedŸwiedzie",
            12,
            12,
            1,
            "Need to kill: 55 Orc Dog, Thug Swordman and Tarantula and two Goblin Shaman and two Bear.",
            12,
            3
          ],
          [
            "Bywaj!",
            12,
            12,
            1,
            "Farewell!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  27,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "JULIAN_WOJOWNICY",
          questSource =  "NPC_WIOSKA_WARTOWNIK_JULIAN",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          action =  "killed",
          index =  "WOLF_18",
          type =  "insertCondition",
          value =  55
        },
        {
          action =  "killed",
          index =  "ROBBER",
          type =  "insertCondition",
          value =  55
        },
        {
          action =  "killed",
          index =  "SPIDER_00",
          type =  "insertCondition",
          value =  55
        },
        {
          action =  "killed",
          index =  "GOBBO_13",
          type =  "insertCondition",
          value =  2
        },
        {
          action =  "killed",
          index =  "GRYZLLI_00",
          type =  "insertCondition",
          value =  2
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Disgust, it is time to kill the giant spiders. Just the thought of it makes me nauseous... But oh well, if I do not do it, it could end badly for our village. The spiders should be in caves, they do not like light but they love tight spaces. I will look around for them to make sure we do not encounter them again. Besides spiders, my list includes goblin shamans, bears, orc dog, and thug swordsman",
          tittle =  "Kill the arachnids!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Ochyda, przysz³a pora na zabicie wielkich pajêczaków. Ju¿ sama myœl o czymœ takim przyprawia mnie o md³oœci... Ale no nic, je¿eli tego nie zrobiê, mo¿e siê to Ÿle skoñczyæ dla naszej wioski. Paj¹ki winne byæ w jaskiniach, nie lubi¹ œwiat³a, ale kochaj¹ ciasne pomieszczenia. Rozejrzê siê za nimi, aby mieæ pewnoœæ, ¿e ju¿ wiêcej ich nie spotkamy. Prócz paj¹ków na mojej liœcie s¹ goblini szamani, niedŸwiedzie, orkowe psy, zbóje szermierze.",
          tittle =  "Zg³adziæ pajêczaki!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Zagro¿enie zosta³o za¿egnane!",
            12,
            12,
            1,
            "The threat has been eliminated!",
            12,
            1
          ],
          [
            "Mo¿e jakaœ materialna nagroda?",
            12,
            12,
            1,
            "Maybe some material reward?",
            12,
            2
          ],
          [
            "Gdy bêdê potrzebny, wiesz gdzie mnie znaleŸæ.",
            12,
            12,
            1,
            "When I am needed, you know where to find me.",
            12,
            3
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ.",
            12,
            12,
            1,
            "You did well.",
            12,
            1
          ],
          [
            "Oto twoje z³oto.",
            12,
            12,
            1,
            "Here is your gold.",
            12,
            2
          ],
          [
            "Tak, jeszcze siê spotkamy.",
            12,
            12,
            1,
            "Yes, we will meet again.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          action =  "killed",
          index =  "WOLF_18",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "ROBBER",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "SPIDER_00",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "GOBBO_13",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "GRYZLLI_00",
          type =  "condition"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  370,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  15000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Julian was pleased with my efforts.",
          tittle =  "Kill the arachnids!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Julian by³ zadowolony z moich starañ.",
          tittle =  "Zg³adziæ pajêczaki!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to collect a herbs.",
    pl =  "Mam zebraæ zio³a."
  },
  index =  "ZBIERANIE_VI",
  name =  {
    eng =  "Collecting VI",
    pl =  "Zbieranie VI"
  },
  source =  "NPC_WIOSKA_ZIELARKA",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, mogê ci jakoœ pomóc?",
            12,
            12,
            1,
            "Hey, can I help you with something?",
            12,
            1
          ],
          [
            "Jaki to eksperyment?",
            12,
            12,
            1,
            "What kind of experiment?",
            12,
            2
          ],
          [
            "O jakie zio³a chodzi konkretnie?",
            12,
            12,
            1,
            "Which herbs do you need specifically?",
            12,
            3
          ],
          [
            "Zabieram siê do pracy.",
            12,
            12,
            1,
            " I am on it.",
            12,
            4
          ]
        ],
        target =  [
          [
            "Czemu nie! Mo¿esz pomóc mi przy eksperymencie.",
            12,
            12,
            1,
            "Why not! You can assist me with an experiment.",
            12,
            1
          ],
          [
            "To nic takiego, po prostu potrzebujê odpowiednich zió³ do swojej pracy.",
            12,
            12,
            1,
            "It is nothing special, I just need the right herbs for my work.",
            12,
            2
          ],
          [
            "Potrzebuje: 20 roœlin leczniczych, ognistych pokrzyw, rdestów polnych i ciemnych grzybów.",
            12,
            12,
            1,
            "I need: 20 Healing Plant, Fire Nettle, Meadow Knotweed and Dark Mushroom.",
            12,
            3
          ],
          [
            "Ruszaj.",
            12,
            12,
            1,
            "Go for it.",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  26,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "ZBIERANIE_V",
          questSource =  "NPC_WIOSKA_ZIELARKA",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "This is it. Time for the last batch of herbs to deliver! For the final time, she prepared the most challenging set to deliver, but let get it over with. This time, Ia m supposed to deliver to her healing plant, fire nettle, meadow knotweed, and dark mushrooms. Deliver: Healing Plant - 20x, Fire Nettle - 20x, Meadow Knotweed - 20x, Dark Mushroom - 20x",
          tittle =  "Collecting VI"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "To by by³o na tyle. Przysz³a pora na ostatni¹ partiê zió³ do dostarczenia! Na ostatni raz przygotowa³a dla mnie najtrudniejsz¹ do tej pory partiê do dostarczenia, ale miejmy to ju¿ za sob¹. Tym razem dostarczyæ mam jej roœlinê lecznicz¹, ognist¹ pokrzywê, rdest polny oraz ciemne grzyby. Dostarcz: Roœlina lecznicza - 20x, Ognista pokrzywa - 20x, Rdest polny - 20x, Ciemny grzyb - 20x",
          tittle =  "Zbieranie VI"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto wszystko, co mia³em ci przynieœæ!",
            12,
            12,
            1,
            "Here is everything I had to bring you!",
            12,
            1
          ],
          [
            "Jakaœ nagroda za mój trud?",
            12,
            12,
            1,
            "Any reward for my effort?",
            12,
            2
          ],
          [
            "Dziêki!",
            12,
            12,
            1,
            "Thanks!",
            12,
            3
          ]
        ],
        target =  [
          [
            "To wszystko, rzeczywiœcie. Bardzo ci dziêkujê.",
            12,
            12,
            1,
            "That is it indeed. Thank you very much.",
            12,
            1
          ],
          [
            "Ah, tak. Proszê, oto twoja nagroda.",
            12,
            12,
            1,
            "Ah, yes. Here are your reward.",
            12,
            2
          ],
          [
            "Zajrzyj do mnie jeszcze.",
            12,
            12,
            1,
            "Take another look at me.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "ZBIERANIE_VI",
          questSource =  "NPC_WIOSKA_ZIELARKA",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  20,
          instance =  "ITHERB_ROSLINAL",
          type =  "item"
        },
        {
          amount =  20,
          instance =  "ITHERB_OGNISTAP",
          type =  "item"
        },
        {
          amount =  20,
          instance =  "ITHERB_RDEST",
          type =  "item"
        },
        {
          amount =  20,
          instance =  "ITHERB_CIEMNYGRZYB",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  20,
          instance =  "ITHERB_ROSLINAL",
          type =  "removeItem"
        },
        {
          amount =  20,
          instance =  "ITHERB_OGNISTAP",
          type =  "removeItem"
        },
        {
          amount =  20,
          instance =  "ITHERB_RDEST",
          type =  "removeItem"
        },
        {
          amount =  20,
          instance =  "ITHERB_CIEMNYGRZYB",
          type =  "removeItem"
        },
        {
          amount =  300,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  6500,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Delivered the plants to Vanessa.",
          tittle =  "Collecting VI"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em roœliny Vanessie.",
          tittle =  "Zbieranie VI"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to bring ingredients for the cook.",
    pl =  "Mam przynieœæ dla kucharki sk³adniki."
  },
  index =  "POMOC_KUCHENNA_V",
  name =  {
    eng =  "Kitchen Aid V",
    pl =  "Pomoc Kuchenna V"
  },
  source =  "NPC_KUCHARKA_ERICA",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Witaj! Potrzebujesz mo¿e pomocy?",
            12,
            12,
            1,
            "Hello! Do you need any help?",
            12,
            1
          ],
          [
            "Co konkretnie mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do specifically?",
            12,
            2
          ],
          [
            "Zajmê siê tym!",
            12,
            12,
            1,
            "I will take care of it!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli jesteœ zainteresowany, to mam dla ciebie zlecenie.",
            12,
            12,
            1,
            "If you are interested, I have a task for you.",
            12,
            1
          ],
          [
            "Potrzebujê dodatkowych sk³adników, mianowicie: 10 ³ososi i 5 tuñczyków, 5 potraw z ryb i 5 prostych potraw.",
            12,
            12,
            1,
            "I need additional ingredients, namely: 10 Salmonand 5 Tuna, 5 Fish Dish and 5 Simple Dish.",
            12,
            2
          ],
          [
            "Powodzenia! Bêdê czekaæ a¿ wrócisz!",
            12,
            12,
            1,
            "Good luck! I will be waiting until you return!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  25,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "POMOC_KUCHENNA_IV",
          questSource =  "NPC_KUCHARKA_ERICA",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The time has come for the fifth task. It is time to deliver another batch of food to the cook. This time, she expects salmon, tuna, a fish dish, and a simple dish from me. Deliver: Salmon - 10x, Tuna - 5x., Fish Dish - 5x, Simple Dish - 5x,.",
          tittle =  "Kitchen Aid V"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Nadszed³ czas na pi¹te zadanie. Przysz³a pora na dostarczenie kucharce nastêpnych partii jedzenia. Tym razem oczekuje ode mnie ³ososia, tuñczyka, potrawy z ryb oraz prostej potrawki.  Dostarcz: £osoœ - 10x, Tuñczyk - 5x, Potrawa z ryb - 5x Prosta potrawa - 5x",
          tittle =  "Pomoc Kuchenna V"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto sk³adniki, jakie mia³em ci dostarczyæ!",
            12,
            12,
            1,
            "Here are the ingredients I was supposed to deliver!",
            12,
            1
          ],
          [
            "Mo¿e jakaœ nagroda?",
            12,
            12,
            1,
            "Maybe a reward?",
            12,
            2
          ]
        ],
        target =  [
          [
            "Tak, to rzeczywiœcie wszystko. Bardzo dziêkujê za pomoc.",
            12,
            12,
            1,
            " Yes, these are indeed everything. Thank you very much for your help.",
            12,
            1
          ],
          [
            "Tak, proszê. To za pomoc.",
            12,
            12,
            1,
            "Yes, please. This is for your help.",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  10,
          instance =  "ITFO_FISH1",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITFO_FISH2",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITFO_FISHDISH",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITFO_SIMPLEDISH",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  10,
          instance =  "ITFO_FISH1",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITFO_FISH2",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITFO_FISHDISH",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITFO_SIMPLEDISH",
          type =  "removeItem"
        },
        {
          amount =  170,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  4500,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered the ingredients to Erica.",
          tittle =  "Kitchen Aid V"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em sk³adniki Erice.",
          tittle =  "Pomoc Kuchenna V"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to bring ingredients for the cook.",
    pl =  "Mam przynieœæ dla kucharki sk³adniki."
  },
  index =  "POMOC_KUCHENNA_VI",
  name =  {
    eng =  "Kitchen Aid VI",
    pl =  "Pomoc Kuchenna VI"
  },
  source =  "NPC_KUCHARKA_ERICA",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Witaj! Potrzebujesz mo¿e pomocy?",
            12,
            12,
            1,
            "Hello! Do you need any help?",
            12,
            1
          ],
          [
            "Co konkretnie mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do specifically?",
            12,
            2
          ],
          [
            "Zajmê siê tym!",
            12,
            12,
            1,
            "I will take care of it!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli jesteœ zainteresowany, to mam dla ciebie zlecenie.",
            12,
            12,
            1,
            "If you are interested, I have a task for you.",
            12,
            1
          ],
          [
            "Potrzebujê dodatkowych sk³adników, mianowicie: 15 ³ososi i 10 tuñczyków, posi³ków farmera oraz grzybowych tart.",
            12,
            12,
            1,
            "I need additional ingredients, namely: 15 Salmon and 10 Tuna, Farmer Meals and Mushrooms Tart.",
            12,
            2
          ],
          [
            "Powodzenia! Bêdê czekaæ a¿ wrócisz!",
            12,
            12,
            1,
            "Good luck! I will be waiting until you return!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  30,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "POMOC_KUCHENNA_V",
          questSource =  "NPC_KUCHARKA_ERICA",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "And the time for madness has finally come to an end. This last task I have to do for her. In the final batch, I have to deliver her salmon, tuna, a farmer meal, and mushroom tart. It is time to finally end this charade! Deliver: Salmon - 15x, Tuna - 10x, Farmer Meal - 10x, Mushroom Tart - 10x",
          tittle =  "Kitchen Aid VI"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "No i czas szaleñstwa w koñcu dobieg³ koñca, to ostatnie zadanie, jakie mam dla niej wykonaæ. W ostatniej partii mam dostarczyæ jej ³ososia, tuñczyka, posi³ku farmera oraz tarty grzybowe. Czas w koñcu zakoñczyæ tê szopkê! Dostarcz: £osoœ - 15x, Tuñczyk - 10x, Posi³ek farmera - 10x, Tarta grzybowa - 10x",
          tittle =  "Pomoc Kuchenna VI"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto sk³adniki, jakie mia³em ci dostarczyæ!",
            12,
            12,
            1,
            "Here are the ingredients I was supposed to deliver!",
            12,
            1
          ],
          [
            "Mo¿e jakaœ nagroda?",
            12,
            12,
            1,
            "Maybe a reward?",
            12,
            2
          ]
        ],
        target =  [
          [
            "Tak, to rzeczywiœcie wszystko. Bardzo dziêkujê za pomoc.",
            12,
            12,
            1,
            " Yes, these are indeed everything. Thank you very much for your help.",
            12,
            1
          ],
          [
            "Tak, proszê. To za pomoc.",
            12,
            12,
            1,
            "Yes, please. This is for your help.",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  15,
          instance =  "ITFO_FISH1",
          type =  "item"
        },
        {
          amount =  10,
          instance =  "ITFO_FISH2",
          type =  "item"
        },
        {
          amount =  10,
          instance =  "ITFO_MUSHROOMTART",
          type =  "item"
        },
        {
          amount =  10,
          instance =  "ITFO_FARMERMEAL",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  15,
          instance =  "ITFO_FISH1",
          type =  "removeItem"
        },
        {
          amount =  10,
          instance =  "ITFO_FISH2",
          type =  "removeItem"
        },
        {
          amount =  10,
          instance =  "ITFO_MUSHROOMTART",
          type =  "removeItem"
        },
        {
          amount =  10,
          instance =  "ITFO_FARMERMEAL",
          type =  "removeItem"
        },
        {
          amount =  250,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  7500,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered the ingredients to Erica.",
          tittle =  "Kitchen Aid VI"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em sk³adniki Erice.",
          tittle =  "Pomoc Kuchenna VI"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I need to pick up the pass to the city.",
    pl =  "Mam odebraæ przepustkê do miasta"
  },
  index =  "BURMISTRZ_PRZEPUSTKA",
  name =  {
    eng =  "City pass!",
    pl =  "Przepustka do miasta!"
  },
  source =  "NPC_WIOSKA_BURMISTRZ_RODRIEGER",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Czy jestem ju¿ gotowy do wyruszenia do miasta?",
            12,
            12,
            1,
            "Am I ready to head to the city now?",
            12,
            1
          ],
          [
            "Dziêkujê!",
            12,
            12,
            1,
            "Thank you!",
            12,
            2
          ],
          [
            "Rozumiem... Zajmê siê tym.",
            12,
            12,
            1,
            "I understand... I will take care of it.",
            12,
            3
          ]
        ],
        target =  [
          [
            "Popyta³em i stwierdzam, ¿e... Tak, dokona³eœ tego! Wszyscy wstawili siê za tob¹, a to oznacza, ¿e otrzymasz przepustkê do miasta wraz z moj¹ aprobat¹. ",
            12,
            12,
            1,
            "I have inquired, and I conclude that... Yes, you have done it! Everyone vouched for you, which means you will receive a city pass with my approval.",
            12,
            1
          ],
          [
            "Przygotuje stosowne dokumenty, jednak dopóki nie naprawimy portalu nie uda ci siê dostaæ do miasta.",
            12,
            12,
            1,
            "I will prepare the necessary documents, but until we fix the portal, you will not be able to get to the city.",
            12,
            2
          ],
          [
            "Haha, szybko siê uczysz! Porozmawiaj z Zulfurem, on powinien byæ w stanie ci pomóc.",
            12,
            12,
            1,
            "Haha, you learn quickly! Talk to Zulfur. He should be able to help you.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  30,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "BURMISTRZ_WZMOCNIENIE",
          questSource =  "NPC_WIOSKA_BURMISTRZ_RODRIEGER",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          mode =  "NPC",
          questIndex =  "SEDZIA_LIST",
          questSource =  "NPC_WIOSKA_SEDZIABALTHASAR",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          mode =  "NPC",
          questIndex =  "RINUS_RYTUAL_LAST",
          questSource =  "MAG_RINUS_QUEST",
          steps =  [
            [
              4,
              true
            ]
          ],
          type =  "completion"
        },
        {
          mode =  "NPC",
          questIndex =  "ATREUS_RYTUAL",
          questSource =  "NPC_WIOSKA_ATREUS",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I talked to the Mayor. He will issue the necessary documents for me to enter the city. He also mentioned that the portal needs fixing, otherwise, I will not be able to reach the city.",
          tittle =  "City pass!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Rozmawia³em z Burmistrzem, wystawi dla mnie odpowiednie dokumenty, abym móg³ dostaæ siê do miasta. Wspomnia³ te¿, ¿e trzeba naprawiæ portal, inaczej nie dostanê siê do miasta.",
          tittle =  "Przepustka do miasta!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Uda³o mi siê naprawiæ portal.",
            12,
            12,
            1,
            "I managed to fix the portal.",
            12,
            1
          ],
          [
            "Gdzie mam siê teraz udaæ?",
            12,
            12,
            1,
            "Where should I go now?",
            12,
            2
          ],
          [
            "Tak zrobiê, dziêkujê za wszystko!",
            12,
            12,
            1,
            "I will do that. Thank you for everything!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ, w tym czasie przygotowa³em dla ciebie dokumenty.",
            12,
            12,
            1,
            "You have done well. In the meantime, I have prepared the documents for you.",
            12,
            1
          ],
          [
            "Udaj siê do miejskiego gubernatora i dostarcz mu moj¹ aprobat¹. Na pewno ciê wys³ucha.",
            12,
            12,
            1,
            "Head to the city governor and present him with my approval. He will surely listen to you.",
            12,
            2
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "ATREUS_PORTAL",
          questSource =  "NPC_WIOSKA_ZULFUR",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST31",
          type =  "giveItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received the required documents from the Mayor. Now I can enter the city.",
          tittle =  "City pass!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Dosta³em wymagane dokumenty od Burmistrza, teraz mogê dostaæ siê do miasta",
          tittle =  "Przepustka do miasta!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "Daily Mission - Hunting",
    pl =  "Misja dzienna - Polowanie"
  },
  index =  "DAILY_WIOSKA_0",
  name =  {
    eng =  "Hunting (easy)",
    pl =  "Polowanie (³atwe)"
  },
  source =  "NPC_WIOSKA_ZLEC",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, ty! Masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, you! Do you have any tasks for me?",
            12,
            1
          ],
          [
            "Co mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do?",
            12,
            2
          ],
          [
            "W takim razie biorê siê do roboty!",
            12,
            12,
            1,
            "Alright, I will get to work then!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli jesteœ zainteresowany prac¹, to byæ mo¿e bêdê mia³ coœ dla ciebie.",
            12,
            12,
            1,
            "If you are interested in work, I might have something for you.",
            12,
            1
          ],
          [
            "Postêpuj zgodnie z wytycznymi mojej listy. #Podaje listê#",
            12,
            12,
            1,
            "Follow the guidelines on my list. #Hands over the list#",
            12,
            2
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  30,
          min =  5,
          type =  "level"
        }
      ],
      [QuestAction.SET] =  [
        {
          action =  "killed",
          index =  "SCAVENGER_00 ",
          type =  "insertCondition",
          value =  15
        },
        {
          action =  "killed",
          index =  "WOLF_13",
          type =  "insertCondition",
          value =  15
        },
        {
          action =  "killed",
          index =  "BLO_00",
          type =  "insertCondition",
          value =  15
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received a daily task to be completed by the end of the day. I follow the clues from the list provided by the client as part of the assignment I received from them! Scavanger - 15x, Old wolf - 15x, Krwiopijca - 15x",
          tittle =  "Hunting (easy)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em zadanie dzienne, które mam wykonaæ do koñca dnia. Pos³ugujê siê wskazówkami z listy, któr¹ otrzyma³em od zleceniodawcy w ramach zlecenia, które od niego otrzyma³em! Œcierwojad - 15x, Stary wilk - 15x, Krwiopijca - 15x",
          tittle =  "Polowanie (³atwe)"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Wykona³em twoje zadanie!",
            12,
            12,
            1,
            "I have completed your task!",
            12,
            1
          ],
          [
            "Otrzymam jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I receive any reward?",
            12,
            2
          ],
          [
            "Wrócê tu jutro!",
            12,
            12,
            1,
            "I will be back here tomorrow!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Faktycznie zosta³em o tym poinformowany. Dobra robota!",
            12,
            12,
            1,
            "Indeed, I was informed about it. Well done!",
            12,
            1
          ],
          [
            "Tak, oczywiœcie, zadanie zosta³o wykonane. #Podaje mu mieszek ze z³otem#",
            12,
            12,
            1,
            "Yes, of course, the task has been completed. #Hands him a pouch of gold#",
            12,
            2
          ],
          [
            "Bêdê czekaæ!",
            12,
            12,
            1,
            "I will be waiting!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          action =  "killed",
          index =  "SCAVENGER_00 ",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "WOLF_13",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "BLO_00",
          type =  "condition"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  150,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  500,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I have completed my task. I will only be able to accept another one tomorrow.",
          tittle =  "Hunting (easy)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Wykona³em swoje zadanie, kolejne bêdê móg³ przyj¹æ dopiero jutro.",
          tittle =  "Polowanie (³atwe)"
        }
      }
    }
  },
  type =  "DAILY"
}) 

 Quest({
  description =  {
    eng =  "Daily Mission - Alchemy",
    pl =  "Misja dzienna - Alchemia"
  },
  index =  "DAILY_WIOSKA_1",
  name =  {
    eng =  "Alchemy (easy)",
    pl =  "Alchemia (³atwe)"
  },
  source =  "NPC_WIOSKA_ZLEC",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, ty! Masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, you! Do you have any tasks for me?",
            12,
            1
          ],
          [
            "Co mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do?",
            12,
            2
          ],
          [
            "W takim razie biorê siê do roboty!",
            12,
            12,
            1,
            "Alright, I will get to work then!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli jesteœ zainteresowany prac¹, to byæ mo¿e bêdê mia³ coœ dla ciebie.",
            12,
            12,
            1,
            "If you are interested in work, I might have something for you.",
            12,
            1
          ],
          [
            "Postêpuj zgodnie z wytycznymi mojej listy. #Podaje listê#",
            12,
            12,
            1,
            "Follow the guidelines on my list. #Hands over the list#",
            12,
            2
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  30,
          min =  5,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received a daily task to be completed by the end of the day. I follow the clues from the list provided by the client as part of the assignment I received from them! Essence of healing - 10x, Mana essence - 10x",
          tittle =  "Alchemy (easy)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em zadanie dzienne, które mam wykonaæ do koñca dnia. Pos³ugujê siê wskazówkami z listy, któr¹ otrzyma³em od zleceniodawcy w ramach zlecenia, które od niego otrzyma³em! Esencja lecznicza - 10x, Esencja many - 10x",
          tittle =  "Alchemia (³atwe)"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Wykona³em twoje zadanie!",
            12,
            12,
            1,
            "I have completed your task!",
            12,
            1
          ],
          [
            "Otrzymam jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I receive any reward?",
            12,
            2
          ],
          [
            "Wrócê tu jutro!",
            12,
            12,
            1,
            "I will be back here tomorrow!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Faktycznie zosta³em o tym poinformowany. Dobra robota!",
            12,
            12,
            1,
            "Indeed, I was informed about it. Well done!",
            12,
            1
          ],
          [
            "Tak, oczywiœcie, zadanie zosta³o wykonane. #Podaje mu mieszek ze z³otem#",
            12,
            12,
            1,
            "Yes, of course, the task has been completed. #Hands him a pouch of gold#",
            12,
            2
          ],
          [
            "Bêdê czekaæ!",
            12,
            12,
            1,
            "I will be waiting!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  5,
          instance =  "ITPO_HEALTH_01",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITPO_MANA_01",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  5,
          instance =  "ITPO_HEALTH_01",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITPO_MANA_01",
          type =  "removeItem"
        },
        {
          amount =  150,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  500,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I have completed my task. I will only be able to accept another one tomorrow.",
          tittle =  "Alchemy (easy)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Wykona³em swoje zadanie, kolejne bêdê móg³ przyj¹æ dopiero jutro.",
          tittle =  "Alchemia (³atwe)"
        }
      }
    }
  },
  type =  "DAILY"
}) 

 Quest({
  description =  {
    eng =  "Daily Mission - Collecting herbs",
    pl =  "Misja dzienna - Zbieranie roœlin"
  },
  index =  "DAILY_WIOSKA_2",
  name =  {
    eng =  "Collecting herbs (easy)",
    pl =  "Zbieranie roœlin (³atwe)"
  },
  source =  "NPC_WIOSKA_ZLEC",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, ty! Masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, you! Do you have any tasks for me?",
            12,
            1
          ],
          [
            "Co mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do?",
            12,
            2
          ],
          [
            "W takim razie biorê siê do roboty!",
            12,
            12,
            1,
            "Alright, I will get to work then!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli jesteœ zainteresowany prac¹, to byæ mo¿e bêdê mia³ coœ dla ciebie.",
            12,
            12,
            1,
            "If you are interested in work, I might have something for you.",
            12,
            1
          ],
          [
            "Postêpuj zgodnie z wytycznymi mojej listy. #Podaje listê#",
            12,
            12,
            1,
            "Follow the guidelines on my list. #Hands over the list#",
            12,
            2
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  30,
          min =  5,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received a daily task to be completed by the end of the day. I follow the clues from the list provided by the client as part of the assignment I received from them! Healing plant - 5x, Fire nettle - 5x",
          tittle =  "Collecting herbs (easy)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em zadanie dzienne, które mam wykonaæ do koñca dnia. Pos³ugujê siê wskazówkami z listy, któr¹ otrzyma³em od zleceniodawcy w ramach zlecenia, które od niego otrzyma³em! Roœlina lecznica - 5x, Ognista pokrzywa - 5x",
          tittle =  "Zbieranie roœlin (³atwe)"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Wykona³em twoje zadanie!",
            12,
            12,
            1,
            "I have completed your task!",
            12,
            1
          ],
          [
            "Otrzymam jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I receive any reward?",
            12,
            2
          ],
          [
            "Wrócê tu jutro!",
            12,
            12,
            1,
            "I will be back here tomorrow!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Faktycznie zosta³em o tym poinformowany. Dobra robota!",
            12,
            12,
            1,
            "Indeed, I was informed about it. Well done!",
            12,
            1
          ],
          [
            "Tak, oczywiœcie, zadanie zosta³o wykonane. #Podaje mu mieszek ze z³otem#",
            12,
            12,
            1,
            "Yes, of course, the task has been completed. #Hands him a pouch of gold#",
            12,
            2
          ],
          [
            "Bêdê czekaæ!",
            12,
            12,
            1,
            "I will be waiting!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  5,
          instance =  "ITHERB_ROSLINAL",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITHERB_OGNISTAP",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  5,
          instance =  "ITHERB_ROSLINAL",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITHERB_OGNISTAP",
          type =  "removeItem"
        },
        {
          amount =  150,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  500,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I have completed my task. I will only be able to accept another one tomorrow.",
          tittle =  "Collecting herbs (easy)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Wykona³em swoje zadanie, kolejne bêdê móg³ przyj¹æ dopiero jutro.",
          tittle =  "Zbieranie roœlin (³atwe)"
        }
      }
    }
  },
  type =  "DAILY"
}) 

 Quest({
  description =  {
    eng =  "Daily Mission - Mining",
    pl =  "Misja dzienna - Górnictwo"
  },
  index =  "DAILY_WIOSKA_3",
  name =  {
    eng =  "Mining (easy)",
    pl =  "Górnictwo (³atwe)"
  },
  source =  "NPC_WIOSKA_ZLEC",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, ty! Masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, you! Do you have any tasks for me?",
            12,
            1
          ],
          [
            "Co mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do?",
            12,
            2
          ],
          [
            "W takim razie biorê siê do roboty!",
            12,
            12,
            1,
            "Alright, I will get to work then!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli jesteœ zainteresowany prac¹, to byæ mo¿e bêdê mia³ coœ dla ciebie.",
            12,
            12,
            1,
            "If you are interested in work, I might have something for you.",
            12,
            1
          ],
          [
            "Postêpuj zgodnie z wytycznymi mojej listy. #Podaje listê#",
            12,
            12,
            1,
            "Follow the guidelines on my list. #Hands over the list#",
            12,
            2
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  30,
          min =  5,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received a daily task to be completed by the end of the day. I follow the clues from the list provided by the client as part of the assignment I received from them! Nuuget of iron ore - 15x",
          tittle =  "Mining (easy)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em zadanie dzienne, które mam wykonaæ do koñca dnia. Pos³ugujê siê wskazówkami z listy, któr¹ otrzyma³em od zleceniodawcy w ramach zlecenia, które od niego otrzyma³em! Bry³ka ¿elaza - 15x",
          tittle =  "Górnictwo (³atwe)"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Wykona³em twoje zadanie!",
            12,
            12,
            1,
            "I have completed your task!",
            12,
            1
          ],
          [
            "Otrzymam jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I receive any reward?",
            12,
            2
          ],
          [
            "Wrócê tu jutro!",
            12,
            12,
            1,
            "I will be back here tomorrow!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Faktycznie zosta³em o tym poinformowany. Dobra robota!",
            12,
            12,
            1,
            "Indeed, I was informed about it. Well done!",
            12,
            1
          ],
          [
            "Tak, oczywiœcie, zadanie zosta³o wykonane. #Podaje mu mieszek ze z³otem#",
            12,
            12,
            1,
            "Yes, of course, the task has been completed. #Hands him a pouch of gold#",
            12,
            2
          ],
          [
            "Bêdê czekaæ!",
            12,
            12,
            1,
            "I will be waiting!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  15,
          instance =  "ITMI_IRONORE",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  15,
          instance =  "ITMI_IRONORE",
          type =  "removeItem"
        },
        {
          amount =  150,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  500,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I have completed my task. I will only be able to accept another one tomorrow.",
          tittle =  "Mining (easy)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Wykona³em swoje zadanie, kolejne bêdê móg³ przyj¹æ dopiero jutro.",
          tittle =  "Górnictwo (³atwe)"
        }
      }
    }
  },
  type =  "DAILY"
}) 

 Quest({
  description =  {
    eng =  "Daily Mission - Fishing",
    pl =  "Misja dzienna - Rybo³ówstwo"
  },
  index =  "DAILY_WIOSKA_4",
  name =  {
    eng =  "Fishing (easy)",
    pl =  "Rybo³ówstwo (³atwe)"
  },
  source =  "NPC_WIOSKA_ZLEC",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, ty! Masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, you! Do you have any tasks for me?",
            12,
            1
          ],
          [
            "Co mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do?",
            12,
            2
          ],
          [
            "W takim razie biorê siê do roboty!",
            12,
            12,
            1,
            "Alright, I will get to work then!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli jesteœ zainteresowany prac¹, to byæ mo¿e bêdê mia³ coœ dla ciebie.",
            12,
            12,
            1,
            "If you are interested in work, I might have something for you.",
            12,
            1
          ],
          [
            "Postêpuj zgodnie z wytycznymi mojej listy. #Podaje listê#",
            12,
            12,
            1,
            "Follow the guidelines on my list. #Hands over the list#",
            12,
            2
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  30,
          min =  5,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received a daily task to be completed by the end of the day. I follow the clues from the list provided by the client as part of the assignment I received from them! Trout - 10x, Cod - 10x",
          tittle =  "Fishing (easy)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em zadanie dzienne, które mam wykonaæ do koñca dnia. Pos³ugujê siê wskazówkami z listy, któr¹ otrzyma³em od zleceniodawcy w ramach zlecenia, które od niego otrzyma³em! Pstr¹g - 10x, Dorsz - 10x",
          tittle =  "Rybo³ówstwo (³atwe)"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Wykona³em twoje zadanie!",
            12,
            12,
            1,
            "I have completed your task!",
            12,
            1
          ],
          [
            "Otrzymam jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I receive any reward?",
            12,
            2
          ],
          [
            "Wrócê tu jutro!",
            12,
            12,
            1,
            "I will be back here tomorrow!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Faktycznie zosta³em o tym poinformowany. Dobra robota!",
            12,
            12,
            1,
            "Indeed, I was informed about it. Well done!",
            12,
            1
          ],
          [
            "Tak, oczywiœcie, zadanie zosta³o wykonane. #Podaje mu mieszek ze z³otem#",
            12,
            12,
            1,
            "Yes, of course, the task has been completed. #Hands him a pouch of gold#",
            12,
            2
          ],
          [
            "Bêdê czekaæ!",
            12,
            12,
            1,
            "I will be waiting!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  10,
          instance =  "ITFO_FISH1",
          type =  "item"
        },
        {
          amount =  10,
          instance =  "ITFO_FISH2",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  10,
          instance =  "ITFO_FISH1",
          type =  "removeItem"
        },
        {
          amount =  10,
          instance =  "ITFO_FISH2",
          type =  "removeItem"
        },
        {
          amount =  150,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  500,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I have completed my task. I will only be able to accept another one tomorrow.",
          tittle =  "Fishing (easy)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Wykona³em swoje zadanie, kolejne bêdê móg³ przyj¹æ dopiero jutro.",
          tittle =  "Rybo³ówstwo (³atwe)"
        }
      }
    }
  },
  type =  "DAILY"
}) 

 Quest({
  description =  {
    eng =  "Daily Mission - Collecting trophies",
    pl =  "Misja dzienna - Zbieranie trofeów"
  },
  index =  "DAILY_WIOSKA_5",
  name =  {
    eng =  "Collecting trophies (easy)",
    pl =  "Zbieranie trofeów (³atwe)"
  },
  source =  "NPC_WIOSKA_ZLEC",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, ty! Masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, you! Do you have any tasks for me?",
            12,
            1
          ],
          [
            "Co mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do?",
            12,
            2
          ],
          [
            "W takim razie biorê siê do roboty!",
            12,
            12,
            1,
            "Alright, I will get to work then!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli jesteœ zainteresowany prac¹, to byæ mo¿e bêdê mia³ coœ dla ciebie.",
            12,
            12,
            1,
            "If you are interested in work, I might have something for you.",
            12,
            1
          ],
          [
            "Postêpuj zgodnie z wytycznymi mojej listy. #Podaje listê#",
            12,
            12,
            1,
            "Follow the guidelines on my list. #Hands over the list#",
            12,
            2
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  30,
          min =  5,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received a daily task to be completed by the end of the day. I follow the clues from the list provided by the client as part of the assignment I received from them! Scavanger claw - 10x, Wolf skin - 10x, Molerat fat - 10x",
          tittle =  "Collecting trophies (easy)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em zadanie dzienne, które mam wykonaæ do koñca dnia. Pos³ugujê siê wskazówkami z listy, któr¹ otrzyma³em od zleceniodawcy w ramach zlecenia, które od niego otrzyma³em! Pazur œcierwojada - 10x, Skóra wilka - 10x, Sad³o kretoszczura - 10x",
          tittle =  "Zbieranie trofeów (³atwe)"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Wykona³em twoje zadanie!",
            12,
            12,
            1,
            "I have completed your task!",
            12,
            1
          ],
          [
            "Otrzymam jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I receive any reward?",
            12,
            2
          ],
          [
            "Wrócê tu jutro!",
            12,
            12,
            1,
            "I will be back here tomorrow!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Faktycznie zosta³em o tym poinformowany. Dobra robota!",
            12,
            12,
            1,
            "Indeed, I was informed about it. Well done!",
            12,
            1
          ],
          [
            "Tak, oczywiœcie, zadanie zosta³o wykonane. #Podaje mu mieszek ze z³otem#",
            12,
            12,
            1,
            "Yes, of course, the task has been completed. #Hands him a pouch of gold#",
            12,
            2
          ],
          [
            "Bêdê czekaæ!",
            12,
            12,
            1,
            "I will be waiting!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  10,
          instance =  "ITAT_SCAVENGERCLAW",
          type =  "item"
        },
        {
          amount =  10,
          instance =  "ITAT_WOLFFUR",
          type =  "item"
        },
        {
          amount =  10,
          instance =  "ITAT_MOLERATTOWEL",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  10,
          instance =  "ITAT_SCAVENGERCLAW",
          type =  "removeItem"
        },
        {
          amount =  10,
          instance =  "ITAT_WOLFFUR",
          type =  "removeItem"
        },
        {
          amount =  10,
          instance =  "ITAT_MOLERATTOWEL",
          type =  "removeItem"
        },
        {
          amount =  150,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  500,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I have completed my task. I will only be able to accept another one tomorrow.",
          tittle =  "Collecting trophies (easy)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Wykona³em swoje zadanie, kolejne bêdê móg³ przyj¹æ dopiero jutro.",
          tittle =  "Zbieranie trofeów (³atwe)"
        }
      }
    }
  },
  type =  "DAILY"
}) 

 Quest({
  description =  {
    eng =  "Daily Mission - Hunting",
    pl =  "Misja dzienna - Polowanie"
  },
  index =  "DAILY_WIOSKA_6",
  name =  {
    eng =  "Hunting (hard)",
    pl =  "Polowanie (trudne)"
  },
  source =  "NPC_WIOSKA_ZLEC",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, ty! Masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, you! Do you have any tasks for me?",
            12,
            1
          ],
          [
            "Co mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do?",
            12,
            2
          ],
          [
            "W takim razie biorê siê do roboty!",
            12,
            12,
            1,
            "Alright, I will get to work then!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli jesteœ zainteresowany prac¹, to byæ mo¿e bêdê mia³ coœ dla ciebie.",
            12,
            12,
            1,
            "If you are interested in work, I might have something for you.",
            12,
            1
          ],
          [
            "Postêpuj zgodnie z wytycznymi mojej listy. #Podaje listê#",
            12,
            12,
            1,
            "Follow the guidelines on my list. #Hands over the list#",
            12,
            2
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  30,
          min =  5,
          type =  "level"
        }
      ],
      [QuestAction.SET] =  [
        {
          action =  "condition",
          index =  "LURKER_00",
          type =  "insertCondition",
          value =  25
        },
        {
          action =  "condition",
          index =  "WARAN_00",
          type =  "insertCondition",
          value =  25
        },
        {
          action =  "condition",
          index =  "SNAPPERO_12",
          type =  "insertCondition",
          value =  25
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received a daily task to be completed by the end of the day. I follow the clues from the list provided by the client as part of the assignment I received from them! Lurker - 25x, Waran - 25x, Snapper - 25x",
          tittle =  "Hunting (hard)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em zadanie dzienne, które mam wykonaæ do koñca dnia. Pos³ugujê siê wskazówkami z listy, któr¹ otrzyma³em od zleceniodawcy w ramach zlecenia, które od niego otrzyma³em! Topielec - 25x, Jaszczur - 25x, Zêbacz - 25x",
          tittle =  "Polowanie (trudne)"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Wykona³em twoje zadanie!",
            12,
            12,
            1,
            "I have completed your task!",
            12,
            1
          ],
          [
            "Otrzymam jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I receive any reward?",
            12,
            2
          ],
          [
            "Wrócê tu jutro!",
            12,
            12,
            1,
            "I will be back here tomorrow!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Faktycznie zosta³em o tym poinformowany. Dobra robota!",
            12,
            12,
            1,
            "Indeed, I was informed about it. Well done!",
            12,
            1
          ],
          [
            "Tak, oczywiœcie, zadanie zosta³o wykonane. #Podaje mu mieszek ze z³otem#",
            12,
            12,
            1,
            "Yes, of course, the task has been completed. #Hands him a pouch of gold#",
            12,
            2
          ],
          [
            "Bêdê czekaæ!",
            12,
            12,
            1,
            "I will be waiting!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          index =  "LURKER_00",
          type =  "condition"
        },
        {
          index =  "WARAN_00",
          type =  "condition"
        },
        {
          index =  "SNAPPERO_12",
          type =  "condition"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  300,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  750,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I have completed my task. I will only be able to accept another one tomorrow.",
          tittle =  "Hunting (hard)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Wykona³em swoje zadanie, kolejne bêdê móg³ przyj¹æ dopiero jutro.",
          tittle =  "Polowanie (trudne)"
        }
      }
    }
  },
  type =  "DAILY"
}) 

 Quest({
  description =  {
    eng =  "Daily Mission - Alchemy",
    pl =  "Misja dzienna - Alchemia"
  },
  index =  "DAILY_WIOSKA_7",
  name =  {
    eng =  "Alchemy (hard)",
    pl =  "Alchemia (trudne)"
  },
  source =  "NPC_WIOSKA_ZLEC",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, ty! Masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, you! Do you have any tasks for me?",
            12,
            1
          ],
          [
            "Co mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do?",
            12,
            2
          ],
          [
            "W takim razie biorê siê do roboty!",
            12,
            12,
            1,
            "Alright, I will get to work then!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli jesteœ zainteresowany prac¹, to byæ mo¿e bêdê mia³ coœ dla ciebie.",
            12,
            12,
            1,
            "If you are interested in work, I might have something for you.",
            12,
            1
          ],
          [
            "Postêpuj zgodnie z wytycznymi mojej listy. #Podaje listê#",
            12,
            12,
            1,
            "Follow the guidelines on my list. #Hands over the list#",
            12,
            2
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  30,
          min =  5,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received a daily task to be completed by the end of the day. I follow the clues from the list provided by the client as part of the assignment I received from them! Essence of healing - 25x, Mana essence - 25x",
          tittle =  "Alchemy (hard)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em zadanie dzienne, które mam wykonaæ do koñca dnia. Pos³ugujê siê wskazówkami z listy, któr¹ otrzyma³em od zleceniodawcy w ramach zlecenia, które od niego otrzyma³em! Esencja lecznicza - 25x, Esencja many - 25x",
          tittle =  "Alchemia (trudne)"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Wykona³em twoje zadanie!",
            12,
            12,
            1,
            "I have completed your task!",
            12,
            1
          ],
          [
            "Otrzymam jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I receive any reward?",
            12,
            2
          ],
          [
            "Wrócê tu jutro!",
            12,
            12,
            1,
            "I will be back here tomorrow!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Faktycznie zosta³em o tym poinformowany. Dobra robota!",
            12,
            12,
            1,
            "Indeed, I was informed about it. Well done!",
            12,
            1
          ],
          [
            "Tak, oczywiœcie, zadanie zosta³o wykonane. #Podaje mu mieszek ze z³otem#",
            12,
            12,
            1,
            "Yes, of course, the task has been completed. #Hands him a pouch of gold#",
            12,
            2
          ],
          [
            "Bêdê czekaæ!",
            12,
            12,
            1,
            "I will be waiting!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  25,
          instance =  "ITPO_HEALTH_01",
          type =  "item"
        },
        {
          amount =  25,
          instance =  "ITPO_MANA_01",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  25,
          instance =  "ITPO_HEALTH_01",
          type =  "removeItem"
        },
        {
          amount =  25,
          instance =  "ITPO_MANA_01",
          type =  "removeItem"
        },
        {
          amount =  300,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  750,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I have completed my task. I will only be able to accept another one tomorrow.",
          tittle =  "Alchemy (hard)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Wykona³em swoje zadanie, kolejne bêdê móg³ przyj¹æ dopiero jutro.",
          tittle =  "Alchemia (trudne)"
        }
      }
    }
  },
  type =  "DAILY"
}) 

 Quest({
  description =  {
    eng =  "Daily Mission - Collecting herbs",
    pl =  "Misja dzienna - Zbieranie roœlin"
  },
  index =  "DAILY_WIOSKA_8",
  name =  {
    eng =  "Collecting herbs (hard)",
    pl =  "Zbieranie roœlin (trudne)"
  },
  source =  "NPC_WIOSKA_ZLEC",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, ty! Masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, you! Do you have any tasks for me?",
            12,
            1
          ],
          [
            "Co mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do?",
            12,
            2
          ],
          [
            "W takim razie biorê siê do roboty!",
            12,
            12,
            1,
            "Alright, I will get to work then!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli jesteœ zainteresowany prac¹, to byæ mo¿e bêdê mia³ coœ dla ciebie.",
            12,
            12,
            1,
            "If you are interested in work, I might have something for you.",
            12,
            1
          ],
          [
            "Postêpuj zgodnie z wytycznymi mojej listy. #Podaje listê#",
            12,
            12,
            1,
            "Follow the guidelines on my list. #Hands over the list#",
            12,
            2
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  30,
          min =  5,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received a daily task to be completed by the end of the day. I follow the clues from the list provided by the client as part of the assignment I received from them! Healing herb - 15x, Fireweed - 15x",
          tittle =  "Collecting herbs (hard)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em zadanie dzienne, które mam wykonaæ do koñca dnia. Pos³ugujê siê wskazówkami z listy, któr¹ otrzyma³em od zleceniodawcy w ramach zlecenia, które od niego otrzyma³em! Ziele lecznicze - 15x, Ogniste ziele - 15x",
          tittle =  "Zbieranie roœlin (trudne)"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Wykona³em twoje zadanie!",
            12,
            12,
            1,
            "I have completed your task!",
            12,
            1
          ],
          [
            "Otrzymam jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I receive any reward?",
            12,
            2
          ],
          [
            "Wrócê tu jutro!",
            12,
            12,
            1,
            "I will be back here tomorrow!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Faktycznie zosta³em o tym poinformowany. Dobra robota!",
            12,
            12,
            1,
            "Indeed, I was informed about it. Well done!",
            12,
            1
          ],
          [
            "Tak, oczywiœcie, zadanie zosta³o wykonane. #Podaje mu mieszek ze z³otem#",
            12,
            12,
            1,
            "Yes, of course, the task has been completed. #Hands him a pouch of gold#",
            12,
            2
          ],
          [
            "Bêdê czekaæ!",
            12,
            12,
            1,
            "I will be waiting!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  15,
          instance =  "ITHERB_ZIELEL",
          type =  "item"
        },
        {
          amount =  15,
          instance =  "ITHERB_OGNISTEZ",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  15,
          instance =  "ITHERB_ZIELEL",
          type =  "removeItem"
        },
        {
          amount =  15,
          instance =  "ITHERB_OGNISTEZ",
          type =  "removeItem"
        },
        {
          amount =  300,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  750,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I have completed my task. I will only be able to accept another one tomorrow.",
          tittle =  "Collecting herbs (hard)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Wykona³em swoje zadanie, kolejne bêdê móg³ przyj¹æ dopiero jutro.",
          tittle =  "Zbieranie roœlin (trudne)"
        }
      }
    }
  },
  type =  "DAILY"
}) 

 Quest({
  description =  {
    eng =  "Daily Mission - Mining",
    pl =  "Misja dzienna - Górnictwo"
  },
  index =  "DAILY_WIOSKA_9",
  name =  {
    eng =  "Mining (hard)",
    pl =  "Górnictwo (trudne)"
  },
  source =  "NPC_WIOSKA_ZLEC",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, ty! Masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, you! Do you have any tasks for me?",
            12,
            1
          ],
          [
            "Co mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do?",
            12,
            2
          ],
          [
            "W takim razie biorê siê do roboty!",
            12,
            12,
            1,
            "Alright, I will get to work then!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli jesteœ zainteresowany prac¹, to byæ mo¿e bêdê mia³ coœ dla ciebie.",
            12,
            12,
            1,
            "If you are interested in work, I might have something for you.",
            12,
            1
          ],
          [
            "Postêpuj zgodnie z wytycznymi mojej listy. #Podaje listê#",
            12,
            12,
            1,
            "Follow the guidelines on my list. #Hands over the list#",
            12,
            2
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  30,
          min =  5,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received a daily task to be completed by the end of the day. I follow the clues from the list provided by the client as part of the assignment I received from them! Nuuget of iron ore - 25x",
          tittle =  "Mining (hard)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em zadanie dzienne, które mam wykonaæ do koñca dnia. Pos³ugujê siê wskazówkami z listy, któr¹ otrzyma³em od zleceniodawcy w ramach zlecenia, które od niego otrzyma³em! Bry³ka ¿elaza - 25x",
          tittle =  "Górnictwo (trudne)"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Wykona³em twoje zadanie!",
            12,
            12,
            1,
            "I have completed your task!",
            12,
            1
          ],
          [
            "Otrzymam jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I receive any reward?",
            12,
            2
          ],
          [
            "Wrócê tu jutro!",
            12,
            12,
            1,
            "I will be back here tomorrow!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Faktycznie zosta³em o tym poinformowany. Dobra robota!",
            12,
            12,
            1,
            "Indeed, I was informed about it. Well done!",
            12,
            1
          ],
          [
            "Tak, oczywiœcie, zadanie zosta³o wykonane. #Podaje mu mieszek ze z³otem#",
            12,
            12,
            1,
            "Yes, of course, the task has been completed. #Hands him a pouch of gold#",
            12,
            2
          ],
          [
            "Bêdê czekaæ!",
            12,
            12,
            1,
            "I will be waiting!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  25,
          instance =  "ITMI_IRONORE",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  25,
          instance =  "ITMI_IRONORE",
          type =  "removeItem"
        },
        {
          amount =  300,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  750,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I have completed my task. I will only be able to accept another one tomorrow.",
          tittle =  "Mining (hard)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Wykona³em swoje zadanie, kolejne bêdê móg³ przyj¹æ dopiero jutro.",
          tittle =  "Górnictwo (trudne)"
        }
      }
    }
  },
  type =  "DAILY"
}) 

 Quest({
  description =  {
    eng =  "Daily Mission - Fishing",
    pl =  "Misja dzienna - Rybo³ówstwo"
  },
  index =  "DAILY_WIOSKA_10",
  name =  {
    eng =  "Fishing (hard)",
    pl =  "Rybo³ówstwo (trudne)"
  },
  source =  "NPC_WIOSKA_ZLEC",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, ty! Masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, you! Do you have any tasks for me?",
            12,
            1
          ],
          [
            "Co mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do?",
            12,
            2
          ],
          [
            "W takim razie biorê siê do roboty!",
            12,
            12,
            1,
            "Alright, I will get to work then!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli jesteœ zainteresowany prac¹, to byæ mo¿e bêdê mia³ coœ dla ciebie.",
            12,
            12,
            1,
            "If you are interested in work, I might have something for you.",
            12,
            1
          ],
          [
            "Postêpuj zgodnie z wytycznymi mojej listy. #Podaje listê#",
            12,
            12,
            1,
            "Follow the guidelines on my list. #Hands over the list#",
            12,
            2
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  30,
          min =  5,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received a daily task to be completed by the end of the day. I follow the clues from the list provided by the client as part of the assignment I received from them! Pike - 10x, Piranha - 10x",
          tittle =  "Fishing (hard)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em zadanie dzienne, które mam wykonaæ do koñca dnia. Pos³ugujê siê wskazówkami z listy, któr¹ otrzyma³em od zleceniodawcy w ramach zlecenia, które od niego otrzyma³em! Szczupak - 10x, Pirania - 10x",
          tittle =  "Rybo³ówstwo (trudne)"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Wykona³em twoje zadanie!",
            12,
            12,
            1,
            "I have completed your task!",
            12,
            1
          ],
          [
            "Otrzymam jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I receive any reward?",
            12,
            2
          ],
          [
            "Wrócê tu jutro!",
            12,
            12,
            1,
            "I will be back here tomorrow!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Faktycznie zosta³em o tym poinformowany. Dobra robota!",
            12,
            12,
            1,
            "Indeed, I was informed about it. Well done!",
            12,
            1
          ],
          [
            "Tak, oczywiœcie, zadanie zosta³o wykonane. #Podaje mu mieszek ze z³otem#",
            12,
            12,
            1,
            "Yes, of course, the task has been completed. #Hands him a pouch of gold#",
            12,
            2
          ],
          [
            "Bêdê czekaæ!",
            12,
            12,
            1,
            "I will be waiting!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  10,
          instance =  "ITFO_FISH3",
          type =  "item"
        },
        {
          amount =  10,
          instance =  "ITFO_FISH4",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  10,
          instance =  "ITFO_FISH3",
          type =  "removeItem"
        },
        {
          amount =  10,
          instance =  "ITFO_FISH4",
          type =  "removeItem"
        },
        {
          amount =  300,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  750,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I have completed my task. I will only be able to accept another one tomorrow.",
          tittle =  "Fishing (hard)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Wykona³em swoje zadanie, kolejne bêdê móg³ przyj¹æ dopiero jutro.",
          tittle =  "Rybo³ówstwo (trudne)"
        }
      }
    }
  },
  type =  "DAILY"
}) 

 Quest({
  description =  {
    eng =  "Daily Mission - Collecting trophies",
    pl =  "Misja dzienna - Zbieranie trofeów"
  },
  index =  "DAILY_WIOSKA_11",
  name =  {
    eng =  "Collecting trophies (hard)",
    pl =  "Zbieranie trofeów (trudne)"
  },
  source =  "NPC_WIOSKA_ZLEC",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, ty! Masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, you! Do you have any tasks for me?",
            12,
            1
          ],
          [
            "Co mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do?",
            12,
            2
          ],
          [
            "W takim razie biorê siê do roboty!",
            12,
            12,
            1,
            "Alright, I will get to work then!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli jesteœ zainteresowany prac¹, to byæ mo¿e bêdê mia³ coœ dla ciebie.",
            12,
            12,
            1,
            "If you are interested in work, I might have something for you.",
            12,
            1
          ],
          [
            "Postêpuj zgodnie z wytycznymi mojej listy. #Podaje listê#",
            12,
            12,
            1,
            "Follow the guidelines on my list. #Hands over the list#",
            12,
            2
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  30,
          min =  5,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received a daily task to be completed by the end of the day. I follow the clues from the list provided by the client as part of the assignment I received from them! Lurker claw - 15x, Insect meat - 15x, Wolf skin - 15x",
          tittle =  "Collecting trophies (hard)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em zadanie dzienne, które mam wykonaæ do koñca dnia. Pos³ugujê siê wskazówkami z listy, któr¹ otrzyma³em od zleceniodawcy w ramach zlecenia, które od niego otrzyma³em! Pazur topielca - 15x, Owadzie miêso - 15x, Skóra wilka - 15x",
          tittle =  "Zbieranie trofeów (trudne)"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Wykona³em twoje zadanie!",
            12,
            12,
            1,
            "I have completed your task!",
            12,
            1
          ],
          [
            "Otrzymam jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I receive any reward?",
            12,
            2
          ],
          [
            "Wrócê tu jutro!",
            12,
            12,
            1,
            "I will be back here tomorrow!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Faktycznie zosta³em o tym poinformowany. Dobra robota!",
            12,
            12,
            1,
            "Indeed, I was informed about it. Well done!",
            12,
            1
          ],
          [
            "Tak, oczywiœcie, zadanie zosta³o wykonane. #Podaje mu mieszek ze z³otem#",
            12,
            12,
            1,
            "Yes, of course, the task has been completed. #Hands him a pouch of gold#",
            12,
            2
          ],
          [
            "Bêdê czekaæ!",
            12,
            12,
            1,
            "I will be waiting!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  15,
          instance =  "ITAT_LURKERCLAW",
          type =  "item"
        },
        {
          amount =  15,
          instance =  "ITAT_MEATBUGFLESH",
          type =  "item"
        },
        {
          amount =  15,
          instance =  "ITAT_WOLFFUR",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  15,
          instance =  "ITAT_LURKERCLAW",
          type =  "removeItem"
        },
        {
          amount =  15,
          instance =  "ITAT_MEATBUGFLESH",
          type =  "removeItem"
        },
        {
          amount =  15,
          instance =  "ITAT_WOLFFUR",
          type =  "removeItem"
        },
        {
          amount =  300,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  750,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I have completed my task. I will only be able to accept another one tomorrow.",
          tittle =  "Collecting trophies (hard)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Wykona³em swoje zadanie, kolejne bêdê móg³ przyj¹æ dopiero jutro.",
          tittle =  "Zbieranie trofeów (trudne)"
        }
      }
    }
  },
  type =  "DAILY"
}) 

 Quest({
  description =  {
    eng =  "Daily Mission - Hunting",
    pl =  "Misja dzienna - Polowanie"
  },
  index =  "DAILY_WIOSKA_12",
  name =  {
    eng =  "Hunting (legendary)",
    pl =  "Polowanie (legendarne)"
  },
  source =  "NPC_WIOSKA_ZLEC",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, ty! Masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, you! Do you have any tasks for me?",
            12,
            1
          ],
          [
            "Co mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do?",
            12,
            2
          ],
          [
            "W takim razie biorê siê do roboty!",
            12,
            12,
            1,
            "Alright, I will get to work then!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli jesteœ zainteresowany prac¹, to byæ mo¿e bêdê mia³ coœ dla ciebie.",
            12,
            12,
            1,
            "If you are interested in work, I might have something for you.",
            12,
            1
          ],
          [
            "Postêpuj zgodnie z wytycznymi mojej listy. #Podaje listê#",
            12,
            12,
            1,
            "Follow the guidelines on my list. #Hands over the list#",
            12,
            2
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  30,
          min =  5,
          type =  "level"
        }
      ],
      [QuestAction.SET] =  [
        {
          action =  "condition",
          index =  "SNAPPERO_12",
          type =  "insertCondition",
          value =  35
        },
        {
          action =  "condition",
          index =  "GOBBO_WARRIOR_00",
          type =  "insertCondition",
          value =  35
        },
        {
          action =  "condition",
          index =  "POLNY_PELZACZ_00",
          type =  "insertCondition",
          value =  35
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received a daily task to be completed by the end of the day. I follow the clues from the list provided by the client as part of the assignment I received from them! Snipper - 35x, Goblin warrior - 35x, Mantis - 35x",
          tittle =  "Hunting (legendary)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em zadanie dzienne, które mam wykonaæ do koñca dnia. Pos³ugujê siê wskazówkami z listy, któr¹ otrzyma³em od zleceniodawcy w ramach zlecenia, które od niego otrzyma³em! Zêbacz - 35x, Goblin wojownik - 35x, Modliszka - 35x",
          tittle =  "Polowanie (legendarne)"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Wykona³em twoje zadanie!",
            12,
            12,
            1,
            "I have completed your task!",
            12,
            1
          ],
          [
            "Otrzymam jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I receive any reward?",
            12,
            2
          ],
          [
            "Wrócê tu jutro!",
            12,
            12,
            1,
            "I will be back here tomorrow!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Faktycznie zosta³em o tym poinformowany. Dobra robota!",
            12,
            12,
            1,
            "Indeed, I was informed about it. Well done!",
            12,
            1
          ],
          [
            "Tak, oczywiœcie, zadanie zosta³o wykonane. #Podaje mu mieszek ze z³otem#",
            12,
            12,
            1,
            "Yes, of course, the task has been completed. #Hands him a pouch of gold#",
            12,
            2
          ],
          [
            "Bêdê czekaæ!",
            12,
            12,
            1,
            "I will be waiting!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          index =  "SNAPPERO_12",
          type =  "condition"
        },
        {
          index =  "GOBBO_WARRIOR_00",
          type =  "condition"
        },
        {
          index =  "POLNY_PELZACZ_00",
          type =  "condition"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  500,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  1000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I have completed my task. I will only be able to accept another one tomorrow.",
          tittle =  "Hunting (legendary)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Wykona³em swoje zadanie, kolejne bêdê móg³ przyj¹æ dopiero jutro.",
          tittle =  "Polowanie (legendarne)"
        }
      }
    }
  },
  type =  "DAILY"
}) 

 Quest({
  description =  {
    eng =  "Daily Mission - Alchemy",
    pl =  "Misja dzienna - Alchemia"
  },
  index =  "DAILY_WIOSKA_13",
  name =  {
    eng =  "Alchemy (legendary)",
    pl =  "Alchemia (legendarne)"
  },
  source =  "NPC_WIOSKA_ZLEC",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, ty! Masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, you! Do you have any tasks for me?",
            12,
            1
          ],
          [
            "Co mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do?",
            12,
            2
          ],
          [
            "W takim razie biorê siê do roboty!",
            12,
            12,
            1,
            "Alright, I will get to work then!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli jesteœ zainteresowany prac¹, to byæ mo¿e bêdê mia³ coœ dla ciebie.",
            12,
            12,
            1,
            "If you are interested in work, I might have something for you.",
            12,
            1
          ],
          [
            "Postêpuj zgodnie z wytycznymi mojej listy. #Podaje listê#",
            12,
            12,
            1,
            "Follow the guidelines on my list. #Hands over the list#",
            12,
            2
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  30,
          min =  5,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received a daily task to be completed by the end of the day. I follow the clues from the list provided by the client as part of the assignment I received from them! Essence of healing - 50x, Mana essence - 50x",
          tittle =  "Alchemy (legendary)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em zadanie dzienne, które mam wykonaæ do koñca dnia. Pos³ugujê siê wskazówkami z listy, któr¹ otrzyma³em od zleceniodawcy w ramach zlecenia, które od niego otrzyma³em! Esencja lecznicza - 50x, Esencja many - 50x",
          tittle =  "Alchemia (legendarne)"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Wykona³em twoje zadanie!",
            12,
            12,
            1,
            "I have completed your task!",
            12,
            1
          ],
          [
            "Otrzymam jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I receive any reward?",
            12,
            2
          ],
          [
            "Wrócê tu jutro!",
            12,
            12,
            1,
            "I will be back here tomorrow!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Faktycznie zosta³em o tym poinformowany. Dobra robota!",
            12,
            12,
            1,
            "Indeed, I was informed about it. Well done!",
            12,
            1
          ],
          [
            "Tak, oczywiœcie, zadanie zosta³o wykonane. #Podaje mu mieszek ze z³otem#",
            12,
            12,
            1,
            "Yes, of course, the task has been completed. #Hands him a pouch of gold#",
            12,
            2
          ],
          [
            "Bêdê czekaæ!",
            12,
            12,
            1,
            "I will be waiting!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  50,
          instance =  "ITPO_HEALTH_01",
          type =  "item"
        },
        {
          amount =  50,
          instance =  "ITPO_MANA_01",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  50,
          instance =  "ITPO_HEALTH_01",
          type =  "removeItem"
        },
        {
          amount =  50,
          instance =  "ITPO_MANA_01",
          type =  "removeItem"
        },
        {
          amount =  500,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  1000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I have completed my task. I will only be able to accept another one tomorrow.",
          tittle =  "Alchemy (legendary)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Wykona³em swoje zadanie, kolejne bêdê móg³ przyj¹æ dopiero jutro.",
          tittle =  "Alchemia (legendarne)"
        }
      }
    }
  },
  type =  "DAILY"
}) 

 Quest({
  description =  {
    eng =  "Daily Mission - Collecting herbs",
    pl =  "Misja dzienna - Zbieranie roœlin"
  },
  index =  "DAILY_WIOSKA_14",
  name =  {
    eng =  "Collecting herbs (legendary)",
    pl =  "Zbieranie roœlin (legendarne)"
  },
  source =  "NPC_WIOSKA_ZLEC",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, ty! Masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, you! Do you have any tasks for me?",
            12,
            1
          ],
          [
            "Co mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do?",
            12,
            2
          ],
          [
            "W takim razie biorê siê do roboty!",
            12,
            12,
            1,
            "Alright, I will get to work then!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli jesteœ zainteresowany prac¹, to byæ mo¿e bêdê mia³ coœ dla ciebie.",
            12,
            12,
            1,
            "If you are interested in work, I might have something for you.",
            12,
            1
          ],
          [
            "Postêpuj zgodnie z wytycznymi mojej listy. #Podaje listê#",
            12,
            12,
            1,
            "Follow the guidelines on my list. #Hands over the list#",
            12,
            2
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  30,
          min =  5,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received a daily task to be completed by the end of the day. I follow the clues from the list provided by the client as part of the assignment I received from them! King sorrel - 5x, Dragonroot - 5x, Healing root - 15x",
          tittle =  "Collecting herbs (legendary)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em zadanie dzienne, które mam wykonaæ do koñca dnia. Pos³ugujê siê wskazówkami z listy, któr¹ otrzyma³em od zleceniodawcy w ramach zlecenia, które od niego otrzyma³em! Szczaw królewski - 5x, Smoczy korzeñ - 5x, Korzeñ leczniczy - 15x",
          tittle =  "Zbieranie roœlin (legendarne)"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Wykona³em twoje zadanie!",
            12,
            12,
            1,
            "I have completed your task!",
            12,
            1
          ],
          [
            "Otrzymam jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I receive any reward?",
            12,
            2
          ],
          [
            "Wrócê tu jutro!",
            12,
            12,
            1,
            "I will be back here tomorrow!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Faktycznie zosta³em o tym poinformowany. Dobra robota!",
            12,
            12,
            1,
            "Indeed, I was informed about it. Well done!",
            12,
            1
          ],
          [
            "Tak, oczywiœcie, zadanie zosta³o wykonane. #Podaje mu mieszek ze z³otem#",
            12,
            12,
            1,
            "Yes, of course, the task has been completed. #Hands him a pouch of gold#",
            12,
            2
          ],
          [
            "Bêdê czekaæ!",
            12,
            12,
            1,
            "I will be waiting!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  5,
          instance =  "ITHERB_SMOK",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITHERB_SZCZAW",
          type =  "item"
        },
        {
          amount =  15,
          instance =  "ITHERB_KORZENL",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  5,
          instance =  "ITHERB_SMOK",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITHERB_SZCZAW",
          type =  "removeItem"
        },
        {
          amount =  15,
          instance =  "ITHERB_KORZENL",
          type =  "removeItem"
        },
        {
          amount =  500,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  1000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I have completed my task. I will only be able to accept another one tomorrow.",
          tittle =  "Collecting herbs (legendary)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Wykona³em swoje zadanie, kolejne bêdê móg³ przyj¹æ dopiero jutro.",
          tittle =  "Zbieranie roœlin (legendarne)"
        }
      }
    }
  },
  type =  "DAILY"
}) 

 Quest({
  description =  {
    eng =  "Daily Mission - Mining",
    pl =  "Misja dzienna - Górnictwo"
  },
  index =  "DAILY_WIOSKA_15",
  name =  {
    eng =  "Mining (legendary)",
    pl =  "Górnictwo (legendarne)"
  },
  source =  "NPC_WIOSKA_ZLEC",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, ty! Masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, you! Do you have any tasks for me?",
            12,
            1
          ],
          [
            "Co mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do?",
            12,
            2
          ],
          [
            "W takim razie biorê siê do roboty!",
            12,
            12,
            1,
            "Alright, I will get to work then!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli jesteœ zainteresowany prac¹, to byæ mo¿e bêdê mia³ coœ dla ciebie.",
            12,
            12,
            1,
            "If you are interested in work, I might have something for you.",
            12,
            1
          ],
          [
            "Postêpuj zgodnie z wytycznymi mojej listy. #Podaje listê#",
            12,
            12,
            1,
            "Follow the guidelines on my list. #Hands over the list#",
            12,
            2
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  30,
          min =  5,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received a daily task to be completed by the end of the day. I follow the clues from the list provided by the client as part of the assignment I received from them! Nuuget of iron ore - 50x",
          tittle =  "Mining (legendary)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em zadanie dzienne, które mam wykonaæ do koñca dnia. Pos³ugujê siê wskazówkami z listy, któr¹ otrzyma³em od zleceniodawcy w ramach zlecenia, które od niego otrzyma³em! Bry³ka ¿elaza - 50x",
          tittle =  "Górnictwo (legendarne)"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Wykona³em twoje zadanie!",
            12,
            12,
            1,
            "I have completed your task!",
            12,
            1
          ],
          [
            "Otrzymam jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I receive any reward?",
            12,
            2
          ],
          [
            "Wrócê tu jutro!",
            12,
            12,
            1,
            "I will be back here tomorrow!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Faktycznie zosta³em o tym poinformowany. Dobra robota!",
            12,
            12,
            1,
            "Indeed, I was informed about it. Well done!",
            12,
            1
          ],
          [
            "Tak, oczywiœcie, zadanie zosta³o wykonane. #Podaje mu mieszek ze z³otem#",
            12,
            12,
            1,
            "Yes, of course, the task has been completed. #Hands him a pouch of gold#",
            12,
            2
          ],
          [
            "Bêdê czekaæ!",
            12,
            12,
            1,
            "I will be waiting!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  50,
          instance =  "ITMI_IRONORE",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  50,
          instance =  "ITMI_IRONORE",
          type =  "removeItem"
        },
        {
          amount =  500,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  1000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I have completed my task. I will only be able to accept another one tomorrow.",
          tittle =  "Mining (legendary)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Wykona³em swoje zadanie, kolejne bêdê móg³ przyj¹æ dopiero jutro.",
          tittle =  "Górnictwo (legendarne)"
        }
      }
    }
  },
  type =  "DAILY"
}) 

 Quest({
  description =  {
    eng =  "Daily Mission - Fishing",
    pl =  "Misja dzienna - Rybo³ówstwo"
  },
  index =  "DAILY_WIOSKA_16",
  name =  {
    eng =  "Fishing (legendary)",
    pl =  "Rybo³ówstwo (legendarne)"
  },
  source =  "NPC_WIOSKA_ZLEC",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, ty! Masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, you! Do you have any tasks for me?",
            12,
            1
          ],
          [
            "Co mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do?",
            12,
            2
          ],
          [
            "W takim razie biorê siê do roboty!",
            12,
            12,
            1,
            "Alright, I will get to work then!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli jesteœ zainteresowany prac¹, to byæ mo¿e bêdê mia³ coœ dla ciebie.",
            12,
            12,
            1,
            "If you are interested in work, I might have something for you.",
            12,
            1
          ],
          [
            "Postêpuj zgodnie z wytycznymi mojej listy. #Podaje listê#",
            12,
            12,
            1,
            "Follow the guidelines on my list. #Hands over the list#",
            12,
            2
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  30,
          min =  5,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received a daily task to be completed by the end of the day. I follow the clues from the list provided by the client as part of the assignment I received from them! Piranha - 25x, Fish bone - 25x",
          tittle =  "Fishing (legendary)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em zadanie dzienne, które mam wykonaæ do koñca dnia. Pos³ugujê siê wskazówkami z listy, któr¹ otrzyma³em od zleceniodawcy w ramach zlecenia, które od niego otrzyma³em! Pirania - 25x, Oœci - 25x",
          tittle =  "Rybo³ówstwo (legendarne)"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Wykona³em twoje zadanie!",
            12,
            12,
            1,
            "I have completed your task!",
            12,
            1
          ],
          [
            "Otrzymam jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I receive any reward?",
            12,
            2
          ],
          [
            "Wrócê tu jutro!",
            12,
            12,
            1,
            "I will be back here tomorrow!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Faktycznie zosta³em o tym poinformowany. Dobra robota!",
            12,
            12,
            1,
            "Indeed, I was informed about it. Well done!",
            12,
            1
          ],
          [
            "Tak, oczywiœcie, zadanie zosta³o wykonane. #Podaje mu mieszek ze z³otem#",
            12,
            12,
            1,
            "Yes, of course, the task has been completed. #Hands him a pouch of gold#",
            12,
            2
          ],
          [
            "Bêdê czekaæ!",
            12,
            12,
            1,
            "I will be waiting!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  25,
          instance =  "ITFO_FISH4",
          type =  "item"
        },
        {
          amount =  25,
          instance =  "ITFO_FISHBONE",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  25,
          instance =  "ITFO_FISH4",
          type =  "removeItem"
        },
        {
          amount =  25,
          instance =  "ITFO_FISHBONE",
          type =  "removeItem"
        },
        {
          amount =  500,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  1000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I have completed my task. I will only be able to accept another one tomorrow.",
          tittle =  "Fishing (legendary)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Wykona³em swoje zadanie, kolejne bêdê móg³ przyj¹æ dopiero jutro.",
          tittle =  "Rybo³ówstwo (legendarne)"
        }
      }
    }
  },
  type =  "DAILY"
}) 

 Quest({
  description =  {
    eng =  "Daily Mission - Collecting trophies",
    pl =  "Misja dzienna - Zbieranie trofeów"
  },
  index =  "DAILY_WIOSKA_17",
  name =  {
    eng =  "Collecting trophies (legendary)",
    pl =  "Zbieranie trofeów (legendarne)"
  },
  source =  "NPC_WIOSKA_ZLEC",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, ty! Masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, you! Do you have any tasks for me?",
            12,
            1
          ],
          [
            "Co mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do?",
            12,
            2
          ],
          [
            "W takim razie biorê siê do roboty!",
            12,
            12,
            1,
            "Alright, I will get to work then!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli jesteœ zainteresowany prac¹, to byæ mo¿e bêdê mia³ coœ dla ciebie.",
            12,
            12,
            1,
            "If you are interested in work, I might have something for you.",
            12,
            1
          ],
          [
            "Postêpuj zgodnie z wytycznymi mojej listy. #Podaje listê#",
            12,
            12,
            1,
            "Follow the guidelines on my list. #Hands over the list#",
            12,
            2
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  30,
          min =  5,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received a daily task to be completed by the end of the day. I follow the clues from the list provided by the client as part of the assignment I received from them! Snapper skin - 25x, Mantis armor - 25x, Razor skin - 25x",
          tittle =  "Collecting trophies (legendary)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em zadanie dzienne, które mam wykonaæ do koñca dnia. Pos³ugujê siê wskazówkami z listy, któr¹ otrzyma³em od zleceniodawcy w ramach zlecenia, które od niego otrzyma³em! Skóra zêbacza - 25x, Pancerz modliszki - 25x, Skóra brzytwiaka - 25x",
          tittle =  "Zbieranie trofeów (legendarne)"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Wykona³em twoje zadanie!",
            12,
            12,
            1,
            "I have completed your task!",
            12,
            1
          ],
          [
            "Otrzymam jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I receive any reward?",
            12,
            2
          ],
          [
            "Wrócê tu jutro!",
            12,
            12,
            1,
            "I will be back here tomorrow!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Faktycznie zosta³em o tym poinformowany. Dobra robota!",
            12,
            12,
            1,
            "Indeed, I was informed about it. Well done!",
            12,
            1
          ],
          [
            "Tak, oczywiœcie, zadanie zosta³o wykonane. #Podaje mu mieszek ze z³otem#",
            12,
            12,
            1,
            "Yes, of course, the task has been completed. #Hands him a pouch of gold#",
            12,
            2
          ],
          [
            "Bêdê czekaæ!",
            12,
            12,
            1,
            "I will be waiting!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  25,
          instance =  "ITAT_SNAPPERSKIN",
          type =  "item"
        },
        {
          amount =  25,
          instance =  "ITAT_MANTISARMOR",
          type =  "item"
        },
        {
          amount =  25,
          instance =  "ITAT_SNAPPERSKIN",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  25,
          instance =  "ITAT_LURKERCLAW",
          type =  "removeItem"
        },
        {
          amount =  25,
          instance =  "ITAT_MANTISARMOR",
          type =  "removeItem"
        },
        {
          amount =  25,
          instance =  "ITAT_RAZORSKIN",
          type =  "removeItem"
        },
        {
          amount =  500,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  1000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I have completed my task. I will only be able to accept another one tomorrow.",
          tittle =  "Collecting trophies (legendary)"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Wykona³em swoje zadanie, kolejne bêdê móg³ przyj¹æ dopiero jutro.",
          tittle =  "Zbieranie trofeów (legendarne)"
        }
      }
    }
  },
  type =  "DAILY"
}) 

 Quest({
  description =  {
    eng =  "The mayor wants to retrieve the casket.",
    pl =  "Burmistrz chce odzyskaæ szkatu³kê."
  },
  index =  "BURMISTRZ_SZKATULKA(Z)",
  name =  {
    eng =  "Jewelry box!",
    pl =  "Szkatu³ka z klejnotami!"
  },
  source =  "NPC_WIOSKA_BURMISTRZ_RODRIEGER",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Wzywa³ mnie pan do siebie?",
            12,
            12,
            1,
            "You summoned me, sir?",
            12,
            1
          ],
          [
            "Ma pan jakieœ wskazówki co do pope³nionego przestêpstwa?",
            12,
            12,
            1,
            "Do you have any clues about the crime?",
            12,
            2
          ],
          [
            "Co zrobiæ ze z³odziejem?",
            12,
            12,
            1,
            "What should I do with the thief?",
            12,
            3
          ],
          [
            "W takim razie ruszam w drogê.",
            12,
            12,
            1,
            "In that case, I will set out on the journey.",
            12,
            4
          ]
        ],
        target =  [
          [
            "Zgadza siê, ch³opcze. Trzy dni temu dosz³o do z³odziejstwa, zaginê³a moja pami¹tka rodzinna jeszcze z czasów wojny z orkami. Ktoœ dopuœci³ siê kradzie¿y, musisz siê dowiedzieæ, kto ukrad³ moj¹ szkatu³kê!",
            12,
            12,
            1,
            "That is correct, lad. Three days ago, a theft occurred, my family heirloom from the times of the war with orcs has gone missing. Someone committed the theft. You must find out who took my casket!",
            12,
            1
          ],
          [
            "Niestety, nie wiem, jednak¿e dopuœci³ siê tego ktoœ mieszkaj¹cy tutaj we wiosce. Jest to bardzo drogi przedmiot, sprawdzi³bym u handlarzy, to taki pierwszy trop.",
            12,
            12,
            1,
            "Unfortunately, I do not, but someone living here in the village must be responsible. It is a very valuable item. I had check with the merchants first, that is your initial lead.",
            12,
            2
          ],
          [
            "Nic, masz tylko odzyskaæ skradziony przedmiot, z³odziejem zajmê siê osobiœcie.",
            12,
            12,
            1,
            "Nothing, your task is only to recover the stolen item. I will personally deal with the thief.",
            12,
            3
          ],
          [
            "Przynieœ mi moj¹ szkatu³kê.",
            12,
            12,
            1,
            "Bring me my casket back",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "SEDZIA_SZKATULKA_HANDLARZ",
          questSource =  "NPC_WIOSKA_HANDLARZ",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  99,
          min =  3,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The task is slowly coming full circle... The mayor ordered me to find his family casket. However, he does not know that I am behind these dirty dealings. I need to go to the miscellaneous trader and undo all of this before it is too late!",
          tittle =  "Jewelry box!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zadanie powoli zatacza ko³o... Burmistrz nakaza³ mi odnalezienie swojej rodzinnej szkatu³ki. Nie wie on jednak, ¿e to ja stojê za tymi brudnymi machlojkami. Muszê udaæ siê do handlarza ró¿noœci i to wszystko odkrêciæ, zanim bêdzie za póŸno!",
          tittle =  "Szkatu³ka z klejnotami"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Proszê, oto pañska szkatu³ka!",
            12,
            12,
            1,
            "Please, here is your casket!",
            12,
            1
          ],
          [
            "Dziêkujê za hojnoœæ.",
            12,
            12,
            1,
            "Thank you for your generosity.",
            12,
            2
          ]
        ],
        target =  [
          [
            "Bardzo dobrze siê spisa³eœ, trzymaj to twoja nagroda.",
            12,
            12,
            1,
            "You have done very well, keep this it is your reward.",
            12,
            1
          ],
          [
            "Gdy bêdê ciê potrzebowa³, wezwê ciê za poœrednictwem wartowników.",
            12,
            12,
            1,
            "When I need you, I will summon you through the sentinels.",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "BURMISTRZ_SZKATULKA_HANDLARZ",
          questSource =  "NPC_WIOSKA_HANDLARZ",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST4",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST4",
          type =  "removeItem"
        },
        {
          amount =  270,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  300,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I brought the casket back to the mayor, but it cost me a bit.",
          tittle =  "Jewelry box!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Odnios³em burmistrzowi szkatu³kê, jednak trochê mnie to kosztowa³o.",
          tittle =  "Szkatu³ka z klejnotami!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I need to gather vegetables from the field.",
    pl =  "Mam zebraæ warzywa z pola."
  },
  index =  "PAUFNYCY_ZBIOR",
  name =  {
    eng =  "Vegetable harvest!",
    pl =  "Zbiór warzyw!"
  },
  source =  "NPC_FARMA_PAUFNYCY",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej! Masz dla mnie coœ do roboty?",
            12,
            12,
            1,
            "Hey! Do you have something for me to do?",
            12,
            1
          ],
          [
            "Co mia³bym dla ciebie zrobiæ?",
            12,
            12,
            1,
            "What would you like me to do?",
            12,
            2
          ],
          [
            "A które to s¹ wasze pola?",
            12,
            12,
            1,
            "Which fields are yours exactly?",
            12,
            3
          ],
          [
            "Co konkretnie mam pozbieraæ?",
            12,
            12,
            1,
            "What exactly do I need to gather?",
            12,
            4
          ],
          [
            "A ile mam tego dostarczyæ?",
            12,
            12,
            1,
            "How much of it should I gather?",
            12,
            5
          ],
          [
            "Zabieram siê do roboty!",
            12,
            12,
            1,
            "I will get to work!",
            12,
            6
          ]
        ],
        target =  [
          [
            "Potrzebujemy dodatkowych par r¹k do pracy.",
            12,
            12,
            1,
            "We need extra hands to work.",
            12,
            1
          ],
          [
            "Trzeba udaæ siê na nasze pola i pozbieraæ warzywa, które nadaj¹ siê do spo¿ycia.",
            12,
            12,
            1,
            "You need to go to our fields and gather the vegetables that are ready for consumption.",
            12,
            2
          ],
          [
            "Widzisz pracuj¹cych w oddali rolników? To wszystko to nasze ziemie.",
            12,
            12,
            1,
            "See the farmers working in the distance? All of that is our land.",
            12,
            3
          ],
          [
            "Potrzebujemy rzepy, pomidorów i cebuli.",
            12,
            12,
            1,
            "We need turnips, tomatoes, and onions.",
            12,
            4
          ],
          [
            "Wszystko, co znajdziesz, zbierz i dostarcz do mnie.",
            12,
            12,
            1,
            "Gather everything you find and bring it to me.",
            12,
            5
          ],
          [
            "Tylko przynieœ dorodne plony!",
            12,
            12,
            1,
            "Just bring back the good harvest!",
            12,
            6
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  100,
          min =  30,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I should head to the fields near Erol farm and gather the vegetables that are ready for harvest. After collecting the items, I should deliver the produce to Paufynyce! Deliver: Turnip - 25x, Tomato - 15x, Onion - 15x",
          tittle =  "Vegetable harvest!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Mam udaæ siê na pola niedaleko farmy Erola i zebraæ warzywa, które nadaj¹ siê ju¿ do zbiorów. Po zebraniu przedmiotów powinienem dostarczyæ produkty Paufynycemu! Dostarcz: Rzepa - 25x, Pomidor - 15x, Cebula - 15x",
          tittle =  "Zbiór warzyw!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto wszystko, co uda³o mi siê zebraæ z pola!",
            12,
            12,
            1,
            "Here is everything I managed to gather from the field!",
            12,
            1
          ],
          [
            "Jestem jeszcze potrzebny?",
            12,
            12,
            1,
            "Do you still need me?",
            12,
            2
          ],
          [
            "Tak zrobiê, dziêki!",
            12,
            12,
            1,
            "Will do, thanks!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ, oto nagroda dla ciebie.",
            12,
            12,
            1,
            "You did well, here is your reward.",
            12,
            1
          ],
          [
            "Na razie nie, wróæ do mnie póŸniej.",
            12,
            12,
            1,
            "Not for now, come back to me later.",
            12,
            2
          ],
          [
            "Bywaj!",
            12,
            12,
            1,
            "Farewell!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  25,
          instance =  "ITFO_TURNIP",
          type =  "item"
        },
        {
          amount =  15,
          instance =  "ITFO_ONION",
          type =  "item"
        },
        {
          amount =  15,
          instance =  "ITFO_TOMATO",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  25,
          instance =  "ITFO_TURNIP",
          type =  "removeItem"
        },
        {
          amount =  15,
          instance =  "ITFO_ONION",
          type =  "removeItem"
        },
        {
          amount =  15,
          instance =  "ITFO_TOMATO",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered the harvest to the farmer.",
          tittle =  "Vegetable harvest!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Dostarczy³em roœliny do rolnika.",
          tittle =  "Zbiór warzyw!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to deliver the plants.",
    pl =  "Mam dostarczyæ roœliny."
  },
  index =  "ELISA_SPOTKANIE",
  name =  {
    eng =  "Meeting!",
    pl =  "Spotkanie!"
  },
  source =  "NPC_FARMA_ELISA",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej! Kim jesteœ?",
            12,
            12,
            1,
            "Hey! Who are you?",
            12,
            1
          ],
          [
            "Znasz mo¿e Vanessê z wioski?",
            12,
            12,
            1,
            "Do  you know Vanessa from the village?",
            12,
            2
          ],
          [
            "Pracowa³em dla niej wczeœniej. Nie masz mo¿e dla mnie pracy?",
            12,
            12,
            1,
            "I have worked for her before. Do you happen to have any work for me?",
            12,
            3
          ],
          [
            "Czego konkretnie potrzebujesz?",
            12,
            12,
            1,
            "What specifically do you need?",
            12,
            4
          ],
          [
            "Hmm, wiem, o co konkretnie chodzi. Zajmê siê tym!",
            12,
            12,
            1,
            "Hmm, I know exactly what to do. I will take care of it!",
            12,
            5
          ]
        ],
        target =  [
          [
            "Nazywam siê Elisa, jestem ¿on¹ Rudara, mistrza ³owieckiego, którego pewnie ju¿ spotka³eœ w jego chacie.",
            12,
            12,
            1,
            "My name is Elisa, I am Rudar wife, the hunting master you have probably already met at his house.",
            12,
            1
          ],
          [
            "Tak, a czemu pytasz?",
            12,
            12,
            1,
            "Yes, why do you ask?",
            12,
            2
          ],
          [
            "Je¿eli chcesz mi siê przypodobaæ, musisz na to zapracowaæ.",
            12,
            12,
            1,
            "If you want to impress me, you will have to earn it.",
            12,
            3
          ],
          [
            "Zaczniemy sobie od podstaw. Przynieœ mi 50 roœlin leczniczych i zió³ leczniczych.",
            12,
            12,
            1,
            "Let us start with the basics. Bring to me 50 Healing Plant and Healing Herb.",
            12,
            4
          ],
          [
            "W takim razie ¿yczê powodzenia.",
            12,
            12,
            1,
            "Then I wish you good luck.",
            12,
            5
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  100,
          min =  30,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I met Vanessa mistress, Elisa, who gave me the first test to complete. It is rather basic, unlike what I have been collecting before, so I am sure I will manage! Deliver: Healing Plant - 50x, Healing Herb - 50x",
          tittle =  "Meeting!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Spotka³em mistrzyniê Vanessy, Elisê, która da³a mi pierwszy test do wykonania. To raczej podstawy, w przeciwieñstwie do tego, co zbiera³em wczeœniej, wiêc z pewnoœci¹ sobie poradzê! Dostarcz: Dostarcz: Roœlina lecznicza - 50x, Ziele lecznicze - 50x",
          tittle =  "Spotkanie!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto roœliny dla ciebie.",
            12,
            12,
            1,
            "Here are the plants for you.",
            12,
            1
          ],
          [
            "Otrzymam jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I receive any reward?",
            12,
            2
          ],
          [
            "Dziêki!",
            12,
            12,
            1,
            "Thanks!",
            12,
            3
          ],
          [
            "Dobrze, bêdê do ciebie zagl¹da³. ",
            12,
            12,
            1,
            "Alright, I will be checking in with you.",
            12,
            4
          ]
        ],
        target =  [
          [
            "Hmm, rzeczywiœcie spisa³eœ siê. Dobra robota!",
            12,
            12,
            1,
            "Hmm, you have certainly done well. Good job!",
            12,
            1
          ],
          [
            "Tak, proszê, oto twoja nagroda.",
            12,
            12,
            1,
            "Yes, here is your reward.",
            12,
            2
          ],
          [
            "Gdy bêdziesz mi jeszcze potrzebny, dam ci znaæ.",
            12,
            12,
            1,
            "When I need you again, I will let you know.",
            12,
            3
          ],
          [
            "Dziêkujê!",
            12,
            12,
            1,
            "Thanks!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  50,
          instance =  "ITHERB_ROSLINAL",
          type =  "item"
        },
        {
          amount =  50,
          instance =  "ITHERB_ZIELEL",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  50,
          instance =  "ITHERB_ROSLINAL",
          type =  "removeItem"
        },
        {
          amount =  50,
          instance =  "ITHERB_ZIELEL",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered the herbs to the herbalist.",
          tittle =  "Meeting!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Dostarczy³em roœliny do znachorki.",
          tittle =  "Spotkanie!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "Gilbert wants me to find the chalice.",
    pl =  "Gilbert chce bym odnalaz³ puchar."
  },
  index =  "GILBERT_PUCHAR",
  name =  {
    eng =  "The Lost Chalice!",
    pl =  "Zaginiony puchar!"
  },
  source =  "NPC_MIASTO_GILBERT",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej! Masz mo¿e dla mnie jak¹œ pracê?",
            12,
            12,
            1,
            "Hey! Do you have any work for me?",
            12,
            1
          ],
          [
            "Ktoœ, kto lubi sporo ³aziæ po œwiecie i przynosiæ, co trzeba.",
            12,
            12,
            1,
            "Someone who likes to wander around the world and bring back what is needed.",
            12,
            2
          ],
          [
            "A co konkretnie masz na myœli?",
            12,
            12,
            1,
            "What do you have in mind?",
            12,
            3
          ],
          [
            "A gdzie konkretnie mam tego szukaæ?",
            12,
            12,
            1,
            "Where exactly should I be looking?",
            12,
            4
          ],
          [
            "Port jest ogromny, masz jakieœ wskazówki?",
            12,
            12,
            1,
            "The port is huge. Do you have any clues?",
            12,
            5
          ],
          [
            "Dobra, nie by³o tematu, sam sobie to znajdê.",
            12,
            12,
            1,
            "Alright, no worries, I will find it on my own.",
            12,
            6
          ]
        ],
        target =  [
          [
            "A ty to kto?",
            12,
            12,
            1,
            "And who are you?",
            12,
            1
          ],
          [
            "Mówisz? No to mo¿e rzeczywiœcie bêdê mia³ coœ dla ciebie.",
            12,
            12,
            1,
            "Is that so? Well, maybe I do have something for you after all.",
            12,
            2
          ],
          [
            "Ktoœ podwêdzi³ mi mój puchar albo spad³, kiedy by³em na spotkaniu sam nie wiem. Muszê go odzyskaæ, jest bardzo cenny i tutaj wchodzisz ty!",
            12,
            12,
            1,
            "Someone nicked my chalice, or it fell off when I was at the meeting, I do not know. I need to recover it. It is very valuable, and that is where you come in!",
            12,
            3
          ],
          [
            "No przecie¿ mówi³em, ¿e w porcie.",
            12,
            12,
            1,
            "I already told you, at the port.",
            12,
            4
          ],
          [
            "Gdybym je mia³, to bym sam poszuka³, nie s¹dzisz?",
            12,
            12,
            1,
            "If I had them, I had search myself, do not you think?",
            12,
            5
          ],
          [
            "Bêdê czekaæ.",
            12,
            12,
            1,
            "I will be waiting.",
            12,
            6
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "PRZEPUSTKA",
          questSource =  "NPC_MIASTO_STRAZNIK1",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  100,
          min =  30,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Gilbert precious golden chalice has gone missing. From his words, I can clearly deduce that it should be somewhere in the port area. I should search for it. Perhaps this man will prove to be exceptionally useful to me!",
          tittle =  "The Lost Chalice!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Gilbertowi zagin¹³ jego z³oty cenny puchar. Z jego s³ów mogê jasno wywnioskowaæ, ¿e powinien on znajdowaæ siê gdzieœ na terenie portu. Powinienem go poszukaæ, byæ mo¿e ten cz³owiek oka¿e siê dla mnie wyj¹tkowo przydatny!",
          tittle =  "Zaginiony puchar!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Mam ten zasrany puchar!",
            12,
            12,
            1,
            "I have got that darn chalice!",
            12,
            1
          ],
          [
            "Mo¿e jakaœ nagroda za moje poszukiwania?",
            12,
            12,
            1,
            "Maybe a reward for my efforts?",
            12,
            2
          ],
          [
            "Masz coœ jeszcze dla mnie do roboty?",
            12,
            12,
            1,
            "Do you have anything else for me to do?",
            12,
            3
          ]
        ],
        target =  [
          [
            "Widzisz, to nie by³o chyba takie trudne?",
            12,
            12,
            1,
            "See, it was not so difficult, was it?",
            12,
            1
          ],
          [
            "Pewnie, coœ siê dla ciebie znajdzie, trzymaj!",
            12,
            12,
            1,
            "Sure, something will turn up for you, here you go!",
            12,
            2
          ],
          [
            "Na razie nie, wróæ póŸniej.",
            12,
            12,
            1,
            "Not for now, come back later.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST5",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST5",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I found the chalice, returned it to Gilbert, hopefully, it is worth all the trouble.",
          tittle =  "The Lost Chalice!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Znalaz³em puchar, odda³em go Gilbertowi, oby to by³o warte tego ca³ego zachodu",
          tittle =  "Zaginiony puchar!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to deliver some items.",
    pl =  "Mam dostarczyæ przedmioty."
  },
  index =  "HUBERT_PRZEPUSTKA",
  name =  {
    eng =  "For the Pass!",
    pl =  "Za przepustkê!"
  },
  source =  "NPC_MIASTO_HUBERT",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Witaj! Mam pewien problem...",
            12,
            12,
            1,
            "Hello! I have a problem...",
            12,
            1
          ],
          [
            "Stra¿nik zabra³ mi przepustkê, a bez niej nie dostanê siê do górnego miasta...",
            12,
            12,
            1,
            "The guard took my pass, and without it, I will not be able to get to the upper city...",
            12,
            2
          ],
          [
            "To co mam teraz zrobiæ?",
            12,
            12,
            1,
            "So what should I do now?",
            12,
            3
          ],
          [
            "Masz dla mnie jak¹œ pracê?",
            12,
            12,
            1,
            "Do you have any work for me?",
            12,
            4
          ],
          [
            "Co trzeba zrobiæ?",
            12,
            12,
            1,
            "What needs to be done?",
            12,
            5
          ]
        ],
        target =  [
          [
            "Co ciê do mnie sprowadza? Nie widzisz, ¿e jestem nieco zajêty?",
            12,
            12,
            1,
            "What brings you to me? Can not you see I am a bit busy?",
            12,
            1
          ],
          [
            "Da³eœ siê wyfrajerowaæ, tyle ci powiem. Trzeba by³o trzymaæ to przy sobie i jedynie ukazaæ, a nie oddawaæ byle komu!",
            12,
            12,
            1,
            "You got swindled, I will tell you that much. You should have kept it with you and only shown it when necessary, not just hand it over to anyone!",
            12,
            2
          ],
          [
            "Musisz zapracowaæ na now¹...",
            12,
            12,
            1,
            "You will have to earn a new one...",
            12,
            3
          ],
          [
            "Tak siê sk³ada, ¿e w tej chwili mogê coœ dla ciebie mieæ.",
            12,
            12,
            1,
            "As it happens, I might have something for you right now.",
            12,
            4
          ],
          [
            "Potrzebujemy: 50 bry³ek ¿elaza i 75 rêkojeœci.",
            12,
            12,
            1,
            "e need: 50 Nugget of iron ore and 75 Handle.",
            12,
            5
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "PRZEPUSTKA",
          questSource =  "NPC_MIASTO_STRAZNIK1",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  100,
          min =  31,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Alone, without any connections, I have no choice but to obtain a new one in the city, in order to gain direct access to the governor. According to Hubert words, he needs materials to forge the appropriate amount of equipment for recruits, and I, as usual, being the errand boy, have to deliver it to him! Deliver: Nugget of iron ore - 50x, Handle - 75x",
          tittle =  "For the Pass!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Sam, bez znajomoœci, nie pozostaje mi nic innego jak otrzymaæ now¹ ju¿ w mieœcie, aby móc dostaæ siê bezpoœrednio do gubernatora. Ze s³ów Huberta wynika, ¿e potrzebuje on materia³ów na wykucie odpowiedniej iloœci sprzêtu dla rekrutów, a ja, jak zwykle, jako ch³opiec na posy³ki, muszê mu to dostarczyæ! Dostarcz: Bry³ka ¿elaza - 50x, Rêkojeœæ - 75x",
          tittle =  "Za przepustkê!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Proszê, oto wszystko, czego potrzebowa³eœ!",
            12,
            12,
            1,
            "Here, this is everything you needed!",
            12,
            1
          ],
          [
            "Proszê!",
            12,
            12,
            1,
            "Here you are!",
            12,
            2
          ],
          [
            "Co z moj¹ przepustk¹?",
            12,
            12,
            1,
            "What about my pass?",
            12,
            3
          ],
          [
            "To co mam jeszcze zrobiæ?",
            12,
            12,
            1,
            "So what else do I need to do?",
            12,
            4
          ]
        ],
        target =  [
          [
            "Rzeczywiœcie zgadza siê! Od³ó¿ to na ziemi.",
            12,
            12,
            1,
            "Indeed, it checks out! Lay it on the ground.",
            12,
            1
          ],
          [
            "Bardzo dobrze siê spisa³eœ. Oto twoja nagroda.",
            12,
            12,
            1,
            "You did very well. Here is your reward.",
            12,
            2
          ],
          [
            "Nie tak prêdko, jeszcze przyjdzie na to odpowiedni czas...",
            12,
            12,
            1,
            "Not so fast, the right time will come for that...",
            12,
            3
          ],
          [
            "Zg³oœ siê do mnie póŸniej, z pewnoœci¹ bêdê coœ dla ciebie mia³.",
            12,
            12,
            1,
            "Come back to me later, I am sure I will have something for you.",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  75,
          instance =  "ITQU_QUEST7",
          type =  "item"
        },
        {
          amount =  50,
          instance =  "ITMI_IRONORE",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  75,
          instance =  "ITQU_QUEST7",
          type =  "removeItem"
        },
        {
          amount =  50,
          instance =  "ITMI_IRONORE",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered the materials to Hubert.",
          tittle =  "For the Pass!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Dostarczy³em materia³y do Huberta.",
          tittle =  "Za przepustkê!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "Test",
    pl =  "Test"
  },
  index =  "TESTOWY_QUEST_OBIEKT",
  name =  {
    eng =  "Test",
    pl =  "Test"
  },
  source =  83,
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Test",
            12,
            12,
            1,
            "Test",
            12,
            1
          ],
          [
            "Test",
            12,
            12,
            1,
            "Test",
            12,
            2
          ],
          [
            "Test",
            12,
            12,
            1,
            "Test",
            12,
            3
          ],
          [
            "Test",
            12,
            12,
            1,
            "Test",
            12,
            4
          ]
        ],
        target =  [
          [
            "Test",
            12,
            12,
            1,
            "Test",
            12,
            1
          ],
          [
            "Test",
            12,
            12,
            1,
            "Test",
            12,
            2
          ],
          [
            "Test",
            12,
            12,
            1,
            "Test",
            12,
            3
          ],
          [
            "Test",
            12,
            12,
            1,
            "Test",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  0,
          type =  "level"
        }
      ],
      [QuestAction.SET] =  [
        {
          action =  "objInterStart",
          index =  "O_53",
          type =  "insertCondition",
          value =  1
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Test",
          tittle =  "Test"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Test",
          tittle =  "Test"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Test",
            12,
            12,
            1,
            "Test",
            12,
            1
          ],
          [
            "Test",
            12,
            12,
            1,
            "Test",
            12,
            2
          ],
          [
            "Test",
            12,
            12,
            1,
            "Test",
            12,
            3
          ]
        ],
        target =  [
          [
            "Test",
            12,
            12,
            1,
            "Test",
            12,
            1
          ],
          [
            "Test",
            12,
            12,
            1,
            "Test",
            12,
            2
          ],
          [
            "Test",
            12,
            12,
            1,
            "Test",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          action =  "objInterStart",
          index =  "O_53",
          type =  "condition"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1000,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  2500,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Test",
          tittle =  "Test"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Test",
          tittle =  "Test"
        }
      }
    }
  },
  type =  "OBJECT"
}) 

 Quest({
  description =  {
    eng =  "I have to deliver fish.",
    pl =  "Mam dostarczyæ ryby."
  },
  index =  "PAUFNYCY_RYBY",
  name =  {
    eng =  "Fish!",
    pl =  "Ryby!"
  },
  source =  "NPC_FARMA_PAUFNYCY",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej! Wróci³em.",
            12,
            12,
            1,
            "Hey! I am back.",
            12,
            1
          ],
          [
            "Co mia³bym dla ciebie zrobiæ?",
            12,
            12,
            1,
            "What do you need me to do?",
            12,
            2
          ],
          [
            "Ryb? A ile konkretnie ich potrzebujecie?",
            12,
            12,
            1,
            "Fish? How many do you specifically need?",
            12,
            3
          ],
          [
            "Hmm, mia³em ju¿ z tym do czynienia, poradzê sobie.",
            12,
            12,
            1,
            "Hmm, I have dealt with this before, I will manage.",
            12,
            4
          ],
          [
            "To bêdê siê zbiera³, do zobaczenia!",
            12,
            12,
            1,
            "I will start gathering them then, see you later!",
            12,
            5
          ]
        ],
        target =  [
          [
            "Dobrze siê sk³ada, akurat potrzebujemy twojej pomocy.",
            12,
            12,
            1,
            "That is good timing, we actually need your help.",
            12,
            1
          ],
          [
            "Potrzebujemy czegoœ innego na wieczerzê. By³oby mi³o, gdybyœ dostarczy³ nam ryb.",
            12,
            12,
            1,
            "We need something different for dinner. It would be nice if you could bring us some fish.",
            12,
            2
          ],
          [
            "Potrzebujemy po 15 sztuk dorsza, szczupaka i pstr¹ga.",
            12,
            12,
            1,
            "We need 15 pieces of cod, pike, and trout each.",
            12,
            3
          ],
          [
            "Dostarcz mi ryby jak najszybciej, gdy¿ nasze œwiêto tu¿, tu¿.",
            12,
            12,
            1,
            "Deliver the fish to me as soon as possible, as our festival is just around the corner.",
            12,
            4
          ],
          [
            "Do zobaczenia!",
            12,
            12,
            1,
            "See you!",
            12,
            5
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "PAUFNYCY_ZBIOR",
          questSource =  "NPC_FARMA_PAUFNYCY",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  100,
          min =  33,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "It is time for something more challenging. This time I have to deliver fish to the farm so they can prepare something different to eat. I guess it is time for a good catch! Deliver: Trout - 15x, Cod - 15x,Pike - 15x",
          tittle =  "Fish!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Przysz³a pora na coœ trudniejszego. Tym razem mam dostarczyæ gospodarstwu ryb, aby ci mogli sporz¹dziæ sobie coœ innego do jedzenia. Chyba pora na solidny po³ów! Dostarcz: Pstr¹g - 15x, Dorsz - 15x, Szczupak - 15x",
          tittle =  "Ryby!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto twoje ryby.",
            12,
            12,
            1,
            "Here are your fish.",
            12,
            1
          ],
          [
            "Jestem jeszcze potrzebny?",
            12,
            12,
            1,
            "Do you still need me?",
            12,
            2
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ, oto nagroda dla ciebie.",
            12,
            12,
            1,
            "You did well, here is your reward.",
            12,
            1
          ],
          [
            "Na razie nie, wróæ do mnie póŸniej.",
            12,
            12,
            1,
            "Not for now, come back to me later.",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  15,
          instance =  "ITFO_FISH1",
          type =  "item"
        },
        {
          amount =  15,
          instance =  "ITFO_FISH2",
          type =  "item"
        },
        {
          amount =  15,
          instance =  "ITFO_FISH3",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  15,
          instance =  "ITFO_FISH1",
          type =  "removeItem"
        },
        {
          amount =  15,
          instance =  "ITFO_FISH2",
          type =  "removeItem"
        },
        {
          amount =  15,
          instance =  "ITFO_FISH3",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered the fish to the farmer.",
          tittle =  "Fish!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Dostarczy³em ryby rolnikowi.",
          tittle =  "Ryby!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to deliver fish.",
    pl =  "Mam dostarczyæ ryby."
  },
  index =  "GILBERT_LOWY",
  name =  {
    eng =  "Time for fishing!",
    pl =  "Pora na ryby!"
  },
  source =  "NPC_MIASTO_GILBERT",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Masz mo¿e dla mnie jak¹œ pracê?",
            12,
            12,
            1,
            "Do you have any work for me?",
            12,
            1
          ],
          [
            "Co tym razem mam znaleŸæ?",
            12,
            12,
            1,
            "What do I need to find this time?",
            12,
            2
          ],
          [
            "Tak, a co konkretnie mam przynieœæ?",
            12,
            12,
            1,
            "Alright, what specifically do I need to bring?",
            12,
            3
          ],
          [
            "Aha, ciekawe zachcianki. A ile konkretnie ich potrzebujesz?",
            12,
            12,
            1,
            "Ah, interesting cravings. And how many do you specifically need?",
            12,
            4
          ],
          [
            "Nie za du¿e wymagania?",
            12,
            12,
            1,
            "Not too demanding, are you?",
            12,
            5
          ]
        ],
        target =  [
          [
            "A to ty. Tak, mam coœ dla ciebie.",
            12,
            1,
            12,
            "Oh, it is you. Yes, I have something for you.",
            12,
            1
          ],
          [
            "Nic tym razem nie zgubi³em. Mam dla ciebie coœ specjalnego!",
            12,
            12,
            1,
            "I have not lost anything this time. I have something special for you!",
            12,
            2
          ],
          [
            "Widzê, ¿e szybko siê uczysz! Mam ochotê na œwie¿e ryby! Potrzebujê zapasów ryb!",
            12,
            12,
            1,
            "I see you are learning quickly! I fancy some fresh fish! I need fish supplies!",
            12,
            3
          ],
          [
            "Potrzebuje: 35 ³ososi i 25 tuñczyków.",
            12,
            12,
            1,
            "I need: 35 Salmon and 25 Tuna",
            12,
            4
          ],
          [
            "Uwa¿am, ¿e przeciêtne, dasz sobie radê.",
            12,
            12,
            1,
            "I consider it average. You will manage.",
            12,
            5
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "GILBERT_PUCHAR",
          questSource =  "NPC_MIASTO_GILBERT",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  100,
          min =  33,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "This time, he felt like having some fresh fish. They have never asked me to catch fish for the skinflint before. He gave me a list of items to deliver, preferably all at once, as he does not like waiting! Deliver: Salmon - 35x , Tuna - 25x",
          tittle =  "Time for fishing!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Tym razem zachcia³o mu siê œwie¿ych ryb. Tego jeszcze nie grali, ¿ebym dla obdartusa ³owi³ ryby. Da³ mi listê produktów, które mam mu dostarczyæ, najlepiej w ca³oœci, gdy¿ nie lubi czekaæ! Dostarcz: £osoœ - 35x, Tuñczyk - 25x",
          tittle =  "Pora na ryby!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Masz oto twoje ryby!",
            12,
            12,
            1,
            "Here are your fish!",
            12,
            1
          ],
          [
            "Nie by³o ³atwo tego wy³owiæ, co z moj¹ nagrod¹?",
            12,
            12,
            1,
            "It was not easy to catch them, what about my reward?",
            12,
            2
          ],
          [
            "Masz coœ jeszcze dla mnie do roboty?",
            12,
            12,
            1,
            "Do you have anything else for me to do?",
            12,
            3
          ]
        ],
        target =  [
          [
            "Ca³kiem zacna sumka, nie s¹dzisz?",
            12,
            12,
            1,
            "Quite a decent catch, do not you think?",
            12,
            1
          ],
          [
            "A tak, proszê, oto twoja nagroda!",
            12,
            12,
            1,
            "Ah yes, here you go, here is your reward! ",
            12,
            2
          ],
          [
            "Na razie nie, wróæ póŸniej.",
            12,
            12,
            1,
            "Not for now, come back later.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  35,
          instance =  "ITFO_FISH1",
          type =  "item"
        },
        {
          amount =  25,
          instance =  "ITFO_FISH2",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  35,
          instance =  "ITFO_FISH1",
          type =  "removeItem"
        },
        {
          amount =  25,
          instance =  "ITFO_FISH2",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered the fish to Gilbert, although I do not know why he needs so many of those stupid fish.",
          tittle =  "Time for fishing!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Dostarczy³em ryby Gilbertowi, chocia¿ nie wiem na co mu tyle tych g³upich ryb.",
          tittle =  "Pora na ryby!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to deliver materials.",
    pl =  "Mam dostarczyæ materia³y."
  },
  index =  "HUBERT_KUSZE",
  name =  {
    eng =  "Materials for the crossbows!",
    pl =  "Materia³y na kuszê!"
  },
  source =  "NPC_MIASTO_HUBERT",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Czy masz dla mnie jak¹œ pracê?",
            12,
            12,
            1,
            "Do you have any work for me?",
            12,
            1
          ],
          [
            "Nie staæ mnie, aby takie kupiæ?",
            12,
            12,
            1,
            "I can not afford to buy such things.",
            12,
            2
          ],
          [
            "A sk¹d mam to pozyskaæ?",
            12,
            12,
            1,
            "And where do I get these?",
            12,
            3
          ],
          [
            "Aha, czyli mam iœæ w ciemno na poszukiwania?",
            12,
            12,
            1,
            "Ah, so I am supposed to search blindly for them?",
            12,
            4
          ]
        ],
        target =  [
          [
            "Tak, potrzebujemy nowe kusze dla rekrutów!",
            12,
            12,
            1,
            "Yes, we need new crossbows for the recruits!",
            12,
            1
          ],
          [
            "Nie musisz ich kupowaæ, dostarcz mi ciêciwy i smarowid³o, którym nasmarujemy sprzêt.",
            12,
            12,
            1,
            "You do not need to buy them, just deliver bowstrings and lubricant to me, and we will use them to grease the equipment.",
            12,
            2
          ],
          [
            "Jakbym wiedzia³, to bym chyba ciebie nie zatrudnia³ do tej roboty?",
            12,
            12,
            1,
            "I knew, I probably would not have hired you for this job, would I?",
            12,
            3
          ],
          [
            "Na to wygl¹da, je¿eli ci zale¿y na dostaniu siê do górnego miasta, z pewnoœci¹ ci siê powiedzie.",
            12,
            12,
            1,
            "That seems to be the case. If you are keen on getting to the upper city, you will surely succeed.",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "HUBERT_PRZEPUSTKA",
          questSource =  "NPC_MIASTO_HUBERT",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  100,
          min =  34,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I  have to deliver materials to Hubert so that he can make new crossbows for the city guards. Edward need bowstrings and lubricant. But where am I supposed to get all of this? Well, I guess it is time to wander around the island and find someone who definitely knows about this! Delvier: Bowstring - 100x, Lubricant - 100x",
          tittle =  "Materials for the crossbows!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Mam dostarczyæ Hubertowi materia³y, aby ten móg³ wykonaæ nowe kusze dla stra¿ników miejskich. Edward potrzebujê ciêciw oraz smarowide³. Tylko sk¹d ja mam to wszystko wytrzasn¹æ? No nic, pora chyba pochodziæ po wyspie i poszukaæ kogoœ, kto siê na tym na pewno zna! Dostarcz: Ciêciwa - 100x, Smarowid³o - 100x",
          tittle =  "Materia³y na kuszê!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto twoje przedmiot!",
            12,
            12,
            1,
            "Here is your item!",
            12,
            1
          ],
          [
            "Czyli jeszcze nie dostanê przepustki do górnego miasta?",
            12,
            12,
            1,
            "So I still will not get a pass to the upper city?",
            12,
            2
          ],
          [
            "No trudno, gdy bêdê potrzebny, proszê mnie wo³aæ!",
            12,
            12,
            1,
            "Well, when I am needed, please call me!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ, oto twoja zap³ata!",
            12,
            12,
            1,
            "You did well, here is your payment!",
            12,
            1
          ],
          [
            "Jeszcze nad tym pracujê, przyjdŸ do mnie póŸniej!",
            12,
            12,
            1,
            "I am still working on it, come back to me later!",
            12,
            2
          ],
          [
            "Na pewno bêdê!",
            12,
            12,
            1,
            "I surely will!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  100,
          instance =  "ITMI_STRINGFORBOW",
          type =  "item"
        },
        {
          amount =  100,
          instance =  "ITQU_QUEST6",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  100,
          instance =  "ITMI_STRINGFORBOW",
          type =  "removeItem"
        },
        {
          amount =  100,
          instance =  "ITQU_QUEST6",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered the materials, but it still does not grant me access to the upper city.",
          tittle =  "Materials for the crossbows!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Dostarczy³em materia³y, jednak to jeszcze nie daje mi przepustki.",
          tittle =  "Materia³y na kuszê!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  classify =  "HUBERT_KUSZE",
  description =  {
    eng =  "I have to deliver materials.",
    pl =  "Mam dostarczyæ materia³y."
  },
  index =  "HUBERT_KUSZE_RANDALF",
  name =  {
    eng =  "Materials for the crossbow!",
    pl =  "Materia³y na kuszê!"
  },
  source =  "NPC_WIOSKA_MYSLIWY_RANDALF",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Witaj! Nie masz mo¿e ciêciw i smarowid³a do kusz?",
            12,
            12,
            1,
            "Hello! Do you happen to have bowstrings and lubricant for crossbows?",
            12,
            1
          ],
          [
            "A wykonujê zadanie dla stra¿ników w mieœcie, nie po¿yczy³byœ mi?",
            12,
            12,
            1,
            "I am completing a task for the guards in the city, would you lend them to me?",
            12,
            2
          ],
          [
            "To czyli dostanê materia³y?",
            12,
            12,
            1,
            "So, will I get the materials?",
            12,
            3
          ],
          [
            "Dziêkujê ci za pomoc!",
            12,
            12,
            1,
            "Thank you for your help!",
            12,
            4
          ]
        ],
        target =  [
          [
            "Mam, ale po co ci to?",
            12,
            12,
            1,
            "I do, but what do you need them for?",
            12,
            1
          ],
          [
            "Có¿, wykona³eœ wszystkie polowania, zarobi³em, i tak wiêc nie mam podstaw, ¿eby ci nie pomóc.",
            12,
            12,
            1,
            "Well, you have completed all the hunts, earned me some, so I do not have a reason not to help you.",
            12,
            2
          ],
          [
            "Tak, dostaniesz. Proszê oto one...",
            12,
            12,
            1,
            "Yes, you will. Here they are...",
            12,
            3
          ],
          [
            "By³em ci to winny!",
            12,
            12,
            1,
            "I owed you that!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "HUBERT_KUSZE",
          questSource =  "NPC_MIASTO_HUBERT",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  100,
          instance =  "ITMI_STRINGFORBOW",
          type =  "giveItem"
        },
        {
          amount =  100,
          instance =  "ITQU_QUEST6",
          type =  "giveItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Rudolf gave me the bowstrings and lubricant, it was good to help him earlier.",
          tittle =  "Materials for the crossbow!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Dosta³em od Rudolfa ciêciwy i smarowid³a, dobrze by³o mu pomóc wczeœniej.",
          tittle =  "Materia³y na kuszê!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "The farmer needs firewood.",
    pl =  "Rolnik potrzebuje materia³ów opa³owych."
  },
  index =  "PAUFNYCY_DREWNO",
  name =  {
    eng =  "Firewood!",
    pl =  "Drewno na opa³!"
  },
  source =  "NPC_FARMA_PAUFNYCY",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Masz dla mnie coœ nowego do roboty?",
            12,
            12,
            1,
            "Do you have something new for me to do?",
            12,
            1
          ],
          [
            "Co mia³bym dla ciebie zrobiæ?",
            12,
            12,
            1,
            "What do you need me to do?",
            12,
            2
          ],
          [
            "Czyli potrzebujesz drewna?",
            12,
            12,
            1,
            "So, you need wood?",
            12,
            3
          ],
          [
            "No dobrze, dostarczê ci tego, czego potrzebujesz.",
            12,
            12,
            1,
            "Alright, I will bring you what you need.",
            12,
            4
          ],
          [
            "Trochê tego jest. To bêdê siê zbiera³, do zobaczenia!",
            12,
            12,
            1,
            "There is quite a bit of it. I will start gathering then, see you later!",
            12,
            5
          ]
        ],
        target =  [
          [
            "Tak, przyda³aby nam siê teraz twoja pomoc.",
            12,
            12,
            1,
            "Yes, we could use your help right now.",
            12,
            1
          ],
          [
            "Potrzebujemy solidnej podpa³ki dla naszych pieców.",
            12,
            12,
            1,
            "We need a solid kindling for our ovens.",
            12,
            2
          ],
          [
            "Drewna, ga³êzi i kory, dok³adnie.",
            12,
            12,
            1,
            "Wood, branches, and bark, exactly.",
            12,
            3
          ],
          [
            "Przynieœ mi 50 drewna, 35 kory i 25 ga³êzi",
            12,
            12,
            1,
            "Bring me 50 pieces of wood, 35 barks, and 25 branches.",
            12,
            4
          ],
          [
            "Przyda siê, drewna nigdy za ma³o!",
            12,
            12,
            1,
            "It will come in handy, you can never have too much wood!",
            12,
            5
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "PAUFNYCY_RYBY",
          questSource =  "NPC_FARMA_PAUFNYCY",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  100,
          min =  35,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Farmers need wood to light fires in their cottages. In my opinion, it is about gathering everything suitable for kindling. Time to grab an axe and focus on something else! Deliver: Wood - 50, Tree Bark (I) - 35, Branch - 25x",
          tittle =  "Firewood!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Rolnicy potrzebuj¹ drewna, aby móc napaliæ w swoich chatach. Moim zdaniem jest zebranie wszystkiego, co nadaje siê do podpa³ki. Pora chwyciæ za siekierê i zaj¹æ siê czymœ innym! Dostarcz: Drewno - 50, Kora drzewa (I) - 35, Ga³¹Ÿ - 25x",
          tittle =  "Drewno na opa³!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Wróci³em. Oto twoje drewno.",
            12,
            12,
            1,
            "I am back. Here is your wood.",
            12,
            1
          ],
          [
            "Co z moj¹ nagrod¹?",
            12,
            12,
            1,
            "What about my reward?",
            12,
            2
          ],
          [
            "Czy bêdê jeszcze potrzebny?",
            12,
            12,
            1,
            "Will I be needed again?",
            12,
            3
          ]
        ],
        target =  [
          [
            "Ca³kiem sporo tego, dobrze siê spisa³eœ!",
            12,
            12,
            1,
            "Quite a lot of it, you did well!",
            12,
            1
          ],
          [
            "Oto twoja nagroda.",
            12,
            12,
            1,
            "Here is your reward.",
            12,
            2
          ],
          [
            "Nie, dziêkujê za pomoc!",
            12,
            12,
            1,
            "No, thank you for your help!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  50,
          instance =  "ITMI_WOOD1",
          type =  "item"
        },
        {
          amount =  35,
          instance =  "ITMI_KORA",
          type =  "item"
        },
        {
          amount =  25,
          instance =  "ITMI_BRANCH",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  50,
          instance =  "ITMI_WOOD1",
          type =  "removeItem"
        },
        {
          amount =  35,
          instance =  "ITMI_KORA",
          type =  "removeItem"
        },
        {
          amount =  25,
          instance =  "ITMI_BRANCH",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered the materials to the farmer. Now he should not have any problems.",
          tittle =  "Firewood!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Dostarczy³em materia³y do farmera. To powinno rozwi¹zaæ wszystkie jego problemy.",
          tittle =  "Drewno na opa³!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to gather mana herbs.",
    pl =  "Mam zebraæ roœliny many."
  },
  index =  "ELISA_CZAKRA",
  name =  {
    eng =  "Chakra!",
    pl =  "Czakra!"
  },
  source =  "NPC_FARMA_ELISA",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Wróci³em! Masz dla mnie jak¹œ pracê?",
            12,
            12,
            1,
            "I am back! Do you have any work for me?",
            12,
            1
          ],
          [
            "Pewnie, co trzeba zrobiæ?",
            12,
            12,
            1,
            "Sure, what needs to be done?",
            12,
            2
          ],
          [
            "Aha, czyli co konkretnie mam ci pozbieraæ?",
            12,
            12,
            1,
            "Ah, so what exactly do I need to gather for you?",
            12,
            3
          ],
          [
            "A ile mam tego zebraæ?",
            12,
            12,
            1,
            "How much of it do I need to gather?",
            12,
            4
          ],
          [
            "Zajmê siê tym!",
            12,
            12,
            1,
            "I will take care of it!",
            12,
            5
          ]
        ],
        target =  [
          [
            "Widzê w³aœnie. Tak, mam coœ dla ciebie. Zainteresowany?",
            12,
            12,
            1,
            "I see you just arrived. Yes, I have something for you. Interested?",
            12,
            1
          ],
          [
            "Potrzebujê na³adowaæ swoje zapasy many.",
            12,
            12,
            1,
            "I need to replenish my mana supplies.",
            12,
            2
          ],
          [
            "Ogniste pokrzywy w zupe³noœci mi wystarcz¹.",
            12,
            12,
            1,
            "Fire Nettles will be enough for me.",
            12,
            3
          ],
          [
            "Dostarcz mi 65 ognistych pokrzyw.",
            12,
            12,
            1,
            "Deliver to me 65 Fire Nettle",
            12,
            4
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            5
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "ELISA_SPOTKANIE",
          questSource =  "NPC_FARMA_ELISA",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  100,
          min =  35,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "In this task, I need to gather a sufficient amount of mana plants so that the herbalist can strengthen her magical bond, also known as a chakra. Deliver: Fire Nettle - 65x",
          tittle =  "Chakra!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "W tym zadaniu mam zebraæ odpowiednio du¿o roœlin many, aby znachorka mog³a wzmocniæ swoj¹ wiêŸ magiczn¹, inaczej zwan¹ czark¹. Dostarcz: Ognista pokrzywa - 65x",
          tittle =  "Czakra!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto roœliny dla ciebie.",
            12,
            12,
            1,
            "Here are the plants for you.",
            12,
            1
          ],
          [
            "Otrzymam jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I receive any reward?",
            12,
            2
          ],
          [
            "Dziêki!",
            12,
            12,
            1,
            "Thank you!",
            12,
            3
          ],
          [
            "Dobrze, bêdê do ciebie zagl¹da³.",
            12,
            12,
            1,
            "Alright, I will keep an eye out for you.",
            12,
            4
          ]
        ],
        target =  [
          [
            "Hmm, rzeczywiœcie spisa³eœ siê. Dobra robota!",
            12,
            12,
            1,
            "Hmm, you have indeed done well. Good job!",
            12,
            1
          ],
          [
            "Tak, proszê, oto twoja nagroda!",
            12,
            12,
            1,
            "Yes, here, reward for you!",
            12,
            2
          ],
          [
            "Gdy bêdziesz mi jeszcze potrzebny, dam ci znaæ.",
            12,
            12,
            1,
            "If I need you again, I will let you know.",
            12,
            3
          ],
          [
            "Do zobaczenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  65,
          instance =  "ITHERB_OGNISTAP",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  65,
          instance =  "ITHERB_OGNISTAP",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          tittle =  "Chakra!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Dostarczy³em Elisie roœliny, których potrzebowa³a.",
          tittle =  "Czakra!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to find a ring.",
    pl =  "Mam odnaleŸæ pierœcieñ."
  },
  index =  "GILBERT_PIERSCIEN",
  name =  {
    eng =  "Ring of the Masters!",
    pl =  "Pierœcieñ mistrzów!"
  },
  source =  "NPC_MIASTO_GILBERT",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Wróci³em! Masz dla mnie coœ do roboty?",
            12,
            12,
            1,
            "I am back! Do you have something for me to do?",
            12,
            1
          ],
          [
            "Znowu ci coœ zniknê³o?",
            12,
            12,
            1,
            "You have lost something again?",
            12,
            2
          ],
          [
            "Gdzie mam go szukaæ?",
            12,
            12,
            1,
            "Where should I look for it?",
            12,
            3
          ],
          [
            "To byæ mo¿e, czy na pewno tam?",
            12,
            12,
            1,
            "Perhaps, are you sure it is there?",
            12,
            4
          ],
          [
            "Biorê siê do pracy.",
            12,
            12,
            1,
            "I will get to work.",
            12,
            5
          ]
        ],
        target =  [
          [
            "Tak, musisz odnaleŸæ mój pierœcieñ!",
            12,
            12,
            1,
            "Yes, you need to find my ring!",
            12,
            1
          ],
          [
            "Jak widzisz, mia³em go jeszcze dzisiaj z rana, a teraz nie mam. Musisz go odnaleŸæ, jest bardzo cenny!",
            12,
            12,
            1,
            "As you see, I had it this morning, and now it is gone. You have to find it, it is very valuable!",
            12,
            2
          ],
          [
            "Pamiêtam, ¿e rano by³em na targu niedaleko koszar, byæ mo¿e tam mi wypad³?",
            12,
            12,
            1,
            "I remember I was at the market near the barracks in the morning, maybe it fell off there?",
            12,
            3
          ],
          [
            "Na pewno, udaj siê tam i go poszukaj!",
            12,
            12,
            1,
            "Absolutely, go there and look for it!",
            12,
            4
          ],
          [
            "Tak tak... Po prostu znajdŸ ten pierœcieñ.",
            12,
            12,
            1,
            "Yes yes... Just find that ring.",
            12,
            5
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "GILBERT_LOWY",
          questSource =  "NPC_MIASTO_GILBERT",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  100,
          min =  35,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Ugh, here we go again, I have to search for something. According to Gilbert, he lost his ring somewhere in the lower city, near the city barracks. It seems I need to find the ring and deliver it to its owner! Ring of the Masters - 1x",
          tittle =  "Ring of the Masters!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Eh, znowu muszê czegoœ szukaæ. Ze s³ów Gilberta wynika, ¿e zgubi³ swój pierœcieñ gdzieœ w dolnym mieœcie niedaleko koszar miejskich. Moim zdaniem jest odnalezienie pierœcienia i dostarczenie go w³aœcicielowi!, Pierœcieñ mistrzów - 1x",
          tittle =  "Pierœcieñ mistrzów!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Masz oto twój pierœcieñ!",
            12,
            12,
            1,
            "Here is your ring!",
            12,
            1
          ],
          [
            "Co z moj¹ nagrod¹? Mo¿e tym razem coœ lepszego?",
            12,
            12,
            1,
            "What about my reward? Maybe something better this time?",
            12,
            2
          ],
          [
            "¯e co robicie?!",
            12,
            12,
            1,
            "What are you talking about?!",
            12,
            3
          ],
          [
            "Nie wiem, kim jesteœcie nawet?",
            12,
            12,
            1,
            "I do not even know who you are?",
            12,
            4
          ],
          [
            "To wchodzê w to!",
            12,
            12,
            1,
            "I am in!",
            12,
            5
          ]
        ],
        target =  [
          [
            "Tak, to rzeczywiœcie on. Dobrze siê spisa³eœ!",
            12,
            12,
            1,
            "Yes, that is indeed it. You did well!",
            12,
            1
          ],
          [
            "Hmm. Wykaza³eœ siê nieskazitelnym talentem, od dawna ciê obserwujemy.",
            12,
            12,
            1,
            "Hmm. You have shown impeccable talent, we have been observing you for a while.",
            12,
            2
          ],
          [
            "Nie denerwuj siê tak. Chcemy daæ ci szansê, abyœ móg³ do nas do³¹czyæ! Chcesz do nas do³¹czyæ czy nie?",
            12,
            12,
            1,
            "Do not get so worked up. We want to give you a chance to join us! Do you want to join us or not?",
            12,
            3
          ],
          [
            "Jesteœmy bardzo wp³ywowymi obywatelami tego miasta. Mo¿emy pomóc ciê nieŸle wzbogaciæ oraz umocnimy twoj¹ pozycjê.",
            12,
            12,
            1,
            "We are very influential citizens of this city. We can help you greatly enrich yourself and strengthen your position.",
            12,
            4
          ],
          [
            "Œwietnie, udaj siê wiêc do wielkiego mistrza nieopodal górnego miasta, on podda ciê próbie.",
            12,
            12,
            1,
            "Excellent, then go to the grand master near the upper city, he will subject you to a test.",
            12,
            5
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST8",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST8",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I handed the ring to Gilbert. Now I have to meet with some Grand Master near the upper city.",
          tittle =  "Ring of the Masters!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Odda³em pierœcieñ Gilbertowi, teraz mam spotkaæ siê z jakimœ Wielkim Mistrzem nieopodal górnego miasta.",
          tittle =  "Pierœcieñ mistrzów!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to deliver materials for the logo.",
    pl =  "Mam dostarczyæ materia³y na logo."
  },
  index =  "MISTRZ_LOGO",
  name =  {
    eng =  "Materials for the guild logo!",
    pl =  "Materia³y na logo!"
  },
  source =  "NPC_MIASTO_WIELKIMISTRZ",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Mia³em chyba siê z tob¹ spotkaæ?",
            12,
            12,
            1,
            "I think I was supposed to meet with you?",
            12,
            1
          ],
          [
            "Co bêdê z tego mia³?",
            12,
            12,
            1,
            "What will I gain from this?",
            12,
            2
          ],
          [
            "No dobra, namówi³eœ mnie. Co konkretnie mam zrobiæ?",
            12,
            12,
            1,
            "Alright, you convinced me. What exactly do I need to do?",
            12,
            3
          ],
          [
            "Ale jakich konkretnie materia³ów potrzebujesz?",
            12,
            12,
            12,
            "But what specific materials do you need?",
            12,
            4
          ],
          [
            "Dobrze, zrozumia³em. Odezwê siê, gdy tylko uporam siê z zadaniem.",
            12,
            12,
            1,
            "Alright, I understand. I will get back to you as soon as I handle the task.",
            12,
            5
          ]
        ],
        target =  [
          [
            "Wykaza³eœ siê niezwyk³ym talentem. Odnalaz³eœ dwa specjalnie podrzucone przedmioty i dostarczy³eœ je w³aœcicielowi. Dlatego te¿ postanowi³em daæ ci szansê, aby móc do nas do³¹czyæ. Co ty na to?",
            12,
            12,
            1,
            "You have shown remarkable talent. You found two specifically planted items and delivered them to the owner. That is why I have decided to give you a chance to join us. What do you say?",
            12,
            1
          ],
          [
            "Jesteœmy politykami. Mamy wiele znajomoœci, bez naszego poparcia nie wiele zyskasz na scenie w tym mieœcie. Dlatego te¿ twój wybór powinien byæ oczywisty w tej sprawie.",
            12,
            12,
            1,
            "We are politicians. We have many connections, without our support, you will not gain much influence in this city scene. Therefore, your choice should be obvious in this matter.",
            12,
            2
          ],
          [
            "Potrzebujemy materia³ów, aby móc wykonaæ nasze logo. Musisz mi je dostarczyæ.",
            12,
            21,
            1,
            "We need materials to create our logo. You need to deliver them to me.",
            21,
            3
          ],
          [
            "Potrzebujemy: 50 we³ny, 25 paczek tkanin i 15 gwoŸdzi.",
            12,
            12,
            1,
            "We need: 50 Wool, 25 Fabric Package and 15 Nail",
            12,
            4
          ],
          [
            "Bêdê czekaæ.",
            12,
            12,
            1,
            "I will be waiting.",
            12,
            5
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "GILBERT_PIERSCIEN",
          questSource =  "NPC_MIASTO_GILBERT",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  100,
          min =  36,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The Grand Master tasked me with obtaining materials to create the thieves guild logo, which will serve as a recognizable symbol on the packages they send to their clients. Deliver: Wool - 50x, Fabric package - 25x, Nail - 15x",
          tittle =  "Materials for the guild logo!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Wielki Mistrz zleci³ mi pozyskanie materia³ów na wytworzenie logo gildii z³odziei, które bêd¹ s³u¿y³y jako symbol rozpoznawczy na paczkach, które przesy³aj¹ swoim klientom. Dostarcz: We³na - 50x, Paczka tkanin - 25x, GwóŸdŸ - 15x",
          tittle =  "Materia³y na logo!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto twoje przedmioty.",
            12,
            12,
            1,
            "Here are your items.",
            12,
            1
          ],
          [
            "Na ten moment to wszystko?",
            12,
            12,
            1,
            "Is that all for now?",
            12,
            2
          ]
        ],
        target =  [
          [
            "Oto twoja zap³ata.",
            12,
            12,
            1,
            "Here is your payment.",
            12,
            1
          ],
          [
            "Tak, dam ci znaæ, gdy bêdziesz mi jeszcze potrzebny.",
            12,
            12,
            1,
            "Yes, I will let you know when I need you again.",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  50,
          instance =  "ITAT_WOOL",
          type =  "item"
        },
        {
          amount =  25,
          instance =  "ITMI_BOXMATERIAL",
          type =  "item"
        },
        {
          amount =  15,
          instance =  "ITMI_NAIL",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  50,
          instance =  "ITAT_WOOL",
          type =  "removeItem"
        },
        {
          amount =  25,
          instance =  "ITMI_BOXMATERIAL",
          type =  "removeItem"
        },
        {
          amount =  15,
          instance =  "ITMI_NAIL",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered the items to the Grand Master.",
          tittle =  "Materials for the guild logo!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Dostarczy³em przedmioty do Wielkiego Mistrza",
          tittle =  "Materia³y na logo!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to deliver food rations.",
    pl =  "Mam dostarczyæ racjê ¿ywnoœciowe."
  },
  index =  "HUBERT_RACJE",
  name =  {
    eng =  "Food rations!",
    pl =  "Racje ¿ywnoœciowe!"
  },
  source =  "NPC_MIASTO_HUBERT",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Wyzywa³eœ mnie?",
            12,
            12,
            1,
            "Did you call me?",
            12,
            1
          ],
          [
            "Co tym razem mam dostarczyæ?",
            12,
            12,
            1,
            "What do I need to deliver this time?",
            12,
            2
          ],
          [
            "Trochê du¿o tego...",
            12,
            12,
            1,
            "That is quite a lot...",
            12,
            3
          ],
          [
            "No dobra, dostarczê tego, czego trzeba.",
            12,
            12,
            1,
            "Alright, I will deliver what is needed.",
            12,
            4
          ]
        ],
        target =  [
          [
            "Mam dla ciebie kolejne zadanie!",
            12,
            12,
            1,
            "I have another task for you!",
            12,
            1
          ],
          [
            "Potrzebujemy zapasów ¿ywnoœci, dok³adnie: ",
            12,
            12,
            1,
            "We need food supplies, specifically:",
            12,
            2
          ],
          [
            "Tak jak poprzednio, je¿eli chcesz siê dostaæ do górnego miasta, to radzê ze mn¹ wspó³pracowaæ!",
            12,
            12,
            1,
            "Just like last time, if you want to get to the upper city, I advise you to cooperate with me!",
            12,
            3
          ],
          [
            "W takim razie bierz siê do roboty!",
            12,
            12,
            1,
            "Then get to work!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "HUBERT_KUSZE",
          questSource =  "NPC_MIASTO_HUBERT",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  100,
          min =  37,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "In this task, I need to deliver food supplies to Hubert so that he can replenish the rations of recruits and guards in the barracks. Deliver: Fried meat - 35x, Cod - 35x, Ham - 25x, Bread - 25x",
          tittle =  "Food rations!for the crossbows!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "W tym zadaniu mam dostarczyæ Hubertowi materia³y ¿ywnoœciowe, aby ten by³ w stanie uzupe³niæ racje rekrutów i stra¿ników w koszarach. Dostarcz: Sma¿one miêso - 35x, Dorsz - 35x ,Szynka - 25x ,Chleb - 25x",
          tittle =  "Racje ¿ywnoœciowe!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Mam to, czego prosi³eœ!",
            12,
            12,
            1,
            "I have what you asked for!",
            12,
            1
          ],
          [
            "Czy mogê w koñcu udaæ siê do górnego miasta?",
            12,
            12,
            1,
            "Can I finally go to the upper city now?",
            12,
            2
          ],
          [
            "Przecie¿ to dok³adnie ta sama, któr¹ otrzyma³em od burmistrza?",
            12,
            12,
            1,
            "But this is exactly the same one I got from the mayor?",
            12,
            3
          ],
          [
            "Nie wa¿ne! Lepsze to ni¿ nic, bywaj.",
            12,
            12,
            1,
            "Never mind! It is better than nothing, goodbye",
            12,
            4
          ]
        ],
        target =  [
          [
            "Rzeczywiœcie uda³o ci siê sprostaæ zadaniu, które ci powierzy³em.",
            12,
            12,
            1,
            "You managed to complete the task I assigned to you.",
            12,
            1
          ],
          [
            "Uda³o mi siê odzyskaæ twoj¹ przepustkê. Proszê, oto ona.",
            12,
            12,
            1,
            "I managed to retrieve your pass. Here it is.",
            12,
            2
          ],
          [
            "No tak, a czego siê spodziewa³eœ, ¿e napiszê ci now¹?",
            12,
            12,
            1,
            "Well, yes, what did you expect, that I would write you a new one?",
            12,
            3
          ],
          [
            "Bywaj!",
            12,
            12,
            1,
            "Farewell!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  35,
          instance =  "ITFOMUTTON",
          type =  "item"
        },
        {
          amount =  35,
          instance =  "ITFO_FISH2",
          type =  "item"
        },
        {
          amount =  25,
          instance =  "ITFO_BACON",
          type =  "item"
        },
        {
          amount =  25,
          instance =  "ITFO_BREAD",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  35,
          instance =  "ITFOMUTTON",
          type =  "removeItem"
        },
        {
          amount =  35,
          instance =  "ITFO_FISH2",
          type =  "removeItem"
        },
        {
          amount =  25,
          instance =  "ITFO_BACON",
          type =  "removeItem"
        },
        {
          amount =  25,
          instance =  "ITFO_BREAD",
          type =  "removeItem"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST31",
          type =  "giveItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered the items that Hubert needed, got the pass, now I can meet with the Governor!",
          tittle =  "Food rations!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Dostarczy³em przedmioty jakich potrzebowa³ Hubert, dosta³em przepustkê, teraz mogê spotkaæ siê z Gubernatorem!",
          tittle =  "Racje ¿ywnoœciowe!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "Conversation with the Governor.",
    pl =  "Rozmowa z Gubernatorem."
  },
  index =  "MORRIS_AUDIENCJA",
  name =  {
    eng =  "Audience!",
    pl =  "Audiencja!"
  },
  source =  "NPC_MIASTO_MORRIS",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Witaj.",
            12,
            12,
            1,
            "Hello.",
            12,
            1
          ],
          [
            "Mam wa¿ne informacje odnoœnie faktycznego stanu na wyspie!",
            12,
            12,
            1,
            "I have important information regarding the actual state of affairs on the island!",
            12,
            2
          ],
          [
            "Na wyspie si³y zbieraj¹ siê potê¿ne, na czele których stoj¹ smoki!",
            12,
            12,
            1,
            "Powerful forces are gathering on the island, led by dragons!",
            12,
            3
          ],
          [
            "Czy mogê zaj¹æ siê t¹ spraw¹?",
            12,
            12,
            1,
            "Can I take care of this matter?",
            12,
            4
          ],
          [
            "O kogo konkretnie chodzi?",
            12,
            12,
            1,
            "Which guilds are you referring to specifically?",
            12,
            5
          ],
          [
            "A czy one bêd¹ chcia³y ze mn¹ rozmawiaæ?",
            12,
            12,
            1,
            "Will they even want to talk to me?",
            12,
            6
          ],
          [
            "W takim razie widzimy siê niebawem!",
            12,
            12,
            1,
            "Well then, see you soon!",
            12,
            7
          ]
        ],
        target =  [
          [
            "Co ciê do mnie sprowadza, obywatelu?",
            12,
            12,
            1,
            "What brings you to me, citizen?",
            12,
            1
          ],
          [
            "To znaczy?",
            12,
            12,
            1,
            "What do you mean?",
            12,
            2
          ],
          [
            "Nic mi na ten temat nie wiadomo. Nasz wywiad zauwa¿y³ co prawda dziwne ruchy w obrêbie wyspy, jednak nic nie wskazuje jasno, ¿e maczaj¹ w tym swoje paluchy smoki.",
            12,
            12,
            1,
            "I have no knowledge of that. While our intelligence has noticed some strange movements on the island, there is no clear indication that dragons are involved.",
            12,
            3
          ],
          [
            "Dopóki nie wyka¿esz siê w mieœcie i nie uzyskasz poparcia wp³ywowej gildii, nigdy nie otrzymasz tego zadania.",
            12,
            12,
            1,
            "Until you prove yourself in the city and gain the support of an influential guild, you will never receive this task.",
            12,
            4
          ],
          [
            "W mieœcie rozró¿niamy przede wszystkim magów ognia, polityków oraz szpicli, czyli nasz wywiad zwiadowczy na wyspie. Je¿eli uzyskasz poparcie przynajmniej jednej z gildii, bêdziemy mogli dalej rozmawiaæ.",
            12,
            12,
            1,
            "In the city, we primarily recognize the Fire Mages, Politicians, and Spies, which is our intelligence scouts on the island. If you gain the support of at least one guild, we can continue our discussion.",
            12,
            5
          ],
          [
            "To ju¿ nie mój problem. Je¿eli siê postarasz, z pewnoœci¹ ciê wys³uchaj¹.",
            12,
            12,
            1,
            "That is not my concern. If you make an effort, they will certainly listen to you.",
            12,
            6
          ],
          [
            "Bêdê czekaæ.",
            12,
            12,
            1,
            "I will be waiting",
            12,
            7
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "HUBERT_RACJE",
          questSource =  "NPC_MIASTO_HUBERT",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  100,
          min =  37,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The conversation with the governor did not go as planned, even though I warned him. He does not take my words seriously. If I want him to take me seriously, I should gain the support of one of the influential guilds. These include: Fire Mages, Politicians, and Intelligence Scouts - Spies.",
          tittle =  "Audience!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Rozmowa z gubernatorem nie posz³a po mojej myœli, chocia¿ go ostrzeg³em nie bierze moich s³ów na powa¿nie, jeœli chce aby potraktowa³ mnie na serio powinienem zdobyæ poparcie jednej z wp³ywowych gildii. Zaliczaj¹ siê do nich: Magowie ognia, Politycy oraz Wywiad zwiadowczy - Szpicle.",
          tittle =  "Audiencja!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to find the crown.",
    pl =  "Mam odnaleŸæ koronê."
  },
  index =  "KURT_SKARB",
  name =  {
    eng =  "Search for the Lost Treasure!",
    pl =  "Poszukiwanie zaginionego skarbu!"
  },
  source =  "NPC_WIOSKA_KURT",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, dlaczego spogl¹dacie w tamtym kierunku?",
            12,
            12,
            1,
            "Hey, why are you all looking in that direction?",
            12,
            1
          ],
          [
            "Byæ mo¿e go w³aœnie znalaz³eœ. Co konkretnie trzeba zrobiæ?",
            12,
            12,
            1,
            "Perhaps you have just found him. What exactly needs to be done?",
            12,
            2
          ],
          [
            "Przystañ piratów tu na wyspie?",
            12,
            12,
            1,
            "A pirate haven here on the island?",
            12,
            3
          ],
          [
            "No dobra, rozejrzê siê po okolicy.",
            12,
            12,
            1,
            "Alright, I will look around the area.",
            12,
            4
          ]
        ],
        target =  [
          [
            "Poszukujemy œmia³ka, który podejmie siê bardzo wa¿nego dla naszej za³ogi zadania.",
            12,
            12,
            1,
            "We are looking for a brave soul who will undertake a very important task for our crew.",
            12,
            2
          ],
          [
            "Niedaleko tej wioski znajdowa³a siê kiedyœ przystañ piratów, w której wed³ug legendy znajduje siê korona króla piratów, któr¹ musimy odzyskaæ dla naszego kapitana.",
            12,
            12,
            1,
            "Not far from this village, there used to be a pirate haven where, according to legend, lies the Pirate King Crown, which we must retrieve for our captain.",
            12,
            2
          ],
          [
            "Nie wiemy, czy ta legenda jest prawdziwa, dlatego trzeba to sprawdziæ. Przep³yñ okolicê i sprawdŸ, czy aby na pewno przystañ istnieje. Je¿eli tak, to korona musi gdzieœ tam byæ.",
            12,
            12,
            12,
            "We do not know if the legend is true, so we need to check it out. Sail around the area and see if the haven really exists. If it does, then the crown must be somewhere there.",
            12,
            3
          ],
          [
            "Tylko pamiêtaj, ¿e ta zatoka jest przeklêta!",
            12,
            12,
            1,
            "Just remember, that bay is cursed!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  100,
          min =  28,
          type =  "level"
        }
      ],
      [QuestAction.SET] =  [
        {
          index =  "ITQU_QUEST40",
          position =  {
            x =  "-64133",
            y =  "-170",
            z =  920
          },
          syncmode =  "SYNC",
          type =  "addItemGround",
          value =  1,
          world =  "V11X.ZEN"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Kurt told me a piece of quite an interesting story. According to his words, I am to head to some old, cursed pirate cove to locate a missing artifact that must fall into the hands of their captain. I am to find the ring, which should be somewhere in the cursed lands. Time to hit the road! Deliver: Pirate King Ring - 1x",
          tittle =  "Search for the Lost Treasure!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Kurt opowiedzia³ mi kawa³ek ca³kiem interesuj¹cej historii. Wed³ug jego s³ów mam udaæ siê do jakiejœ starej, przeklêtej zatoki pirackiej, aby odszukaæ zaginiony artefakt, który musi trafiæ w rêce ich kapitana. Mam odszukaæ pierœcieñ, który powinien znajdowaæ siê gdzieœ w rejonach przeklêtych ziem. Czas ruszaæ w drogê! Dostarcz: Pierœcieñ Króla Piratów - 1x",
          tittle =  "Poszukiwanie zaginionego skarbu!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Nie by³a to ³atwa podró¿, gdy¿ to miejsce jest ca³kowicie przeklête przez si³y z³a.",
            12,
            12,
            1,
            "It was not an easy journey, as this place is completely cursed by the forces of evil.",
            12,
            1
          ],
          [
            "Ah, tak, proszê, oto ona.",
            12,
            12,
            1,
            "Ah, yes, here it is.",
            12,
            2
          ],
          [
            "Co tym razem mam dostarczyæ?",
            12,
            12,
            1,
            "What do I need to deliver next?",
            12,
            3
          ]
        ],
        target =  [
          [
            "Mniejsza o to, masz pierœcieñ?",
            12,
            12,
            1,
            "Never mind that, do you have the ring?",
            12,
            1
          ],
          [
            "Dobrze siê spisa³eœ. Skoro pierœcieñ istnieje, to z pewnoœci¹ odnajdziemy te¿ resztê artefaktów.",
            12,
            12,
            1,
            "You did well. Since the ring exists, we will surely find the rest of the artifacts too.",
            12,
            2
          ],
          [
            "Na razie nic, wróæ do mnie póŸniej. Tu twoja zap³ata.",
            12,
            12,
            1,
            "For now, nothing. Come back to me later. Here is your payment.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST40",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  500,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  20000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I found the ring. Kurt mentioned something about it not being the end of the search, but he has not assigned me anything else yet.",
          tittle =  "Search for the Lost Treasure!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Odnalaz³em pierœcieñ, Kurt wspomnia³ coœ o tym, ¿e to nie koniec poszukiwañ, jednak nic jeszcze mi nie zleci³.",
          tittle =  "Poszukiwanie zaginionego skarbu!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to find the scepter.",
    pl =  "Mam odnaleŸæ ber³o."
  },
  index =  "KURT_BERLO",
  name =  {
    eng =  "Ring Found, Where is the Scepter?",
    pl =  "Jest pierœcieñ, a gdzie ber³o?"
  },
  source =  "NPC_WIOSKA_KURT",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, wzywa³eœ mnie?",
            12,
            12,
            1,
            "Hey, you called for me?",
            12,
            1
          ],
          [
            "Co tym razem mam ci dostarczyæ?",
            12,
            12,
            1,
            "What do you need me to deliver this time?",
            12,
            2
          ],
          [
            "Nie ma lekko, co?",
            12,
            12,
            1,
            "It will not be easy, huh?",
            12,
            3
          ]
        ],
        target =  [
          [
            "Tak, mamy dla ciebie kolejne zlecenie do wykonania.",
            12,
            12,
            1,
            "Yes, we have another task for you to complete.",
            12,
            2
          ],
          [
            "Mamy pierœcieñ, a teraz przysz³a pora na ber³o. Wiemy, ¿e ber³o musi znajdowaæ siê gdzieœ na przeklêtych ziemiach, to dok³adnie tam, gdzie zdoby³eœ koronê. OdnajdŸ ber³o, a dostaniesz nagrodê.",
            12,
            12,
            1,
            "We have the ring, and now it is time to find the scepter. We know the scepter must be somewhere on the cursed lands, exactly where you found the crown. Find the scepter, and you will get your reward.",
            12,
            2
          ],
          [
            "Nie narzekaj. Zawsze mo¿e byæ gorzej, a przynajmniej masz dobr¹ zap³atê i ka¿dy ma przy tym swoje korzyœci.",
            12,
            12,
            12,
            "Do not complain. It could always be worse, and at least you have good pay, and everyone benefits from it.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  100,
          min =  30,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "KURT_SKARB",
          questSource =  "NPC_WIOSKA_KURT",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          index =  "ITQU_QUEST41",
          position =  {
            x =  "-42413",
            y =  "-145",
            z =  29196
          },
          syncmode =  "SYNC",
          type =  "addItemGround",
          value =  1,
          world =  "V11X.ZEN"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The ring is found. Now it is time to locate the scepter. The scepter must be somewhere in the same cursed lands. I believe the pirate king did not bury his treasures in separate places but rather closer to each other, making it easy to retrieve them upon returning from the voyage. First stage cleared, time to tackle the second! Deliver: Pirate King Scepter - 1x",
          tittle =  "Ring Found, Where is the Scepter?"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Jest pierœcieñ. Przysz³a pora na odnalezienie ber³a. Ber³o musi znajdowaæ siê tak samo gdzieœ na przeklêtych ziemiach. Myœlê, ¿e król piratów nie zakopa³ swoich skarbów w oddzielnych miejscach, a bardziej bli¿ej siebie, ¿eby móc ³atwo je odzyskaæ po powrocie z przeprawy. Pierwszy etap zaliczony, pora na zajêcie siê drugim! Dostarcz: Ber³o Króla Piratów - 1x",
          tittle =  "Jest pierœcieñ, a gdzie ber³o?"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Uda³o mi siê odkopaæ ber³o, czy to o nie ci chodzi³o?",
            12,
            12,
            1,
            "I managed to dig up the scepter, is this what you were looking for?",
            12,
            1
          ],
          [
            "Co z moj¹ zap³at¹?",
            12,
            12,
            1,
            "What about my payment?",
            12,
            2
          ],
          [
            "Czy masz dla mnie nowe zlecenie?",
            12,
            12,
            1,
            "Do you have a new task for me?",
            12,
            3
          ]
        ],
        target =  [
          [
            "Zgadza siê, dobrze siê spisa³eœ.",
            12,
            12,
            1,
            "That right, you did well.",
            12,
            1
          ],
          [
            "A tak, proszê, oto twoja zap³ata.",
            12,
            12,
            1,
            "Ah, yes, here is your payment.",
            12,
            2
          ],
          [
            "Na razie nic, wróæ do mnie póŸniej.",
            12,
            12,
            1,
            "Not for now, come back to me later.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST41",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  600,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  25000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I found the scepter, but Kurt does not need my help for now.",
          tittle =  "Ring Found, Where is the Scepter?"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Odnalaz³em ber³o, póki co Kurt nie potrzebuje mojej pomocy.",
          tittle =  "Jest pierœcieñ, a gdzie ber³o?"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to find the cutlass.",
    pl =  "Mam odnaleŸæ kordelas."
  },
  index =  "KURT_KORDELAS",
  name =  {
    eng =  "What is Missing to Complete the Set?",
    pl =  "Czego brakuje do kompletu?"
  },
  source =  "NPC_WIOSKA_KURT",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Podobno masz dla mnie nowe zlecenie?",
            12,
            12,
            1,
            "I heard you have a new task for me?",
            12,
            1
          ],
          [
            "Co tym razem mam ci dostarczyæ?",
            12,
            12,
            1,
            "What do you need me to deliver this time?",
            12,
            2
          ],
          [
            "Dlaczego król piratów zakopa³ wszystko blisko swojej zatoki?",
            12,
            12,
            1,
            "Why did the pirate king bury everything near his cove?",
            12,
            3
          ],
          [
            "No dobra, rozejrzê siê po okolicy.",
            12,
            12,
            1,
            "Alright, I will look around the area.",
            12,
            4
          ]
        ],
        target =  [
          [
            "Tak, mamy dla ciebie kolejne zlecenie do wykonania.",
            12,
            12,
            1,
            "Yes, we have another task for you to complete.",
            12,
            1
          ],
          [
            "Ostatnim artefaktem okazuje siê byæ kordelas, miecz pok³adowy, który nale¿a³ do króla piratów, gdy jeszcze ¿y³. Musisz go nam dostarczyæ, z pewnoœci¹ znajduje siê gdzieœ na przeklêtych ziemiach.",
            12,
            12,
            1,
            "The final artifact turns out to be the cutlass, the pirate king cutlass, which belonged to the pirate king while he was still alive. You need to deliver it to us, it must be somewhere on the cursed lands.",
            12,
            2
          ],
          [
            "Nie mamy pojêcia, mo¿e uzna³ to za stosowne. Niemniej jednak potrzebujemy kompletu, a brakuje nam jedynie kordelasa.",
            12,
            12,
            1,
            "We have no idea, maybe he found it appropriate. Nevertheless, we need the complete set, and we are missing only the cordelass.",
            12,
            3
          ],
          [
            "Powodzenia!",
            12,
            12,
            1,
            "Good luck!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  100,
          min =  33,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "KURT_BERLO",
          questSource =  "NPC_WIOSKA_KURT",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          index =  "ITQU_QUEST42",
          position =  {
            x =  "-58285",
            y =  1675,
            z =  20130
          },
          syncmode =  "SYNC",
          type =  "addItemGround",
          value =  1,
          world =  "V11X.ZEN"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The final part of my journey in search of the lost artifacts is ahead. We already have the ring and the scepter. This time it is time to recover the hilt of the weapon wielded by the pirate king himself. Its location is a bit trickier, as there is certainty that its blade is closer to the ship rather than in the open, larger area. I will head closer to the ship and check out the situation. Deliver: Pirate King Cutlass - 1x",
          tittle =  "What is Missing to Complete the Set?"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Pozosta³a ostatnia czeœæ mojej przeprawy w poszukiwaniu zaginionych artefaktów. Mamy ju¿ pierœcieñ oraz ber³o. Tym razem przysz³a pora na odzyskanie kordelasu broni, któr¹ pos³ugiwa³ siê sam król piratów. Jego lokalizacja jest nieco ciê¿sza, istnieje bowiem pewnoœæ, ¿e jego ostrze znajduje siê bli¿ej okrêtu, a nie na otwartym, wiêkszym terenie. Udam siê wiêc bli¿ej okrêtu i sprawdzê, jak wygl¹da sytuacja. Dostarcz: Kordelas Króla Piratów - 1x",
          tittle =  "Czego brakuje do kompletu?"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Mam kordelas, to wszystko, jak rozumiem?",
            12,
            12,
            1,
            "I have the cutlass, is that all you need?",
            12,
            1
          ],
          [
            "Co z moj¹ zap³at¹?",
            12,
            12,
            1,
            "What about my payment?",
            12,
            2
          ],
          [
            "Czyli ju¿ nie masz dla mnie nowych zleceñ?",
            12,
            12,
            1,
            "So, you do not have any more tasks for me?",
            12,
            3
          ]
        ],
        target =  [
          [
            "Tak, to wszystko. Wiêcej ju¿ tutaj nie ma.",
            12,
            12,
            1,
            "Yes, that is all. There is nothing more here.",
            12,
            1
          ],
          [
            "A tak, proszê, oto twoja zap³ata.",
            12,
            12,
            1,
            "Ah, yes, here is your payment.",
            12,
            2
          ],
          [
            "Ju¿ nie. Zrobi³eœ, co trzeba. Jesteœ wolny.",
            12,
            12,
            1,
            "No, you are done. You are free to go.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST42",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1000,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  35000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I managed to find the last treasure of the Pirate King.",
          tittle =  "What is Missing to Complete the Set?"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Uda³o mi siê odnaleŸæ ostatni skarb Króla Piratów.",
          tittle =  "Czego brakuje do kompletu?"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to bring the seal.",
    pl =  "Mam przynieœæ pieczêæ."
  },
  index =  "MISTRZ_PIECZEC",
  name =  {
    eng =  "Seal of the Three Masters!",
    pl =  "Pieczêæ trzech mistrzów!"
  },
  source =  "NPC_MIASTO_WIELKIMISTRZ",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Wzywa³eœ mnie? Masz dla mnie coœ do roboty?",
            12,
            12,
            1,
            "You called for me? Do you have something for me to do?",
            12,
            1
          ],
          [
            "Czy aby na pewno j¹ zgubi³eœ?",
            12,
            12,
            1,
            "Are you sure you lost it?",
            12,
            2
          ],
          [
            "To cholernie daleko, czy aby na pewno to siê tam znajduje?",
            12,
            12,
            1,
            "It is darn far, are you sure it is there?",
            12,
            3
          ]
        ],
        target =  [
          [
            "Tak, musisz odszukaæ pieczêæ trzech mistrzów, któr¹ zgubi³em niedaleko wie¿y obserwacyjnej.",
            12,
            12,
            1,
            "Yes, you must find the seal of the three masters, which I lost near the observatory tower.",
            12,
            1
          ],
          [
            "Bystry jesteœ! Oczywiœcie, ¿e nie. To kolejna próba, która udowodni, czy poradzisz sobie na o wiele wiêkszym terenie.",
            12,
            12,
            1,
            "You are sharp! Of course not. This is another test to prove whether you can handle a much larger area.",
            12,
            2
          ],
          [
            "Na pewno. Mo¿esz ruszaæ w drogê.",
            12,
            12,
            1,
            "Absolutely. You can start your journey.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "MISTRZ_LOGO",
          questSource =  "NPC_MIASTO_WIELKIMISTRZ",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  100,
          min =  38,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Those darn riddles again. This time the grandmaster tasked me with finding the seal of the three masters, which, according to his words, should be located near the road leading to the observatory tower. It is darn far, I hope I will not be disappointed! Deliver: Seal of the Three Masters - 1x",
          tittle =  "Seal of the Three Masters!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Znowu te cholerne zagadki. Tym razem wielki mistrz zleci³ mi znalezienie pieczêci trzech mistrzów, która wedle jego s³ów powinna znajdowaæ siê blisko drogi prowadz¹cej do wie¿y obserwacyjnej. To cholernie daleko, mam nadziejê, ¿e siê nie rozczarujê. Dostarcz: Pieczêæ trzech mistrzów - 1x",
          tittle =  "Pieczêæ trzech mistrzów!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Mam oto twoj¹ pieczêæ!",
            12,
            12,
            1,
            "Here is your seal!",
            12,
            1
          ],
          [
            "Jakaœ nagroda dla mnie?",
            12,
            12,
            1,
            "Any reward for me?",
            12,
            2
          ],
          [
            "Na razie to wszystko?",
            12,
            12,
            1,
            "Is that all for now?",
            12,
            3
          ]
        ],
        target =  [
          [
            "Tak, to rzeczywiœcie moja rzecz. Dobrze siê spisa³eœ!",
            12,
            12,
            1,
            "Yes, this is indeed mine. You did well!",
            12,
            1
          ],
          [
            "Trzymaj to dla ciebie.",
            12,
            12,
            1,
            "Keep this for yourself.",
            12,
            2
          ],
          [
            "Zgadza siê. Gdy bêdziesz mi potrzebny, wezwê ciê do siebie.",
            12,
            12,
            1,
            "That is correct. When I need you, I will call for you.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST9",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST9",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I retrieved the seal, but the Grandmaster will have another task for me.",
          tittle =  "Seal of the Three Masters!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Odnios³em pieczêæ, jednak Wielki Mistrz bêdzie mieæ dla mnie kolejne zlecenie.",
          tittle =  "Pieczêæ trzech mistrzów!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to bring the amulet.",
    pl =  "Mam przynieœæ amulet."
  },
  index =  "MISTRZ_LAST",
  name =  {
    eng =  "The Final Stretch!",
    pl =  "Ostatnia prosta!"
  },
  source =  "NPC_MIASTO_WIELKIMISTRZ",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Wzywa³eœ mnie? Masz dla mnie jak¹œ pracê?",
            12,
            12,
            1,
            "You called for me? Do you have a job for me?",
            12,
            1
          ],
          [
            "Tam nie jest zbyt niebezpiecznie?",
            12,
            12,
            1,
            "Is it not too dangerous there?",
            12,
            2
          ],
          [
            "To na pewno ostatnie zadanie, jakie mnie czeka?",
            12,
            12,
            1,
            "Is this definitely the last task waiting for me?",
            12,
            3
          ]
        ],
        target =  [
          [
            "To ju¿ twoja ostatnia próba. Ukry³em daleko w mroŸnej krainie swój amulet. Amulet ten znajduje siê blisko p³yt skalnych i piramid. Musisz go odszukaæ, aby móc zaliczyæ to zadanie.",
            12,
            12,
            1,
            "This is your final test. I have hidden my amulet far away in the icy land. The amulet is located near the rock plates and pyramids. You must find it to pass this task.",
            12,
            1
          ],
          [
            "Nikt nie mówi³, ¿e bêdzie ³atwo.",
            12,
            12,
            1,
            "Nobody said it would be easy.",
            12,
            2
          ],
          [
            "Tak, je¿eli uda ci siê je wykonaæ, bêdziesz móg³ do nas do³¹czyæ.",
            12,
            12,
            1,
            "s, if you manage to complete it, you will be able to join us.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "MISTRZ_PIECZEC",
          questSource =  "NPC_MIASTO_WIELKIMISTRZ",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  100,
          min =  39,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "This is the last thing I have to find. From the words of the grandmaster, I inferred that he hid another item in the icy land near the mountains. I believe he is referring to the land close to the excavation site of the fire mages. I need to get there! Deliver: Amulet of the Grandmaster - 1x",
          tittle =  "The Final Stretch!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "To ju¿ ostatnia rzecz, któr¹ muszê odnaleŸæ. Ze s³ów wielkiego mistrza wywnioskowa³em, ¿e kolejny przedmiot ukry³ w krainie pokrytej lodem blisko gór. S¹dzê, ¿e chodzi o krainê, która znajduje siê blisko wykopalisk magów ognia. Muszê siê tam dostaæ! Dostarcz: Amulet wielkiego mistrza - 1x",
          tittle =  "Ostatnia prosta!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "To twój amulet?",
            12,
            12,
            1,
            "Is this your amulet?",
            12,
            1
          ],
          [
            "Nie by³o wcale tak ³atwo, jak mog³oby siê wydawaæ.",
            12,
            12,
            1,
            "It was not as easy as it might have seemed.",
            12,
            2
          ],
          [
            "Oto on.",
            12,
            12,
            1,
            "Here it is.",
            12,
            3
          ],
          [
            "Zaraz, zaraz, gildii z³odziei?",
            12,
            12,
            1,
            "Wait, thieves guild?",
            12,
            4
          ],
          [
            "Jak jestem ju¿ jednym z was, to co teraz mam robiæ?",
            12,
            12,
            1,
            "Now that I am one of you, what do I do now?",
            12,
            5
          ]
        ],
        target =  [
          [
            "To mój. Czyli uda³o ci siê zaliczyæ moj¹ próbê.",
            12,
            12,
            1,
            "It is mine. So, you managed to pass my test.",
            12,
            1
          ],
          [
            "W takim razie mo¿esz zwróciæ mój amulet.",
            12,
            12,
            1,
            "In that case, you can return my amulet.",
            12,
            2
          ],
          [
            "Zgodnie z umow¹, od teraz jesteœ cz³onkiem gildii z³odziei!",
            12,
            12,
            1,
            "According to the agreement, from now on, you are a member of the thieves guild!",
            12,
            3
          ],
          [
            "No tak, nie by³o trzeba ciê wtajemniczaæ w szczegó³y, dopóki nie by³eœ jednym z nas. Teraz jednak ju¿ jesteœ, wiêc dowiedzia³eœ siê prawdy.",
            12,
            12,
            1,
            "Yes, there was no need to enlighten you about the details until you were one of us. But now you are, so you have learned the truth.",
            12,
            4
          ],
          [
            "Udaj siê do Cassi, z pewnoœci¹ bêdzie mia³a coœ dla ciebie do roboty.",
            12,
            12,
            1,
            "Go to Cassi, she will surely have something for you to do.",
            12,
            5
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST10",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST10",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I handed over the amulet to the Grandmaster, now I am supposed to go to someone named Cassi.",
          tittle =  "The Final Stretch!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Odda³em amulet Wielkiemu Mistrzowi, teraz mam udaæ siê do niejakiej Cassi.",
          tittle =  "Ostatnia prosta!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  " I have to deliver materials",
    pl =  "Mam dostarczyæ materia³y."
  },
  index =  "CASSIA_KUFRY",
  name =  {
    eng =  "Materials for Chests!",
    pl =  "Materia³y na kufry!"
  },
  source =  "NPC_MIASTO_CASSIA",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Czy teraz jestem ju¿ jednym z was?",
            12,
            12,
            1,
            "Am I officially one of you now?",
            12,
            1
          ],
          [
            "Czy otrzymam w tej kwestii jakieœ konkretne zadanie?",
            12,
            12,
            1,
            "Will I receive any specific task in this matter?",
            12,
            2
          ],
          [
            "Co tym razem mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do this time?",
            12,
            3
          ],
          [
            "Co mam przynieœæ?",
            12,
            12,
            1,
            "What should I bring?",
            12,
            4
          ],
          [
            "Trochê tego jest, ³atwo siê z tym nie uporam...",
            12,
            12,
            1,
            "There is quite a bit of it, it will not be easy...",
            12,
            5
          ],
          [
            "Skoro tak uwa¿asz, to biorê siê do pracy.",
            12,
            12,
            1,
            "If you think so, I will get to work.",
            12,
            6
          ]
        ],
        target =  [
          [
            "Przeszed³eœ próbê wielkiego mistrza, wiêc oficjalnie do nas przynale¿ysz. Niemniej jednak jeszcze musisz siê wykazaæ, abym mog³a ci w pe³ni zaufaæ.",
            12,
            12,
            1,
            "You have passed the test of the Grand Master, so you officially belong to us. However, you still need to prove yourself so that I can fully trust you.",
            12,
            1
          ],
          [
            "Skoro nalegasz, to tak. Mam coœ dla ciebie.",
            12,
            12,
            1,
            "Since you insist, yes. I have something for you.",
            12,
            2
          ],
          [
            "Chcemy rozpocz¹æ produkcjê oraz póŸniej sprzeda¿ kufrów zabezpieczonych has³em. Jednak aby móc tego dokonaæ, potrzebujemy odpowiednich materia³ów.",
            12,
            12,
            1,
            "We want to start production and later sell chests secured with a password. However, to do this, we need the right materials.",
            12,
            3
          ],
          [
            "Przynieœ mi 150 drewna, 75 kory drzewnej, 50 gwoŸdzi i 25 sznurów.",
            12,
            12,
            1,
            "Deliver to me: 150 Wood, 75 Tree Bark, 50 Nail and 25 Rope.",
            12,
            4
          ],
          [
            "Im szybciej, tym lepiej. Najlepiej zacznij od teraz.",
            12,
            12,
            1,
            "The sooner, the better. It is best to start now.",
            12,
            5
          ],
          [
            "¯yczê ci powodzenia!",
            12,
            12,
            1,
            "I wish you good luck!",
            12,
            6
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "MISTRZ_LAST",
          questSource =  "NPC_MIASTO_WIELKIMISTRZ",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  100,
          min =  40,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I have to deliver materials to Cassia so that she can start retail production of chests secured with a special cipher that only the most outstanding thieves on the island can break. Wood - 150x, Tree Bark - 75x, Nail - 50x, Rope - 25x",
          tittle =  "Materials for Chests!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Mam dostarczyæ Cassi materia³y, aby ta mog³a rozpocz¹æ produkcjê detaliczn¹ kufrów zabezpieczonych specjalnym szyfrem, którego z³amaæ mog¹ jedynie najwybitniejsi z³odzieje na wyspie. Drewno - 150x, Kora drzewa - 75x, GwóŸdŸ - 50x, Sznur - 25x",
          tittle =  "Materia³y na kufry!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Proszê, oto wszystko, czego potrzebowa³aœ.",
            12,
            12,
            1,
            "Here you go, everything you needed.",
            12,
            1
          ],
          [
            "Czy otrzymam jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I receive any reward?",
            12,
            2
          ],
          [
            "Czy na razie to wszystko?",
            12,
            12,
            1,
            "Is that all for now?",
            12,
            3
          ]
        ],
        target =  [
          [
            "Faktycznie jest tutaj wszystko, czego chcia³am. Gratulujê ukoñczenia zadania!",
            12,
            12,
            1,
            "Indeed, everything is here as I wanted. Congratulations on completing the task!",
            12,
            1
          ],
          [
            "Z pewnoœci¹, proszê nagroda, na któr¹ zas³u¿y³eœ.",
            12,
            12,
            1,
            "Certainly, here is the reward you deserve.",
            12,
            2
          ],
          [
            "Tak, gdy bêdê ciê potrzebowa³a, dam ci znaæ.",
            12,
            12,
            1,
            "Yes, I will let you know when I need you again.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  150,
          instance =  "ITMI_WOOD1",
          type =  "item"
        },
        {
          amount =  75,
          instance =  "ITMI_KORA",
          type =  "item"
        },
        {
          amount =  50,
          instance =  "ITMI_NAIL",
          type =  "item"
        },
        {
          amount =  25,
          instance =  "ITMI_CORD",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  150,
          instance =  "ITMI_WOOD1",
          type =  "removeItem"
        },
        {
          amount =  75,
          instance =  "ITMI_KORA",
          type =  "removeItem"
        },
        {
          amount =  50,
          instance =  "ITMI_NAIL",
          type =  "removeItem"
        },
        {
          amount =  25,
          instance =  "ITMI_CORD",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I have delivered the materials to Cassia, now she can prepare her special chests. Of course, it is not the end of my work for her.",
          tittle =  "Materials for Chests!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Zanios³em materia³y Cassi, teraz mo¿e przygotowaæ swoje specjalne kufry, oczywiœcie to nie koniec moich prac dla niej.",
          tittle =  "Materia³y na kufry!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I need to deliver materials.",
    pl =  "Mam dostarczyæ materia³y."
  },
  index =  "EDWARD_PRZYGOTOWANIA_I",
  name =  {
    eng =  "Preparations for Battle I",
    pl =  "Przygotowania do walki I"
  },
  source =  "NPC_MISTO_EDWARD",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Mogê teraz pomóc przy przygotowaniach do walki ze smokiem?",
            12,
            12,
            1,
            "Can I help with the preparations for the fight with the dragon now?",
            12,
            1
          ],
          [
            "Trochê tego du¿o, ale nie mamy innego wyjœcia.",
            12,
            12,
            1,
            "There is quite a lot of it, but we have no other choice.",
            12,
            2
          ]
        ],
        target =  [
          [
            "Tak, potrzebujê: 50 bry³ek szarej rudy, 35 amestytów i diamentów oraz szafirow.",
            12,
            12,
            1,
            "Yes, I need: 50 Nuggets of Gray Ore, 35 Amethyst, Diamond and Sapphire. ",
            12,
            1
          ],
          [
            "Zgadza siê, musimy dzia³aæ szybko, aby móc siê broniæ.",
            12,
            12,
            1,
            "Thats right, we need to act quickly to strengthen our defenses.",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  100,
          min =  40,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "We need to gather the appropriate items to reinforce our current equipment. This time, my task is to deliver very rare gemstones to strengthen the recruits armor! Deliver: Nugget of gray ore - 50x, Amethyst - 35x, Diamond - 35x, Sapphire - 35x.",
          tittle =  "Preparations for Battle I"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Musimy zebraæ odpowiednie przedmioty, aby móc wzmocniæ nasze dotychczasowe ekwipunki. Tym razem moim zadaniem jest dostarczenie bardzo rzadkich kamieni szlachetnych, aby umocniæ nimi pancerze rekrutów! Dostarcz: Bry³ka szarej rudy - 50x, Ametyst - 35x, Diament - 35x, Szafir - 35x",
          tittle =  "Przygotowania do walki I"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Mam to, o co prosi³eœ.",
            12,
            12,
            1,
            "I have what you asked for.",
            12,
            1
          ],
          [
            "Jestem jeszcze na coœ potrzebny?",
            12,
            12,
            1,
            "Is there anything else I am needed for?",
            12,
            2
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ, oto twoja nagroda.",
            12,
            12,
            1,
            "You have done well, here is your reward.",
            12,
            1
          ],
          [
            "Na razie nie, wróæ do mnie póŸniej.",
            12,
            12,
            1,
            "Not for now, come back to me later.",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  50,
          instance =  "ITMI_GREYORE",
          type =  "item"
        },
        {
          amount =  35,
          instance =  "ITMI_AMETYST",
          type =  "item"
        },
        {
          amount =  35,
          instance =  "ITMI_DIAMENT",
          type =  "item"
        },
        {
          amount =  35,
          instance =  "ITMI_SZAFIR",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  50,
          instance =  "ITMI_GREYORE",
          type =  "removeItem"
        },
        {
          amount =  35,
          instance =  "ITMI_AMETYST",
          type =  "removeItem"
        },
        {
          amount =  35,
          instance =  "ITMI_DIAMENT",
          type =  "removeItem"
        },
        {
          amount =  35,
          instance =  "ITMI_SZAFIR",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered the materials to the captain.",
          tittle =  "Preparations for Battle I"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Dostarczy³em materia³y do kapitana.",
          tittle =  "Przygotowania do walki I"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "Erols Farm is Threatened.",
    pl =  "Farma Erola jest zagro¿ona."
  },
  index =  "EROL_ZLIKWIDOWAC",
  name =  {
    eng =  "Eliminate the Enemy!",
    pl =  "Zlikwidowaæ wroga!"
  },
  source =  "NPC_FARMA_EROL",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Wygl¹dasz strasznie blado, sta³o siê coœ?",
            12,
            12,
            1,
            "You look terribly pale, has something happened?",
            12,
            1
          ],
          [
            "Co konkretnie?",
            12,
            12,
            1,
            "What exactly?",
            12,
            2
          ],
          [
            "Mam siê ich pozbyæ?",
            12,
            12,
            1,
            "Am I supposed to get rid of them?",
            12,
            3
          ]
        ],
        target =  [
          [
            "Dostrzeg³em, ¿e coœ dziwnego czai siê w obrêbie naszego stawu.",
            12,
            12,
            1,
            "I noticed something strange lurking around our pond.",
            12,
            1
          ],
          [
            "Dziwne zielone stwory przypominaj¹ce golemy.",
            12,
            12,
            1,
            "Strange green creatures resembling golems.",
            12,
            2
          ],
          [
            "Najpierw sprawdŸ, czy s¹ do nas Ÿle nastawieni. Je¿eli tak, zniszcz ich.",
            12,
            12,
            1,
            "First, check if they are hostile towards us. If so, destroy them.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  100,
          min =  40,
          type =  "level"
        }
      ],
      [QuestAction.SET] =  [
        {
          action =  "killed",
          index =  "NPC_MIASTO_QUEST",
          type =  "insertCondition",
          value =  50
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Erol informed me that strange greenish giant creatures have appeared near the pond above his farm. My task is to investigate who they are and what they want. In a life-threatening situation, I am to destroy anyone I find there! To kill: Viper Servant - 50x",
          tittle =  "Eliminate the Enemy!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Erol poinformowa³ mnie, ¿e niedaleko stawu, nad jego farm¹, pojawi³y siê dziwne zielonkawe olbrzymie istoty. Moim zdaniem jest sprawdzenie, kto to jest i czego chce. W sytuacji zagra¿aj¹cej mojemu ¿yciu mam zniszczyæ ka¿dego, kogo tam znajdê! Zabij: S³uga Vipera - 50x",
          tittle =  "Zlikwidowaæ wroga!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Niestety, to wróg. Musia³em siê ich pozbyæ.",
            12,
            12,
            1,
            "Unfortunately, they were enemies. I had to get rid of them.",
            12,
            1
          ],
          [
            "Dostanê jak¹œ nagrodê za mój trud?",
            12,
            12,
            1,
            "Will I receive any reward for my effort?",
            12,
            2
          ],
          [
            "Jestem jeszcze potrzebny?",
            12,
            12,
            1,
            "Am I still needed?",
            12,
            3
          ]
        ],
        target =  [
          [
            "Có¿, przynajmniej z³o zosta³o za¿egnane. Dziêkujê za pomoc.",
            12,
            12,
            1,
            "Well, at least the threat has been averted. Thank you for your help.",
            12,
            1
          ],
          [
            "Ah, tak. Proszê, oto twoja nagroda.",
            12,
            12,
            1,
            "Ah, yes. Here is your reward.",
            12,
            2
          ],
          [
            "Na razie nie. Gdy bêdziesz mi potrzebny, dam ci znaæ!",
            12,
            12,
            1,
            "Not for now. I will let you know when I need you!",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          action =  "killed",
          index =  "NPC_MIASTO_QUEST",
          type =  "condition"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I managed to defeat those creatures.",
          tittle =  "Eliminate the Enemy!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Uda³o mi siê pokonaæ te stwory.",
          tittle =  "Zlikwidowaæ wroga!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "Julian assigned me to kill monsters.",
    pl =  "Julian zleci³ mi zabicie potworów."
  },
  index =  "JULIAN_NIEBEZPIECZNE",
  name =  {
    eng =  "Clash with the undead!",
    pl =  "Starcie z nieumar³ymi!"
  },
  source =  "NPC_WIOSKA_WARTOWNIK_JULIAN",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, masz dla mnie jakieœ zadanie?",
            12,
            12,
            1,
            "Hey, do you have a task for me?",
            12,
            1
          ],
          [
            "Co trzeba zrobiæ?",
            12,
            12,
            1,
            "What needs to be done?",
            12,
            2
          ],
          [
            "A o kogo konkretnie ci chodzi?",
            12,
            12,
            1,
            "Who exactly are you talking about?",
            12,
            3
          ],
          [
            "Tak zrobiê, bywaj!",
            12,
            12,
            1,
            " I will do that, farewell!",
            12,
            4
          ]
        ],
        target =  [
          [
            "Z poprzednim sobie poradzi³eœ, wiêc mam dla ciebie pracê.",
            12,
            12,
            1,
            "You managed the previous one, so I have a job for you.",
            12,
            1
          ],
          [
            "Trzeba zlikwidowaæ potwory, które kr¹¿¹ blisko naszej wioski.",
            12,
            12,
            1,
            "We need to eliminate the monsters that roam near our village.",
            12,
            2
          ],
          [
            "Trzeba zabiæ: 30 szkieletów i zombie, trzy Cieniostwory i Hersztów Zbójów oraz jednego Trolla.",
            12,
            12,
            1,
            "Need to kill: 30 Skeleton and Zombie, three Shadowbeast and the Leader of the Thugs and one Troll.",
            12,
            3
          ],
          [
            "Bywaj!",
            12,
            12,
            1,
            "Farewell!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  30,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "JULIAN_BRZYTWIAKI",
          questSource =  "NPC_WIOSKA_WARTOWNIK_JULIAN",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          action =  "killed",
          index =  "SZKIELET_00",
          type =  "insertCondition",
          value =  30
        },
        {
          action =  "killed",
          index =  "ZOMBIE_ELV_07",
          type =  "insertCondition",
          value =  30
        },
        {
          action =  "killed",
          index =  "SHA_38",
          type =  "insertCondition",
          value =  3
        },
        {
          action =  "killed",
          index =  "ROBBERALFA",
          type =  "insertCondition",
          value =  3
        },
        {
          action =  "killed",
          index =  "TROLL_00",
          type =  "insertCondition",
          value =  1
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  " Everything could have been expected, even orcs, but undead? It is getting more interesting, no doubt. Not far from the village, there is an old abandoned fortress where a large gathering of evil forces has appeared, which needs to be eliminated as soon as possible. I will head there at the earliest opportunity, but I will check it out. The watchman also tasked me with killing shadowbeasts, the lider of the thugs, a troll, skeletons of course, and zombies.",
          tittle =  "Clash with the undead!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Wszystkiego mo¿na by³o siê spodziewaæ, nawet orków, ale nieumarli? Robi siê coraz ciekawiej, nie ma co ukrywaæ. Niedaleko wioski znajduje siê stara opuszczona twierdza, gdzie pojawi³o siê wielkie skupisko si³ z³a, które nale¿y jak najszybciej zlikwidowaæ. Udam siê tam przy najbli¿szej okazji, ale sprawdzê. Wartownik zleci³ mi tak¿e zabicie cieniostwórów, herszt zbójów, trolla, szkieletów rzecz jasna oraz zombie.",
          tittle =  "Starcie z nieumar³ymi!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Zagro¿enie zosta³o za¿egnane!",
            12,
            12,
            1,
            "The threat has been eliminated!",
            12,
            1
          ],
          [
            "Mo¿e jakaœ materialna nagroda?",
            12,
            12,
            1,
            "Maybe some material reward?",
            12,
            2
          ],
          [
            "Gdy bêdê potrzebny, wiesz gdzie mnie znaleŸæ.",
            12,
            12,
            1,
            "When I am needed, you know where to find me.",
            12,
            3
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ.",
            12,
            12,
            1,
            "You did well.",
            12,
            1
          ],
          [
            "Oto twoje z³oto.",
            12,
            12,
            1,
            "Here is your gold.",
            12,
            2
          ],
          [
            "Tak, jeszcze siê spotkamy.",
            12,
            12,
            1,
            "Yes, we will meet again.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          action =  "killed",
          index =  "SZKIELET_00",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "ZOMBIE_ELV_07",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "SHA_38",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "ROBBERALFA",
          type =  "condition"
        },
        {
          action =  "killed",
          index =  "TROLL_00",
          type =  "condition"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  400,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  20000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Julian was pleased with my efforts.",
          tittle =  "Clash with the undead!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Julian by³ zadowolony z moich starañ.",
          tittle =  "Starcie z nieumar³ymi!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I have to find magical discs.",
    pl =  "Mam odnaleŸæ magiczne dyski."
  },
  index =  "ODKRYWCA_OZNAKI",
  name =  {
    eng =  "Signs of the Ancients!",
    pl =  "Oznaki staro¿ytnych!"
  },
  source =  "NPC_STAROZYTNY",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Jestem przekonany, ¿e chcia³byœ mi coœ powiedzieæ.",
            12,
            12,
            1,
            "I am sure you have something to tell me.",
            12,
            1
          ],
          [
            "S³ucham, wiêc o co chodzi?",
            12,
            12,
            1,
            "Go on, what is the matter?",
            12,
            2
          ],
          [
            "A gdzie mam tego szukaæ?",
            12,
            12,
            1,
            "And where should I look for them?",
            12,
            3
          ],
          [
            "No dobra, postaram siê coœ na to zaradziæ. Czy to wszystko?",
            12,
            12,
            1,
            "Alright, I will try to handle it. Is that all?",
            12,
            4
          ]
        ],
        target =  [
          [
            "Zauwa¿y³em, ¿e sporo podró¿ujesz po obrze¿ach naszej wioski. Dobrze siê wiêc sk³ada, gdy¿ mia³bym dla ciebie ma³e zlecenie do wykonania.",
            12,
            12,
            1,
            "I have noticed that you travel a lot around the outskirts of our village. It is fortunate because I have a small task for you.",
            12,
            1
          ],
          [
            "Z manuskryptów dowiedzia³em siê, ¿e na wyspie znajduj¹ siê staro¿ytne monolity majów, które s¹ w posiadaniu magicznych dysków. S¹ one potrzebne do moich badañ. Musisz je dla mnie zdobyæ.",
            12,
            12,
            1,
            "From the manuscripts, I learned that there are ancient Mayan monoliths on the island, which possess magical discs. I need them for my research. You must obtain them for me.",
            12,
            2
          ],
          [
            "Gdybym to wiedzia³, ju¿ dawno by³bym w ich posiadaniu. Nie znam konkretnej lokalizacji, ale czujê, ¿e s¹ nie daleko. Rozejrzyj siê po okolicy, a na pewno to odszukasz.",
            12,
            12,
            1,
            "If I knew that, I would have had them long ago. I do not know the exact location, but I feel they are not far. Look around the area, and surely you will find them.",
            12,
            3
          ],
          [
            "Oczywiœcie, nie muszê wspominaæ, ¿e musisz zniszczyæ te monolity, aby móc dostaæ siê do dysku.",
            12,
            12,
            1,
            "Of course, I do not need to mention that you have to destroy those monoliths to get to the discs.",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  99,
          min =  28,
          type =  "level"
        }
      ],
      [QuestAction.SET] =  [
        {
          action =  "killed",
          index =  "NPC_ORNAMENT_QUEST",
          type =  "insertCondition",
          value =  4
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "A certain old explorer, examining traces of the ancients, tasked me with finding magical discs held by some strange, fossilized walking monoliths. He does not know where they are, but it is certain they are far from the village, or else we would have known about them long ago. I need to head to the outskirts of the island and search for hard-to-reach places! Deliver: Magic Disk - 4x",
          tittle =  "Signs of the Ancients!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Pewien stary odkrywca, badaj¹cy œlady staro¿ytnych, nakaza³ mi odnalezienie magicznych dysków, które s¹ w posiadaniu jakichœ dziwnych, skamielonych chodz¹cych monolitów. Nie wie, gdzie one siê znajduj¹, ale jest pewnoœæ, ¿e daleko od wioski, gdy¿ ju¿ dawno byœmy o nich wiedzieli. Nale¿y udaæ siê na obrze¿a wyspy i poszukaæ trudno dostêpnych miejsc! Dostarcz: Magiczny Dysk - 4x",
          tittle =  "Oznaki staro¿ytnych!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Monolity zosta³y zniszczone, i mam dla ciebie ich dyski.",
            12,
            12,
            1,
            "The monoliths have been destroyed, and I have their discs for you.",
            12,
            1
          ],
          [
            "Wypada³oby, to zadanie nie nale¿a³o do ³atwych.",
            12,
            12,
            1,
            "It would be appropriate. This task was not easy.",
            12,
            2
          ],
          [
            "To wszystko?",
            12,
            12,
            1,
            "Is that all?",
            12,
            3
          ]
        ],
        target =  [
          [
            "Rzeczywiœcie, tego szuka³em. Oczekujesz nagrody godnej tego zadania?",
            12,
            12,
            1,
            "Indeed, this is what I was looking for. Do you expect a reward worthy of this task?",
            12,
            1
          ],
          [
            "Niech bêdzie, oto twoja nagroda.",
            12,
            12,
            1,
            "Fair enough, here is your reward.",
            12,
            2
          ],
          [
            "Tak, ju¿ wystarczaj¹co mi pomog³eœ. Mo¿esz wróciæ do swoich obowi¹zków.",
            12,
            12,
            1,
            "Yes, you have helped me enough. You can return to your duties now.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          action =  "killed",
          index =  "NPC_ORNAMENT_QUEST",
          type =  "condition"
        },
        {
          amount =  4,
          instance =  "ITQU_QUEST46",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  4,
          instance =  "ITQU_QUEST46",
          type =  "removeItem"
        },
        {
          amount =  300,
          instance =  "ITMI_GOLD",
          type =  "giveItem"
        },
        {
          amount =  8000,
          type =  "giveExperience"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I managed to defeat those guardians and obtain the required items from them.",
          tittle =  "Signs of the Ancients!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Uda³o mi siê pokonaæ tych stra¿ników i zdobyæ z nich wymagane przedmioty.",
          tittle =  "Oznaki staro¿ytnych!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "Task to establish a clan.",
    pl =  "Misja na za³o¿enie klanu."
  },
  index =  "GIRION_KLAN",
  name =  {
    eng =  "Establishing a Clan",
    pl =  "Za³o¿enie klanu"
  },
  source =  "NPC_KLANY",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Chcia³bym za³o¿yæ klan.",
            12,
            12,
            1,
            "I had like to establish a clan.",
            12,
            1
          ],
          [
            "Godzien? Co masz dok³adnie namyœli?",
            12,
            12,
            1,
            "Worthy? What exactly do you mean?",
            12,
            2
          ],
          [
            "Co dok³adnie mam zrobiæ?",
            12,
            12,
            1,
            "What do I need to do exactly?",
            12,
            3
          ],
          [
            "Ile osób ma za mn¹ pod¹¿aæ?",
            12,
            12,
            1,
            "How many people should follow me?",
            12,
            4
          ]
        ],
        target =  [
          [
            "Oczywiœcie, bêdziesz móg³ za³o¿yæ swój klan, pod warunkiem, ¿e oka¿esz siê tego godzien.",
            12,
            12,
            1,
            "Of course, you will be able to establish your own clan, provided you prove yourself worthy of it.",
            12,
            1
          ],
          [
            "Czeka ciê test, który sprawdzi czy nadajesz siê na lidera.",
            12,
            12,
            1,
            "You have a test ahead of you to determine if you are fit to be a leader.",
            12,
            2
          ],
          [
            "Skoro chcesz za³o¿yæ klan w pierwszej kolejnoœci musisz znaleŸæ ludzi, którzy bêd¹ za tob¹ pod¹¿aæ.",
            12,
            12,
            1,
            "Since you want to establish a clan, you first need to find people who will follow you.",
            12,
            3
          ],
          [
            "Wróæ do mnie, jak w twojej dru¿ynie bêdzie przynajmniej dwóch ludzi poza tob¹.",
            12,
            12,
            1,
            "Come back to me when there are at least two people in your team besides yourself.",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  100,
          min =  10,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "If I want to establish my own clan, I have to undergo a trial to prove that I am worthy of being a leader. The first task is to find two people who will assist me during future missions.",
          tittle =  "Establishing a Clan"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Jeœli chce za³o¿yæ w³asny klan czeka mnie próba podczas której udowodniê, ¿e nadaje siê na lidera. Pierwszym zadaniem jest znalezienie dwójki ludzi, którzy bêd¹ mi pomagaæ podczas dalszych misji.",
          tittle =  "Za³o¿enie klanu"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Ju¿ znalaz³em dwójkê ludzi, którzy bêd¹ mi pomagaæ.",
            12,
            12,
            1,
            "I have already found two people who will help me.",
            12,
            1
          ],
          [
            "Co dok³adnie mamy teraz zrobiæ?",
            12,
            12,
            1,
            "What exactly do we need to do now?",
            12,
            2
          ],
          [
            "Czyli w³aœnie to mamy zrobiæ? Zebraæ trofea?",
            12,
            12,
            1,
            "So, that is what we need to do? Collect trophies?",
            12,
            3
          ],
          [
            "Strasznie du¿o tych trofeów…",
            12,
            12,
            1,
            "There are so many trophies...",
            12,
            4
          ]
        ],
        target =  [
          [
            "Dobrze, bardzo dobrze, w takim razie mo¿emy sprawdziæ wasz¹ wspó³pracê.",
            12,
            12,
            1,
            "Good, very good, then we can test your cooperation.",
            12,
            1
          ],
          [
            "Gdy za³o¿ysz swój klan ciebie oraz twoich przyjació³ bêdzie czekaæ du¿o wyzwañ, miêdzy innymi zbieranie trofeów.",
            12,
            12,
            1,
            "When you establish your clan, you and your friends will face many challenges, including gathering trophies.",
            12,
            2
          ],
          [
            "Zgadza siê, dostarcz mi 10 preriowych piór, 10 skór dzika oraz 5 skór zêbacza.",
            12,
            12,
            1,
            "Exactly, bring me 10 Prairie Feathers, 10 Boar Skins, and 5 Snipper Skins.",
            12,
            3
          ],
          [
            "Dlatego masz dwójkê ludzi do pomocy, powodzenia!",
            12,
            12,
            1,
            "That is why you have two people to help you. Good luck!",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          kindteam =  "GROUP",
          max =  5,
          min =  2,
          type =  "teamed"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "It was not that difficult, but the next task seems quite time-consuming. We need to acquire trophies. Deliver: Prairie Feather – 10x Boar Skin – 10x Snapper Skin – 5x",
          tittle =  "Establishing a Clan"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Nie by³o to takie trudne, jednak kolejne zadanie wydaje siê doœæ czasoch³onne. Mamy pozyskaæ trofea. Dostarcz: Preriowe pióro – 10x Skóra dzika – 10x Skóra zêbacza – 5x",
          tittle =  "Za³o¿enie klanu"
        }
      }
    },
    [3] =  {
      Dialog =  {
        character =  [
          [
            "Oto twoje trofea, czy ju¿ zas³ugujê aby za³o¿yæ klan?",
            12,
            12,
            1,
            "Here are your trophies, do I deserve to establish a clan now?",
            12,
            1
          ],
          [
            "Rozumiem… W takim razie co dalej?",
            12,
            12,
            1,
            "I understand... So, what is next?",
            12,
            2
          ],
          [
            "Niech zgadnê… Mamy teraz zebraæ zio³a?",
            12,
            12,
            1,
            "Let me guess... Do we need to gather herbs now?",
            12,
            3
          ],
          [
            "¿e co? Mam ci dostarczyæ 45 roœlin?!",
            12,
            12,
            1,
            "Wait, what? I have to deliver 45 herbs to you?!",
            12,
            4
          ]
        ],
        target =  [
          [
            "Dobrze, siê spisaliœcie, ale to dopiero pocz¹tek waszej drogi, tak samo jak pocz¹tek testu.",
            12,
            12,
            1,
            "Well done, you have performed admirably, but this is just the beginning of your journey, just as it is the beginning of the test.",
            12,
            1
          ],
          [
            "Posiadanie klanu wi¹¿e siê z wyprawami, walk¹ i oczywiœcie ranami, a nic nie dzia³a na rany tak dobrze jak zio³a.",
            12,
            12,
            1,
            "Having a clan involves expeditions, battles, and of course, injuries, and nothing heals wounds quite like herbs.",
            12,
            2
          ],
          [
            "Zgadza siê, dostarcz mi po 5 roœlin leczniczych,  ognistych pokrzyw, bagiennego ziela, ciemnych grzybów, serafisów i 20 chwastów.",
            12,
            12,
            1,
            "Correct, bring me 5 healing plant, swamp weed, fire nettle, dark mushroom, seraphis each and 20 weed.",
            12,
            3
          ],
          [
            "Wy macie dostarczyæ 45 roœlin, wspólnymi si³ami.",
            12,
            12,
            1,
            "You all have to deliver 45 herbs, together.",
            12,
            4
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          kindteam =  "GROUP",
          max =  5,
          min =  2,
          type =  "teamed"
        },
        {
          amount =  10,
          instance =  "ITAT_ADDON_KEILERFUR",
          type =  "item"
        },
        {
          amount =  10,
          instance =  "ITAT_PRARIEFEATHER",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITAT_SNAPPERSKIN",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  10,
          instance =  "ITAT_ADDON_KEILERFUR",
          type =  "removeItem"
        },
        {
          amount =  10,
          instance =  "ITAT_PRARIEFEATHER",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITAT_SNAPPERSKIN ",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Cursed trophies... But that is behind me now, another step towards establishing my own clan. This time, we need to deliver plants. Deliver: Healing Plant – 5x Swampweed – 5x Fire Nettle – 5x Dark Mushroom – 5x Seraphis - 5x, Weed – 20x",
          tittle =  "Establishing a Clan"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Przeklête trofea… Ale ju¿ to za mn¹, to kolejny krok aby za³o¿yæ w³asny klan. Tym razem mamy dostarczyæ roœliny. Dostarcz: Roœlina lecznicza – 5x Bagienne ziele – 5x Ognista pokrzywa – 5x Ciemny grzyb – 5x, Serafis - 5x, chwast - 20x",
          tittle =  "Za³o¿enie klanu"
        }
      }
    },
    [4] =  {
      Dialog =  {
        character =  [
          [
            "Proszê, 50 roœlin, tak jak chcia³eœ.",
            12,
            12,
            1,
            "Here are the 50 herbs, just as you wanted.",
            12,
            1
          ],
          [
            "Nie… Super zabawa...",
            12,
            12,
            1,
            "No... Loads of fun...",
            12,
            2
          ],
          [
            "Dobrze… Co teraz?",
            12,
            12,
            1,
            "Alright... What now?",
            12,
            3
          ],
          [
            "Sprawy finansowe?",
            12,
            12,
            1,
            "Financial matters?",
            12,
            4
          ],
          [
            "Co? To cholernie du¿o pieniêdzy!",
            12,
            12,
            1,
            "What? That is a hell lot of money!",
            12,
            5
          ]
        ],
        target =  [
          [
            "Dziêkujê, jednak nie by³o tak strasznie, co?",
            12,
            12,
            1,
            "Thank you, but it was not so bad, was it?",
            12,
            1
          ],
          [
            "W grupie zawsze raŸniej, pamiêtaj.",
            12,
            12,
            1,
            "It is always better in a group, remember that.",
            12,
            2
          ],
          [
            "Teraz czas na sprawy finansowe...",
            12,
            12,
            1,
            "Now it is time for financial matters...",
            12,
            3
          ],
          [
            "Dostarcz 750 sztuk z³ota.",
            12,
            12,
            1,
            "Deliver 750 gold.",
            12,
            4
          ],
          [
            "Pieniêdzy nigdy za ma³o!",
            12,
            12,
            1,
            "You can never have too much money!",
            12,
            5
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              3,
              true
            ]
          ],
          type =  "completion"
        },
        {
          kindteam =  "GROUP",
          max =  5,
          min =  2,
          type =  "teamed"
        },
        {
          amount =  5,
          instance =  "ITHERB_ROSLINAL",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITHERB_CIEMNYGRZYB",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITHERB_SWAMP",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITHERB_OGNISTAP",
          type =  "item"
        },
        {
          amount =  5,
          instance =  "ITHERB_SERAFIS",
          type =  "item"
        },
        {
          amount =  20,
          instance =  "ITHERB_CHWAST",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  5,
          instance =  "ITHERB_ROSLINAL",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITHERB_CIEMNYGRZYB",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITHERB_SWAMP",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITHERB_OGNISTAP",
          type =  "removeItem"
        },
        {
          amount =  5,
          instance =  "ITHERB_SERAFIS",
          type =  "removeItem"
        },
        {
          amount =  20,
          instance =  "ITHERB_CHWAST",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Cursed plants... But that is behind me now, another step towards establishing my own clan. This time, we need to deliver gold. Deliver: Gold – 750",
          tittle =  "Establishing a Clan"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Przeklête roœliny… Ale ju¿ to za mn¹, to kolejny krok aby za³o¿yæ w³asny klan. Tym razem mamy dostarczyæ z³oto. Dostarcz: Z³oto – 750",
          tittle =  "Za³o¿enie klanu"
        }
      }
    },
    [5] =  {
      Dialog =  {
        character =  [
          [
            "Proszê, przynoszê...",
            12,
            12,
            1,
            "Here, I brought...",
            12,
            1
          ],
          [
            "Co?",
            12,
            1,
            1,
            "What?",
            12,
            2
          ],
          [
            "Dobrze… Co teraz?",
            12,
            12,
            1,
            "Alright... What now?",
            12,
            3
          ],
          [
            "Co tym razem mamy zrobiæ? Zapolowaæ na trolla? Zabiæ cieniostwora?",
            12,
            12,
            1,
            "What do we have to do this time? Hunt a troll? Kill a shadowbeast?",
            12,
            4
          ],
          [
            "Co masz na myœli?",
            12,
            12,
            1,
            "What do you mean?",
            12,
            5
          ]
        ],
        target =  [
          [
            "Z³oto! Zaopiekujê siê nim...",
            12,
            12,
            1,
            "Gold! I will take care of it...",
            12,
            1
          ],
          [
            "Nie… Nic… ",
            12,
            12,
            1,
            "No... Nothing...",
            12,
            2
          ],
          [
            "Teraz czas na twój najtrudniejszy test.",
            12,
            12,
            1,
            "Now it is time for your toughest test yet.",
            12,
            3
          ],
          [
            "Jeœli taki obierzecie sobie cel – proszê bardzo.",
            12,
            12,
            1,
            "If that is the goal you set for yourselves - go ahead.",
            12,
            4
          ],
          [
            "Ukoñczy³eœ mój sprawdzian, z przyjemnoœci¹ mogê og³osiæ, ¿e mo¿esz za³o¿yæ swój klan. Gratulacje!",
            12,
            12,
            1,
            "You have passed my test, I am pleased to announce that you can establish your own clan. Congratulations!",
            12,
            5
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              4,
              true
            ]
          ],
          type =  "completion"
        },
        {
          kindteam =  "GROUP",
          max =  5,
          min =  2,
          type =  "teamed"
        },
        {
          amount =  750,
          instance =  "ITMI_GOLD",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  750,
          instance =  "ITMI_GOLD",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Finally! I did it! I can establish my own clan!",
          tittle =  "Establishing a Clan"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "W koñcu! Uda³o mi siê! Mogê za³o¿yæ swój w³asny klan!",
          tittle =  "Za³o¿enie klanu"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "Weapon Selection.",
    pl =  "Wybór broni."
  },
  index =  "EKWIPUNEK",
  name =  {
    eng =  "Equip Selection!",
    pl =  "Dostosowaæ ekwipunek!"
  },
  source =  "NPC_WIOSKA_BURMISTRZ_RODRIEGER",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Czy powinienem o czymœ wiedzieæ?",
            12,
            12,
            1,
            "Is there anything I should know?",
            12,
            1
          ],
          [
            "Myœlisz, ¿e ktoœ jest w stanie mi coœ zaoferowaæ?",
            12,
            12,
            1,
            "Do you think anyone can offer me something?",
            12,
            2
          ],
          [
            "Rozumiem",
            12,
            12,
            1,
            "I see",
            12,
            3
          ],
          [
            "Bardzo mi³o z twojej strony. Jak ci siê odwdziêczê?",
            12,
            12,
            1,
            "That is very kind of you. How can I repay you?",
            12,
            4
          ],
          [
            "Dobrze, w takim razie nie zawracam ci g³owy.",
            12,
            12,
            1,
            "Alright, then I will not bother you.",
            12,
            5
          ]
        ],
        target =  [
          [
            "Abyœ by³ w stanie sprostaæ swojemu zadaniu, musisz wybraæ odpowiedni¹ broñ. Nasze lasy s¹ niebezpieczne, z pewnoœci¹ nie po¿yjesz tam d³ugo.",
            12,
            12,
            1,
            "To handle your task, you must choose the right weapon. Our forests are dangerous, and you surely will not survive long there.",
            12,
            1
          ],
          [
            "Z pewnoœci¹ nie jesteœmy jakimiœ dziuksami, w³adamy biegle rzemios³em.",
            12,
            12,
            1,
            "We are certainly not simpletons. We are skilled craftsmen.",
            12,
            2
          ],
          [
            "Jednak wiedz, ¿e nie ma u nas nic za darmo. Porozmawiam z reszt¹ i wydadz¹ ci jeden egzemplarz broni. Sam zdecydujesz, czym chcesz walczyæ.",
            12,
            12,
            1,
            "However, know that nothing comes for free here. I will talk to the others, and they will provide you with one copy of a weapon. You will decide for yourself what you want to fight with.",
            12,
            3
          ],
          [
            "Z pewnoœci¹ bêdziesz mia³ jeszcze okazjê tego dokonaæ. Na razie skup siê na sobie. Mo¿esz odejœæ, zaraz siê tym zajmê.",
            12,
            12,
            1,
            "You will surely have the opportunity to do so later. For now, focus on yourself. You can leave. I will take care of it shortly.",
            12,
            4
          ],
          [
            "WeŸ ten list, odbierzesz za niego swoj¹ broñ.",
            12,
            12,
            1,
            "Take this letter, you will receive your weapon in exchange for it.",
            12,
            5
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "BURMISTRZ_POWITANIE",
          questSource =  "NPC_WIOSKA_BURMISTRZ_RODRIEGER",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST50",
          type =  "giveItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "The mayor informed me that in order to meet my task, I should choose what I want to fight with. He ordered me to go to the blacksmith, the mage, and the hunter and choose one of the weapons they offer me!",
          tittle =  "Equip Selection!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Burmistrz poinformowa³ mnie, ¿e abym by³ w stanie sprostaæ swojemu zadaniu, powinienem wybraæ czym chcê walczyæ. Nakaza³, abym uda³ siê do kowala, maga oraz myœliwego i zdecydowa³ siê na jedn¹ z broni, które mi zaoferuj¹!",
          tittle =  "Dostosowaæ ekwipunek!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  classify =  "EKWIPUNEK",
  description =  {
    eng =  "Weapon Selection.",
    pl =  "Wybór broni."
  },
  index =  "EKWIPUNEK2",
  name =  {
    eng =  "Equip Selection!",
    pl =  "Dostosowaæ ekwipunek!"
  },
  source =  "NPC_KOWAL",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, masz mo¿e dla mnie jak¹œ broñ?",
            12,
            12,
            1,
            "Hey, do you have any weapons for me?",
            12,
            1
          ],
          [
            "Co masz do zaoferowania?",
            12,
            12,
            1,
            "What do you have to offer?",
            12,
            2
          ]
        ],
        target =  [
          [
            "Poinformowano mnie, abym wyda³ ci jeden egzemplarz broni, je¿eli zdecydujesz siê walczyæ klasycznym orê¿em.",
            12,
            12,
            1,
            "I have been informed to issue you one weapon if you decide to fight with a classic weapon.",
            12,
            1
          ],
          [
            "Mogê wydaæ ci broñ dwurêczn¹ albo obucha. Decyzja nale¿y do ciebie, pamiêtaj, ¿e mo¿esz wzi¹æ tylko jeden rodzaj broni. Nie bêdzie ju¿ mo¿liwoœci odwrotu.",
            12,
            12,
            1,
            "I can provide you with a two-handed sword or a club. The decision is yours, remember that you can only take one type of weapon. There will be no turning back.",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "EKWIPUNEK",
          questSource =  "NPC_WIOSKA_BURMISTRZ_RODRIEGER",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          action =  "steps",
          steps =  [
            [
              3
            ]
          ],
          type =  "insertCondition"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "At the blacksmith, I can get an two-handed sword (slashing damage: 19) or a club (blunt damage: 15)",
          tittle =  "Equip Selection!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "U kowala mogê dostaæ miecz dwurêczny (obra¿enia sieczne: 19) albo obucha (obra¿enia obuchowe: 15)",
          tittle =  "Dostosowaæ ekwipunek!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Zdecydowa³em siê na miecz dwurêczny. (obra¿enia sieczne: 19)",
            12,
            12,
            1,
            "I have decided on the two-handed sword. (slashing damage: 19)",
            12,
            1
          ]
        ],
        target =  [
          [
            "Proszê.",
            12,
            12,
            1,
            "Here you go.",
            12,
            1
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST50",
          type =  "item"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              3,
              false
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST50",
          type =  "removeItem"
        },
        {
          amount =  1,
          instance =  "ITMW_MIECZ2H01_00",
          type =  "giveItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received a two-handed sword from the blacksmith.",
          tittle =  "Equip Selection!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em miecz dwurêczny od kowala.",
          tittle =  "Dostosowaæ ekwipunek!"
        }
      }
    },
    [3] =  {
      Dialog =  {
        character =  [
          [
            "Zdecydowa³em siê na obucha. (obra¿enia obuchowe: 15)",
            12,
            12,
            1,
            "I have decided on club. (blunt damage: 15)",
            12,
            1
          ]
        ],
        target =  [
          [
            "Proszê.",
            12,
            12,
            1,
            "Here you go.",
            12,
            1
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST50",
          type =  "item"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              2,
              false
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1,
          instance =  "ITMW_OBUCH1H01_00",
          type =  "giveItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received a club from the blacksmith.",
          tittle =  "Equip Selection!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em obucha od kowala.",
          tittle =  "Dostosowaæ ekwipunek!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  classify =  "EKWIPUNEK",
  description =  {
    eng =  "Weapon Selection.",
    pl =  "Wybór broni."
  },
  index =  "EKWIPUNEK3",
  name =  {
    eng =  "Equip Selection!",
    pl =  "Dostosowaæ ekwipunek!"
  },
  source =  "NPC_WIOSKA_MAG_RINUS",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Uszanowanie, magu. Czy masz mo¿e dla mnie jak¹œ broñ?",
            12,
            12,
            1,
            "Greetings, mage. Do you have any weapons for me?",
            12,
            1
          ],
          [
            "Co mistrz mo¿e mi zaoferowaæ?",
            12,
            12,
            1,
            "What can the master offer me?",
            12,
            2
          ]
        ],
        target =  [
          [
            "Zgadza siê, zosta³em poinformowany, aby pomóc ci odszukaæ swoj¹ œcie¿kê w ¿yciu. I jestem w stanie zaoferowaæ ci coœ z mojego asortymentu.",
            12,
            12,
            1,
            "Indeed, I have been instructed to help you find your path in life. I am able to offer you something from my assortment.",
            12,
            1
          ],
          [
            "Mogê ci zaoferowaæ magiczn¹ runê wraz z kosturem. Dziêki tym przedmiotom na pewno odnajdziesz siê w naszym lesie.",
            12,
            12,
            1,
            "I can offer you a magic rune along with a staff. With these items, you will surely find your way in our forest.",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "EKWIPUNEK",
          questSource =  "NPC_WIOSKA_BURMISTRZ_RODRIEGER",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "At the mage, I can receive a magical rune (elemental damage: 19), a staff (elemental damage: 15), or a cudgel (blunt damage: x)",
          tittle =  "Equip Selection!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "U maga mogê otrzymaæ magiczn¹ runê (obra¿enia ¿ywio³u: 19), kostur (obra¿enia ¿ywio³u: 15) albo kij bojowy (obra¿enia obuchowe: x) ",
          tittle =  "Dostosowaæ ekwipunek!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Zdecydowa³em siê na magiczn¹ runê. (obra¿enia ¿ywio³u: 19) i kostur (obra¿enia ¿ywio³u: 15)",
            12,
            12,
            1,
            "I have decided on the magical rune (elemental damage: 19) and staff (elemental damage: 15)",
            12,
            1
          ]
        ],
        target =  [
          [
            "Proszê.",
            12,
            12,
            1,
            "Here you go.",
            12,
            1
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST50",
          type =  "item"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              3,
              false
            ]
          ],
          type =  "completion"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              4,
              false
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST50",
          type =  "removeItem"
        },
        {
          amount =  1,
          instance =  "ITRU_ZAP_00",
          type =  "giveItem"
        },
        {
          amount =  1,
          instance =  "ITMW_KOSTUR06_00",
          type =  "giveItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received a rune and staff from the mage.",
          tittle =  "Equip Selection!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em od maga runê oraz kostur.",
          tittle =  "Dostosowaæ ekwipunek!"
        }
      }
    },
    [3] =  {
      Dialog =  {
        character =  [
          [
            "Zdecydowa³em siê na kostur. (obra¿enia ¿ywio³u: 15) ",
            12,
            12,
            1,
            "I have decided on the staff. (elemental damage: 15)",
            12,
            1
          ]
        ],
        target =  [
          [
            "Proszê.",
            12,
            12,
            1,
            "Here you go.",
            12,
            1
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST50",
          type =  "item"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              2,
              false
            ]
          ],
          type =  "completion"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              4,
              false
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST50",
          type =  "removeItem"
        },
        {
          amount =  1,
          instance =  "ITMW_KOSTUR06_00",
          type =  "giveItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received a staff from the mage.",
          tittle =  "Equip Selection!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em od maga kostur.",
          tittle =  "Dostosowaæ ekwipunek!"
        }
      }
    },
    [4] =  {
      Dialog =  {
        character =  [
          [
            "Zdecydowa³em siê na kij bojowy. (obra¿enia obuchowe: x)",
            12,
            12,
            1,
            "I have decided on the cudgel. (blunt damage: x).",
            12,
            1
          ]
        ],
        target =  [
          [
            "Proszê.",
            12,
            12,
            1,
            "Here you go.",
            12,
            1
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST50",
          type =  "item"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              2,
              false
            ]
          ],
          type =  "completion"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              3,
              false
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST50",
          type =  "removeItem"
        },
        {
          amount =  1,
          instance =  "kij_bojowy",
          type =  "giveItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received a cudgel from the mage.",
          tittle =  "Equip Selection!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em od maga kij bojowy.",
          tittle =  "Dostosowaæ ekwipunek!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  classify =  "EKWIPUNEK",
  description =  {
    eng =  "Weapon Selection.",
    pl =  "Wybór broni."
  },
  index =  "EKWIPUNEK4",
  name =  {
    eng =  "Equip Selection!",
    pl =  "Dostosowaæ ekwipunek!"
  },
  source =  "NPC_WIOSKA_MYSLIWY_RANDALF",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Hej, masz dla mnie jak¹œ broñ?",
            12,
            12,
            1,
            "Hey, do you have any weapons for me?",
            12,
            1
          ],
          [
            "Co masz w swoim asortymencie?",
            12,
            12,
            1,
            "What do you have in your arsenal?",
            12,
            2
          ]
        ],
        target =  [
          [
            "Burmistrz poinformowa³ mnie, abym wyda³ ci jeden z moich egzemplarzy broni i jestem w stanie ci pomóc.",
            12,
            12,
            1,
            "The mayor informed me to issue one of my weapon specimens to you, and I am able to assist you.",
            12,
            1
          ],
          [
            "Mogê podarowaæ ci ³uk albo dwa ostrza. Decyzja nale¿y do ciebie, wiedz jednak, ¿e mo¿esz wybraæ tylko jedn¹ broñ i nie bêdzie odwrotu.",
            12,
            12,
            1,
            "I can offer you a bow or two blades. However, the decision is yours to make, but remember that you can only choose one weapon, and there will be no turning back.",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "EKWIPUNEK",
          questSource =  "NPC_WIOSKA_BURMISTRZ_RODRIEGER",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          action =  "steps",
          steps =  [
            [
              3
            ]
          ],
          type =  "insertCondition"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "At the hunter, I can receive a bow (piercing damage: 20) or two blades (piercing damage: 15)",
          tittle =  "Equip Selection!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "U myœliwego mogê otrzymaæ ³uk (obra¿enia k³ute: 20) albo dwa ostrza (obra¿enia k³ute: 15)",
          tittle =  "Dostosowaæ ekwipunek!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Zdecydowa³em siê na ³uk. (obra¿enia k³ute: 20)",
            12,
            12,
            1,
            "I have decided on the bow. (piercing damage: 20)",
            12,
            1
          ]
        ],
        target =  [
          [
            "Proszê.",
            12,
            12,
            1,
            "Here you go.",
            12,
            1
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST50",
          type =  "item"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              3,
              false
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST50",
          type =  "removeItem"
        },
        {
          amount =  1,
          instance =  "ITMW_LUK01_00",
          type =  "giveItem"
        },
        {
          amount =  800,
          instance =  "ITRW_ARROW",
          type =  "giveItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Received from the hunter a bow.",
          tittle =  "Equip Selection!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em od myœliwego ³uk.",
          tittle =  "Dostosowaæ ekwipunek!"
        }
      }
    },
    [3] =  {
      Dialog =  {
        character =  [
          [
            "Zdecydowa³em siê na dwa ostrza. (obra¿enia k³ute: 15)",
            12,
            12,
            1,
            "I have decided on two blades. (piercing damage: 15)",
            12,
            1
          ]
        ],
        target =  [
          [
            "Proszê.",
            12,
            12,
            1,
            "Here you go.",
            12,
            1
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST50",
          type =  "item"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          mode =  "NPC",
          steps =  [
            [
              2,
              false
            ]
          ],
          type =  "completion"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST50",
          type =  "removeItem"
        },
        {
          amount =  1,
          instance =  "ITAR_DUAL_MAIN_01_00",
          type =  "giveItem"
        },
        {
          amount =  1,
          instance =  "ITAR_DUAL_SUPP_01_00",
          type =  "giveItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I received from the hunter two blades",
          tittle =  "Equip Selection!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Otrzyma³em od myœliwego dwa ostrza",
          tittle =  "Dostosowaæ ekwipunek!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I need to collect supplies for Elisa.",
    pl =  "Mam zebraæ zapasy dla Elisy."
  },
  index =  "ELISA_ZAPASY",
  name =  {
    eng =  "Supplies!",
    pl =  "Zapasy!"
  },
  source =  "NPC_FARMA_ELISA",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Czeœæ, masz dla mnie coœ do roboty?",
            12,
            12,
            1,
            "Hey, do you have something for me to do?",
            12,
            1
          ],
          [
            "To znaczy, co mam zrobiæ?",
            12,
            12,
            1,
            "What exactly do I need to do?",
            12,
            2
          ],
          [
            "Jak rozpoznam które siê nadaj¹?",
            12,
            12,
            1,
            "How will I recognize which ones are suitable?",
            12,
            3
          ]
        ],
        target =  [
          [
            "Tak, mo¿esz mi pomóc z corocznymi zapasami.",
            12,
            12,
            1,
            "Yes, you can help me with our annual supplies.",
            12,
            1
          ],
          [
            "Potrzebujê: ",
            12,
            12,
            1,
            "I need:",
            12,
            2
          ],
          [
            "To nie jest nic trudnego. Po prostu rozejrzyj siê i zbierz, co uznasz za dobrej jakoœci.",
            12,
            12,
            1,
            "It is not difficult at all. Just look around and collect what you consider to be of good quality.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "ELISA_CZARKA",
          questSource =  "NPC_FARMA_ELISA",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  100,
          min =  45,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I need to collect a few ingredients for Elisa so she can stash them away for a rainy day. The task does not seem overly complicated, so I am sure I will manage. Deliver: ingredient - x",
          tittle =  "Supplies!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Mam zebraæ parê sk³adników dla Elisy, aby ta mog³a schowaæ je u siebie na czarn¹ godzinê. Zadanie nie wygl¹da na jakieœ super skomplikowane, wiêc z pewnoœci¹ sobie z nim poradzê. Dostarcz: sk³adnik - x",
          tittle =  "Zapasy!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "To dla ciebie.",
            12,
            12,
            1,
            "Here you go.",
            12,
            1
          ],
          [
            "Otrzymam jak¹œ nagrodê?",
            12,
            12,
            1,
            "Will I receive a reward?",
            12,
            2
          ],
          [
            "Dziêki!",
            12,
            12,
            1,
            "Thanks!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Hmm, rzeczywiœcie spisa³eœ siê. Dobra robota!",
            12,
            12,
            1,
            "Hmm, you really did well. Good job!",
            12,
            1
          ],
          [
            "Tak, proszê.",
            12,
            12,
            1,
            "Yes, here you go.",
            12,
            2
          ],
          [
            "Gdy bêdziesz mi jeszcze potrzebny, dam ci znaæ.",
            12,
            12,
            1,
            "If I need you again, I will let you know.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered all the ingredients to Elisa.",
          tittle =  "Supplies!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Dostarczy³em wszystkie sk³adniki do Elisy.",
          tittle =  "Zapasy!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I need to deliver nuggets.",
    pl =  "Mam dostarczyæ bry³ki."
  },
  index =  "CASSIA_KAMIENIE",
  name =  {
    eng =  "Precious Stones!",
    pl =  "Kamienie szlachetne!"
  },
  source =  "NPC_MIASTO_CASSIA",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Wzywa³aœ mnie do siebie?",
            12,
            12,
            1,
            "You called for me?",
            12,
            1
          ],
          [
            "Kopalnia, znowu?",
            12,
            12,
            1,
            "Back to the mine again?",
            12,
            2
          ],
          [
            "A ile konkretnie potrzebujemy bry³ek i jakich?",
            12,
            12,
            1,
            "How many nuggets exactly do we need and of what type?",
            12,
            3
          ],
          [
            "A¿ tyle! Przecie¿ to maj¹tek...",
            12,
            12,
            1,
            "That is a lot! They are quite valuable...",
            12,
            4
          ],
          [
            "Do kiedy mam dostarczyæ te bry³ki?",
            12,
            12,
            1,
            "When do I need to deliver these nuggets by?",
            12,
            5
          ],
          [
            "Bêdê siê zbiera³ do roboty.",
            12,
            12,
            1,
            "I will get to work then.",
            12,
            6
          ]
        ],
        target =  [
          [
            "Tak, nasze kufry niebawem maj¹ do nas dotrzeæ. Potrzebujemy odpowiedniej iloœci bry³ek, aby móc zabezpieczyæ kufry wedle umowy, któr¹ zawarliœmy z kontrahentem.",
            12,
            12,
            1,
            "Yes, our chests are soon to arrive. We need the right amount of nuggets to secure them according to the contract we made with the contractor.",
            12,
            1
          ],
          [
            "Nie mamy innego wyjœcia, musisz siê tam udaæ.",
            12,
            12,
            1,
            "We have no other choice, you need to go there.",
            12,
            2
          ],
          [
            "ILOŒÆ BRY£EK.",
            12,
            12,
            1,
            "AMOUNT.",
            12,
            3
          ],
          [
            "Tak, ale mamy liczne zamówienia, dlatego te¿ te iloœci w ca³oœci pokryj¹ nasze wyroby.",
            12,
            12,
            1,
            "Yes, but we have numerous orders, so these quantities will cover all our products.",
            12,
            4
          ],
          [
            "Limitu czasowego nie masz, niemniej jednak œpiesz siê, bo nie mamy nielimitowanego czasu.",
            12,
            12,
            1,
            "There is no specific deadline, but hurry up, as we do not have unlimited time.",
            12,
            5
          ],
          [
            "Pamiêtaj, im szybciej, tym lepiej.",
            12,
            12,
            1,
            "Remember, the sooner, the better.",
            12,
            6
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "CASSIA_KUFRY",
          questSource =  "NPC_MIASTO_CASSIA",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  100,
          min =  41,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Cassia sent me to the mine to dig up the required amount of nuggets for her. She plans to use them to create security measures for the chests that are soon to arrive at the guild headquarters, as per the agreement made with the contractor. Deliver: ingredient - x",
          tittle =  "Precious Stones!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Cassia wys³a³a mnie do kopalni, abym dla niej wykopa³ odpowiednie iloœci bry³ek, aby mog³a stworzyæ wedle formu³ki zabezpieczenie na kufry, które niebawem maj¹, wedle ustaleñ, pojawiæ siê w siedzibie gildii. Dostarcz: sk³adnik - x",
          tittle =  "Kamienie szlachetne!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Oto bry³ki, które mia³em przynieœæ.",
            12,
            12,
            1,
            "Here are the nuggets I was supposed to bring.",
            12,
            1
          ],
          [
            "Niestety tak, co z moj¹ nagrod¹?",
            12,
            12,
            1,
            "Unfortunately, yes. What about my reward?",
            12,
            2
          ],
          [
            "Czy na razie to wszystko?",
            12,
            12,
            1,
            "Is that all for now?",
            12,
            3
          ]
        ],
        target =  [
          [
            "Je¿eli to wszystkie, to bardzo nam pomog³eœ, sobie w sumie te¿, bo do nas przynale¿ysz!",
            12,
            12,
            1,
            "If these are all of them, then you have helped us a lot, and yourself too, because you are part of us!",
            12,
            1
          ],
          [
            "Otrzymasz j¹ oczywiœcie za wykonanie zadania.",
            12,
            12,
            1,
            "You will receive it, of course, for completing the task.",
            12,
            2
          ],
          [
            "Tak, gdy bêdê ciê potrzebowa³a, dam ci znaæ.",
            12,
            12,
            1,
            "Yes, I will let you know if I need you again.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered all the items to Cassia.",
          tittle =  "Precious Stones!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Dostarczy³em wszystkie przedmioty do Cassi.",
          tittle =  "Kamienie szlachetne!"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I need to deliver materials.",
    pl =  "Mam dostarczyæ materia³y."
  },
  index =  "EDWARD_PRZYGOTOWANIA_II",
  name =  {
    eng =  "Preparations for Battle II",
    pl =  "Przygotowania do walki II"
  },
  source =  "NPC_MISTO_EDWARD",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Mogê teraz pomóc przy przygotowaniach do walki ze smokiem?",
            12,
            12,
            1,
            "Can I help with the preparations for the fight with the dragon now?",
            12,
            1
          ],
          [
            "Trochê tego du¿o.",
            12,
            12,
            1,
            "There is quite a lot of it.",
            12,
            2
          ]
        ],
        target =  [
          [
            "Tak, potrzebujê: 75 esencji oraz 75 ekstraktów leczniczych.",
            12,
            12,
            1,
            "Yes, I need: 75 Essence and 50 Extract of Healing",
            12,
            1
          ],
          [
            "Potrzebujemy silnych mikstur, aby w razie koniecznoœci móc siê wyleczyæ.",
            12,
            12,
            1,
            "We need strong potions to be able to heal ourselves if necessary.",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  100,
          min =  41,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "EDWARD_PRZYGOTOWANIA_I",
          questSource =  "NPC_MISTO_EDWARD",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Time for the next items. This time, I need to deliver healing potions to the captain, so we can support ourselves with them in battle. This should not be a complicated task! Deliver: Essence of Healing - 75x, Extract of Healing - 50x.",
          tittle =  "Preparations for Battle II"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Pora na kolejne przedmioty. Tym razem mam kapitanowi dostarczyæ mikstury lecznicze, aby móc wesprzeæ siê nimi w walce. To nie powinno byæ skomplikowane zadanie! Dostarcz: Esencja lecznicza - 75x, Ekstrakt leczniczy - 50x.",
          tittle =  "Przygotowania do walki II"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Mam to, o co prosi³eœ.",
            12,
            12,
            1,
            "I have what you asked for.",
            12,
            1
          ],
          [
            "Jestem jeszcze na coœ potrzebny?",
            12,
            12,
            1,
            "Is there anything else I am needed for?",
            12,
            2
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ, oto twoja nagroda.",
            12,
            12,
            1,
            "You have done well, here is your reward.",
            12,
            1
          ],
          [
            "Na razie nie, wróæ do mnie póŸniej.",
            12,
            12,
            1,
            "Not for now, come back to me later.",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  50,
          instance =  "ITMI_GREYORE",
          type =  "item"
        },
        {
          amount =  35,
          instance =  "ITMI_AMETYST",
          type =  "item"
        },
        {
          amount =  35,
          instance =  "ITMI_DIAMENT",
          type =  "item"
        },
        {
          amount =  35,
          instance =  "ITMI_SZAFIR",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  50,
          instance =  "ITMI_GREYORE",
          type =  "removeItem"
        },
        {
          amount =  35,
          instance =  "ITMI_AMETYST",
          type =  "removeItem"
        },
        {
          amount =  35,
          instance =  "ITMI_DIAMENT",
          type =  "removeItem"
        },
        {
          amount =  35,
          instance =  "ITMI_SZAFIR",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered the materials to the captain.",
          tittle =  "Preparations for Battle II"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Dostarczy³em materia³y do kapitana.",
          tittle =  "Przygotowania do walki II"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I need to deliver materials.",
    pl =  "Mam dostarczyæ materia³y."
  },
  index =  "EDWARD_PRZYGOTOWANIA_III",
  name =  {
    eng =  "Preparations for Battle III",
    pl =  "Przygotowania do walki III"
  },
  source =  "NPC_MISTO_EDWARD",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Potrzebujecie jeszcze mojej pomocy?",
            12,
            12,
            1,
            "Do you still need my help?",
            12,
            1
          ],
          [
            "A co konkretnie masz na myœli?",
            12,
            12,
            1,
            "What exactly do you mean?",
            12,
            2
          ]
        ],
        target =  [
          [
            "Tak, tym razem trzeba dostarczyæ coœ du¿o ciê¿szego.",
            12,
            12,
            1,
            "Yes, this time we need to deliver something much heavier.",
            12,
            1
          ],
          [
            "Drewno, gwoŸdzie oraz korê po kilka set sztuk.",
            12,
            12,
            1,
            "Wood, nails, and tree bark, several hundred pieces of each.",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          max =  100,
          min =  42,
          type =  "level"
        },
        {
          mode =  "NPC",
          questIndex =  "EDWARD_PRZYGOTOWANIA_II",
          questSource =  "NPC_MISTO_EDWARD",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "This is the final preparation. This time I need to deliver items for building barricades! Deliver: Nails - 125x, Wood - 75x, Tree bark - 50x",
          tittle =  "Preparations for Battle III"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "To ju¿ ostatnie przygotowania. Tym razem mam dostarczyæ przedmioty na zbudowanie barykad! Dostarcz: GwóŸdŸ - 125x, Drewno - 75x, Kora drzewa - 50x",
          tittle =  "Przygotowania do walki III"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Mam to, o co prosi³eœ.",
            12,
            12,
            1,
            "I have what you asked for.",
            12,
            1
          ],
          [
            "Jestem jeszcze na coœ potrzebny?",
            12,
            12,
            1,
            "Is there anything else I am needed for?",
            12,
            2
          ]
        ],
        target =  [
          [
            "Dobrze siê spisa³eœ, oto twoja nagroda.",
            12,
            12,
            1,
            "You have done well, here is your reward.",
            12,
            1
          ],
          [
            "Nie, ju¿ nie. Nied³ugo rekruci wyrusz¹, aby wesprzeæ prowincjê oraz farmê jej podleg³¹.",
            12,
            12,
            1,
            "No, not anymore. Soon recruits will set out to support the province and its subordinate farm.",
            12,
            2
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  50,
          instance =  "ITMI_GREYORE",
          type =  "item"
        },
        {
          amount =  35,
          instance =  "ITMI_AMETYST",
          type =  "item"
        },
        {
          amount =  35,
          instance =  "ITMI_DIAMENT",
          type =  "item"
        },
        {
          amount =  35,
          instance =  "ITMI_SZAFIR",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  50,
          instance =  "ITMI_GREYORE",
          type =  "removeItem"
        },
        {
          amount =  35,
          instance =  "ITMI_AMETYST",
          type =  "removeItem"
        },
        {
          amount =  35,
          instance =  "ITMI_DIAMENT",
          type =  "removeItem"
        },
        {
          amount =  35,
          instance =  "ITMI_SZAFIR",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered the materials to the captain.",
          tittle =  "Preparations for Battle III"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Dostarczy³em materia³y do kapitana.",
          tittle =  "Przygotowania do walki III"
        }
      }
    }
  },
  type =  "NPC"
}) 

 Quest({
  description =  {
    eng =  "I need to obtain the skin of a black troll.",
    pl =  "Mam zdobyæ skórê czarnego trolla."
  },
  index =  "CASSIA_SKORA",
  name =  {
    eng =  "Black Troll Skin!",
    pl =  "Skóra czarnego trolla!"
  },
  source =  "NPC_MIASTO_CASSIA",
  step =  {
    [1] =  {
      Dialog =  {
        character =  [
          [
            "Masz dla mnie jak¹œ pracê?",
            12,
            12,
            1,
            "Do you have any tasks for me?",
            12,
            1
          ],
          [
            "Kogo mam wytropiæ?",
            12,
            12,
            1,
            "Who am I supposed to track down?",
            12,
            2
          ],
          [
            "Nigdy nie mia³em z tymi bestiami nic do czynienia?",
            12,
            12,
            1,
            "I Have never had any dealings with those creatures before.",
            12,
            3
          ],
          [
            "Tyle to i ja wiem, ale na pewno spotkam tutaj takie okazy?",
            12,
            12,
            1,
            "I know that much, but am I sure to encounter such specimens here?",
            12,
            4
          ],
          [
            "No trudno, pójdê poszukaæ, mo¿e coœ znajdê.",
            12,
            12,
            1,
            "Well, I will go look around, maybe I will find something.",
            12,
            5
          ]
        ],
        target =  [
          [
            "Tak, musisz wytropiæ, a nastêpnie dostarczyæ mi skórê czarnego trolla.",
            12,
            12,
            1,
            "Yes, you must track down and then deliver to me the skin of a black troll.",
            12,
            1
          ],
          [
            "Oczywiœcie czarnego trolla, bo kogo innego.",
            12,
            12,
            1,
            "Obviously, a black troll, who else?",
            12,
            2
          ],
          [
            "Trolle uwielbiaj¹ tereny górzyste, wiêc szuka³abym na twoim miejscu osobnika gdzieœ ponad naszym miastem.",
            12,
            12,
            1,
            "Trolls love mountainous terrain, so if I were you, I had look for an individual somewhere above our town.",
            12,
            3
          ],
          [
            "Tego nie wiem, jednak poszukaæ nie zaszkodzi.",
            12,
            12,
            1,
            "I do not know that, but it would not hurt to look.",
            12,
            4
          ],
          [
            "Do tej pory mnie nie zawiod³eœ, wiêc z pewnoœci¹ i teraz ci siê powiedzie.",
            12,
            12,
            1,
            "You have not let me down so far, so I am sure you will succeed this time too.",
            12,
            5
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          questIndex =  "CASSIA_KAMIENIE",
          questSource =  "NPC_MIASTO_CASSIA",
          steps =  [
            [
              2,
              true
            ]
          ],
          type =  "completion"
        },
        {
          max =  100,
          min =  42,
          type =  "level"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "Cassia wants to have a very rare trophy in her private collection in the form of the skin of a black troll. In my opinion, it involves killing the beast and collecting its skin so she can hang it in her chamber. According to the tales, I know that these beasts inhabit mountainous areas, so that is where I should look for this specimen! Deliver: Black Troll Skin - 1x",
          tittle =  "Black Troll Skin!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Cassia chce posiadaæ w swojej prywatnej kolekcji bardzo rzadkie trofeum w postaci skóry czarnego trolla. Moim zdaniem jest zabicie bestii oraz zebranie z jej skóry, aby ta mog³a zawiesiæ j¹ w swojej komnacie. Wedle opowiadañ, wiem ¿e te bestie zamieszkuj¹ górzyste tereny, wiêc tam powinienem szukaæ tego okazu! Dostarcz: Skóra czarnego trolla - 1x",
          tittle =  "Skóra czarnego trolla!"
        }
      }
    },
    [2] =  {
      Dialog =  {
        character =  [
          [
            "Nie by³o ³atwo, ale zdoby³em dla ciebie skórê czarnego trolla!",
            12,
            12,
            1,
            "It was not easy, but I got the skin of a black troll for you!",
            12,
            1
          ],
          [
            "Ale co z moj¹ nagrod¹?",
            12,
            12,
            1,
            "But what about my reward?",
            12,
            2
          ],
          [
            "No i to mi siê podoba!",
            12,
            12,
            1,
            "Well, I like that!",
            12,
            3
          ]
        ],
        target =  [
          [
            "Tak, to rzeczywiœcie ta skóra. Teraz mam czym siê pochwaliæ.",
            12,
            12,
            1,
            "Yes, this is indeed the skin. Now I have something to boast about.",
            12,
            1
          ],
          [
            "Trzymaj, zatrzymaj wszystko.",
            12,
            12,
            1,
            "Here, keep everything.",
            12,
            2
          ],
          [
            "A teraz odejdŸ, muszê poogarniaæ sprawy w papierach.",
            12,
            12,
            1,
            "And now leave, I need to sort out some paperwork.",
            12,
            3
          ]
        ]
      },
      [QuestAction.GET] =  [
        {
          mode =  "NPC",
          steps =  [
            [
              1,
              true
            ]
          ],
          type =  "completion"
        },
        {
          amount =  1,
          instance =  "ITQU_QUEST54",
          type =  "item"
        }
      ],
      [QuestAction.SET] =  [
        {
          amount =  1,
          instance =  "ITQU_QUEST54",
          type =  "removeItem"
        }
      ],
      taskLog =  {
        eng =  {
          color =  "#000000",
          text =  "I delivered all the items to Cassia.",
          tittle =  "Black Troll Skin!"
        },
        fotter =  {
          color =  "#000000"
        },
        pin =  {
          color =  "#000000"
        },
        pl =  {
          color =  "#000000",
          text =  "Dostarczy³em skórê do Cassi.",
          tittle =  "Skóra czarnego trolla!"
        }
      }
    }
  },
  type =  "NPC"
}) 
