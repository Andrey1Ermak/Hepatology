import Foundation

/// The "First contact", "Don't miss" and "Pearls & pitfalls" sections of
/// each algorithm card as they were before they were folded into the
/// card's decision key (F-2026-12-12-1…3, D-2026-12-13-2). Frozen: never
/// edit an entry to make a test pass — the key must keep carrying it.
/// `fragments` are the phrases of a Don't-miss or pearl line that must
/// survive in the key (the whole line when it moved verbatim; its facts
/// when it was merged into a note that was already there).
enum FoldedSectionsFixture {
    /// The cards folded so far — the only ones whose key may stand in for
    /// First contact, Don't miss and Pearls in the anatomy gate.
    static var cardIds: Set<String> {
        let entries = (try? JSONSerialization.jsonObject(with: Data(json.utf8))) as? [[String: Any]] ?? []
        return Set(entries.compactMap { $0["card"] as? String })
    }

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
 }
]
"""#
}
