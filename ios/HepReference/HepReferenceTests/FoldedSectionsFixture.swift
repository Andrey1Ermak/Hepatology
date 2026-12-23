import Foundation

/// The "First contact", "Don't miss" and "Pearls & pitfalls" sections of
/// each algorithm card as they were before they were folded into the
/// card's decision key (F-2026-12-12-1…3, D-2026-12-13-2). Frozen: never
/// edit an entry to make a test pass — the key must keep carrying it.
/// `fragments` are the phrases of a Don't-miss or pearl line that must
/// survive in the key (the whole line when it moved verbatim; its facts
/// when it was merged into a note that was already there).
enum FoldedSectionsFixture {
    /// The cards folded so far, with their old text frozen below. Together
    /// with `bornInKey` they make `keyCarriedCardIds`.
    static var cardIds: Set<String> {
        let entries = (try? JSONSerialization.jsonObject(with: Data(json.utf8))) as? [[String: Any]] ?? []
        return Set(entries.compactMap { $0["card"] as? String })
    }

    /// Cards built in the final anatomy from day one (F-2026-12-12-6,
    /// D-2026-12-21-1): they never had separate First contact, Don't miss
    /// or Pearls blocks, so there is nothing to freeze — but the anatomy
    /// gate still demands that their key carry orders, dontmiss notes and
    /// pearl or pitfall notes.
    static let bornInKey: Set<String> = ["chol_3_12m", "chol_low_ggt", "aatd"]

    /// Cards whose key may stand in for First contact, Don't miss and
    /// Pearls in the anatomy gate.
    static let keyCarriedCardIds: Set<String> = cardIds.union(bornInKey)

