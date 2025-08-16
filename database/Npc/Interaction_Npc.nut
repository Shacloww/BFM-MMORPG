
 AI.Interact.Add({
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "Phi! To ma³e piwo!",
        "DIA_SLD_753_BALORO_WORUMGEHTS_INFO_08_02.WAV",
        "S_DRINKBEERATBAR_S0",
        2,
        "Phi! That s small beer!",
        "DIA_SLD_753_BALORO_WORUMGEHTS_INFO_08_02.WAV"
      ]
    ],
    delay =  30,
    distance =  10
  },
  identifier =  1044
}) 

 AI.Interact.Add({
  dlganim =  {
    animations =  [
      "XAR_BITEHAND_01",
      "XAR_BRUSHOFF_01",
      "XAR_EXHULT_01",
      "XAR_FINGERWAVE_01"
    ],
    delay =  66
  },
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  dlgwarn =  {
    Dialog =  [
      [
        "Ju¿ po tobie œmieciu.",
        "SVM_5_ENEMYKILLED.WAV",
        "XAR_ANGRY_01",
        1,
        "You re done for, trash.",
        "SVM_5_ENEMYKILLED.WAV"
      ]
    ],
    distance =  50
  },
  identifier =  498
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      Dialog =  [
        {
          amount =  1,
          instance =  "ITFO_CHEESE",
          price =  5,
          pricemode =  "constantPriceSell",
          pricesell =  2,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_MILK",
          price =  5,
          pricemode =  "constantPriceSell",
          pricesell =  2,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_FLOUR",
          price =  5,
          pricemode =  "constantPriceSell",
          pricesell =  2,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_SAUSAGE",
          price =  5,
          pricemode =  "constantPriceSell",
          pricesell =  2,
          requiredLevel =  1
        },
        {
          instance =  "JEWELRY",
          pricemode =  "constantPriceSell",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "ARMOR",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "SPEEL",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "ENHANCER",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "FOOD",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  20,
          requiredLevel =  1
        },
        {
          instance =  "WEAPON",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "POTION",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "MATERIAL",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  20,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_ARTISANALOIL",
          price =  10,
          pricemode =  "constantPriceSell",
          pricesell =  5,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_CORD",
          price =  5,
          pricemode =  "constantPriceSell",
          pricesell =  2,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_BACON",
          price =  5,
          pricemode =  "constantPriceSell",
          pricesell =  2,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_BREAD",
          price =  5,
          pricemode =  "constantPriceSell",
          pricesell =  2,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_NAIL",
          price =  10,
          pricemode =  "constantPriceSell",
          pricesell =  5,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_APPLE",
          price =  5,
          pricemode =  "constantPriceSell",
          pricesell =  2,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_WINE",
          price =  10,
          pricemode =  "constantPriceSell",
          pricesell =  5,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITAT_WOOL",
          price =  10,
          pricemode =  "constantPriceSell",
          pricesell =  5,
          requiredLevel =  1
        }
      ],
      character =  [
        [
          "Mo¿esz pokazaæ mi swoje towary? ",
          "XXX.WAV",
          "T_YES",
          1,
          "Show your goods",
          "XXX.WAV"
        ]
      ],
      target =  [
        [
          "Pewnie spójrz co mam w asortymencie.",
          "XXX.WAV",
          "T_YES",
          1,
          "Sure take a look at what I have in my assortment.",
          "XXX.WAV"
        ]
      ],
      type =  "TRADE"
    },
    {
      type =  "CRAFTING"
    },
    {
      type =  "EXPAND"
    },
    {
      type =  "HIDE"
    }
  ],
  identifier =  "NPC_WIOSKA_HANDLARZ"
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      Dialog =  [
        {
          icon =  "WIT_ICON.TGA",
          learnSuccess =  {
            learnPrice =  10,
            learnedValue =  1,
            learnpointCost =  1
          },
          maxLearn =  14,
          minLearn =  0,
          requiredLevel =  1,
          statisticName =  "vitality",
          text =  "Witalnoœæ (1-15)"
        },
        {
          icon =  "WIT_ICON.TGA",
          learnSuccess =  {
            learnPrice =  25,
            learnedValue =  1,
            learnpointCost =  2
          },
          maxLearn =  29,
          minLearn =  15,
          requiredLevel =  1,
          statisticName =  "vitality",
          text =  "Witalnoœæ (15-30)"
        },
        {
          icon =  "WIT_ICON.TGA",
          learnSuccess =  {
            learnPrice =  80,
            learnedValue =  1,
            learnpointCost =  3
          },
          maxLearn =  59,
          minLearn =  30,
          requiredLevel =  1,
          statisticName =  "vitality",
          text =  "Witalnoœæ (30-60)"
        },
        {
          icon =  "WIT_ICON.TGA",
          learnSuccess =  {
            learnPrice =  150,
            learnedValue =  1,
            learnpointCost =  4
          },
          maxLearn =  69,
          minLearn =  60,
          requiredLevel =  1,
          statisticName =  "vitality",
          text =  "Witalnoœæ (60-70)"
        },
        {
          icon =  "WIT_ICON.TGA",
          learnSuccess =  {
            learnPrice =  250,
            learnedValue =  1,
            learnpointCost =  4
          },
          maxLearn =  79,
          minLearn =  70,
          requiredLevel =  1,
          statisticName =  "vitality",
          text =  "Witalnoœæ (70-80)"
        }
      ],
      character =  [
        [
          "Czy móg³byœ mnie czegoœ nauczyæ?",
          "XXX.WAV",
          "T_YES",
          1,
          "Could you teach me something?",
          "XXX.WAV"
        ]
      ],
      target =  [
        [
          "Je¿eli uwa¿asz, ¿e jesteœ tego wart, to dlaczego nie?",
          "XXX.WAV",
          "T_YES",
          1,
          "If you think you re worth it why not?",
          "XXX.WAV"
        ]
      ],
      type =  "LEARN"
    },
    {
      Dialog =  [
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITAR_TARCZA01_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  500
            },
            {
              instance =  "ITAT_GOBBOHEAD",
              value =  2
            },
            {
              instance =  "ITMI_WOOD1",
              value =  20
            },
            {
              instance =  "ITMI_IRONPLATE",
              value =  2
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITAR_TARCZA02_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  9999
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITAR_HELM65_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITAT_SNAPPERSKIN",
              value =  8
            },
            {
              instance =  "ITAT_MANTISBLADE",
              value =  10
            },
            {
              instance =  "ITAT_TOXICVENOM",
              value =  10
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  4
            },
            {
              instance =  "ITMI_GOLD",
              value =  500
            },
            {
              instance =  "ITAT_GOBBOHEAD",
              value =  1
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITAR_HELM103_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITAT_SNAPPERSKIN",
              value =  8
            },
            {
              instance =  "ITAT_MANTISBLADE",
              value =  10
            },
            {
              instance =  "ITAT_TOXICVENOM",
              value =  10
            },
            {
              instance =  "ITMI_GOLD",
              value =  500
            },
            {
              instance =  "ITAT_GOBBOHEAD",
              value =  1
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  4
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITAR_HELM107_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITAT_SNAPPERSKIN",
              value =  8
            },
            {
              instance =  "ITAT_MANTISBLADE",
              value =  10
            },
            {
              instance =  "ITAT_TOXICVENOM",
              value =  10
            },
            {
              instance =  "ITMI_GOLD",
              value =  500
            },
            {
              instance =  "ITAT_GOBBOHEAD",
              value =  1
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  4
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITAR_REC_29_CR_STR_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  500
            },
            {
              instance =  "ITMI_IRONPLATE",
              value =  2
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  1
            },
            {
              instance =  "ITEM_STATUE_SHADOWBEAST",
              value =  1
            },
            {
              instance =  "ITAT_PIECEFABRIC",
              value =  5
            },
            {
              instance =  "ITAT_LEADERRING",
              value =  1
            },
            {
              instance =  "ITAT_TROLLFUR",
              value =  1
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITAR_REC_29_CR_DEX_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  500
            },
            {
              instance =  "ITMI_IRONPLATE",
              value =  2
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  1
            },
            {
              instance =  "ITEM_STATUE_SHADOWBEAST",
              value =  1
            },
            {
              instance =  "ITAT_PIECEFABRIC",
              value =  5
            },
            {
              instance =  "ITAT_LEADERRING",
              value =  1
            },
            {
              instance =  "ITAT_TROLLFUR",
              value =  1
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITAR_REC_29_CR_INT_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  500
            },
            {
              instance =  "ITMI_IRONPLATE",
              value =  2
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  1
            },
            {
              instance =  "ITEM_STATUE_SHADOWBEAST",
              value =  1
            },
            {
              instance =  "ITAT_PIECEFABRIC",
              value =  5
            },
            {
              instance =  "ITAT_LEADERRING",
              value =  1
            },
            {
              instance =  "ITAT_TROLLFUR",
              value =  1
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITAR_BUT_31_CR_STR_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  500
            },
            {
              instance =  "ITMI_IRONPLATE",
              value =  2
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  1
            },
            {
              instance =  "ITEM_STATUE_SHADOWBEAST",
              value =  1
            },
            {
              instance =  "ITAT_PIECEFABRIC",
              value =  5
            },
            {
              instance =  "ITAT_LEADERRING",
              value =  1
            },
            {
              instance =  "ITAT_TROLLFUR",
              value =  1
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITAR_BUT_31_CR_DEX_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  500
            },
            {
              instance =  "ITMI_IRONPLATE",
              value =  2
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  1
            },
            {
              instance =  "ITEM_STATUE_SHADOWBEAST",
              value =  1
            },
            {
              instance =  "ITAT_PIECEFABRIC",
              value =  5
            },
            {
              instance =  "ITAT_LEADERRING",
              value =  1
            },
            {
              instance =  "ITAT_TROLLFUR",
              value =  1
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITAR_BUT_31_CR_INT_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  500
            },
            {
              instance =  "ITMI_IRONPLATE",
              value =  2
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  1
            },
            {
              instance =  "ITEM_STATUE_SHADOWBEAST",
              value =  1
            },
            {
              instance =  "ITAT_PIECEFABRIC",
              value =  5
            },
            {
              instance =  "ITAT_LEADERRING",
              value =  1
            },
            {
              instance =  "ITAT_TROLLFUR",
              value =  1
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITAR_ZBR_32_CR_STR_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  1000
            },
            {
              instance =  "ITMI_IRONPLATE",
              value =  4
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  3
            },
            {
              instance =  "ITEM_STATUE_SHADOWBEAST",
              value =  3
            },
            {
              instance =  "ITAT_PIECEFABRIC",
              value =  10
            },
            {
              instance =  "ITAT_LEADERRING",
              value =  2
            },
            {
              instance =  "ITAT_TROLLFUR",
              value =  1
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITAR_ZBR_32_CR_DEX_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  1000
            },
            {
              instance =  "ITMI_IRONPLATE",
              value =  4
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  3
            },
            {
              instance =  "ITEM_STATUE_SHADOWBEAST",
              value =  3
            },
            {
              instance =  "ITAT_PIECEFABRIC",
              value =  10
            },
            {
              instance =  "ITAT_LEADERRING",
              value =  2
            },
            {
              instance =  "ITAT_TROLLFUR",
              value =  1
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITAR_ZBR_32_CR_INT_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  1000
            },
            {
              instance =  "ITMI_IRONPLATE",
              value =  4
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  3
            },
            {
              instance =  "ITEM_STATUE_SHADOWBEAST",
              value =  3
            },
            {
              instance =  "ITAT_PIECEFABRIC",
              value =  10
            },
            {
              instance =  "ITAT_LEADERRING",
              value =  2
            },
            {
              instance =  "ITAT_TROLLFUR",
              value =  1
            }
          ],
          requiredLevel =  1
        }
      ],
      character =  [
        [
          "Czy móg³byœ stworzyæ dla mnie pancerz?",
          "XXX.WAV",
          "T_YES",
          1,
          "Could you make armor for me?",
          "XXX.WAV"
        ]
      ],
      requiredLevel =  1,
      target =  [
        [
          "Jeœli tylko Ciê na to staæ.",
          "XXX.WAV",
          "T_YES",
          1,
          "If only you can afford it.",
          "XXX.WAV"
        ]
      ],
      type =  "CRAFTING"
    },
    {
      allowList =  {
        ITAR_BUT_15_DR_DEX =  {
          expand =  {
            max =  9,
            min =  0
          }
        },
        ITAR_BUT_15_DR_INT =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAR_BUT_15_DR_STR =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAR_BUT_22_DR_DEX =  {
          expand =  {
            max =  9,
            min =  0
          }
        },
        ITAR_BUT_22_DR_INT =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAR_BUT_22_DR_STR =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITAR_BUT_31_CR_DEX =  {
          expand =  {
            max =  9,
            min =  0
          }
        },
        ITAR_BUT_31_CR_STR =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITAR_BUT_34_UN_DEX =  {
          expand =  {
            max =  7,
            min =  1
          }
        },
        ITAR_BUT_43_CR_DEX =  {
          expand =  {
            max =  7,
            min =  1
          }
        },
        ITAR_BUT_8_DR_DEX =  {
          expand =  {
            max =  9,
            min =  0
          }
        },
        ITAR_BUT_8_DR_INT =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAR_BUT_8_DR_STR =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAR_HELM103 =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAR_HELM107 =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAR_HELM65 =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAR_REC_13_DR_DEX =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAR_REC_13_DR_INT =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAR_REC_13_DR_STR =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAR_REC_20_DR_DEX =  {
          expand =  {
            max =  9,
            min =  0
          }
        },
        ITAR_REC_20_DR_INT =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAR_REC_20_DR_STR =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITAR_REC_29_CR_DEX =  {
          expand =  {
            max =  9,
            min =  0
          }
        },
        ITAR_REC_29_CR_INT =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAR_REC_29_CR_STR =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITAR_REC_33_UN_DEX =  {
          expand =  {
            max =  7,
            min =  1
          }
        },
        ITAR_REC_42_CR_DEX =  {
          expand =  {
            max =  7,
            min =  1
          }
        },
        ITAR_REC_6_DR_DEX =  {
          expand =  {
            max =  9,
            min =  0
          }
        },
        ITAR_REC_6_DR_INT =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAR_REC_6_DR_STR =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAR_TARCZA01 =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAR_TARCZA02 =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAR_ZBR_16_DR_DEX =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAR_ZBR_16_DR_INT =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITAR_ZBR_16_DR_STR =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITAR_ZBR_23_DR_DEX =  {
          expand =  {
            max =  9,
            min =  0
          }
        },
        ITAR_ZBR_23_DR_INT =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITAR_ZBR_23_DR_STR =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITAR_ZBR_32_CR_DEX =  {
          expand =  {
            max =  9,
            min =  0
          }
        },
        ITAR_ZBR_32_CR_INT =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITAR_ZBR_32_CR_STR =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITAR_ZBR_35_UN_DEX =  {
          expand =  {
            max =  7,
            min =  1
          }
        },
        ITAR_ZBR_3_DR_ALL =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAR_ZBR_41_CR_DEX =  {
          expand =  {
            max =  7,
            min =  1
          }
        },
        ITAR_ZBR_9_DR_DEX =  {
          expand =  {
            max =  9,
            min =  0
          }
        },
        ITAR_ZBR_9_DR_INT =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITAR_ZBR_9_DR_STR =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITMI_GOLDITAR_REC_6_DR_STR =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITMI_GOLDITAR_ZBR_9_DR_STR =  {
          expand =  {
            max =  4,
            min =  0
          }
        }
      },
      character =  [
        [
          "Chcia³bym ulepszyæ swój ekwipunek.",
          "XXX.WAV",
          "T_YES",
          1,
          "I want to upgrade my equipment",
          "XXX.WAV"
        ]
      ],
      requiredLevel =  1,
      target =  [
        [
          "Jeœli tylko ciê na to staæ.",
          "XXX.WAV",
          "T_YES",
          1,
          "If only you can afford it.",
          "XXX.WAV"
        ]
      ],
      type =  "EXPAND"
    },
    {
      type =  "HIDE"
    }
  ],
  identifier =  "NPC_PLATNERZ"
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      Dialog =  [
        {
          instance =  "JEWELRY",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "ARMOR",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "SPEEL",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "ENHANCER",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "FOOD",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "WEAPON",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "POTION",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        }
      ],
      character =  [
        [
          "Poka¿ mi swoje towary.",
          "XXX.WAV",
          "T_YES",
          1,
          "Show me your goods.",
          "XXX.WAV"
        ]
      ],
      requiredLevel =  1,
      target =  [
        [
          "Zobacz co mam.",
          "XXX.WAV",
          "T_YES",
          1,
          "Look what I have.",
          "XXX.WAV"
        ]
      ],
      type =  "TRADE"
    },
    {
      Dialog =  [
        {
          icon =  "STR_ICON.TGA",
          learnSuccess =  {
            learnPrice =  10,
            learnedValue =  1,
            learnpointCost =  1
          },
          maxLearn =  14,
          minLearn =  0,
          requiredLevel =  1,
          statisticName =  "strength",
          text =  "Si³a (1-15)"
        },
        {
          icon =  "STR_ICON.TGA",
          learnSuccess =  {
            learnPrice =  25,
            learnedValue =  1,
            learnpointCost =  2
          },
          maxLearn =  29,
          minLearn =  15,
          requiredLevel =  1,
          statisticName =  "strength",
          text =  "Si³a (15-30)"
        },
        {
          icon =  "STR_ICON.TGA",
          learnSuccess =  {
            learnPrice =  80,
            learnedValue =  1,
            learnpointCost =  3
          },
          maxLearn =  59,
          minLearn =  30,
          requiredLevel =  1,
          statisticName =  "strength",
          text =  "Si³a (30-60)"
        },
        {
          icon =  "STR_ICON.TGA",
          learnSuccess =  {
            learnPrice =  150,
            learnedValue =  1,
            learnpointCost =  4
          },
          maxLearn =  69,
          minLearn =  60,
          requiredLevel =  1,
          statisticName =  "strength",
          text =  "Si³a (60-70)"
        },
        {
          icon =  "STR_ICON.TGA",
          learnSuccess =  {
            learnPrice =  250,
            learnedValue =  1,
            learnpointCost =  4
          },
          maxLearn =  79,
          minLearn =  70,
          requiredLevel =  1,
          statisticName =  "strength",
          text =  "Si³a (70-80)"
        }
      ],
      character =  [
        [
          "Mo¿esz mnie czegoœ nauczyæ? ",
          "XXX.WAV",
          "T_YES",
          1,
          "Can you teach me something?",
          "XXX.WAV"
        ]
      ],
      requiredLevel =  1,
      target =  [
        [
          "Niech bêdzie, zacznijmy wiêc trening.",
          "XXX.WAV",
          "T_YES",
          1,
          "Well. lets start training",
          "XXX.WAV"
        ]
      ],
      type =  "LEARN"
    },
    {
      Dialog =  [
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITMI_IRONOREINGOT",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_IRONORE",
              value =  3
            },
            {
              instance =  "ITMI_COAL",
              value =  3
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITMI_COAL",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_WOOD1",
              value =  3
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITMI_IRONPLATE",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  3
            },
            {
              instance =  "ITMI_COAL",
              value =  3
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITMI_IRONOREBLADE",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  3
            },
            {
              instance =  "ITMI_COAL",
              value =  3
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITMW_MIECZ1H05_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  1000
            },
            {
              instance =  "ITMI_IRONOREBLADE",
              value =  4
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  3
            },
            {
              instance =  "ITEM_STATUE_SHADOWBEAST",
              value =  3
            },
            {
              instance =  "ITAT_PIECEFABRIC",
              value =  10
            },
            {
              instance =  "ITAT_LEADERRING",
              value =  2
            },
            {
              instance =  "ITAT_TROLLTOOTH",
              value =  1
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITMW_MIECZ2H05_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  1000
            },
            {
              instance =  "ITMI_IRONOREBLADE",
              value =  4
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  3
            },
            {
              instance =  "ITEM_STATUE_SHADOWBEAST",
              value =  3
            },
            {
              instance =  "ITAT_PIECEFABRIC",
              value =  10
            },
            {
              instance =  "ITAT_LEADERRING",
              value =  2
            },
            {
              instance =  "ITAT_TROLLTOOTH",
              value =  1
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITMW_OBUCH1H05_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  1000
            },
            {
              instance =  "ITMI_IRONOREBLADE",
              value =  4
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  3
            },
            {
              instance =  "ITEM_STATUE_SHADOWBEAST",
              value =  3
            },
            {
              instance =  "ITAT_PIECEFABRIC",
              value =  10
            },
            {
              instance =  "ITAT_LEADERRING",
              value =  2
            },
            {
              instance =  "ITAT_TROLLTOOTH",
              value =  1
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITAR_DUAL_MAIN_05_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  1000
            },
            {
              instance =  "ITMI_IRONOREBLADE",
              value =  4
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  3
            },
            {
              instance =  "ITEM_STATUE_SHADOWBEAST",
              value =  3
            },
            {
              instance =  "ITAT_PIECEFABRIC",
              value =  10
            },
            {
              instance =  "ITAT_LEADERRING",
              value =  2
            },
            {
              instance =  "ITAT_TROLLTOOTH",
              value =  1
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITAR_DUAL_SUPP_05_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  500
            },
            {
              instance =  "ITMI_IRONOREBLADE",
              value =  2
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  1
            },
            {
              instance =  "ITEM_STATUE_SHADOWBEAST",
              value =  1
            },
            {
              instance =  "ITAT_PIECEFABRIC",
              value =  5
            },
            {
              instance =  "ITAT_LEADERRING",
              value =  1
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITMW_LUK05_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  1000
            },
            {
              instance =  "ITMI_IRONOREBLADE",
              value =  4
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  3
            },
            {
              instance =  "ITEM_STATUE_SHADOWBEAST",
              value =  3
            },
            {
              instance =  "ITAT_PIECEFABRIC",
              value =  10
            },
            {
              instance =  "ITAT_LEADERRING",
              value =  2
            },
            {
              instance =  "ITAT_TROLLTOOTH",
              value =  1
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITRU_WATERFIST_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  1000
            },
            {
              instance =  "ITMI_IRONOREBLADE",
              value =  4
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  3
            },
            {
              instance =  "ITEM_STATUE_SHADOWBEAST",
              value =  3
            },
            {
              instance =  "ITAT_PIECEFABRIC",
              value =  10
            },
            {
              instance =  "ITAT_LEADERRING",
              value =  2
            },
            {
              instance =  "ITAT_TROLLTOOTH",
              value =  1
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITMW_KOSTUR07_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  500
            },
            {
              instance =  "ITMI_IRONOREBLADE",
              value =  2
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  1
            },
            {
              instance =  "ITEM_STATUE_SHADOWBEAST",
              value =  1
            },
            {
              instance =  "ITAT_PIECEFABRIC",
              value =  5
            },
            {
              instance =  "ITAT_LEADERRING",
              value =  1
            }
          ],
          requiredLevel =  1
        }
      ],
      character =  [
        [
          "Chcialbym coœ wytworzyæ",
          "XXX.WAV",
          "T_YES",
          1,
          "I would like to make something",
          "XXX.WAV"
        ]
      ],
      requiredLevel =  1,
      target =  [
        [
          "spoko",
          "XXX.WAV",
          "T_YES",
          1,
          "cool",
          "XXX.WAV"
        ]
      ],
      type =  "CRAFTING"
    },
    {
      allowList =  {
        ITAR_DUAL_MAIN_01 =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAR_DUAL_MAIN_02 =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAR_DUAL_MAIN_03 =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITAR_DUAL_MAIN_04 =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITAR_DUAL_MAIN_05 =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITAR_DUAL_SUPP_01 =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAR_DUAL_SUPP_02 =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAR_DUAL_SUPP_03 =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITAR_DUAL_SUPP_04 =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITAR_DUAL_SUPP_05 =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITMW_KOSTUR02 =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITMW_KOSTUR06 =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITMW_KOSTUR07 =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITMW_KOSTUR10 =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITMW_KOSTUR13 =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITMW_MIECZ1H01 =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITMW_MIECZ1H02 =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITMW_MIECZ1H03 =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITMW_MIECZ1H04 =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITMW_MIECZ1H05 =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITMW_MIECZ2H01 =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITMW_MIECZ2H02 =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITMW_MIECZ2H03 =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITMW_MIECZ2H04 =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITMW_OBUCH1H01 =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITMW_OBUCH1H02 =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITMW_OBUCH1H03 =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITMW_OBUCH1H04 =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITMW_OBUCH1H05 =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITRU_FIREBOLT =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITRU_ICEBOLT =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITRU_INSTANTFIREBALL =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITRU_WATERFIST =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITRU_ZAP =  {
          expand =  {
            max =  4,
            min =  0
          }
        }
      },
      character =  [
        [
          "Czy móg³byœ ulepszyæ moj¹ broñ? ",
          "XXX.WAV",
          "T_YES",
          1,
          "I need to strengthen my weapons",
          "XXX.WAV"
        ]
      ],
      requiredLevel =  1,
      target =  [
        [
          "Je¿eli masz przy sobie z³oto to dlaczego nie?",
          "XXX.WAV",
          "T_YES",
          1,
          "Let me see",
          "XXX.WAV"
        ]
      ],
      type =  "EXPAND"
    },
    {
      type =  "HIDE"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "Kuæ ¿elazo, póki gor¹ce.",
        "XXX.WAV",
        "S_BSANVIL_S1",
        1,
        "Forge the iron while it is hot.",
        "XXX.WAV"
      ]
    ]
  },
  identifier =  "NPC_KOWAL"
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      Dialog =  [
        {
          instance =  "JEWELRY",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "ARMOR",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "SPEEL",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "ENHANCER",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "FOOD",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "WEAPON",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "POTION",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        }
      ],
      character =  [
        [
          "Mo¿emy pohandlowaæ?",
          "XXX.WAV",
          "T_YES",
          1,
          "Can we trade?",
          "XXX.WAV"
        ]
      ],
      target =  [
        [
          "Pewnie nie ma problemu.",
          "XXX.WAV",
          "T_YES",
          1,
          "Probably no problem.",
          "XXX.WAV"
        ]
      ],
      type =  "TRADE"
    },
    {
      Dialog =  [
        {
          icon =  "DEX_ICON.TGA",
          learnSuccess =  {
            learnPrice =  10,
            learnedValue =  1,
            learnpointCost =  1
          },
          maxLearn =  14,
          minLearn =  0,
          requiredLevel =  1,
          statisticName =  "dexterity",
          text =  "Zrêcznoœæ (1-15)"
        },
        {
          icon =  "BOWCBOW_ICON.TGA",
          learnSuccess =  {
            learnPrice =  10,
            learnedValue =  1,
            learnpointCost =  1
          },
          maxLearn =  9,
          minLearn =  0,
          requiredLevel =  1,
          statisticName =  "ranged",
          text =  "Broñ Dystansowa (1-10)"
        },
        {
          icon =  "DEX_ICON.TGA",
          learnSuccess =  {
            learnPrice =  25,
            learnedValue =  1,
            learnpointCost =  2
          },
          maxLearn =  29,
          minLearn =  15,
          requiredLevel =  1,
          statisticName =  "dexterity",
          text =  "Zrêcznoœæ (15-30)"
        },
        {
          icon =  "BOWCBOW_ICON.TGA",
          learnSuccess =  {
            learnPrice =  25,
            learnedValue =  1,
            learnpointCost =  2
          },
          maxLearn =  19,
          minLearn =  10,
          requiredLevel =  1,
          statisticName =  "ranged",
          text =  "Broñ Dystansowa (10-20)"
        },
        {
          icon =  "BOWCBOW_ICON.TGA",
          learnSuccess =  {
            learnPrice =  80,
            learnedValue =  1,
            learnpointCost =  3
          },
          maxLearn =  29,
          minLearn =  20,
          requiredLevel =  1,
          statisticName =  "ranged",
          text =  "Broñ Dystansowa (20-30)"
        },
        {
          icon =  "DEX_ICON.TGA",
          learnSuccess =  {
            learnPrice =  80,
            learnedValue =  1,
            learnpointCost =  3
          },
          maxLearn =  59,
          minLearn =  30,
          requiredLevel =  1,
          statisticName =  "dexterity",
          text =  "Zrêcznoœæ (30-60)"
        },
        {
          icon =  "BOWCBOW_ICON.TGA",
          learnSuccess =  {
            learnPrice =  150,
            learnedValue =  1,
            learnpointCost =  4
          },
          maxLearn =  59,
          minLearn =  30,
          requiredLevel =  1,
          statisticName =  "ranged",
          text =  "Broñ Dystansowa (30-60)"
        },
        {
          icon =  "DEX_ICON.TGA",
          learnSuccess =  {
            learnPrice =  150,
            learnedValue =  1,
            learnpointCost =  4
          },
          maxLearn =  69,
          minLearn =  60,
          requiredLevel =  1,
          statisticName =  "dexterity",
          text =  "Zrêcznoœæ (60-70)"
        },
        {
          icon =  "DEX_ICON.TGA",
          learnSuccess =  {
            learnPrice =  250,
            learnedValue =  1,
            learnpointCost =  4
          },
          maxLearn =  79,
          minLearn =  70,
          requiredLevel =  1,
          statisticName =  "dexterity",
          text =  "Zrêcznoœæ (70-80)"
        }
      ],
      character =  [
        [
          "Poka¿esz mi, jak byæ bardziej zrêczny?",
          "XXX.WAV",
          "T_YES",
          1,
          "Can you show me how to be more skillful?",
          "XXX.WAV"
        ]
      ],
      requiredLevel =  1,
      target =  [
        [
          "Jasne, czemu nie.",
          "XXX.WAV",
          "T_YES",
          1,
          "Sure why not.",
          "XXX.WAV"
        ]
      ],
      type =  "LEARN"
    },
    {
      Dialog =  [
        {
          amount =  100,
          cooldown =  0,
          instance =  "ITRW_ARROW",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_WOOD1",
              value =  1
            }
          ],
          requiredLevel =  1
        }
      ],
      character =  [
        [
          "Czy mo¿esz coœ dla mnie zrobiæ? ",
          1,
          1,
          1,
          1,
          1
        ]
      ],
      requiredLevel =  1,
      target =  [
        [
          "Pewnie nie ma problemu. ",
          1,
          1,
          1,
          1,
          1
        ]
      ],
      type =  "CRAFTING"
    },
    {
      allowList =  {
        ITMW_LUK01 =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITMW_LUK02 =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITMW_LUK03 =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITMW_LUK04 =  {
          expand =  {
            max =  6,
            min =  0
          }
        },
        ITMW_LUK05 =  {
          expand =  {
            max =  6,
            min =  0
          }
        }
      },
      character =  [
        [
          "Czy móg³byœ ulepszyæ mój ³uk?",
          "XXX.WAV",
          "T_YES",
          1,
          "Could you improve my bow?",
          "XXX.WAV"
        ]
      ],
      requiredLevel =  1,
      target =  [
        [
          "Pewnie, nie ma problemu.",
          "XXX.WAV",
          "T_YES",
          1,
          "Sure, no problem.",
          "XXX.WAV"
        ]
      ],
      type =  "EXPAND"
    },
    {
      type =  "HIDE"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "Jestem myœliwym specjalizujê siê w trudnych zadaniach.",
        "DIA_Gestath_HALLO_was_09_03.WAV",
        "T_YES",
        1,
        "I am a hunter, specializing in difficult tasks.",
        "DIA_Gestath_HALLO_was_09_03.WAV"
      ]
    ],
    delay =  60,
    distance =  5
  },
  identifier =  "NPC_WIOSKA_MYSLIWY_RANDALF"
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      requiredLevel =  1,
      type =  "TRADE"
    },
    {
      Dialog =  [
        {
          icon =  "INT_ICON.TGA",
          learnSuccess =  {
            learnPrice =  10,
            learnedValue =  1,
            learnpointCost =  1
          },
          maxLearn =  14,
          minLearn =  0,
          requiredLevel =  1,
          statisticName =  "intellect",
          text =  "Inteligencja (1-15)"
        },
        {
          icon =  "MAD_ICON.TGA",
          learnSuccess =  {
            learnPrice =  10,
            learnedValue =  1,
            learnpointCost =  1
          },
          maxLearn =  9,
          minLearn =  0,
          requiredLevel =  1,
          statisticName =  "wisdom",
          text =  "M¹droœæ (1-10)"
        },
        {
          icon =  "INT_ICON.TGA",
          learnSuccess =  {
            learnPrice =  25,
            learnedValue =  1,
            learnpointCost =  2
          },
          maxLearn =  29,
          minLearn =  15,
          requiredLevel =  1,
          statisticName =  "intellect",
          text =  "Inteligencja (15-30)"
        },
        {
          icon =  "INT_ICON.TGA",
          learnSuccess =  {
            learnPrice =  80,
            learnedValue =  1,
            learnpointCost =  3
          },
          maxLearn =  59,
          minLearn =  30,
          requiredLevel =  1,
          statisticName =  "intellect",
          text =  "Inteligencja (30-60)"
        },
        {
          icon =  "MAD_ICON.TGA",
          learnSuccess =  {
            learnPrice =  25,
            learnedValue =  1,
            learnpointCost =  2
          },
          maxLearn =  19,
          minLearn =  10,
          requiredLevel =  1,
          statisticName =  "wisdom",
          text =  "M¹droœæ (10-20)"
        },
        {
          icon =  "MAD_ICON.TGA",
          learnSuccess =  {
            learnPrice =  50,
            learnedValue =  1,
            learnpointCost =  3
          },
          maxLearn =  29,
          minLearn =  20,
          requiredLevel =  1,
          statisticName =  "wisdom",
          text =  "M¹droœæ (20-30)"
        },
        {
          icon =  "MAD_ICON.TGA",
          learnSuccess =  {
            learnPrice =  150,
            learnedValue =  1,
            learnpointCost =  4
          },
          maxLearn =  59,
          minLearn =  30,
          requiredLevel =  1,
          statisticName =  "wisdom",
          text =  "M¹droœæ (30-60)"
        },
        {
          icon =  "INT_ICON.TGA",
          learnSuccess =  {
            learnPrice =  150,
            learnedValue =  1,
            learnpointCost =  4
          },
          maxLearn =  69,
          minLearn =  60,
          requiredLevel =  1,
          statisticName =  "intellect",
          text =  "Inteligencja (60-70)"
        },
        {
          icon =  "INT_ICON.TGA",
          learnSuccess =  {
            learnPrice =  250,
            learnedValue =  1,
            learnpointCost =  4
          },
          maxLearn =  79,
          minLearn =  70,
          requiredLevel =  1,
          statisticName =  "intellect",
          text =  "Inteligencja (70-80)"
        }
      ],
      character =  [
        [
          "Chcia³bym zwiêkszyæ potêgê moich zaklêæ. ",
          "XXX.WAV",
          "T_YES",
          1,
          "I would like to increase the power of my spells. ",
          "XXX.WAV"
        ]
      ],
      requiredLevel =  1,
      target =  [
        [
          "Nauczê ciê wszystkiego, co wiem.",
          "XXX.WAV",
          "T_YES",
          1,
          "I will teach you everything I know.",
          "XXX.WAV"
        ]
      ],
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  identifier =  "NPC_WIOSKA_MAG_RINUS"
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      Dialog =  [
        {
          amount =  1,
          instance =  "ITFO_SALT",
          price =  5,
          pricemode =  "constantPriceSell",
          pricesell =  2,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_SLICEOFBREAD",
          price =  5,
          pricemode =  "constantPriceSell",
          pricesell =  2,
          requiredLevel =  1
        },
        {
          instance =  "JEWELRY",
          requiredLevel =  1
        },
        {
          instance =  "ARMOR",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "SPEEL",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "ENHANCER",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "FOOD",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "WEAPON",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "POTION",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        }
      ],
      character =  [
        [
          "Poka¿, co masz w swoim asortymencie.",
          "xxx.WAV",
          "T_YES",
          1,
          "I want to buy something.",
          "xxx.WAV"
        ]
      ],
      requiredLevel =  1,
      target =  [
        [
          "Tylko spójrz. ",
          "xxx.WAV",
          "T_YES",
          1,
          "Sure.",
          "xxx.WAV"
        ]
      ],
      type =  "TRADE"
    },
    {
      Dialog =  [
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITFO_MEATSOUP",
          price =  10,
          requiredItems =  [
            {
              instance =  "ITHERB_CHWAST",
              value =  1
            },
            {
              instance =  "ITAT_SCAVMEAT",
              value =  1
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITFOMUTTON",
          price =  0,
          requiredItems =  [
            {
              instance =  "ITFOMUTTONRAW",
              value =  3
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITFO_FARMERMEAL",
          price =  10,
          requiredItems =  [
            {
              instance =  "ITFOMUTTONRAW",
              value =  4
            },
            {
              instance =  "ITHERB_SWAMP",
              value =  1
            },
            {
              instance =  "ITHERB_ROSLINAL",
              value =  1
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITFO_SIMPLEDISH",
          price =  30,
          requiredItems =  [
            {
              instance =  "ITFOMUTTONRAW",
              value =  8
            },
            {
              instance =  "ITFO_FISH2",
              value =  3
            },
            {
              instance =  "ITHERB_OGNISTAP",
              value =  3
            },
            {
              instance =  "ITHERB_RDEST",
              value =  3
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITFO_FISHSOUP",
          price =  30,
          requiredItems =  [
            {
              instance =  "ITFO_FISH2",
              value =  3
            },
            {
              instance =  "ITFOMUTTONRAW",
              value =  8
            },
            {
              instance =  "ITHERB_SWAMP",
              value =  3
            },
            {
              instance =  "ITHERB_CIEMNYGRZYB",
              value =  3
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITFO_MUSHROOMTART",
          price =  30,
          requiredItems =  [
            {
              instance =  "ITFO_FISH2",
              value =  3
            },
            {
              instance =  "ITFOMUTTONRAW",
              value =  8
            },
            {
              instance =  "ITHERB_OGNISTAP",
              value =  3
            },
            {
              instance =  "ITHERB_RDEST",
              value =  3
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITFO_HERBALSOUP",
          price =  30,
          requiredItems =  [
            {
              instance =  "ITFO_FISH2",
              value =  3
            },
            {
              instance =  "ITFOMUTTONRAW",
              value =  8
            },
            {
              instance =  "ITHERB_SWAMP",
              value =  3
            },
            {
              instance =  "ITHERB_CIEMNYGRZYB",
              value =  3
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITFO_FISHDISH",
          price =  30,
          requiredItems =  [
            {
              instance =  "ITFO_FISH2",
              value =  3
            },
            {
              instance =  "ITFOMUTTONRAW",
              value =  8
            },
            {
              instance =  "ITHERB_SWAMP",
              value =  3
            },
            {
              instance =  "ITHERB_CIEMNYGRZYB",
              value =  3
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITFO_STEW",
          price =  15,
          requiredItems =  [
            {
              instance =  "ITFOMUTTONRAW",
              value =  6
            },
            {
              instance =  "ITHERB_ZIELEL",
              value =  2
            },
            {
              instance =  "ITHERB_TYMIANEK",
              value =  2
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITFO_STEAKVEGETABLES",
          price =  50,
          requiredItems =  [
            {
              instance =  "ITFO_FISH3",
              value =  5
            },
            {
              instance =  "ITFOMUTTONRAW",
              value =  15
            },
            {
              instance =  "ITHERB_KOPACZ",
              value =  5
            },
            {
              instance =  "ITHERB_OGNISTEZ",
              value =  5
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITFO_BEERCOATING",
          price =  50,
          requiredItems =  [
            {
              instance =  "ITFO_FISH3",
              value =  5
            },
            {
              instance =  "ITFOMUTTONRAW",
              value =  15
            },
            {
              instance =  "ITHERB_ZEBATE",
              value =  5
            },
            {
              instance =  "ITHERB_TYMIANEK",
              value =  5
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITFO_FIRESTEW",
          price =  50,
          requiredItems =  [
            {
              instance =  "ITFO_FISH3",
              value =  5
            },
            {
              instance =  "ITFOMUTTONRAW",
              value =  15
            },
            {
              instance =  "ITHERB_OGNISTEZ",
              value =  5
            },
            {
              instance =  "ITHERB_ZEBATE",
              value =  5
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITFO_CHEESECAKE",
          price =  50,
          requiredItems =  [
            {
              instance =  "ITFO_FISH3",
              value =  5
            },
            {
              instance =  "ITFOMUTTONRAW",
              value =  15
            },
            {
              instance =  "ITHERB_KOPACZ",
              value =  5
            },
            {
              instance =  "ITHERB_ZIELEL",
              value =  5
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITFO_SHASHLIK",
          price =  50,
          requiredItems =  [
            {
              instance =  "ITFO_FISH3",
              value =  5
            },
            {
              instance =  "ITFOMUTTONRAW",
              value =  15
            },
            {
              instance =  "ITHERB_OGNISTEZ",
              value =  5
            },
            {
              instance =  "ITHERB_KOPACZ",
              value =  5
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITPO_PERM_STAMINA",
          price =  50,
          requiredItems =  [
            {
              instance =  "ITFO_FISH3",
              value =  5
            },
            {
              instance =  "ITFOMUTTONRAW",
              value =  15
            },
            {
              instance =  "ITHERB_ZEBATE",
              value =  5
            },
            {
              instance =  "ITHERB_TYMIANEK",
              value =  5
            }
          ],
          requiredLevel =  1
        }
      ],
      character =  [
        [
          "Czy mo¿esz mi coœ ugotowaæ? ",
          "xxx.WAV",
          "T_YES",
          1,
          "You can cook me something",
          "xxx.WAV"
        ]
      ],
      requiredLevel =  1,
      target =  [
        [
          "Jeœli przyniesiesz mi to, czego potrzebujê, czemu nie.",
          "xxx.WAV",
          "T_YES",
          1,
          "If you bring me what I need why not.",
          "xxx.WAV"
        ]
      ],
      type =  "CRAFTING"
    },
    {
      type =  "EXPAND"
    },
    {
      type =  "HIDE"
    }
  ],
  identifier =  "NPC_KUCHARKA_ERICA"
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      Dialog =  [
        {
          amount =  1,
          instance =  "ITMI_FLASK",
          price =  5,
          pricemode =  "constantPriceSell",
          pricesell =  2,
          requiredLevel =  1
        },
        {
          instance =  "WEAPON",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "JEWELRY",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "POTION",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "FOOD",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "ENHANCER",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "SPEEL",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          instance =  "ARMOR",
          pricemode =  "percentFrompPiceItem",
          pricepercent =  10,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_DARKPEARL",
          price =  20,
          pricemode =  "constantPriceSell",
          pricesell =  10,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_RUNEBLANK",
          price =  15,
          pricemode =  "constantPriceSell",
          pricesell =  7,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_SULFUR",
          price =  10,
          pricemode =  "constantPriceSell",
          pricesell =  5,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_AQUAMARINE",
          price =  10,
          pricemode =  "constantPriceSell",
          pricesell =  5,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_HOLYWATER",
          price =  15,
          pricemode =  "constantPriceSell",
          pricesell =  7,
          requiredLevel =  1
        }
      ],
      character =  [
        [
          "Poka¿ mi, co masz na stanie. ",
          "XXX.WAV",
          "T_YES",
          1,
          "Show me what you have in stock. ",
          "XXX.WAV"
        ]
      ],
      target =  [
        [
          "Jeœli tylko ciê na to staæ.",
          "XXX.WAV",
          "T_YES",
          1,
          "If only you can afford it.",
          "XXX.WAV"
        ]
      ],
      type =  "TRADE"
    },
    {
      Dialog =  [
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITPO_HEALTH_01",
          price =  0,
          requiredItems =  [
            {
              instance =  "ITHERB_SERAFIS",
              value =  1
            },
            {
              instance =  "ITHERB_JAGODAL",
              value =  1
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITPO_MANA_01",
          price =  0,
          requiredItems =  [
            {
              instance =  "ITHERB_JADODAP",
              value =  1
            },
            {
              instance =  "ITHERB_CHWAST",
              value =  1
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITPO_HEALTH_02",
          price =  10,
          requiredItems =  [
            {
              instance =  "ITHERB_ROSLINAL",
              value =  3
            },
            {
              instance =  "ITHERB_OGNISTAP",
              value =  3
            },
            {
              instance =  "ITMI_FLASK",
              value =  1
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITPO_MANA_02",
          price =  10,
          requiredItems =  [
            {
              instance =  "ITMI_FLASK",
              value =  1
            },
            {
              instance =  "ITHERB_SWAMP",
              value =  3
            },
            {
              instance =  "ITHERB_RDEST",
              value =  3
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITPO_STRENGTHEXTRACT",
          price =  30,
          requiredItems =  [
            {
              instance =  "ITMI_FLASK",
              value =  1
            },
            {
              instance =  "ITHERB_RDEST",
              value =  10
            },
            {
              instance =  "ITHERB_CIEMNYGRZYB",
              value =  10
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITPO_ELIXIRDILITY",
          price =  30,
          requiredItems =  [
            {
              instance =  "ITMI_FLASK",
              value =  1
            },
            {
              instance =  "ITHERB_OGNISTAP",
              value =  10
            },
            {
              instance =  "ITHERB_SWAMP",
              value =  10
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITPO_EXTRAINTELLIGENCE",
          price =  30,
          requiredItems =  [
            {
              instance =  "ITMI_FLASK",
              value =  1
            },
            {
              instance =  "ITHERB_SWAMP",
              value =  10
            },
            {
              instance =  "ITHERB_OGNISTAP",
              value =  10
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITPO_EXTRAVITALITY",
          price =  30,
          requiredItems =  [
            {
              instance =  "ITMI_FLASK",
              value =  1
            },
            {
              instance =  "ITHERB_ROSLINAL",
              value =  10
            },
            {
              instance =  "ITHERB_CIEMNYGRZYB",
              value =  10
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITPO_WISDOMEXTRACT",
          price =  30,
          requiredItems =  [
            {
              instance =  "ITMI_FLASK",
              value =  1
            },
            {
              instance =  "ITHERB_RDEST",
              value =  10
            },
            {
              instance =  "ITHERB_OGNISTAP",
              value =  10
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITPO_HEALTH_03",
          price =  15,
          requiredItems =  [
            {
              instance =  "ITMI_FLASK",
              value =  1
            },
            {
              instance =  "ITHERB_ZIELEL",
              value =  5
            },
            {
              instance =  "ITHERB_TYMIANEK",
              value =  5
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITPO_MANA_03",
          price =  15,
          requiredItems =  [
            {
              instance =  "ITMI_FLASK",
              value =  1
            },
            {
              instance =  "ITHERB_TYMIANEK",
              value =  5
            },
            {
              instance =  "ITHERB_ZEBATE",
              value =  5
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITPO_PERM_STR_FAKE",
          price =  50,
          requiredItems =  [
            {
              instance =  "ITMI_FLASK",
              value =  1
            },
            {
              instance =  "ITHERB_KOPACZ",
              value =  15
            },
            {
              instance =  "ITHERB_ZEBATE",
              value =  15
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITPO_PERM_DEX",
          price =  50,
          requiredItems =  [
            {
              instance =  "ITMI_FLASK",
              value =  1
            },
            {
              instance =  "ITHERB_ZEBATE",
              value =  15
            },
            {
              instance =  "ITHERB_TYMIANEK",
              value =  15
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITPO_ELIXIRITELIGENCE",
          price =  50,
          requiredItems =  [
            {
              instance =  "ITMI_FLASK",
              value =  1
            },
            {
              instance =  "ITHERB_OGNISTEZ",
              value =  15
            },
            {
              instance =  "ITHERB_ZEBATE",
              value =  15
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITPO_ELIXIRVITALITY",
          price =  50,
          requiredItems =  [
            {
              instance =  "ITMI_FLASK",
              value =  1
            },
            {
              instance =  "ITHERB_ZEBATE",
              value =  15
            },
            {
              instance =  "ITHERB_OGNISTEZ",
              value =  15
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITPO_ELIXIRWISDOM",
          price =  50,
          requiredItems =  [
            {
              instance =  "ITMI_FLASK",
              value =  1
            },
            {
              instance =  "ITHERB_KOPACZ",
              value =  15
            },
            {
              instance =  "ITHERB_OGNISTEZ",
              value =  15
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  0,
          instance =  "ITPO_PERM_STAMINA",
          price =  50,
          requiredItems =  [
            {
              instance =  "ITMI_FLASK",
              value =  1
            },
            {
              instance =  "ITHERB_ZIELEL",
              value =  15
            },
            {
              instance =  "ITHERB_KOPACZ",
              value =  15
            }
          ],
          requiredLevel =  1
        }
      ],
      character =  [
        [
          "Czy móg³byœ stworzyæ dla mnie miksturê?",
          "XXX.WAV",
          "T_YES",
          1,
          "You can make me potion.",
          "XXX.WAV"
        ]
      ],
      requiredLevel =  1,
      target =  [
        [
          "Pewnie nie ma problemu.",
          "XXX.WAV",
          "T_YES",
          1,
          "sure.",
          "XXX.WAV"
        ]
      ],
      type =  "CRAFTING"
    },
    {
      type =  "EXPAND"
    },
    {
      type =  "HIDE"
    }
  ],
  identifier =  "NPC_ALCHEMIK"
}) 

 AI.Interact.Add({
  dlganim =  {
    animations =  [
      "T_YES"
    ],
    delay =  1
  },
  dlgbasic =  [
    {
      requiredLevel =  1,
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "...gdyby to zale¿a³o od nas, sprawy potoczy³yby siê inaczej...",
        "SVM_10_SMALLTALK25.WAV",
        "T_YES",
        1,
        "...If it were up to us, things would be different....",
        "SVM_10_SMALLTALK25.WAV"
      ]
    ]
  },
  identifier =  "NPC_WIOSKA_WARTOWNIK_JULIAN"
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "...naprawdê s¹dzisz...",
        "SVM_1_SMALLTALK01.WAV",
        "T_YES",
        1,
        "...Do you really think...",
        "SVM_1_SMALLTALK01.WAV"
      ],
      [
        "...wszystko jest mo¿liwe...",
        "SVM_1_SMALLTALK02.WAV",
        "T_YES",
        1,
        "...anything is possible...",
        "SVM_1_SMALLTALK02.WAV"
      ],
      [
        "...powinien by³ wiedzieæ lepiej...",
        "SVM_1_SMALLTALK03.WAV",
        "T_YES",
        1,
        "...He should have known better....",
        "SVM_1_SMALLTALK03.WAV"
      ]
    ],
    delay =  73,
    distance =  20
  },
  identifier =  1966
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      Dialog =  [
        {
          amount =  1,
          instance =  "ITMI_PICK0",
          price =  200,
          pricesell =  1,
          requiredLevel =  1
        }
      ],
      character =  [
        [
          "Czy masz coœ mo¿e na sprzeda¿? ",
          "DIA_ADDON_FINN_HACKE_15_00.WAV",
          "XAR_TRADERTHANK_01",
          1,
          "Where do I get a pickaxe?",
          "DIA_ADDON_FINN_HACKE_15_00.WAV"
        ]
      ],
      requiredLevel =  1,
      target =  [
        [
          "Owszem, mam wszystko, czego potrzebuje poszukiwacz z³ó¿.",
          "DIA_ADDON_GREG_NW_RAKECAVETHERE_01_01.WAV",
          "XAR_TRADERTHANK_01",
          1,
          "Here is a pick.",
          "DIA_ADDON_GREG_NW_RAKECAVETHERE_01_01.WAV"
        ]
      ],
      type =  "TRADE"
    },
    {
      type =  "CRAFTING"
    },
    {
      type =  "EXPAND"
    },
    {
      type =  "HIDE"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "Sk¹d siê tu wzi¹³eœ? Nie jesteœ górnikiem ani jednym z moich ludzi. No, s³ucham?",
        "DIA_GAROND_HELLO_10_00.WAV",
        "XAR_NERVOUS_01",
        2,
        "Where did you come from? You are not a miner or one of my people. Well, Im listening?",
        "DIA_GAROND_HELLO_10_00.WAV"
      ]
    ],
    delay =  120,
    distance =  50
  },
  identifier =  "NPC_GORNIK"
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      Dialog =  [
        {
          amount =  1,
          instance =  "ITMI_WOODAXE0",
          price =  10,
          pricesell =  5,
          requiredLevel =  1
        }
      ],
      character =  [
        [
          "Jesteœ drwalem. Masz mo¿e woln¹ siekierê?",
          "DIA_ADDON_MARTIN_GETMILIZ_15_00.WAV",
          "T_YES",
          1,
          "You know what I want",
          "DIA_ADDON_MARTIN_GETMILIZ_15_00.WAV"
        ]
      ],
      target =  [
        [
          "I have several copies for sale.",
          "xxx",
          "T_YES",
          1,
          "ok",
          "xxx"
        ]
      ],
      type =  "TRADE"
    },
    {
      type =  "CRAFTING"
    },
    {
      type =  "EXPAND"
    },
    {
      type =  "HIDE"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "Od wielu dni czekamy na drewno potrzebne do budowy palisady.",
        "DIA_ADDON_HENRY_OWEN_04_01.WAV",
        "XAR_GETLOST_02",
        1,
        "We have been waiting for days for the wood needed to build the palisade.",
        "DIA_ADDON_HENRY_OWEN_04_01.WAV"
      ]
    ],
    delay =  300,
    distance =  10
  },
  identifier =  "NPC_DRWAL"
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      adress =  "LODGE:G",
      character =  [
        [
          "KHADOSH EMEM KADAR! Otwórz siê!",
          "SVM_15_SCOPENSLASTDOOR.WAV",
          "KHADOSH EMEM KADAR! Open up!",
          "XXX.WAV"
        ]
      ],
      requiredLevel =  1,
      target =  [
        [
          "Otwiera siê",
          "XXX.WAV",
          "It opens"
        ]
      ],
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  identifier =  "MAGAZYN_GRACZA"
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "...nie wierzê w to...",
        "SVM_16_SMALLTALK02.WAV",
        "T_YES",
        1,
        "I don t believe...",
        "SVM_16_SMALLTALK02.WAV"
      ],
      [
        "...naprawdê, sama widzia³am...",
        "SVM_16_SMALLTALK05.WAV",
        "T_YES",
        1,
        "...Really Ive seen it myself....",
        "SVM_16_SMALLTALK05.WAV"
      ],
      [
        "...s³ysza³am co innego...",
        "SVM_16_SMALLTALK12",
        "T_YES",
        1,
        "...I have heard otherwise....",
        "SVM_16_SMALLTALK12"
      ]
    ],
    delay =  132,
    distance =  20
  },
  identifier =  1869
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "...nie wierzê w to...",
        "SVM_16_SMALLTALK02.WAV",
        "T_YES",
        1,
        "I don t believe...",
        "SVM_16_SMALLTALK02.WAV"
      ],
      [
        "...naprawdê, sama widzia³am...",
        "SVM_16_SMALLTALK05.WAV",
        "T_YES",
        1,
        "...Really Ive seen it myself....",
        "SVM_16_SMALLTALK05.WAV"
      ],
      [
        "...s³ysza³am co innego...",
        "SVM_16_SMALLTALK12.WAV",
        "T_YES",
        1,
        "...I have heard otherwise....",
        "SVM_16_SMALLTALK12.WAV"
      ]
    ],
    delay =  241,
    distance =  20
  },
  identifier =  1872
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "...naprawdê s¹dzisz...",
        "SVM_1_SMALLTALK01.WAV",
        "T_YES",
        1,
        "...Do you really think...",
        "SVM_1_SMALLTALK01.WAV"
      ],
      [
        "...wszystko jest mo¿liwe...",
        "SVM_1_SMALLTALK02.WAV",
        "T_YES",
        1,
        "...anything is possible...",
        "SVM_1_SMALLTALK02.WAV"
      ],
      [
        "...mog³em ci powiedzieæ wczeœniej...",
        "SVM_1_SMALLTALK11.WAV",
        "T_YES",
        1,
        "...I could have told you earlier....",
        "SVM_1_SMALLTALK11.WAV"
      ],
      [
        "...ja bym tego nie zrobi³...",
        "SVM_1_SMALLTALK08.WAV",
        "T_YES",
        1,
        "...I wouldnt do that....",
        "SVM_1_SMALLTALK08.WAV"
      ],
      [
        "...by³ w sztok pijany...",
        "SVM_1_SMALLTALK25.WAV",
        "T_YES",
        1,
        "...He was in a drunken stupor....",
        "SVM_1_SMALLTALK25.WAV"
      ]
    ],
    delay =  113,
    distance =  20
  },
  identifier =  1022
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "...mój m¹¿ uwa¿a inaczej...",
        "SVM_17_SMALLTALK03.WAV",
        "T_YES",
        1,
        "...My husband thinks otherwise....",
        "SVM_17_SMALLTALK03.WAV"
      ],
      [
        "...doprawdy? To interesuj¹ce...",
        "SVM_17_SMALLTALK01.WAV",
        "T_YES",
        1,
        "...really? Thats interesting...",
        "SVM_17_SMALLTALK01.WAV"
      ],
      [
        "...tak, to bardzo typowe...",
        "SVM_17_SMALLTALK13.WAV",
        "T_YES",
        1,
        "...Yes, this is very typical....",
        "SVM_17_SMALLTALK13.WAV"
      ],
      [
        "...zawsze to powtarza³am...",
        "SVM_17_SMALLTALK24.WAV",
        "T_YES",
        1,
        "...I have always said that....",
        "SVM_17_SMALLTALK24.WAV"
      ]
    ],
    delay =  119,
    distance =  20
  },
  identifier =  1026
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "...ktoœ musi pracowaæ...",
        "SVM_17_SMALLTALK11.WAV",
        "T_YES",
        1,
        "...someone has to work...",
        "SVM_17_SMALLTALK11.WAV"
      ],
      [
        "...i pracuje niemal przez ca³y dzieñ...",
        "SVM_17_SMALLTALK16.WAV",
        "T_YES",
        1,
        "...and works almost all day....",
        "SVM_17_SMALLTALK16.WAV"
      ],
      [
        "...nie mogê siê zajmowaæ wszystkim i wszystkimi...",
        "SVM_17_SMALLTALK17.WAV",
        "T_YES",
        1,
        "...I cant deal with everything and everyone....",
        "SVM_17_SMALLTALK17.WAV"
      ],
      [
        "...nikomu tego nie powtarzaj...",
        "SVM_17_SMALLTALK07.WAV",
        "T_YES",
        1,
        "...Dont repeat this to anyone....",
        "SVM_17_SMALLTALK07.WAV"
      ]
    ],
    delay =  133,
    distance =  20
  },
  identifier =  1872
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "...kto opowiada takie rzeczy...",
        "SVM_1_SMALLTALK05.WAV",
        "T_YES",
        1,
        "...Who tells such things....",
        "SVM_1_SMALLTALK05.WAV"
      ],
      [
        "...przez to bêdzie jeszcze wiêcej k³opotów...",
        "SVM_1_SMALLTALK06.WAV",
        "T_YES",
        1,
        "...This will cause even more trouble....",
        "SVM_1_SMALLTALK06.WAV"
      ],
      [
        "...to wszystko tylko pog³oski...",
        "SVM_1_SMALLTALK09.WAV",
        "T_YES",
        1,
        "...This is all just hearsay....",
        "SVM_1_SMALLTALK09.WAV"
      ],
      [
        "...trzeba uwa¿aæ na to, co siê mówi...",
        "SVM_1_SMALLTALK10.WAV",
        "T_YES",
        1,
        "...You have to be careful what you say....",
        "SVM_1_SMALLTALK10.WAV"
      ]
    ],
    delay =  143,
    distance =  20
  },
  identifier =  1024
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "...mnie i tak nikt nie pyta...",
        "SVM_1_SMALLTALK12.WAV",
        "T_YES",
        1,
        "...I dont get asked by anyone anyway....",
        "SVM_1_SMALLTALK12.WAV"
      ],
      [
        "...to nie mo¿e byæ tak dalej...",
        "SVM_1_SMALLTALK17.WAV",
        "T_YES",
        1,
        "...it cant go on like this....",
        "SVM_1_SMALLTALK17.WAV"
      ],
      [
        "...po prostu trzeba odczekaæ....",
        "SVM_1_SMALLTALK22.WAV",
        "T_YES",
        1,
        "...just have to wait....",
        "SVM_1_SMALLTALK22.WAV"
      ],
      [
        "...niektóre problemy same siê rozwi¹zuj¹...",
        "SVM_1_SMALLTALK23.WAV",
        "T_YES",
        1,
        "...Some problems solve themselves....",
        "SVM_1_SMALLTALK23.WAV"
      ]
    ],
    delay =  118,
    distance =  20
  },
  identifier =  1023
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "...nie chcê ju¿ o tym s³uchaæ...",
        "SVM_1_SMALLTALK24.WAV",
        "T_YES",
        1,
        "...I dont want to hear about it anymore....",
        "SVM_1_SMALLTALK24.WAV"
      ],
      [
        "...znasz ju¿ moje zdanie...",
        "SVM_1_SMALLTALK18.WAV",
        "T_YES",
        1,
        "...You already know my opinion....",
        "SVM_1_SMALLTALK18.WAV"
      ],
      [
        "...mnie nie musisz o to pytaæ...",
        "SVM_1_SMALLTALK16.WAV",
        "T_YES",
        1,
        "...You dont have to ask me....",
        "SVM_1_SMALLTALK16.WAV"
      ],
      [
        "...dlaczego dowiadujê siê o tym dopiero teraz...",
        "SVM_1_SMALLTALK21.WAV",
        "T_YES",
        1,
        "...Why am I only finding out about this now....",
        "SVM_1_SMALLTALK21.WAV"
      ]
    ],
    delay =  127,
    distance =  20
  },
  identifier =  1873
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "...nie wierzê w to...",
        "SVM_17_SMALLTALK02.WAV",
        "T_YES",
        1,
        "...I dont believe it...",
        "SVM_17_SMALLTALK02.WAV"
      ],
      [
        "...daj spokój, nie opowiadaj mi takich rzeczy...",
        "SVM_17_SMALLTALK04.WAV",
        "T_YES",
        1,
        "...Come on, dont tell me such things....",
        "SVM_17_SMALLTALK04.WAV"
      ],
      [
        "...przysz³o nam ¿yæ w niedobrych czasach...",
        "SVM_17_SMALLTALK08.WAV",
        "T_YES",
        1,
        "...We have come to live in bad times....",
        "SVM_17_SMALLTALK08.WAV"
      ],
      [
        "...lepiej by by³o, gdyby siê przymkn¹³...",
        "SVM_17_SMALLTALK15.WAV",
        "T_YES",
        1,
        "...It would have been better if he had shut...",
        "SVM_17_SMALLTALK15.WAV"
      ]
    ],
    delay =  116,
    distance =  20
  },
  identifier =  1028
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "...naprawdê, sama widzia³am...",
        "SVM_17_SMALLTALK05.WAV",
        "T_YES",
        1,
        "...Really, I have seen it myself....",
        "SVM_17_SMALLTALK05.WAV"
      ],
      [
        "...gdybym sama tego nie widzia³a...",
        "SVM_17_SMALLTALK10.WAV",
        "T_YES",
        1,
        "...If I hadnt seen it myself....",
        "SVM_17_SMALLTALK10.WAV"
      ],
      [
        "...a bêdzie jeszcze gorzej...",
        "SVM_17_SMALLTALK22.WAV",
        "T_YES",
        1,
        "...And its going to get worse....",
        "SVM_17_SMALLTALK22.WAV"
      ],
      [
        "...to przecie¿ okropne...",
        "SVM_17_SMALLTALK23.WAV",
        "T_YES",
        1,
        "...Its horrible after all....",
        "SVM_17_SMALLTALK23.WAV"
      ]
    ],
    delay =  125,
    distance =  20
  },
  identifier =  1867
}) 

 AI.Interact.Add({
  dlganim =  {
    animations =  [
      "XAR_BITEHAND_01",
      "XAR_BRUSHOFF_01",
      "XAR_EXHULT_01",
      "XAR_FINGERWAVE_01"
    ],
    delay =  66
  },
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  dlgwarn =  {
    Dialog =  [
      [
        "Giñ gnido!",
        "SVM_3_KILLENEMY.WAV",
        "XAR_ANGRY_01",
        1,
        "Die!",
        "SVM_3_KILLENEMY.WAV"
      ]
    ],
    distance =  50
  },
  identifier =  497
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "...wiedzia³em, ¿e pojawi¹ siê problemy...",
        "SVM_9_SMALLTALK23.WAV",
        "T_YES",
        1,
        "...I knew there would be problems....",
        "SVM_9_SMALLTALK23.WAV"
      ],
      [
        "...czemu nikt mnie nie s³ucha...",
        "SVM_9_SMALLTALK24.WAV",
        "T_YES",
        1,
        "...why is no one listening to me....",
        "SVM_9_SMALLTALK24.WAV"
      ],
      [
        "...tak dalej byæ nie mo¿e...",
        "SVM_9_SMALLTALK17.WAV",
        "T_YES",
        1,
        "...It cant go on like this....",
        "SVM_9_SMALLTALK17.WAV"
      ],
      [
        "...by³o dok³adnie tak, jak mówisz...",
        "SVM_9_SMALLTALK19.WAV",
        "T_YES",
        1,
        "...It was exactly as you say....",
        "SVM_9_SMALLTALK19.WAV"
      ]
    ],
    delay =  138,
    distance =  20
  },
  identifier =  1017
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "...ucieka³, jakby goni³ go sam Beliar...",
        "SVM_9_SMALLTALK25.WAV",
        "T_YES",
        1,
        "...He was running as if he was being chased by Beliar himself....",
        "SVM_9_SMALLTALK25.WAV"
      ],
      [
        "...niektórzy nie zdaj¹ sobie w ogóle sprawy ze swoich grzechów...",
        "SVM_9_SMALLTALK28.WAV",
        "T_YES",
        1,
        "...Some people are not aware of their sins at all....",
        "SVM_9_SMALLTALK28.WAV"
      ],
      [
        "...nie rozumiem w ogóle, czym on siê tak przejmuje...",
        "SVM_9_SMALLTALK05.WAV",
        "T_YES",
        1,
        "...I dont understand at all what he is so concerned about....",
        "SVM_9_SMALLTALK05.WAV"
      ],
      [
        "...przecie¿ on wiedzia³ ju¿ o tym wczeœniej...",
        "SVM_9_SMALLTALK03.WAV",
        "T_YES",
        1,
        "...After all, he knew about it before....",
        "SVM_9_SMALLTALK03.WAV"
      ]
    ],
    delay =  136,
    distance =  20
  },
  identifier =  1019
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "...s³ysza³am co innego...",
        "SVM_17_SMALLTALK12.WAV",
        "T_YES",
        1,
        "...I have heard otherwise....",
        "SVM_17_SMALLTALK12.WAV"
      ],
      [
        "...a bêdzie jeszcze gorzej...",
        "SVM_17_SMALLTALK22.WAV",
        "T_YES",
        1,
        "...And its going to get worse....",
        "SVM_17_SMALLTALK22.WAV"
      ],
      [
        "...to przecie¿ okropne...",
        "SVM_17_SMALLTALK23.WAV",
        "T_YES",
        1,
        "...Its horrible after all....",
        "SVM_17_SMALLTALK23.WAV"
      ],
      [
        "...nie mów...",
        "SVM_17_SMALLTALK06.WAV",
        "T_YES",
        1,
        "...dont tell...",
        "SVM_17_SMALLTALK06.WAV"
      ]
    ],
    delay =  142,
    distance =  20
  },
  identifier =  1868
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "...naprawdê s¹dzisz...",
        "SVM_5_SMALLTALK01.WAV",
        "T_YES",
        1,
        "...Do you really think...",
        "SVM_5_SMALLTALK01.WAV"
      ],
      [
        "...ju¿ nie mogê tego s³uchaæ...",
        "SVM_5_SMALLTALK24.WAV",
        "T_YES",
        1,
        "...I cant listen to it anymore....",
        "SVM_5_SMALLTALK24.WAV"
      ],
      [
        "...nie pozwolê, ¿eby mnie tak traktowano...",
        "SVM_5_SMALLTALK26.WAV",
        "T_YES",
        1,
        "...I will not allow myself to be treated like this....",
        "SVM_5_SMALLTALK26.WAV"
      ],
      [
        "...kiepska sprawa...",
        "SVM_7_SMALLTALK17.WAV",
        "T_YES",
        1,
        "...poor case...",
        "SVM_7_SMALLTALK17.WAV"
      ]
    ],
    delay =  152,
    distance =  20
  },
  identifier =  3224
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "...sk¹d ty to masz...",
        "SVM_9_SMALLTALK16.WAV",
        "T_YES",
        1,
        "...Where did you get this....",
        "SVM_9_SMALLTALK16.WAV"
      ],
      [
        "...ode mnie tego nie dosta³...",
        "SVM_9_SMALLTALK10.WAV",
        "T_YES",
        1,
        "...From me he didnt get it....",
        "SVM_9_SMALLTALK10.WAV"
      ],
      [
        "...nie potrzebujê jeszcze wiêcej k³opotów...",
        "SVM_9_SMALLTALK06.WAV",
        "T_YES",
        1,
        "...I dont need even more trouble....",
        "SVM_9_SMALLTALK06.WAV"
      ],
      [
        "...wiedzia³em, ¿e pojawi¹ siê problemy...",
        "SVM_9_SMALLTALK23.WAV",
        "T_YES",
        1,
        "...I knew there would be problems....",
        "SVM_9_SMALLTALK23.WAV"
      ]
    ],
    delay =  137,
    distance =  20
  },
  identifier =  1901
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "Hej ty! Poczekaj minutê.",
        "SVM_11_ADDON_HEYWAITASECOND.WAV",
        "T_IGETYOU",
        86,
        "Hey you! Wait a minute.",
        "SVM_11_ADDON_HEYWAITASECOND.WAV"
      ]
    ],
    delay =  60000,
    distance =  1
  },
  identifier =  "NPC_WIOSKA_SEDZIABALTHASAR"
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      Dialog =  [
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITBE_15_WOJ_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  400
            },
            {
              instance =  "ITAT_BOARHEAD",
              value =  5
            },
            {
              instance =  "ITAT_ADDON_KEILERFUR",
              value =  10
            },
            {
              instance =  "ITAT_PRARIEFEATHER",
              value =  10
            },
            {
              instance =  "ITAT_TEETH",
              value =  10
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  3
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITBE_30_WOJ_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  1000
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  3
            },
            {
              instance =  "ITEM_STATUE_SHADOWBEAST",
              value =  3
            },
            {
              instance =  "ITAT_PIECEFABRIC",
              value =  10
            },
            {
              instance =  "ITAT_LEADERRING",
              value =  1
            },
            {
              instance =  "ITAT_TROLLTOOTH",
              value =  1
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITBE_15_LOW_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  400
            },
            {
              instance =  "ITAT_BOARHEAD",
              value =  5
            },
            {
              instance =  "ITAT_ADDON_KEILERFUR",
              value =  10
            },
            {
              instance =  "ITAT_PRARIEFEATHER",
              value =  10
            },
            {
              instance =  "ITAT_TEETH",
              value =  10
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  3
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITBE_30_LOW_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  1000
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  3
            },
            {
              instance =  "ITEM_STATUE_SHADOWBEAST",
              value =  3
            },
            {
              instance =  "ITAT_PIECEFABRIC",
              value =  10
            },
            {
              instance =  "ITAT_LEADERRING",
              value =  1
            },
            {
              instance =  "ITAT_TROLLTOOTH",
              value =  1
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITBE_15_MAG_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  400
            },
            {
              instance =  "ITAT_BOARHEAD",
              value =  5
            },
            {
              instance =  "ITAT_ADDON_KEILERFUR",
              value =  10
            },
            {
              instance =  "ITAT_PRARIEFEATHER",
              value =  10
            },
            {
              instance =  "ITAT_TEETH",
              value =  10
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  3
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITBE_30_MAG_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  1000
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  3
            },
            {
              instance =  "ITEM_STATUE_SHADOWBEAST",
              value =  3
            },
            {
              instance =  "ITAT_PIECEFABRIC",
              value =  10
            },
            {
              instance =  "ITAT_LEADERRING",
              value =  1
            },
            {
              instance =  "ITAT_TROLLTOOTH",
              value =  1
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITAM_17_WOJ_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITAT_FRAGMENTAMULET",
              value =  10
            },
            {
              instance =  "ITAT_DAMAGEDAMULET",
              value =  2
            },
            {
              instance =  "ITMI_GOLD",
              value =  500
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  2
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITAM_17_ZAB_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITMI_GOLD",
              value =  500
            },
            {
              instance =  "ITAT_FRAGMENTAMULET",
              value =  10
            },
            {
              instance =  "ITAT_DAMAGEDAMULET",
              value =  2
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  2
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITAM_17_LOW_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITAT_FRAGMENTAMULET",
              value =  10
            },
            {
              instance =  "ITAT_DAMAGEDAMULET",
              value =  2
            },
            {
              instance =  "ITMI_GOLD",
              value =  500
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  2
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITAM_17_MAG_00",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITAT_FRAGMENTAMULET",
              value =  10
            },
            {
              instance =  "ITAT_DAMAGEDAMULET",
              value =  2
            },
            {
              instance =  "ITMI_GOLD",
              value =  500
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  2
            }
          ],
          requiredLevel =  1
        },
        {
          amount =  1,
          cooldown =  1,
          instance =  "ITAM_17_OBR",
          price =  1,
          requiredItems =  [
            {
              instance =  "ITAT_FRAGMENTAMULET",
              value =  10
            },
            {
              instance =  "ITAT_DAMAGEDAMULET",
              value =  2
            },
            {
              instance =  "ITMI_GOLD",
              value =  500
            },
            {
              instance =  "ITMI_IRONOREINGOT",
              value =  2
            }
          ],
          requiredLevel =  1
        }
      ],
      character =  [
        [
          "Chcialbym coœ wytworzyæ",
          "XXX.WAV",
          "T_YES",
          1,
          "I would like to make something",
          "XXX.WAV"
        ]
      ],
      requiredLevel =  1,
      target =  [
        [
          "Pewnie, je¿eli powiednie fundusze.posiadasz od",
          "XXX.WAV",
          1,
          1,
          "Sure, if you have the appropriate funds",
          "XXX.WAV"
        ]
      ],
      type =  "CRAFTING"
    },
    {
      allowList =  {
        ITAM_17_LOW =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAM_17_MAG =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAM_17_OBR =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAM_17_WOJ =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAM_17_ZAB =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAM_28_LOW =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAM_28_MAG =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAM_28_OBR =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAM_28_WOJ =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITAM_28_ZAB =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITBE_15_LOW =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITBE_15_MAG =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITBE_15_WOJ =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITBE_30_LOW =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITBE_30_MAG =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITBE_30_WOJ =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITRI_20_LOW =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITRI_20_MAG =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITRI_30_LOW =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITRI_30_MAG =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITRI_30_WOJ =  {
          expand =  {
            max =  4,
            min =  0
          }
        },
        ITRI_SILA1 =  {
          expand =  {
            max =  4,
            min =  0
          }
        }
      },
      character =  [
        [
          "Chcia³bym umocniæ moj¹ bi¿uteriê.",
          "XXX.WAV",
          "T_YES",
          1,
          "I would like to strengthen my jewelry.",
          "XXX.WAV"
        ]
      ],
      target =  [
        [
          "Je¿eli masz potrzebne sk³adniki, to nie ma problemu.",
          "XXX.WAV",
          "T_YES",
          1,
          "If you have the ingredients you need, no problem.",
          "XXX.WAV"
        ]
      ],
      type =  "EXPAND"
    },
    {
      type =  "HIDE"
    }
  ],
  identifier =  "NPC_JUBILER"
}) 

 AI.Interact.Add({
  dlganim =  {
    animations =  [
      "T_YES"
    ]
  },
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "Dopóki ¿yjê, we wsi bêdzie porz¹dek!",
        "SVM_16_SMALLTALK05.WAV",
        "T_YES",
        2,
        "As long as I live, there will be order in the village!",
        "SVM_16_SMALLTALK05.WAV"
      ]
    ],
    delay =  3333333,
    distance =  1
  },
  identifier =  "NPC_WIOSKA_BURMISTRZ_RODRIEGER"
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  identifier =  "O_119"
}) 

 AI.Interact.Add({
  dlganim =  {
    animations =  [
      "T_1HSFREE"
    ],
    delay =  20
  },
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  identifier =  5757
}) 

 AI.Interact.Add({
  dlganim =  {
    animations =  [
      "T_1HSFREE"
    ],
    delay =  20
  },
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  identifier =  5758
}) 

 AI.Interact.Add({
  dlganim =  {
    animations =  [
      "T_1HSFREE"
    ],
    delay =  20
  },
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  identifier =  5759
}) 

 AI.Interact.Add({
  dlganim =  {
    animations =  [
      "T_1HSFREE"
    ],
    delay =  20
  },
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  identifier =  5760
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      Dialog =  [
        {
          amount =  1,
          instance =  "ITFO_APPLE",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_CHEESE",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_BACON",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_BREAD",
          price =  1,
          pricesell =  1
        },
        {
          amount =  1,
          instance =  "ITFO_BREAD2",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_SLICEOFBREAD",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_FISH1",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_FISH1_SMOKED",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_FISH2",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_FISH2_SMOKED",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_FISH3",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_FISH3_FILET",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_FISH4",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_FISH4_ROASTED",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_FISH_HEAD",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_FISHBONE",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFOMUTTONRAW",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFOMUTTON",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_STEW",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_BEER",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_FISHSOUP",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_SAUSAGE",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_HONEY",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_WATER",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        null,
        {
          amount =  1,
          instance =  "ITFO_BOOZE",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_WINE",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_MILK",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_ADDON_SHELLFLESH",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_ADDON_RUM",
          price =  1,
          pricepercent =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_WINEBERRYS1",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_GINGERBREADMAN",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_CHOCOLATESUGARCAKE",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_PREZEL",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_DARKMUSHROOMSTEW",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_FORESTBERRYCOMPOTE",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_FIELDBERRYCOMPOTE",
          price =  1,
          pricepercent =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_RICE",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_SALT",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_ORCDISHWATER",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_TURNIPSOUP",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_WEEDSOUP",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_FIRESTEW",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_FLOUR",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_CHESSESOUP",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_MEATSOUP",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_CABBAGE",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_CARROT",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_APPLEPIE",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_MUSHROOMCAKE",
          price =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_FARMERMEAL",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_SIMPLEDISH",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_MUSHROOMTART",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_HERBALSOUP",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_FISHDISH",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_STEAKVEGETABLES",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_BEERCOATING",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_ROAST",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_CHEESECAKE",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_SHASHLIK",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITHERB_CHWAST",
          price =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  1,
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITHERB_JAGODAL",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITHERB_JADODAP",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        null,
        {
          amount =  1,
          instance =  "ITHERB_SWAMP",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITHERB_OGNISTAP",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITHERB_ROSLINAL",
          price =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITHERB_CIEMNYGRZYB",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITHERB_RDEST",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITHERB_KOPACZ",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITHERB_OGNISTEZ",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITHERB_ZIELEL",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITHERB_ZEBATE",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITHERB_TYMIANEK",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITHERB_KORZENO",
          price =  1
        },
        {
          amount =  1,
          instance =  "ITHERB_MALWA",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITHERB_KORZENL",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITHERB_MECH",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITHERB_CZARNA",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITHERB_GOBLIN",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  1,
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITHERB_KORZENMANNY",
          price =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITHERB_CIERN",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  1,
          price =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITHERB_ALOES",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITHERB_SZCZAW",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITHERB_TROLL",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITHERB_GOLEM",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_ADDON_WHITEPEARL",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_ADDON_JOINT_01",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_SKULL",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_PLIERS",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_FLASK",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_HAMMER",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_SCOOP",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_PAN",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_IRONPLATE",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_CORD",
          price =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_LIMESTONE",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_SANDSTONE",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_OBSIDIAN",
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_GRANITE",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_BASALT",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_BRANCH",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_CONE",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_KORA",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_KORA1",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_KORA2",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_PEDY",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_WOOD1",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_FIBER1",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_OREBARONCROWN",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_WHETSTONE",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_SZAFIR3",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_SZAFIR2",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_SZAFIR",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_RUBIN3",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_RUBIN2",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_RUBIN",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_AMETYST3",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_AMETYST2",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_AMETYST",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        null,
        {
          amount =  1,
          instance =  "ITMI_SZMARAGD3",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_SZMARAGD2",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_SZMARAGD",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_DIAMENT3",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_DIAMENT2",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_DIAMENT",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_GOLDENSCEPTER",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_ADANOSTEAR",
          price =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_BOXMATERIAL",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_SPECIALDROP8",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_FIRECRYSTAL",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_WATERPEARL",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_ANCESTRALCRYSTAL",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_SPECIALDROP7",
          price =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_SPECIALDROP6",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_SPECIALDROP5",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_SPECIALDROP4",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_SPECIALDROP3",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_MERCURY",
          price =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_SPECIALDROP2",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITMI_SPECIALDROP1",
          price =  1,
          pricesell =  1,
          requiredLevel =  1
        }
      ],
      character =  [
        [
          "MAM WSZYSTKO",
          "XXX.WAV",
          "MAM WSZYSTKO",
          "XXX.WAV"
        ]
      ],
      requiredLevel =  1,
      target =  [
        [
          "MAM WSZYSTKO",
          "XXX.WAV",
          "MAM WSZYSTKO",
          "XXX.WAV"
        ]
      ],
      type =  "TRADE"
    },
    {
      type =  "CRAFTING"
    },
    {
      type =  "EXPAND"
    },
    {
      type =  "HIDE"
    }
  ],
  identifier =  "SUPER_NPC_BFM"
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      Dialog =  [
        {
          amount =  1,
          instance =  "ITFO_FISH1",
          price =  5,
          pricemode =  "constantPriceSell",
          pricesell =  2,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_FISH2",
          price =  10,
          pricemode =  "constantPriceSell",
          pricesell =  5,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_FISH3",
          price =  15,
          pricemode =  "constantPriceSell",
          pricesell =  7,
          requiredLevel =  1
        },
        {
          amount =  1,
          instance =  "ITFO_FISH4",
          price =  20,
          pricemode =  "constantPriceSell",
          pricesell =  10,
          requiredLevel =  1
        }
      ],
      character =  [
        [
          "Czy mo¿esz mi sprzedaæ trochê ryb?",
          "TY ATREUS ALE MASZ ZJEBANY TATUAZ",
          "Can you sell me some fish?"
        ]
      ],
      requiredLevel =  1,
      target =  [
        [
          "Jeœli tylko Ciê na to staæ.",
          "TY ATREUS ALE MASZ ZJEBANY TATUAZ",
          "If only you can afford it."
        ]
      ],
      type =  "TRADE"
    },
    {
      type =  "CRAFTING"
    },
    {
      type =  "EXPAND"
    },
    {
      type =  "HIDE"
    }
  ],
  identifier =  "NPC_WIOSKA_RYBAK_TOM"
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      Dialog =  [
        {
          icon =  "1H_ICON.TGA",
          learnSuccess =  {
            learnPrice =  10,
            learnedValue =  1,
            learnpointCost =  1
          },
          maxLearn =  9,
          minLearn =  0,
          requiredLevel =  1,
          statisticName =  "onehand",
          text =  "Broñ jednorêczna (1-10)"
        },
        {
          icon =  "1H_ICON.TGA",
          learnSuccess =  {
            learnPrice =  25,
            learnedValue =  1,
            learnpointCost =  2
          },
          maxLearn =  19,
          minLearn =  10,
          requiredLevel =  1,
          statisticName =  "onehand",
          text =  "Broñ jednorêczna (10-20)"
        },
        {
          icon =  "1H_ICON.TGA",
          learnSuccess =  {
            learnPrice =  50,
            learnedValue =  1,
            learnpointCost =  3
          },
          maxLearn =  29,
          minLearn =  20,
          requiredLevel =  1,
          statisticName =  "onehand",
          text =  "Broñ jednorêczna (20-30)"
        },
        {
          icon =  "1H_ICON.TGA",
          learnSuccess =  {
            learnPrice =  150,
            learnedValue =  1,
            learnpointCost =  4
          },
          maxLearn =  59,
          minLearn =  30,
          requiredLevel =  1,
          statisticName =  "onehand",
          text =  "Broñ jednorêczna (30-60)"
        },
        {
          icon =  "2H_ICON.TGA",
          learnSuccess =  {
            learnPrice =  10,
            learnedValue =  1,
            learnpointCost =  1
          },
          maxLearn =  9,
          minLearn =  0,
          requiredLevel =  1,
          statisticName =  "twohand",
          text =  "Broñ dwurêczna (1-10)"
        },
        {
          icon =  "2H_ICON.TGA",
          learnSuccess =  {
            learnPrice =  25,
            learnedValue =  1,
            learnpointCost =  2
          },
          maxLearn =  19,
          minLearn =  10,
          requiredLevel =  1,
          statisticName =  "twohand",
          text =  "Broñ dwurêczna (10-20)"
        },
        {
          icon =  "2H_ICON.TGA",
          learnSuccess =  {
            learnPrice =  50,
            learnedValue =  1,
            learnpointCost =  3
          },
          maxLearn =  29,
          minLearn =  20,
          requiredLevel =  1,
          statisticName =  "twohand",
          text =  "Broñ dwurêczna (20-30)"
        },
        {
          icon =  "2H_ICON.TGA",
          learnSuccess =  {
            learnPrice =  150,
            learnedValue =  1,
            learnpointCost =  4
          },
          maxLearn =  59,
          minLearn =  30,
          requiredLevel =  1,
          statisticName =  "twohand",
          text =  "Broñ dwurêczna (30-60)"
        }
      ],
      character =  [
        [
          "Czy mo¿esz mnie nauczyæ walczyæ?",
          "XXX.WAV",
          "T_YES",
          1,
          "Can you teach me how to fight?",
          "XXX.WAV"
        ]
      ],
      requiredLevel =  1,
      target =  [
        [
          "Uczê ka¿dego, kto umie prawid³owo trzymaæ broñ.",
          "T_YES",
          1,
          "I teach anyone who knows how to hold a gun properly."
        ]
      ],
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  identifier =  "NPC_TRENER"
}) 

 AI.Interact.Add({
  dlganim =  {
    animations =  [
      "T_JOINT_S0_2_STAND",
      "T_ROZGRZEWKA",
      "T_DRUNKENPEE",
      "T_DRUNKENPEERP",
      "T_GYMNASTIK_01",
      "T_STAND_2_ARMCROSSED_A",
      "T_JUBELN_05"
    ],
    delay =  300
  },
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  identifier =  384
}) 

 AI.Interact.Add({
  dlganim =  {
    animations =  [
      "T_ROZGRZEWKA",
      "T_DRUNKENPEE",
      "T_DRUNKENPEERP",
      "T_GYMNASTIK_01",
      "T_STAND_2_ARMCROSSED_A",
      "T_JUBELN_05"
    ],
    delay =  300
  },
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  identifier =  383
}) 

 AI.Interact.Add({
  dlganim =  {
    animations =  [
      "T_ROZGRZEWKA",
      "T_GYMNASTIK_01",
      "T_STAND_2_ARMCROSSED_A",
      "T_JUBELN_05",
      "T_ROZGLADANIE"
    ],
    delay =  300
  },
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  identifier =  3838
}) 

 AI.Interact.Add({
  dlganim =  {
    animations =  [
      "T_ROZGLADANIE",
      "T_GADANIE",
      "T_STAND_2_PRZYKUC",
      "T_STAND_2_SIADZIEMIA"
    ],
    delay =  300
  },
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  identifier =  3836
}) 

 AI.Interact.Add({
  dlgbasic =  [
    {
      type =  "LEARN"
    },
    {
      type =  "STORAGE"
    },
    {
      type =  "TELEPORT"
    }
  ],
  dlgroutine =  {
    Dialog =  [
      [
        "Kapitan Atreus to pa³a",
        "XXX.WAV",
        "s_Jump",
        1,
        "Captain Atreus is a scab.",
        "XXX.WAV"
      ],
      [
        "Atreus to imiê dla psa",
        "XXX.WAV",
        "s_Jump",
        1,
        "Atreus is a name for a dog",
        "XXX.WAV"
      ],
      [
        "Kra kra Kra ",
        "XXX.WAV",
        "s_Jump",
        1,
        "Kra kra Kra ",
        "XXX.WAV"
      ],
      [
        "Daj ziarno a opowiem coœ",
        "XXX.WAV",
        "s_Jump",
        1,
        "Give a seed ",
        "XXX.WAV"
      ],
      [
        "Atreus ma brzydki tatua¿ Kra Kra Kra",
        "XXX.WAV",
        "s_Jump",
        1,
        "Atreus has an ugly tattoo ",
        "XXX.WAV"
      ]
    ],
    delay =  500,
    distance =  250
  },
  identifier =  422
}) 