    static let json = #"""
[
 {
  "card": "ast_isolated",
  "workup": [
   {
    "label": "Repeat — clean venipuncture, ≥ 7 days without strenuous exercise (longer after heavy training)",
    "items": [
     "AST, ALT",
     "Creatine kinase (CK)",
     "LDH",
     "GGT, ALP; total and direct bilirubin",
     "CBC with reticulocyte count",
     "TSH, free T4"
    ]
   },
   {
    "label": "If anemia or jaundice",
    "items": [
     "Haptoglobin",
     "Direct antiglobulin test (DAT)",
     "Blood film"
    ]
   },
   {
    "label": "If CK, LDH and hemolysis screen are normal",
    "items": [
     "AST in both parents",
     "Polyethylene glycol (PEG) precipitation of AST — ask the lab",
     "AST electrophoresis if PEG is equivocal"
    ]
   }
  ],
  "dont_miss": [
   {
    "text": "Duchenne or Becker muscular dystrophy — boy with high AST: CK before any liver test",
    "fragments": [
     "Duchenne or Becker muscular dystrophy — boy with high AST: CK before any liver test"
    ]
   },
   {
    "text": "Rhabdomyolysis — dark urine, muscle pain; check creatinine and potassium",
    "fragments": [
     "Dark or cola urine, muscle pain",
     "creatinine, potassium"
    ]
   },
   {
    "text": "Cardiac injury — myocarditis",
    "fragments": [
     "Cardiac injury — myocarditis"
    ]
   },
   {
    "text": "Hemolysis — including Coombs-negative hemolysis of acute Wilson disease",
    "fragments": [
     "Coombs-negative hemolysis",
     "acute Wilson disease"
    ]
   },
   {
    "text": "Hypothyroidism — TSH",
    "fragments": [
     "High TSH, low free T4",
     "TSH, free T4"
    ]
   },
   {
    "text": "Advanced liver disease — AST above ALT with low platelets or a large spleen",
    "fragments": [
     "Advanced liver disease — AST above ALT with low platelets or a large spleen"
    ]
   }
  ],
  "pearls": [
   {
    "text": "High AST in a boy: CK before any liver test or biopsy. Duchenne can present as a \"liver\" problem (McMillan 2011).",
    "fragments": [
     "High AST in a boy: CK before any liver test or biopsy",
     "Duchenne can present as a \"liver\" problem (McMillan 2011)"
    ],
    "k": "pitfall"
   },
   {
    "text": "PEG precipitation screens for macro-AST: < 67.1% precipitable makes it very unlikely, > 82.2% very likely; in between, ask for electrophoresis (Caropreso 2009).",
    "fragments": [
     "PEG precipitation screens for macro-AST: < 67.1% precipitable makes it very unlikely, > 82.2% very likely; in between, ask for electrophoresis (Caropreso 2009)."
    ],
    "k": "pearl"
   },
   {
    "text": "Macro-AST is harmless and often lifelong. Check the parents' AST — familial forms are common (Kulecka 2017).",
    "fragments": [
     "Macro-AST is harmless and often lifelong. Check the parents' AST — familial forms are common (Kulecka 2017)."
    ],
    "k": "pearl"
   },
   {
    "text": "A hemolyzed or difficult draw raises AST, LDH and potassium. Redraw before you investigate (Lippi 2006).",
    "fragments": [
     "Hemolyzed or difficult draw",
     "release AST, LDH and potassium",
     "Redraw",
     "(Lippi 2006)"
    ],
    "k": "pitfall"
   },
   {
    "text": "In adults, weightlifting raised AST and ALT for at least 7 days (Pettersson 2008). Ask about sport; repeat after ≥ 7 days of rest, longer after heavy training.",
    "fragments": [
     "weightlifting raised AST and ALT for at least 7 days (Pettersson 2008)",
     "Ask about sport",
     "≥ 7 days",
     "longer after heavy training"
    ],
    "k": "pitfall"
   },
   {
    "text": "GLDH stays normal in muscular dystrophy and rises with true liver injury (Schomaker 2020) — useful where available.",
    "fragments": [
     "GLDH stays normal in muscular dystrophy and rises with true liver injury (Schomaker 2020) — useful where available."
    ],
    "k": "pearl"
   },
   {
    "text": "In a jaundiced, sick child, AST far above ALT with a low ALP and Coombs-negative hemolysis suggests acute Wilson disease. A negative ratio does not exclude it (Korman 2008).",
    "fragments": [
     "In a jaundiced, sick child, AST far above ALT with a low ALP and Coombs-negative hemolysis suggests acute Wilson disease. A negative ratio does not exclude it (Korman 2008)."
    ],
    "k": "pearl"
   }
  ]
 },
 {
  "card": "alt_elevated",
  "workup": [
   {
    "label": "Repeat — confirm in 2–4 weeks",
    "items": [
     "ALT, AST, GGT, ALP",
     "Total and direct bilirubin",
     "Creatine kinase (CK)",
     "INR, albumin",
     "Infant: glucose"
    ]
   },
   {
    "label": "Tier 1 — persistent rise",
    "items": [
     "ALT, AST, GGT, ALP; total and direct bilirubin",
     "INR, albumin, CBC with platelets, glucose",
     "CK",
     "Tissue transglutaminase IgA (tTG-IgA) + total IgA (only if eating gluten)",
     "TSH, free T4",
     "HBsAg, anti-HCV (infant: HCV RNA if the mother is HCV-positive)",
     "EBV serology (VCA); CMV (infant: PCR); HAV IgM if acute",
     "IgG, ANA, smooth muscle antibody (SMA), anti-liver-kidney microsomal type 1 (anti-LKM1)",
     "Ceruloplasmin (age ≥ 3 y)",
     "Alpha-1 antitrypsin (A1AT) level + phenotype",
     "Fasting lipids",
     "Abdominal ultrasound"
    ]
   },
   {
    "label": "Focused panel — teen with obesity or metabolic risk, ALT < 2 × ULN",
    "items": [
     "ALT, AST, GGT, ALP; total and direct bilirubin",
     "INR, albumin, CBC with platelets",
     "CK",
     "tTG-IgA + total IgA",
     "TSH",
     "HBsAg, anti-HCV",
     "IgG, ANA, SMA",
     "Ceruloplasmin",
     "A1AT level + phenotype",
     "Fasting lipids, glucose or HbA1c",
     "Abdominal ultrasound"
    ]
   }
  ],
  "dont_miss": [
   {
    "text": "Acetaminophen — including repeated supratherapeutic dosing and self-harm: level now",
    "fragments": [
     "repeated supratherapeutic doses or self-harm",
     "send an acetaminophen level now"
    ]
   },
   {
    "text": "Wilson disease — usually from age 3, rarely younger; treatable. Low ALP or Coombs-negative hemolysis in a sick child: think acute Wilson",
    "fragments": [
     "Wilson disease — usually from age 3, rarely younger; treatable. Low ALP or Coombs-negative hemolysis in a sick child: think acute Wilson"
    ]
   },
   {
    "text": "Autoimmune hepatitis — modest ALT with high IgG; autoantibodies can be negative",
    "fragments": [
     "Autoimmune hepatitis — modest ALT with high IgG; autoantibodies can be negative"
    ]
   },
   {
    "text": "Muscular dystrophy — boy with ALT and AST up: CK before any liver workup",
    "fragments": [
     "Raised ALT and AST in a boy: check CK before any liver test or biopsy — muscular dystrophy"
    ]
   },
   {
    "text": "Celiac disease — tTG-IgA with total IgA",
    "fragments": [
     "Tissue transglutaminase IgA (tTG-IgA) + total IgA",
     "celiac disease"
    ]
   },
   {
    "text": "Chronic HBV or HCV — ALT can be normal",
    "fragments": [
     "Chronic HBV or HCV — ALT can be normal"
    ]
   },
   {
    "text": "Drugs and supplements — ask directly",
    "fragments": [
     "Ask directly about drugs and supplements"
    ]
   },
   {
    "text": "A1AT deficiency — the level alone can be falsely normal in an acute-phase response",
    "fragments": [
     "A1AT deficiency — the level alone can be falsely normal in an acute-phase response"
    ]
   },
   {
    "text": "Infants: congenital infection (CMV, HSV), metabolic disease, gestational alloimmune liver disease (GALD)",
    "fragments": [
     "Infants: congenital infection (CMV, HSV), metabolic disease, gestational alloimmune liver disease (GALD)"
    ]
   }
  ],
  "pearls": [
   {
    "text": "From age 11, read ALT against 26 U/L (boys) or 22 U/L (girls), whatever the lab prints. AASLD applies these from age 10.",
    "fragments": [
     "From age 11, read ALT against 26 U/L (boys) or 22 U/L (girls), whatever the lab prints. AASLD applies these from age 10."
    ],
    "k": "pearl"
   },
   {
    "text": "Repeat, but not twice — the second abnormal result starts the workup.",
    "fragments": [
     "Repeat, but not twice — the second abnormal result starts the workup."
    ],
    "k": "pearl"
   },
   {
    "text": "Raised ALT and AST in a boy: check CK before any liver test or biopsy. Duchenne diagnosis was delayed by a liver workup in 6 boys (McMillan 2011).",
    "fragments": [
     "check CK before any liver test or biopsy",
     "Duchenne diagnosis was delayed by a liver workup in 6 boys (McMillan 2011)"
    ],
    "k": "pitfall"
   },
   {
    "text": "In adults, weightlifting raised ALT and AST for at least 7 days (Pettersson 2008). Ask about exercise; repeat after ≥ 7 days, ideally 2 weeks, of rest.",
    "fragments": [
     "weightlifting raised ALT and AST for at least 7 days (Pettersson 2008)",
     "Ask about exercise",
     "≥ 7 days, ideally 2 weeks"
    ],
    "k": "pitfall"
   },
   {
    "text": "Falling ALT with rising INR and bilirubin = loss of liver mass, not recovery.",
    "fragments": [
     "Falling ALT with rising INR and bilirubin = loss of liver mass, not recovery."
    ],
    "k": "pearl"
   },
   {
    "text": "In jaundice, a low ALP is a red flag. ALP:bilirubin < 4 and AST:ALT > 2.2 each had 94% sensitivity for acute Wilson failure in a mixed adult–pediatric cohort (Korman 2008). In 40 children with Wilson liver failure, sensitivity fell to 32.5% (ALP:bilirubin < 4) and 77.5% (AST:ALT ≥ 1.85) (Yasmin 2022). A negative ratio does not exclude Wilson.",
    "fragments": [
     "In jaundice, a low ALP is a red flag. ALP:bilirubin < 4 and AST:ALT > 2.2 each had 94% sensitivity for acute Wilson failure in a mixed adult–pediatric cohort (Korman 2008). In 40 children with Wilson liver failure, sensitivity fell to 32.5% (ALP:bilirubin < 4) and 77.5% (AST:ALT ≥ 1.85) (Yasmin 2022). A negative ratio does not exclude Wilson."
    ],
    "k": "pearl"
   },
   {
    "text": "A normal ALT in a child with obesity is not a normal liver if the lab ULN is 40 U/L or more.",
    "fragments": [
     "A normal ALT in a child with obesity is not a normal liver if the lab ULN is 40 U/L or more."
    ],
    "k": "pitfall"
   },
   {
    "text": "Isolated AST with normal ALT and CK → macro-AST.",
    "fragments": [
     "Isolated AST with normal ALT and CK",
     "Think macro-AST"
    ],
    "k": "pearl"
   }
  ]
 },
 {
  "card": "alp_isolated",
  "workup": [
   {
    "label": "Repeat — confirm and locate",
    "items": [
     "ALP, GGT",
     "ALT, AST",
     "Total and direct bilirubin"
    ]
   },
   {
    "label": "If GGT normal — bone",
    "items": [
     "Calcium, phosphate",
     "25-OH vitamin D",
     "PTH",
     "Creatinine",
     "ALP isoenzymes if GGT is equivocal"
    ]
   },
   {
    "label": "If ALP low for age",
    "items": [
     "Repeat ALP (not an EDTA or oxalate tube; not hemolyzed)",
     "Zinc, magnesium",
     "Pyridoxal 5'-phosphate (PLP) — off pyridoxine for 1 week"
    ]
   }
  ],
  "dont_miss": [
   {
    "text": "Cholestatic liver disease — raised GGT means liver",
    "fragments": [
     "Cholestatic liver disease — raised GGT means liver"
    ]
   },
   {
    "text": "Rickets — nutritional or hypophosphatemic",
    "fragments": [
     "Rickets — nutritional or hypophosphatemic"
    ]
   },
   {
    "text": "Leukemia — bone pain or limp with a normal X-ray: CBC with smear",
    "fragments": [
     "Leukemia — bone pain or limp with a normal X-ray: CBC with smear"
    ]
   },
   {
    "text": "Bone tumor — night pain, limp, swelling",
    "fragments": [
     "Bone tumor — night pain, limp, swelling"
    ]
   },
   {
    "text": "Hypophosphatasia — ALP LOW for age, early tooth loss",
    "fragments": [
     "Hypophosphatasia — ALP LOW for age, early tooth loss"
    ]
   },
   {
    "text": "Zinc deficiency — lowers ALP and can hide cholestasis",
    "fragments": [
     "Zinc deficiency — lowers ALP and can hide cholestasis"
    ]
   },
   {
    "text": "Acute Wilson disease — low ALP, hemolysis, jaundice",
    "fragments": [
     "Acute Wilson disease — low ALP, hemolysis, jaundice"
    ]
   }
  ],
  "pearls": [
   {
    "text": "An adult ALP range flags almost every growing child. Use the lab's range for age and sex.",
    "fragments": [
     "An adult ALP range flags almost every growing child. Use the lab's range for age and sex."
    ],
    "k": "pitfall"
   },
   {
    "text": "GGT first: raised GGT = liver; normal GGT = bone or other (ACG 2017; BSG 2018).",
    "fragments": [
     "GGT first: raised GGT = liver; normal GGT = bone or other (ACG 2017; BSG 2018)."
    ],
    "k": "pearl"
   },
   {
    "text": "Well toddler, ALP in the thousands, everything else normal: THI. Repeat in 3–4 months, nothing else (Gualco 2013).",
    "fragments": [
     "Well toddler, ALP in the thousands, everything else normal: THI. Repeat in 3–4 months, nothing else (Gualco 2013)."
    ],
    "k": "pearl"
   },
   {
    "text": "GGT is high in young infants and lowest through childhood (1–10 years in CALIPER) — below adult values. A GGT \"normal\" for an adult can be raised in a toddler (lesson 01-01; CALIPER).",
    "fragments": [
     "GGT is high in young infants and lowest through childhood (1–10 years in CALIPER) — below adult values. A GGT \"normal\" for an adult can be raised in a toddler (lesson 01-01; CALIPER)."
    ],
    "k": "pitfall"
   },
   {
    "text": "Low ALP for age is never \"normal\". Think hypophosphatasia, zinc deficiency and, in a sick jaundiced child, Wilson disease (Khan 2024).",
    "fragments": [
     "Low ALP for age is never \"normal\". Think hypophosphatasia, zinc deficiency and, in a sick jaundiced child, Wilson disease (Khan 2024)."
    ],
    "k": "pitfall"
   },
   {
    "text": "Hypophosphatasia with persistently low ALP: early non-traumatic loss of baby teeth (usually by age 4), root intact, is a major criterion in children; so is raised PLP (vitamin B6). Diagnosis needs 2 major, or 1 major + 2 minor. Stop pyridoxine supplements 1 week before the PLP sample (Khan 2024).",
    "fragments": [
     "Hypophosphatasia with persistently low ALP: early non-traumatic loss of baby teeth (usually by age 4), root intact, is a major criterion in children; so is raised PLP (vitamin B6). Diagnosis needs 2 major, or 1 major + 2 minor. Stop pyridoxine supplements 1 week before the PLP sample (Khan 2024)."
    ],
    "k": "pearl"
   },
   {
    "text": "In a cholestatic child, a \"normal\" ALP may be zinc deficiency. Check zinc before you trust it.",
    "fragments": [
     "In a cholestatic child, a \"normal\" ALP may be zinc deficiency. Check zinc before you trust it."
    ],
    "k": "pitfall"
   },
   {
    "text": "ALP is not a reliable marker of bile duct injury in children — a normal-for-age ALP does not exclude it. Use GGT (ESPGHAN 2025).",
    "fragments": [
     "ALP is not a reliable marker of bile duct injury in children — a normal-for-age ALP does not exclude it. Use GGT (ESPGHAN 2025)."
    ],
    "k": "pitfall"
   }
  ]
 },
 {
  "card": "ggt_isolated",
  "workup": [
   {
    "label": "Repeat — confirm it is isolated",
    "items": [
     "GGT, ALT, AST, ALP",
     "Total and direct bilirubin",
     "CBC with platelets"
    ]
   },
   {
    "label": "If still raised and unexplained",
    "items": [
     "Abdominal ultrasound with Doppler",
     "ANA, SMA, anti-LKM1",
     "IgG",
     "Fecal calprotectin"
    ]
   }
  ],
  "dont_miss": [
   {
    "text": "Primary or autoimmune sclerosing cholangitis — IBD may be silent",
    "fragments": [
     "Primary or autoimmune sclerosing cholangitis — IBD may be silent"
    ]
   },
   {
    "text": "Choledochal cyst or stones — ultrasound",
    "fragments": [
     "Choledochal cyst or stones — ultrasound"
    ]
   },
   {
    "text": "Autoimmune hepatitis — autoantibodies, IgG",
    "fragments": [
     "Autoimmune hepatitis — autoantibodies, IgG"
    ]
   },
   {
    "text": "Alagille syndrome — murmur, face, vertebrae, eyes",
    "fragments": [
     "Alagille syndrome — murmur, face, vertebrae, eyes"
    ]
   },
   {
    "text": "MDR3 deficiency (PFIC3, ABCB4) — the high-GGT PFIC: ducts patent on imaging, a big spleen is common; genetic panel including ABCB4",
    "fragments": [
     "MDR3 deficiency (PFIC3, ABCB4) — the high-GGT PFIC: ducts patent on imaging, a big spleen is common; genetic panel including ABCB4"
    ]
   },
   {
    "text": "Cystic fibrosis liver disease",
    "fragments": [
     "Cystic fibrosis liver disease"
    ]
   },
   {
    "text": "Valproate toxicity — check ALT, INR and ammonia",
    "fragments": [
     "Valproate toxicity — check ALT, INR and ammonia"
    ]
   },
   {
    "text": "Drug-induced liver injury — once ALT or bilirubin rise",
    "fragments": [
     "Drug-induced liver injury — once ALT or bilirubin rise"
    ]
   }
  ],
  "pearls": [
   {
    "text": "GGT is high in young infants but lowest through childhood (1–10 years in CALIPER). A value \"normal\" for an adult can be raised in a toddler (lesson 01-01; CALIPER).",
    "fragments": [
     "GGT is high in young infants",
     "lowest through childhood (1–10 years in CALIPER)",
     "can be raised in a toddler (lesson 01-01; CALIPER)"
    ],
    "k": "pitfall"
   },
   {
    "text": "Well child on carbamazepine, phenytoin or phenobarbital with GGT alone up: likely enzyme induction. No workup unless GGT keeps rising or ALT or bilirubin rise (expert opinion).",
    "fragments": [
     "Carbamazepine, phenytoin or phenobarbital, child well",
     "Likely enzyme induction — no workup (expert opinion)",
     "investigate if GGT keeps rising, or ALT or bilirubin rise"
    ],
    "k": "pearl"
   },
   {
    "text": "Obese teen with \"isolated\" GGT: check ALT against 26 (boys) or 22 (girls) — if above, it is not isolated (AASLD 2025).",
    "fragments": [
     "Obese teen with \"isolated\" GGT: check ALT against 26 (boys) or 22 (girls) — if above, it is not isolated (AASLD 2025)."
    ],
    "k": "pitfall"
   },
   {
    "text": "Every child with IBD: check GGT every 3–6 months. PSC is often found this way (van Rheenen 2025).",
    "fragments": [
     "Every child with IBD: check GGT every 3–6 months. PSC is often found this way (van Rheenen 2025)."
    ],
    "k": "pearl"
   },
   {
    "text": "In IBD, GGT < 2 × ULN makes PSC unlikely enough to skip MRCP — but a rise lasting > 1 month still needs a cause workup, and GGT checks continue (Berhane 2025; van Rheenen 2025).",
    "fragments": [
     "In IBD, GGT < 2 × ULN makes PSC unlikely enough to skip MRCP — but a rise lasting > 1 month still needs a cause workup, and GGT checks continue (Berhane 2025; van Rheenen 2025)."
    ],
    "k": "pearl"
   },
   {
    "text": "A normal ultrasound does not exclude sclerosing cholangitis. MRCP is the test (ACG 2017; van Rheenen 2025).",
    "fragments": [
     "A normal ultrasound does not exclude sclerosing cholangitis. MRCP is the test (ACG 2017; van Rheenen 2025)."
    ],
    "k": "pitfall"
   }
  ]
 },
 {
  "card": "inr_prolonged",
  "workup": [
   {
    "label": "Blood — before vitamin K",
    "items": [
     "PT/INR — repeat by clean venipuncture",
     "aPTT, fibrinogen",
     "CBC with platelets",
     "Factors V, VII, VIII",
     "PIVKA-II where available"
    ]
   },
   {
    "label": "Liver and context",
    "items": [
     "Total and direct (conjugated) bilirubin",
     "ALT, AST, GGT, albumin",
     "Glucose",
     "Ammonia if drowsy or confused",
     "Blood culture if febrile or unwell"
    ]
   },
   {
    "label": "Treat and recheck",
    "items": [
     "Vitamin K subcutaneous or IV, 1 mg (infant) to 10 mg (older teen) — not oral; confirm the infant dose with pharmacy",
     "Call hepatology today if INR > 1.5 or an infant",
     "INR the next day"
    ]
   }
  ],
  "dont_miss": [
   {
    "text": "Late vitamin K deficiency bleeding — often the first sign of biliary atresia or α1-antitrypsin deficiency in a breastfed infant",
    "fragments": [
     "Late vitamin K deficiency bleeding — often the first sign of biliary atresia or α1-antitrypsin deficiency in a breastfed infant"
    ]
   },
   {
    "text": "Acute liver failure — INR not corrected by vitamin K",
    "fragments": [
     "Acute liver failure — INR not corrected by vitamin K"
    ]
   },
   {
    "text": "Tyrosinemia type 1, galactosemia, GALD — INR out of proportion to the bilirubin in a young infant",
    "fragments": [
     "Tyrosinemia type 1, galactosemia, GALD — INR out of proportion to the bilirubin in a young infant"
    ]
   },
   {
    "text": "DIC from sepsis or shock — factors V and VIII both low",
    "fragments": [
     "DIC from sepsis or shock — factors V and VIII both low"
    ]
   },
   {
    "text": "Cystic fibrosis or malabsorption on antibiotics — deficiency, not failure",
    "fragments": [
     "Cystic fibrosis or malabsorption on antibiotics — deficiency, not failure"
    ]
   },
   {
    "text": "Thrombosis despite a high INR — portal vein thrombosis in chronic liver disease",
    "fragments": [
     "Thrombosis despite a high INR — portal vein thrombosis in chronic liver disease"
    ]
   }
  ],
  "pearls": [
   {
    "text": "Give parenteral vitamin K before you call any INR synthetic failure. Recheck the next day.",
    "fragments": [
     "Give parenteral vitamin K before you call any INR synthetic failure.",
     "Recheck again the next day"
    ],
    "k": "pearl"
   },
   {
    "text": "For a prolonged INR, give vitamin K subcutaneously or IV, not by mouth (lesson 01-03; NASPGHAN 2022).",
    "fragments": [
     "For a prolonged INR, give vitamin K subcutaneously or IV, not by mouth (lesson 01-03; NASPGHAN 2022)."
    ],
    "k": "pitfall"
   },
   {
    "text": "Factor V is the hepatocyte's readout: low factor V means failure; normal factor V with low factor VII means vitamin K.",
    "fragments": [
     "Factor V is the hepatocyte's readout: low factor V means failure; normal factor V with low factor VII means vitamin K."
    ],
    "k": "pearl"
   },
   {
    "text": "PIVKA-II stays high for days after vitamin K — it can still prove deficiency once the INR has corrected.",
    "fragments": [
     "PIVKA-II stays high for days after vitamin K — it can still prove deficiency once the INR has corrected."
    ],
    "k": "pearl"
   },
   {
    "text": "A normal INR does not mean adequate vitamin K for bone (Mouzaki 2019).",
    "fragments": [
     "A normal INR does not mean adequate vitamin K for bone (Mouzaki 2019)."
    ],
    "k": "pitfall"
   },
   {
    "text": "Plasma before a procedure treats the INR, not the patient: it rarely normalizes the number and adds volume (Youssef 2003; Rassi 2020). The INR did not predict procedural bleeding (Intagliata 2023).",
    "fragments": [
     "Plasma before a procedure treats the INR, not the patient: it rarely normalizes the number and adds volume (Youssef 2003; Rassi 2020). The INR did not predict procedural bleeding (Intagliata 2023)."
    ],
    "k": "pitfall"
   },
   {
    "text": "In cholestasis, recheck the INR before any procedure — especially during a cholangitis admission.",
    "fragments": [
     "In cholestasis, recheck the INR before any procedure — especially during a cholangitis admission."
    ],
    "k": "pearl"
   },
   {
    "text": "A high INR is not protection from clotting and not, on its own, a reason to withhold thromboprophylaxis.",
    "fragments": [
     "A high INR is not protection from clotting and not, on its own, a reason to withhold thromboprophylaxis."
    ],
    "k": "pitfall"
   },
   {
    "text": "Newborns start with about half the adult vitamin K-dependent factors. Read a neonatal INR against neonatal ranges (Andrew 1987).",
    "fragments": [
     "judge the INR against neonatal ranges",
     "vitamin K-dependent factors start near half of adult levels (Andrew 1987)"
    ],
    "k": "pearl"
   },
   {
    "text": "In biliary atresia the INR often stays normal long after the child stops growing. A normal INR is not a reason to delay transplant referral.",
    "fragments": [
     "In biliary atresia the INR often stays normal long after the child stops growing. A normal INR is not a reason to delay transplant referral."
    ],
    "k": "pitfall"
   },
   {
    "text": "A near-normal INR keeps PELD low in cholestatic disease, so the score understates risk.",
    "fragments": [
     "A near-normal INR keeps PELD low in cholestatic disease, so the score understates risk."
    ],
    "k": "pitfall"
   },
   {
    "text": "Alagille syndrome bleeds with a normal INR: 38 of 174 children (22%) had a major bleed without liver failure, with normal median platelets and prothrombin time (Lykavieris 2003).",
    "fragments": [
     "Alagille syndrome bleeds with a normal INR: 38 of 174 children (22%) had a major bleed without liver failure, with normal median platelets and prothrombin time (Lykavieris 2003)."
    ],
    "k": "pitfall"
   },
   {
    "text": "Alagille syndrome and a head injury with headache, vomiting or drowsiness: emergency head imaging and IV vitamin K, whatever the INR (expert opinion; Ayoub 2023).",
    "fragments": [
     "Alagille syndrome and a head injury with headache, vomiting or drowsiness: emergency head imaging and IV vitamin K, whatever the INR (expert opinion; Ayoub 2023)."
    ],
    "k": "pitfall"
   }
  ]
 },
 {
  "card": "unconj_bili",
  "workup": [
   {
    "label": "Bilirubin — know the method",
    "items": [
     "Total and direct (or conjugated) bilirubin — non-hemolyzed sample",
     "ALT, AST, GGT, ALP, albumin"
    ]
   },
   {
    "label": "Hemolysis",
    "items": [
     "CBC with reticulocyte count and blood film",
     "LDH, haptoglobin",
     "Direct antiglobulin test (DAT); infant: blood group of mother and infant",
     "Glucose-6-phosphate dehydrogenase (G6PD) activity"
    ]
   },
   {
    "label": "Infant",
    "items": [
     "Newborn screen result (hypothyroidism, galactosemia, tyrosinemia)",
     "Thyroid-stimulating hormone (TSH), free T4",
     "Weight trajectory and stool color — look yourself"
    ]
   },
   {
    "label": "Only if above the Gilbert range or jaundiced since infancy",
    "items": [
     "UGT1A1 sequencing — via hepatology"
    ]
   }
  ],
  "dont_miss": [
   {
    "text": "Conjugated hyperbilirubinemia hidden by a large total — read the direct value, never the ratio",
    "fragments": [
     "Conjugated hyperbilirubinemia hidden by a large total — read the direct value, never the ratio"
    ]
   },
   {
    "text": "Crigler–Najjar type I — bilirubin rises ~4 mg/dL a day from birth; kernicterus in the first weeks",
    "fragments": [
     "Crigler–Najjar type I — bilirubin rises ~4 mg/dL a day from birth; kernicterus in the first weeks"
    ]
   },
   {
    "text": "Hemolysis — G6PD deficiency, hereditary spherocytosis, immune hemolysis",
    "fragments": [
     "Hemolysis — G6PD deficiency, hereditary spherocytosis, immune hemolysis"
    ]
   },
   {
    "text": "Pigment gallstones in chronic hemolysis — right upper quadrant pain or fever",
    "fragments": [
     "Pigment gallstones in chronic hemolysis — right upper quadrant pain or fever"
    ]
   },
   {
    "text": "Congenital hypothyroidism in a jaundiced infant",
    "fragments": [
     "Congenital hypothyroidism in a jaundiced infant"
    ]
   },
   {
    "text": "Sepsis in a lethargic, jaundiced infant",
    "fragments": [
     "Sepsis in a lethargic, jaundiced infant"
    ]
   },
   {
    "text": "Acute Wilson disease — Coombs-negative hemolysis with jaundice and low ALP",
    "fragments": [
     "Acute Wilson disease — Coombs-negative hemolysis with jaundice and low ALP"
    ]
   },
   {
    "text": "Low albumin or displacing drugs (ceftriaxone, sulfonamides) — free bilirubin rises while the total looks unchanged",
    "fragments": [
     "Low albumin or displacing drugs (ceftriaxone, sulfonamides) — free bilirubin rises while the total looks unchanged"
    ]
   }
  ],
  "pearls": [
   {
    "text": "Never use the \"direct > 20% of total\" rule. In 79% of newborns with biliary atresia, direct bilirubin was ≤ 20% of the total (Harpavat 2011, lesson 01-02).",
    "fragments": [
     "Never use the \"direct > 20% of total\" rule. In 79% of newborns with biliary atresia, direct bilirubin was ≤ 20% of the total (Harpavat 2011, lesson 01-02)."
    ],
    "k": "pitfall"
   },
   {
    "text": "When comparing total bilirubin with the phototherapy or exchange thresholds, do not subtract the direct value. Direct or conjugated above 50% of the total in severe jaundice: call an expert (AAP 2022).",
    "fragments": [
     "When comparing total bilirubin with the phototherapy or exchange thresholds, do not subtract the direct value. Direct or conjugated above 50% of the total in severe jaundice: call an expert (AAP 2022)."
    ],
    "k": "pitfall"
   },
   {
    "text": "A hemolyzed sample lowers the measured direct bilirubin and can hide cholestasis. Redraw.",
    "fragments": [
     "A hemolyzed sample lowers the measured direct bilirubin and can hide cholestasis.",
     "Redraw rather than reassure"
    ],
    "k": "pitfall"
   },
   {
    "text": "Fasting, fever, exercise or illness can double a Gilbert bilirubin. Label nothing until a repeat when the child is well and fed.",
    "fragments": [
     "Fasting, fever,",
     "can double a Gilbert bilirubin",
     "Label nothing until a repeat when the child is well and fed."
    ],
    "k": "pearl"
   },
   {
    "text": "Gilbert needs no genetic test. Reassure, stop testing, and record it: UGT1A1*28/*28 calls for a lower irinotecan starting dose, and atazanavir causes visible jaundice, most in *28/*28.",
    "fragments": [
     "Gilbert needs no genetic test. Reassure, stop testing, and record it: UGT1A1*28/*28 calls for a lower irinotecan starting dose, and atazanavir causes visible jaundice, most in *28/*28."
    ],
    "k": "pearl"
   },
   {
    "text": "The standard Gilbert test counts TA repeats. It misses *6 (p.G71R), the common variant in East Asian children — ask for sequencing.",
    "fragments": [
     "The standard Gilbert test counts TA repeats. It misses *6 (p.G71R), the common variant in East Asian children — ask for sequencing."
    ],
    "k": "pitfall"
   },
   {
    "text": "G6PD deficiency alone or a Gilbert-type promoter alone did not raise neonatal jaundice; together they did: 31.6% with one variant allele and 50% with two, versus 9.7% with the normal promoter (Kaplan 1997).",
    "fragments": [
     "G6PD deficiency alone or a Gilbert-type promoter alone did not raise neonatal jaundice; together they did: 31.6% with one variant allele and 50% with two, versus 9.7% with the normal promoter (Kaplan 1997)."
    ],
    "k": "pearl"
   },
   {
    "text": "Phenobarbital lowers bilirubin by more than 30% in Crigler–Najjar type II, not in type I (lesson 01-02). Use it only under hepatology.",
    "fragments": [
     "Phenobarbital lowers bilirubin by more than 30% in Crigler–Najjar type II, not in type I (lesson 01-02). Use it only under hepatology."
    ],
    "k": "pearl"
   },
   {
    "text": "In Crigler–Najjar type I, phototherapy fails in adolescence, not infancy, as the body outgrows the light (Strauss 2020). Plan transplant early.",
    "fragments": [
     "In Crigler–Najjar type I, phototherapy fails in adolescence, not infancy, as the body outgrows the light (Strauss 2020). Plan transplant early."
    ],
    "k": "pitfall"
   }
  ]
 },
 {
  "card": "neo_jaundice",
  "workup": [
   {
    "label": "Every infant still jaundiced at 2 weeks",
    "items": [
     "Total and direct (or conjugated) bilirubin — note the method and the lab's upper limit",
     "Stool and urine color — look at a diaper yourself",
     "Weight, feeding, newborn screen result"
    ]
   },
   {
    "label": "Direct or conjugated ≥ 1.0 mg/dL, or pale stool — today",
    "items": [
     "Urinalysis, urine culture and urine reducing substances — febrile or not",
     "INR — if prolonged, parenteral vitamin K and recheck INR; ask whether vitamin K was given at birth",
     "ALT, AST, GGT, ALP, albumin, glucose, CBC",
     "Newborn screen result; TSH and free T4 (a TSH-only screen misses central hypothyroidism)",
     "Blood culture if febrile or ill",
     "Abdominal ultrasound, ideally fasting — scan non-fasting if hypoglycemic or hypopituitarism is possible; it must not delay the call to pediatric GI or hepatology"
    ]
   },
   {
    "label": "Unconjugated and prolonged",
    "items": [
     "TSH and free T4",
     "CBC with reticulocytes, blood film, DAT; blood groups of mother and infant",
     "Glucose-6-phosphate dehydrogenase (G6PD) activity if hemolysis or at-risk ancestry"
    ]
   }
  ],
  "dont_miss": [
   {
    "text": "Biliary atresia — conjugated bilirubin is high from the first days; stools may still look pigmented early",
    "fragments": [
     "Biliary atresia — conjugated bilirubin is high from the first days; stools may still look pigmented early"
    ]
   },
   {
    "text": "Sepsis or urinary tract infection in a jaundiced infant — culture the urine",
    "fragments": [
     "Sepsis or urinary tract infection in a jaundiced infant — culture the urine"
    ]
   },
   {
    "text": "Galactosemia — vomiting on milk feeds, E. coli sepsis, cataracts; the newborn screen can be late or missing",
    "fragments": [
     "Galactosemia — vomiting on milk feeds, E. coli sepsis, cataracts; the newborn screen can be late or missing"
    ]
   },
   {
    "text": "Congenital hypothyroidism — check the newborn screen, TSH and free T4",
    "fragments": [
     "Congenital hypothyroidism — check the newborn screen, TSH and free T4"
    ]
   },
   {
    "text": "Hypopituitarism — hypoglycemia, micropenis, midline defects, roving eyes",
    "fragments": [
     "Hypopituitarism — hypoglycemia, micropenis, midline defects, roving eyes"
    ]
   },
   {
    "text": "Vitamin K deficiency bleeding in a cholestatic, breastfed infant",
    "fragments": [
     "Vitamin K deficiency bleeding in a cholestatic, breastfed infant"
    ]
   },
   {
    "text": "Hemolysis behind early or fast-rising jaundice — G6PD deficiency, immune hemolysis",
    "fragments": [
     "Hemolysis behind early or fast-rising jaundice — G6PD deficiency, immune hemolysis"
    ]
   },
   {
    "text": "A raised direct value hidden by a large total, a falling total or a hemolyzed sample",
    "fragments": [
     "A raised direct value hidden by a large total, a falling total or a hemolyzed sample"
    ]
   }
  ],
  "pearls": [
   {
    "text": "\"Breastfed — recheck in two weeks.\" Breast-milk jaundice is unconjugated. Fractionate first; a thriving breastfed infant can have biliary atresia.",
    "fragments": [
     "\"Breastfed — recheck in two weeks.\" Breast-milk jaundice is unconjugated. Fractionate first; a thriving breastfed infant can have biliary atresia."
    ],
    "k": "pitfall"
   },
   {
    "text": "Never divide. A direct bilirubin of 1.4 mg/dL on a total of 12 is a ratio of 0.12 — and still cholestasis.",
    "fragments": [
     "Never divide. A direct bilirubin of 1.4 mg/dL on a total of 12 is a ratio of 0.12 — and still cholestasis."
    ],
    "k": "pitfall"
   },
   {
    "text": "A falling total can hide a rising direct value. Follow the direct or conjugated number, not the total.",
    "fragments": [
     "A falling total can hide a rising direct value. Follow the direct or conjugated number, not the total."
    ],
    "k": "pitfall"
   },
   {
    "text": "Direct runs higher than conjugated (newborn 99th centile 2.1 vs 0.5 mg/dL, Davis 2011). Repeat with the same method, and compare like with like.",
    "fragments": [
     "Direct runs higher than conjugated (newborn 99th centile 2.1 vs 0.5 mg/dL, Davis 2011). Repeat with the same method, and compare like with like."
    ],
    "k": "pearl"
   },
   {
    "text": "Lesson 02-01 calls a day-2 direct value of 1.1–1.2 mg/dL borderline, because direct runs higher than conjugated. The app still calls at ≥ 1.0 mg/dL: mean direct bilirubin was 1.4 mg/dL at 24–48 hours in atresia (Harpavat 2011), and a call costs less than a missed week.",
    "fragments": [
     "Lesson 02-01 calls a day-2 direct value of 1.1–1.2 mg/dL borderline, because direct runs higher than conjugated. The app still calls at ≥ 1.0 mg/dL: mean direct bilirubin was 1.4 mg/dL at 24–48 hours in atresia (Harpavat 2011), and a call costs less than a missed week."
    ],
    "k": "pearl"
   },
   {
    "text": "A hemolyzed sample lowers the measured direct bilirubin. Redraw rather than reassure.",
    "fragments": [
     "A hemolyzed sample lowers the measured direct bilirubin. Redraw rather than reassure."
    ],
    "k": "pitfall"
   },
   {
    "text": "A newborn direct value above the lab range is a signal, not a footnote. Repeat it within days and by the 2-week visit, and ask about the stools. A rising value needs a workup (AAP 2022).",
    "fragments": [
     "A newborn direct value above the lab range is a signal, not a footnote. Repeat it within days and by the 2-week visit, and ask about the stools. A rising value needs a workup (AAP 2022)."
    ],
    "k": "pearl"
   },
   {
    "text": "\"Stools look yellow\" from parents is not enough. Look at a diaper yourself; pallor can be intermittent and early atresia stools can be pigmented.",
    "fragments": [
     "\"Stools look yellow\" from parents is not enough. Look at a diaper yourself; pallor can be intermittent and early atresia stools can be pigmented."
    ],
    "k": "pitfall"
   },
   {
    "text": "Delta bilirubin shares albumin's half-life of about 3 weeks, so a direct value falls slowly after recovery. Judge by the conjugated value and the stool color (lesson 01-02).",
    "fragments": [
     "Delta bilirubin shares albumin's half-life of about 3 weeks, so a direct value falls slowly after recovery. Judge by the conjugated value and the stool color (lesson 01-02)."
    ],
    "k": "pearl"
   }
  ]
 }
]
"""#
}
