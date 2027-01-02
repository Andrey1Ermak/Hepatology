# HEPVISIT: тексты для копирования в Epic

Файл собирается командой `python3 epic/build.py`, руками не править. Порядок установки: [README.md](README.md).

## SmartPhrases

### HEPVISIT
The one phrase you type · версия 1 · с первоисточником не сверено  
_Перед сохранением замените [CLINIC PHONE] на телефон клиники. Коды анализов в @RESUFAST(...)@ у каждой больницы свои: проверьте на тестовом пациенте._

```text
YOUR LIVER CLINIC VISIT
Patient: @NAME@
Date: @TD@

Thank you for coming to the liver clinic today. This page sums up what we talked about. Keep it, and share it with your child's other doctors.

1. WHY YOU CAME TODAY
{HEP REASON}

2. YOUR LATEST TEST RESULTS
@RESUFAST(ALT,AST,GGT,ALKPHOS,BILITOT,BILIDIR,ALBUMIN,INR,PLT)@

What the results show: {HEP RESULTS}

What these tests mean:
{HEP TESTS}

3. OUR PLAN
{HEP PLAN}

4. MEDICINES
{HEP MEDSTATUS}

5. EVERY DAY AT HOME
- Fever or pain: acetaminophen (Tylenol) is usually the safest choice at the dose on the label for your child's weight. Never give more than the label says. Check that cold medicines do not contain it too. A baby under 3 months with a fever needs the emergency room first. If section 1 or 4 tells you to call us for fever, call before you give it.
- Ask us before you give ibuprofen (Advil, Motrin), naproxen or aspirin. Do not give them if your child has cirrhosis, a large spleen, low platelets or a liver transplant.
- Do not give herbal products, "liver cleanses" or workout supplements without asking us. Some of them harm the liver.
- Keep vaccines up to date, unless we told you to wait.

6. WHEN TO GET HELP
Call 911 or go to the emergency room now for:
- Vomiting blood, or black or bloody stools
- Confusion, or a child who is very sleepy and hard to wake
- Bleeding that does not stop
- Trouble breathing, fainting or a seizure
Call us the same day for:
- New or deeper yellow color of the eyes or skin
- Dark urine or pale stools
- Vomiting that keeps food or medicines from staying down
- Anything on the call list for your child's condition above
Liver clinic, day and night: [CLINIC PHONE]. For questions that can wait, use the patient portal.

7. YOUR NEXT VISIT
{HEP NEXT VISIT}
Blood tests: {HEP NEXT LABS}

If you would like an interpreter, or if anything here is not clear, please tell us. We are glad to go over it again.
```

### HEPMEDS
Medicine block (opens from the medicine status list) · версия 1 · с первоисточником не сверено  
_@CMED@ берёт список на момент вставки. Сначала подпишите назначения, потом вставляйте фразу._

```text

Your child's medicine list today:
@CMED@
The dose on this list and on the pharmacy label is the right one. If they do not match, call us before the next dose.

For every medicine:
- Give it at the same time each day. A phone alarm helps.
- Missed dose: give it when you remember. If it is almost time for the next dose, skip the missed one. Never give a double dose. If the medicine below has its own rule, follow that rule.
- Vomited dose: call us before you repeat it.
- Refill when 7 days are left. Do not run out.
- Tell every doctor, dentist and pharmacist what your child takes. Ask us before anything new.

ABOUT YOUR CHILD'S LIVER MEDICINES
{HEP MEDICINES}
```

### HEPLALT
High ALT and AST · версия 1 · с первоисточником не сверено

```text

What this is: ALT and AST are enzymes that live inside liver cells. When liver cells are irritated, more of them leak into the blood. AST also comes from muscle. A high number tells us something is irritating the liver. It does not mean permanent damage.
What it means for your child: Common causes are a recent virus, a medicine or supplement, and extra fat in the liver. Less often it is celiac disease, muscle disease, hepatitis, an immune problem or an inherited condition.
What we do next:
- Repeat the blood tests to see if the numbers come down on their own.
- If they stay high, look for the cause with more blood tests and an ultrasound.
- Send us a list of every medicine, vitamin, protein powder and herbal product your child takes. Do not stop a prescribed medicine before you talk with us.
Call us the same day for: yellow eyes or skin, dark urine, pale stools, or vomiting that does not stop.
```

### HEPLAST
High AST only · версия 1 · с первоисточником не сверено

```text

What this is: AST is found in the liver, but also in muscle and red blood cells. When AST is high and ALT is normal, the cause is often not the liver.
What it means for your child: Hard exercise, a sore muscle or a difficult blood draw can raise AST. Some healthy children have a harmless form of AST that stays in the blood longer. Less often, we find a muscle, thyroid or blood problem.
What we do next:
- Repeat the test together with a muscle test called CK.
- No hard exercise, sports training or weightlifting for at least 7 days before the test.
Go to the emergency room for: cola-colored urine with muscle pain or weakness, fainting, or chest pain.
```

### HEPLGGT
High GGT · версия 1 · с первоисточником не сверено

```text

What this is: GGT is an enzyme from the bile ducts, the small tubes that carry bile out of the liver.
What it means for your child: GGT can go up from some medicines, especially seizure medicines, from extra fat in the liver, or from a problem in the bile ducts. In babies, GGT is naturally higher than in older children.
What we do next:
- Repeat the test and check the other liver numbers with it.
- If it stays high, look at the bile ducts with an ultrasound and sometimes a special MRI (MRCP).
- Tell us about long-lasting diarrhea, blood in the stool, belly pain or weight loss. Bowel and bile duct problems can go together.
Call us the same day for: yellow eyes, dark urine, pale stools, or new itching. Fever with belly pain or yellow eyes: go to the emergency room.
```

### HEPLALP
High alkaline phosphatase (ALP) · версия 1 · с первоисточником не сверено

```text

What this is: ALP comes from both growing bones and the liver. Healthy children have much higher ALP than adults, most of all during growth spurts.
What it means for your child: When the other liver tests are normal, a high ALP usually comes from bone, not from the liver. In young children it can jump very high for a short time after a mild illness and then return to normal without treatment.
What we do next:
- Compare the number with the normal range for your child's age.
- Check GGT to tell liver from bone, and check vitamin D, calcium and phosphorus if needed.
- Repeat the test to make sure it comes down.
Call us the same day for: bone pain at night, a limp, bone swelling, fever with bone pain, or yellow eyes.
```

### HEPLBIL
High bilirubin, indirect type · версия 1 · с первоисточником не сверено

```text

What this is: Bilirubin is a yellow substance made when old red blood cells break down. Indirect bilirubin is the kind the liver has not processed yet.
What it means for your child: In older children and teens the most common reason is Gilbert syndrome, a harmless inherited trait. The other main reason is red blood cells breaking down faster than usual.
What we do next:
- Check that the other liver tests are normal.
- Check the blood count to make sure red blood cells are healthy.
- If all of this is normal, your child needs no treatment.
Call us the same day for: dark urine, pale stools, looking very pale, being unusually tired, or jaundice that gets deeper. A baby who is very sleepy or feeds poorly: go to the emergency room.
```

### HEPLINF
Jaundice in a baby with high direct bilirubin · версия 2 · сверено 2027-01-01: Fawaz 2017 NASPGHAN/ESPGHAN (Rec 3, 5; expedited BA work-up; galactosemia in tier 1), AAP 2025 BA primary care (stool colour, pictures), Mouzaki 2019 NASPGHAN (vitamin K), AAP 2021 febrile infant — v2 after review

```text

What this is: Direct bilirubin builds up when bile does not flow out of the liver well. This is called cholestasis. It is never normal and always needs an answer.
What it means for your baby: There are many causes. The most urgent one is biliary atresia, a blockage of the bile ducts that needs surgery. Surgery works best when it is done early, so we need the answer in days, not weeks.
What we do next:
- Blood tests, an ultrasound and other tests, done as close together as possible. Please keep every appointment, even if your baby looks well.
- Look at the color of every stool. Take a photo of any stool that is white, clay, cream or pale yellow and send it to us.
- Give vitamins exactly as prescribed. Vitamin K protects your baby from bleeding.
- Keep feeding as usual unless we tell you to change milk or formula.
Call us right away, day or night, for: pale stools. Go to the emergency room for: bleeding or easy bruising, vomiting that does not stop, poor feeding, a very sleepy baby, or fever of 100.4 F (38 C) or higher.
```

### HEPLINR
Slow blood clotting (high INR) · версия 1 · с первоисточником не сверено

```text

What this is: INR shows how long blood takes to clot. The liver makes clotting factors and needs vitamin K to do it.
What it means for your child: The two main reasons are low vitamin K and a liver that is not making enough clotting factors. We need to know which one it is.
What we do next:
- Give vitamin K if we prescribed it, then repeat the test on the exact day we gave you.
- No contact sports, and no ibuprofen, naproxen or aspirin until we say it is safe.
Go to the emergency room for: bleeding that does not stop, black or bloody stools, vomiting blood, a head injury, or a child who is confused or very sleepy.
```

### HEPFFAT
Fatty liver seen on ultrasound · версия 1 · с первоисточником не сверено

```text

What this is: The ultrasound showed extra fat in the liver. An ultrasound can suggest fat but cannot tell why it is there or whether the liver is inflamed.
What it means for your child: The most common reason is the way the body handles sugar and fat. In some children, especially young children or those without extra weight, we look for other causes.
What we do next:
- Blood tests for the liver, blood sugar and cholesterol, and tests for other liver diseases.
- Start with one change at home: water or plain milk in place of soda, juice and sports drinks.
Call us the same day for: yellow eyes, dark urine, or strong belly pain.
```

### HEPFMAS
Spot or lump in the liver · версия 1 · с первоисточником не сверено

```text

What this is: The scan showed an area in the liver that looks different from the rest.
What it means for your child: Many liver spots in children are not cancer. Some do need treatment, so we need to find out exactly what this one is.
What we do next:
- A detailed scan, usually MRI, and blood tests that include a marker called AFP.
- A team of liver doctors, radiologists and surgeons will review the pictures together. Some children need a small sample (biopsy).
- No contact sports until we tell you it is safe.
Go to the emergency room for: sudden strong belly pain, a belly injury, fainting, or looking very pale.
```

### HEPFSPL
Large spleen or low platelets · версия 1 · с первоисточником не сверено

```text

What this is: The spleen sits on the left side under the ribs. It can grow when blood has trouble passing through the liver, and also after infections or with blood conditions. A large spleen can trap platelets, the cells that help stop bleeding.
What it means for your child: We need to learn whether the cause is in the liver, the blood vessels or the blood.
What we do next:
- Ultrasound that shows blood flow (Doppler), and blood tests.
- No contact sports or rough play. A large spleen can be injured by a hit to the belly.
- No ibuprofen, naproxen or aspirin.
Go to the emergency room for: vomiting blood, black or bloody stools, a hit to the belly, strong belly pain, or fainting.
```

### HEPFGAL
Gallstones or sludge · версия 1 · с первоисточником не сверено

```text

What this is: The gallbladder stores bile. Sludge is thick bile. Gallstones are small hard pieces that form in it.
What it means for your child: Many stones cause no problems. A stone that moves can block a duct and cause pain, infection or inflammation of the pancreas.
What we do next:
- Look for a reason, such as a red blood cell condition, some medicines or fast weight change.
- Decide together whether to watch or to see a surgeon.
- Regular meals. Do not skip meals.
Go to the emergency room for: strong pain on the right side or in the middle of the upper belly, fever with belly pain, yellow eyes, or vomiting that does not stop.
```

### HEPFCYS
Wide bile ducts or a bile duct cyst · версия 1 · с первоисточником не сверено

```text

What this is: The scan showed that the tubes that carry bile are wider than usual.
What it means for your child: The cause may be a stone, a narrowing, or a bile duct cyst that a child is born with. Cysts usually need surgery because they can cause infection and, over many years, cancer.
What we do next:
- A special MRI of the bile ducts (MRCP) and blood tests.
- A visit with a surgeon if a cyst or blockage is confirmed.
Go to the emergency room for: fever with belly pain, yellow eyes, pale stools, or vomiting that does not stop.
```

### HEPSWIL
Possible Wilson disease · версия 2 · с первоисточником не сверено

```text

What this is: Wilson disease is an inherited condition in which the liver cannot clear extra copper. Copper builds up in the liver and later in the brain. It is treatable, and early treatment prevents damage.
What it means for your child: Some results fit Wilson disease, but it is not confirmed yet.
What we do next:
- Blood tests for copper, a 24-hour urine collection, an eye exam and a genetic test. Some children need a liver biopsy.
- For the urine test, collect every drop for 24 hours in the special container from the lab. A missed sample changes the result. Finish the collection before the first dose of any Wilson medicine.
- Do not start zinc or copper supplements on your own.
Go to the emergency room for: yellow eyes with pale skin or dark urine, confusion, or unusual sleepiness. Call us the same day for: new shaking, slurred speech, or a sudden change in behavior or handwriting.
```

### HEPSAIH
Possible autoimmune hepatitis · версия 1 · с первоисточником не сверено

```text

What this is: In autoimmune hepatitis the body's defense system attacks the liver by mistake. It is not contagious, and nothing you did caused it. Treatment works well for most children.
What it means for your child: The blood tests suggest this condition. We need to confirm it before we start treatment.
What we do next:
- Blood tests for antibodies and IgG, and tests to rule out viruses and Wilson disease.
- A liver biopsy, which is the best way to confirm the diagnosis.
- Often an MRI of the bile ducts, because they can be inflamed too.
- A vaccine check now, because some vaccines cannot be given once treatment starts.
Call us the same day for: yellow eyes, dark urine or a swollen belly. Go to the emergency room for: confusion, unusual sleepiness, or bleeding.
```

### HEPSPSC
Possible sclerosing cholangitis · версия 1 · с первоисточником не сверено

```text

What this is: Sclerosing cholangitis is inflammation and scarring of the bile ducts. It often goes together with inflammatory bowel disease, even when the bowel causes no symptoms.
What it means for your child: Some results point to the bile ducts. We need pictures to be sure.
What we do next:
- A special MRI of the bile ducts (MRCP). It uses no radiation.
- Blood tests for antibodies, and a stool test (calprotectin) for bowel inflammation.
- Sometimes a liver biopsy or a colonoscopy.
Call us the same day for: new itching, yellow eyes or bloody diarrhea. Go to the emergency room for: fever with belly pain or yellow eyes.
```

### HEPSMAS
Possible fatty liver disease (MASLD) · версия 1 · с первоисточником не сверено

```text

What this is: MASLD means extra fat in the liver linked to the way the body handles sugar and fat. It is common in children and teens. It usually causes no symptoms, and it can get better.
What it means for your child: The liver tests and health history fit MASLD. We confirm it only after we rule out other liver diseases.
What we do next:
- Blood tests for other liver diseases, blood sugar and cholesterol.
- An ultrasound or MRI of the liver. A few children need a biopsy.
- Begin healthy changes now, for the whole family: no sugary drinks, more vegetables, daily activity your child enjoys, and good sleep.
Call us the same day for: yellow eyes, dark urine, or strong belly pain.
```

### HEPSA1A
Possible alpha-1 antitrypsin deficiency · версия 1 · с первоисточником не сверено

```text

What this is: Alpha-1 antitrypsin is a protein made in the liver that protects the lungs. In this inherited condition the protein gets stuck in the liver and too little reaches the lungs.
What it means for your child: A low level or the health history suggests this condition. The blood level alone is not enough, so we test the gene or the protein type.
What we do next:
- A blood test for the gene or protein type.
- If it is positive, we will talk about testing brothers, sisters and parents.
- Keep your home and car free of smoke and vaping.
Call us the same day for: yellow eyes, pale stools, easy bruising, or a swollen belly.
```

### HEPSGEN
Possible inherited bile flow problem · версия 1 · с первоисточником не сверено

```text

What this is: Some children are born with a gene change that slows the flow of bile out of the liver. Examples are Alagille syndrome and PFIC. The main signs are jaundice, itching and slow growth.
What it means for your child: The tests fit this group of conditions. A genetic test helps us find the exact one and choose the right treatment.
What we do next:
- A genetic test from blood or saliva. Results can take several weeks. Sometimes the result is unclear, and we will explain it.
- Often an ultrasound, a heart exam, an eye exam and a spine X-ray.
- Vitamins and extra calories if your child is not absorbing fat well.
Call us the same day for: pale stools, deeper jaundice, itching that stops sleep, or poor weight gain. Go to the emergency room for: bleeding.
```

### HEPSBA
Possible biliary atresia · версия 1 · сверено 2027-01-01: Fawaz 2017 NASPGHAN/ESPGHAN (Rec 9, 10: biopsy, intraoperative cholangiogram; expedite, esp. > 6 wk), Japan 2026 BA guideline (CQ 7: Kasai as early as possible), AAP 2025 BA primary care

```text

What this is: Biliary atresia is a blockage of the bile ducts outside the liver in young babies. Bile cannot reach the bowel, so stools become pale and the liver becomes scarred.
What it means for your baby: It is not confirmed yet, but it must be ruled out quickly. The operation, called the Kasai procedure, works best when it is done as early as possible.
What we do next:
- Ultrasound, blood tests, and often a liver biopsy or an X-ray of the bile ducts during surgery.
- A visit with our surgeons within days. Please do not travel or move appointments without calling us.
- Check the color of every stool and send us photos.
- Give vitamin K and other vitamins exactly as prescribed.
Go to the emergency room for: bleeding or bruising, fever of 100.4 F (38 C) or higher, poor feeding, or a very sleepy baby.
```

### HEPSDIL
Possible liver injury from a medicine or supplement · версия 1 · с первоисточником не сверено

```text

What this is: Some medicines, herbs, vitamins and workout products can irritate the liver, even at a normal dose. It is usually an unexpected reaction, not something you did wrong.
What it means for your child: The timing suggests that a medicine or supplement may be the cause. We also check for other causes.
What we do next:
- Stop only the medicine we named today. Do not take it again unless we say it is safe.
- Bring or photograph every bottle, including herbal products, teas and protein powders.
- Repeat blood tests until the liver is back to normal.
Go to the emergency room for: confusion, bleeding, fever with a spreading rash, or swelling of the face. Call us the same day for: yellow eyes, dark urine or severe itching. If your child took too much acetaminophen (Tylenol), or you are not sure, call Poison Help at 1-800-222-1222 right away, even if your child looks well.
```

### HEPSVIR
Possible viral hepatitis · версия 1 · с первоисточником не сверено

```text

What this is: Viral hepatitis is liver inflammation caused by a virus. Hepatitis A usually goes away by itself. Hepatitis B and C can stay in the body for years. Common viruses such as EBV (mono) can also irritate the liver for a short time.
What it means for your child: We are testing to learn which virus it is, or whether there is another cause.
What we do next:
- Blood tests for the viruses. Some need a second test to confirm.
- Wash hands well after the bathroom and before meals.
- Do not share toothbrushes, razors or nail clippers. Hugging, playing and eating together are safe for hepatitis B and C.
- Tell us who lives at home. Some family members may need a test or a vaccine.
Go to the emergency room for: confusion, unusual sleepiness, bleeding, or vomiting with no urine for 8 hours. Call us the same day for: yellow eyes or dark urine.
```

### HEPSMET
Possible metabolic or storage condition · версия 1 · с первоисточником не сверено

```text

What this is: Some children are born with a missing or weak enzyme. The body then cannot use sugar, fat or protein in the usual way, or stores too much of a substance in the liver.
What it means for your child: A large liver, low blood sugar or other findings make us look for one of these conditions. Many can be treated with diet or medicine.
What we do next:
- Special blood and urine tests, and often a genetic test. Follow the feeding or fasting instructions exactly.
- Do not let your child go without food longer than we discussed.
- A visit with the genetics or metabolic team if needed.
Go to the emergency room for: a very sleepy or confused child, a seizure, vomiting with refusal to eat, or signs of low blood sugar such as sweating, shaking or being pale. Tell the staff we are looking for a metabolic condition.
```

### HEPDAIH
Autoimmune hepatitis · версия 1 · с первоисточником не сверено

```text

What this is: The body's defense system attacks the liver by mistake. Medicines calm it down. It is not contagious.
Our goal: Normal ALT, AST and IgG with the lowest dose of medicine that keeps the liver quiet.
What to know:
- Most children need treatment for years. Feeling well does not mean the medicine can stop.
- Stopping on your own can cause a flare that is severe. Any change in dose comes from us.
- School, sports and friends are encouraged.
- Get the flu vaccine and other inactivated vaccines on time. Ask us before any live vaccine (MMR, chickenpox, nasal flu).
What we check: liver tests, IgG and blood counts at every visit. Children on steroids also have growth, blood pressure, eyes and bones checked.
Call us the same day for: fever of 100.4 F (38 C) or higher, yellow eyes, dark urine, missed doses, vomiting medicines, or contact with chickenpox or measles.
```

### HEPDPSC
Primary sclerosing cholangitis (PSC) · версия 1 · с первоисточником не сверено

```text

What this is: Long-lasting inflammation and scarring of the bile ducts. It moves at a different speed in every child. It often comes with inflammatory bowel disease.
Our goal: Keep bile flowing, treat itching, find problems early and support growth.
What to know:
- No medicine is proven to stop PSC. We choose treatment based on your child's tests and symptoms, and review it regularly.
- Your child needs bowel checks, including colonoscopy when we advise it, even without bowel symptoms.
- School and sports are fine unless your child has a large spleen.
What we check: liver tests with GGT, MRI of the bile ducts when needed, vitamin levels and growth.
Call us the same day for: new itching, yellow eyes, dark urine or bloody diarrhea. Go to the emergency room for: fever with belly pain, chills or yellow eyes. This can be an infection of the bile ducts.
```

### HEPDWIL
Wilson disease · версия 5 · с первоисточником не сверено

```text

What this is: An inherited condition in which copper builds up in the liver and brain. With treatment every day, most children live a full and healthy life.
Our goal: Remove extra copper and keep it from coming back, for life.
What to know:
- Never stop the medicine, even when your child feels well. Stopping can cause sudden liver failure.
- Food changes alone cannot treat Wilson disease. The medicine does the work. Avoid shellfish and liver until we tell you the copper is under control. Ask us before you cut out other foods.
- Do not use copper pots or vitamins that contain copper. If you have well water or copper pipes, ask us about testing the water.
- Every brother and sister needs a test, at any age, even if healthy. Each one has a 1 in 4 chance of having it. Parents need a check too. Later, your child's own children will need one.
- If your teen becomes pregnant or plans to, keep giving the medicine and call us. Stopping is the bigger danger for mother and baby. The dose may change later in pregnancy.
- Ask us before any new medicine, including medicine for nausea or for mood, and tell us before any surgery.
What we check: liver tests, blood count, and copper in a 24-hour urine collection. Use only the container from the lab. Collect it on a day when every dose was taken that day and the day before. If a dose was missed, still collect and tell us. Do not give extra doses to make up for it. Stop the medicine before a test only if we tell you to, and only for the days we name. Tell us about any missed doses. Most families miss some, and knowing helps us read the test.
Go to the emergency room for: yellow eyes with pale skin or dark urine, confusion, or bleeding. Call us the same day for: missed medicine, a refill problem, shaking, slurred speech, mood changes, rash or fever.
```

### HEPDMAS
Fatty liver disease (MASLD) · версия 1 · с первоисточником не сверено

```text

What this is: Extra fat in the liver linked to the way the body handles sugar and fat. It can cause inflammation and scarring, and it can improve.
Our goal: A healthier liver through steady habits, not a perfect diet.
What to know:
- The strongest first step is to stop sugary drinks: soda, juice, sports drinks and sweet tea.
- Eat together, add vegetables, and choose fewer fast foods and packaged snacks. No crash diets, cleanses or "liver detox" products.
- Aim for about 1 hour a day of movement your child enjoys, less screen time, and regular sleep.
- Changes work best when the whole family makes them. Please avoid comments about weight or body shape.
- Teens: no alcohol, smoking or vaping. They harm the liver faster when it already has fat.
What we check: ALT, blood sugar, cholesterol and blood pressure, and sometimes a scan of liver stiffness.
Call us the same day for: yellow eyes, dark urine, or strong belly pain. Being very thirsty and urinating a lot also needs a same-day call. Tell us if you are worried about skipped meals or fear of eating.
```

### HEPDA1A
Alpha-1 antitrypsin deficiency · версия 1 · с первоисточником не сверено

```text

What this is: An inherited condition. A protein made in the liver gets stuck there and too little reaches the lungs. Many children stay well. Some develop liver disease, so we follow all of them.
Our goal: Find liver changes early and protect the lungs for the future.
What to know:
- No smoking, vaping or secondhand smoke, ever. This is the most important way to protect the lungs.
- There is no medicine yet that treats the liver part in children.
- Vaccines on time, including hepatitis A, hepatitis B and flu.
- Brothers and sisters should be tested. Parents may choose testing too.
- A lung doctor visit is advised at about age 18, or earlier for asthma or breathing problems.
What we check: liver tests, blood count, spleen size and growth, usually once a year or more often.
Call us the same day for: yellow eyes, a swollen belly or easy bruising. Go to the emergency room for: vomiting blood or black stools.
```

### HEPDALG
Alagille syndrome · версия 1 · с первоисточником не сверено

```text

What this is: A genetic condition with too few small bile ducts in the liver. It can also affect the heart, kidneys, eyes, spine and blood vessels.
Our goal: Control itching, support growth, and keep the liver, heart and blood vessels safe.
What to know:
- Itching is real and can be severe. Tell us if it disturbs sleep. We have medicines for it.
- Keep nails short, use fragrance-free moisturizer, and give lukewarm baths.
- Your child needs extra calories and vitamins A, D, E and K.
- Ask us before contact sports, especially with a large spleen.
What we check: liver tests, vitamin levels, INR, growth, kidneys and heart. We may scan the blood vessels of the brain.
Go to the emergency room for: any significant head injury, sudden severe headache, weakness on one side, a seizure, or bleeding. Call us the same day for: worse itching, deeper jaundice, or poor feeding.
```

### HEPDPFI
PFIC (inherited bile flow disease) · версия 1 · с первоисточником не сверено

```text

What this is: PFIC means progressive familial intrahepatic cholestasis. A gene change stops bile from leaving liver cells normally. Bile acids build up and cause itching and liver scarring.
Our goal: Lower bile acids, stop the itching, support growth and protect the liver.
What to know:
- Treatment depends on the type. It may include medicines, surgery to redirect bile, or a transplant.
- Your child needs vitamins A, D, E and K, and often a special formula or extra calories.
- Keep nails short, moisturize the skin, and tell us if itching disturbs sleep.
What we check: liver tests, bile acids, INR, vitamin levels, growth, and liver scans.
Call us the same day for: worse itching, deeper jaundice, long-lasting diarrhea, or poor weight gain. Go to the emergency room for: bleeding, vomiting blood, or black stools.
```

### HEPDBA
Biliary atresia after the Kasai procedure · версия 2 · сверено 2026-12-30: kasai_fever and chol_0_3m cards; BARD Delphi 2022; AASLD/AST/NASPGHAN 2026; Japan BA guideline 2026

```text

What this is: The Kasai procedure connects the bowel to the liver so bile can drain. It does not cure biliary atresia, so your child needs regular follow-up for life.
Our goal: Good bile flow, good growth, and quick treatment of any infection.
What to know:
- The most common serious problem is cholangitis, an infection of the bile ducts. It needs antibiotics through a vein.
- Look at stool color every day. Yellow, green or brown is good. White, clay or cream is not.
- Give vitamins and antibiotics exactly as prescribed. Use the high-calorie formula we recommend.
- Many children need a liver transplant at some point. We will talk about it early, so you have time to prepare.
What we check: bilirubin, liver tests, INR, vitamin levels, growth, and spleen size.
Call us right away, day or night, and come in the same day for: fever of 100.4 F (38 C) or higher (even if your child takes a daily antibiotic), paler stools, deeper jaundice, or a very fussy child who will not feed. Do not wait for the next morning. Go to the emergency room for: vomiting blood, black stools, or a very sleepy child.
```

### HEPDHBV
Hepatitis B · версия 1 · с первоисточником не сверено

```text

What this is: A virus that can stay in the liver for many years. Most children feel well. Over time it can cause scarring or liver cancer, so regular checks matter.
Our goal: Know when the virus becomes active, treat at the right time, and protect the family.
What to know:
- Many children need no medicine now, only checks. This can change, so do not skip visits.
- It does not spread by hugging, kissing on the cheek, sharing food, coughing or playing. Your child can go to school and play sports.
- It spreads through blood and sex. Do not share toothbrushes, razors or nail clippers. Cover cuts, and clean blood with bleach solution.
- Everyone at home should be tested and vaccinated.
- Tell every doctor about hepatitis B before your child takes steroids, chemotherapy or medicines that weaken the immune system.
What we check: liver tests and virus level, usually every 6 to 12 months, and an ultrasound when needed.
Call us the same day for: yellow eyes, dark urine, or missed doses of hepatitis B medicine. Never stop that medicine on your own.
```

### HEPDHCV
Hepatitis C · версия 1 · с первоисточником не сверено

```text

What this is: A virus that can stay in the liver and slowly cause scarring. It can be cured.
Our goal: Cure. Pills or pellets taken for about 2 to 3 months cure more than 95 out of 100 children.
What to know:
- Treatment can start from age 3. Some babies clear the virus on their own before that.
- It does not spread by hugging, sharing food or playing. Your child can go to school and play sports.
- It spreads through blood. Do not share toothbrushes, razors or nail clippers.
- Being cured does not protect from catching it again.
- The mother, brothers and sisters should be tested.
What we check: virus level before treatment and about 12 weeks after the last dose. That last test shows whether your child is cured.
Call us the same day for: yellow eyes, dark urine, missed doses, or before any new medicine during treatment.
```

### HEPDGIL
Gilbert syndrome · версия 1 · с первоисточником не сверено

```text

What this is: A common, harmless inherited trait. The liver processes bilirubin a little slower, so the eyes can look slightly yellow at times.
Our goal: Reassurance. This is not a liver disease and does not damage the liver.
What to know:
- Yellow eyes can show up with fasting, illness, hard exercise, poor sleep, stress or a period. They fade on their own.
- No medicine, special diet or limits on sports. Regular meals and fluids help.
- Tell doctors about it before certain medicines, such as some cancer and HIV medicines.
What we check: nothing on a regular basis once the diagnosis is clear.
Call your doctor for: dark urine, pale stools, itching, looking very pale, or jaundice that is deep or does not fade. These are not part of Gilbert syndrome.
```

### HEPDCIR
Portal hypertension or cirrhosis · версия 1 · с первоисточником не сверено

```text

What this is: Cirrhosis is scarring of the liver. Portal hypertension is high pressure in the veins that go to the liver. It can happen with or without cirrhosis. It can enlarge the spleen and cause swollen veins in the food pipe that may bleed.
Our goal: Prevent bleeding and infection, keep good nutrition, and plan ahead.
What to know:
- No ibuprofen, naproxen or aspirin. They can cause bleeding.
- No contact sports if the spleen is large. Ask us which activities are safe.
- No raw shellfish. No alcohol for teens.
- Do not add salt if your child has fluid in the belly. Do not limit protein unless we tell you.
- Vaccines on time, including flu, pneumonia, hepatitis A and hepatitis B.
What we check: blood tests, ultrasound, and sometimes endoscopy to look at the veins.
Go to the emergency room or call 911 for: vomiting blood, black or bloody stools, fainting, confusion, unusual sleepiness, new trouble breathing, or fever with belly pain. Call us the same day for: a swelling belly or deeper jaundice.
```

### HEPDDIL
Liver injury from a medicine, recovering · версия 1 · с первоисточником не сверено  
_Впишите название препарата вместо *** и внесите его в аллергии._

```text

What this is: A medicine or supplement irritated the liver. Once it is stopped, most children recover fully over weeks to months.
Our goal: Watch until the liver tests are back to normal and make sure it never happens again.
What to know:
- Never take this medicine or supplement again: ***. A second time can be much worse.
- We add it to the allergy list. Tell every doctor, dentist and pharmacist.
- Ask us before any new medicine, herbal product or workout supplement until the liver has healed.
What we check: liver tests until they are normal. If they stay high for months, we look for another cause.
Go to the emergency room for: confusion, bleeding, or fever with a rash. Call us the same day for: yellow eyes that return, dark urine, or itching.
```

### HEPDIFA
Liver disease linked to IV nutrition (IFALD) · версия 1 · с первоисточником не сверено

```text

What this is: Children who need nutrition through a vein for a long time can develop liver irritation and poor bile flow.
Our goal: Protect the liver while your child grows, and move toward feeding through the stomach whenever possible.
What to know:
- Every bit of tube or mouth feeding helps the liver. Follow the feeding plan closely.
- Run the IV nutrition at the exact rate and hours we ordered. Do not change it on your own.
- Preventing line infections protects the liver. Clean hands and a clean technique every time.
What we check: bilirubin, liver tests, blood sugar, vitamins, minerals and growth.
Go to the emergency room right away for: fever of 100.4 F (38 C) or higher, chills, or a broken or leaking line. Tell the staff your child has a central line. Also go for vomiting blood, black stools or a very sleepy child. Call us the same day for: deeper jaundice.
```

### HEPTXOK
Routine visit after liver transplant · версия 1 · с первоисточником не сверено

```text

What this is: A check to keep the new liver healthy and to balance the medicines that prevent rejection.
Our goal: Steady medicine levels, normal liver tests, and a normal childhood.
What to know:
- Give the anti-rejection medicine at the same times every day. Missed doses are a leading cause of rejection.
- On lab days, do not give the morning anti-rejection dose until the blood is drawn. Bring it with you.
- Ask us before any new medicine, including antibiotics, antifungals and herbal products.
- No live vaccines (MMR, chickenpox, nasal flu) unless our team has cleared it. Family members should stay up to date.
- Use sunscreen and see a dentist regularly. Avoid raw meat, raw fish and unpasteurized milk.
What we check: liver tests, medicine level, kidneys, blood count, EBV and CMV viruses, blood pressure and growth.
Call us right away, day or night, for: fever of 100.4 F (38 C) or higher, vomiting or diarrhea that keeps medicine from staying in, missed doses, yellow eyes, dark urine, pale stools, belly pain, swollen glands, or contact with chickenpox or measles.
```

### HEPTXHI
High liver tests after liver transplant · версия 1 · с первоисточником не сверено

```text

What this is: The liver tests are higher than expected for your child's new liver. This is common and has several causes.
What it means for your child: The main causes are rejection, an infection, a narrow bile duct, or a problem with blood flow. We need to find out quickly, because most causes can be treated.
What we do next:
- Repeat blood tests, a medicine level and virus tests.
- An ultrasound of the liver's blood vessels and bile ducts. Some children need a liver biopsy.
- Give all medicines exactly as listed. Tell us honestly about missed doses. We are here to help, not to blame.
Call us right away, day or night, for: fever of 100.4 F (38 C) or higher, yellow eyes, dark urine, pale stools, belly pain, or vomiting medicines. Go to the emergency room for: a very sleepy child, bleeding, or strong belly pain.
```

### HEPRURS
Ursodiol (Actigall, Urso) · версия 2 · сверено 2027-01-02: FDA labels: URSO 250/URSO Forte (Allergan 1/2023), ursodiol capsules (2023); cholestyramine label, 2023

```text

What it does: Helps bile flow and protects the bile ducts.
How to give it: With food. Shake the liquid well.
Keep apart from: Cholestyramine and antacids with aluminum. Give ursodiol at least 1 hour before or 4 to 6 hours after them.
Watch for: Loose stools, mild stomach upset.
Tests: Liver tests.
Call us for: Diarrhea that lasts, vomiting, or worse itching.
Call us the same day for: Strong belly pain or a swollen belly.
```

### HEPRPRE
Prednisone or prednisolone (steroid) · версия 2 · сверено 2026-12-28: DailyMed prednisolone sodium phosphate oral solution label (BioComp Pharma), rev. 12/2026; morning dosing with food — common practice

```text

What it does: Calms the immune system quickly.
How to give it: In the morning with food. The dose goes down step by step. Follow the schedule exactly.
Do not: Never stop suddenly. The body needs time to make its own steroid again, and stopping can be dangerous. No live vaccines while on a high dose. Ask us before giving ibuprofen, naproxen or aspirin.
Watch for: Hunger, mood changes, poor sleep, a rounder face, acne. High blood sugar, high blood pressure and slower growth are possible.
Tests: Blood sugar, blood pressure, growth. Eyes and bones with long use.
Call us right away for: Fever.
Call us the same day for: Vomiting or a missed dose, contact with chickenpox or measles, great thirst with a lot of urine, severe mood change, blurry vision, black stools. If your child cannot keep the medicine down and is weak or very sleepy, go to the emergency room and say your child takes steroids. Tell the staff before any surgery.
```

### HEPRBUD
Budesonide capsules (steroid that acts mostly in the liver and bowel) · версия 2 · сверено 2026-12-29: Entocort EC prescribing information, FDA 2020; AIH schedule Manns 2010  
_Не выбирать при циррозе или портосистемных шунтах._

```text

What it does: Calms liver inflammation with fewer whole-body effects than prednisone.
How to give it: At the times on the label, usually starting in the morning. Swallow whole. Do not crush or chew. Ask us first if your child cannot swallow capsules.
Do not: No grapefruit or grapefruit juice. Do not stop suddenly.
Keep apart from: Some antifungal medicines and antibiotics raise the level. Ask before starting any new medicine.
Watch for: Headache, acne, mood changes, a rounder face.
Tests: Liver tests, growth, blood pressure.
Call us the same day for: Fever, vomiting doses, or contact with chickenpox or measles.
```

### HEPRAZA
Azathioprine (Imuran) · версия 2 · сверено 2026-12-27: Imuran (azathioprine) USPI, rev. 09/2026 (DailyMed); live vaccines — IDSA 2013 (Rubin, CID 2014)

```text

What it does: Keeps the immune system calm for the long term, so your child needs less steroid. It takes weeks to months to work fully.
How to give it: Once a day with food, at the same time. Do not crush tablets. Wash your hands after handling.
Do not: No live vaccines unless we clear it. Never take febuxostat with it. Do not start allopurinol unless our team has first lowered the azathioprine dose. These mixes can be dangerous.
Watch for: Nausea in the first weeks. Use sunscreen every day.
Tests: A blood test (TPMT and NUDT15) shows how the body handles this medicine. Blood counts and liver tests are done often at first, then on a regular schedule we set. Please do not skip them.
Good to know: Long use slightly raises the risk of some cancers, including lymphoma and skin cancer. It also makes infections more likely. We use it because uncontrolled liver disease is the greater risk.
Call us the same day for: Fever, strong belly pain with vomiting, bad vomiting or diarrhea with fever or aches in the first weeks, easy bruising, mouth sores, rash, yellow eyes, or swollen glands. Hold the next dose until you speak with us.
```

### HEPRMMF
Mycophenolate (CellCept, Myfortic) · версия 2 · сверено 2026-12-28: DailyMed CellCept (Genentech) label, rev. 07/2026: sections 2, 5.1, 5.9, 7.1–7.2, 8.3  
_Для пациенток детородного потенциала: Mycophenolate REMS, тест на беременность, контрацепция._

```text

What it does: Calms the immune system to protect the liver.
How to give it: Two times a day, about 12 hours apart, best on an empty stomach. If it upsets the stomach, ask us about giving it with food. Do not crush tablets or open capsules. CellCept and Myfortic are not the same. Do not switch between them.
Keep apart from: Antacids with magnesium or aluminum: give them at least 2 hours after this medicine. Stomach acid medicines (like omeprazole) and cholestyramine can make it work less well, so tell us if your child takes them.
Do not: No live vaccines. This medicine can cause miscarriage and serious birth defects. Teens who could become pregnant need pregnancy tests and reliable birth control, during treatment and for 6 weeks after stopping. It can make birth control pills work less well. Teen boys who have sex need birth control too, during treatment and for 3 months after stopping.
Watch for: Diarrhea, stomach pain, nausea. Use sunscreen. Long use raises the risk of infections, lymphoma and skin cancer.
Tests: Blood counts often at first, then regularly.
Call us the same day for: Fever, diarrhea that lasts, bloody or black stools, bruising, or possible pregnancy.
```

### HEPRTAC
Tacrolimus (Prograf and others) · версия 4 · сверено 2026-12-31: Prograf (tacrolimus) prescribing information, Astellas, 2023; MedlinePlus Tacrolimus, 2024

```text

What it does: Prevents rejection or controls immune liver disease.
How to give it: Every 12 hours at the same times. Always the same way, either always with food or always without. Do not open or crush capsules. If a liquid is made by the pharmacy, shake it well. If you mix granules, mix a fresh dose each time and give it right away. If medicine gets on the skin, wash it off with soap and water.
On lab days: Do not give the morning dose until the blood is drawn. Bring it with you and give it right after.
Do not: No grapefruit or grapefruit juice. No St. John's wort. Do not let the pharmacy change the brand or form without calling us. No live vaccines. Ask us before giving ibuprofen or naproxen.
Keep apart from: Many medicines change the level, such as some antibiotics (erythromycin, clarithromycin), antifungals and seizure medicines. Call us before starting or stopping any medicine.
Missed dose: Give it when you remember, unless it is almost time for the next one. Never double. Call us the same day.
Watch for: Shaky hands, headache, high blood pressure, high blood sugar. It can affect the kidneys. Long use raises the risk of infections, lymphoma and skin cancer. Use sunscreen every day.
Good to know: This medicine can harm an unborn baby. Teens who could get pregnant need reliable birth control. Tell us right away if your teen may be pregnant.
Tests: Tacrolimus level, kidneys, potassium, magnesium, blood sugar.
Call us the same day for: Fever, vomiting or diarrhea, strong shaking, severe headache, less urine. Go to the emergency room for: A seizure or confusion.
```

### HEPRSIR
Sirolimus (Rapamune) · версия 2 · сверено 2026-12-29: Rapamune prescribing information, Pfizer 2024 (kidney line: literature, not label)

```text

What it does: Prevents rejection and may be easier on the kidneys.
How to give it: Once a day at the same time, always the same way, with food or without. Do not crush tablets. If your child takes the liquid, mix it only in water or orange juice, never grapefruit juice, and give it right away.
On lab days: Do not give the dose until the blood is drawn.
Do not: No grapefruit. No St. John's wort. No live vaccines. Teens who could become pregnant need reliable birth control during treatment and for 12 weeks after.
Keep apart from: Many medicines change the level, such as some antibiotics (erythromycin, clarithromycin), antifungals and seizure medicines. Call us before starting or stopping any medicine.
Watch for: Mouth sores, acne, high cholesterol, swelling, slow wound healing. Use sunscreen. Long use raises the risk of infections, lymphoma and skin cancer.
Tests: Sirolimus level, blood count, cholesterol, urine protein.
Go to the emergency room for: Trouble breathing, or swelling of the lips, face or tongue.
Call us the same day for: Fever, a new cough, wounds that do not heal. Tell us as soon as any surgery or dental procedure is planned.
```

### HEPRTRI
Trientine (Syprine, Cuvrior) · версия 4 · сверено 2026-12-31: Syprine (trientine HCl) label, DailyMed 12/2026; Cuvrior (trientine tetrahydrochloride) label, FDA 2022; AASLD 2022 Wilson guidance

```text

What it does: Removes extra copper from the body through the urine.
How to give it: On an empty stomach, 1 hour before or 2 hours after meals, with water only. Swallow whole. Do not open or chew capsules. Ask the pharmacist how to store your brand. Some need the refrigerator.
Keep apart from: Any other medicine, food or milk by at least 1 hour. Iron by 2 hours. Zinc and other minerals only at the times we planned with you.
Do not: Never stop on your own, even if new symptoms appear or your teen becomes pregnant. Call us and we will change the plan safely. Do not switch brands without us. The doses are not equal.
Watch for: Stomach upset. If powder from a capsule touches skin, wash it off, because it can cause a rash.
Tests: 24-hour urine copper, blood count, liver tests, iron.
Call us the same day for: Rash, fever, looking pale, bloody diarrhea or strong belly pain, or new shaking, trouble speaking or trouble walking after starting. Call before you run out. Even a short break is risky.
```

### HEPRPEN
Penicillamine (Cuprimine, Depen) · версия 4 · сверено 2027-01-02: FDA label: Cuprimine (penicillamine), DailyMed 2026; AASLD Wilson guidance 2022  
_Проверьте аллергию на пенициллин и назначен ли пиридоксин._

```text

What it does: Removes extra copper from the body through the urine.
How to give it: On an empty stomach, 1 hour before or 2 hours after meals. Give vitamin B6 (pyridoxine) every day as we prescribed.
Keep apart from: Any other medicine, food, milk, antacids or zinc by at least 1 hour, and iron by at least 2 hours.
Do not: Never stop on your own, even if new symptoms appear or your teen becomes pregnant. Call us right away, and we will change the medicine without a gap. Restarting after a break can cause a strong reaction. Tell us if your child is allergic to penicillin.
Watch for: Nausea, loss of taste, rash.
Tests: Blood count and urine often at first, then regularly. 24-hour urine copper.
Call us the same day for: Fever, chills, rash, mouth sores, sore throat, bruising or bleeding, swollen glands, foamy or bloody urine, swelling of legs or face. Also for new shaking, trouble speaking or trouble walking after starting. Tell us as soon as any surgery is planned. The dose may change for a short time.
Go to the emergency room for: Heavy bleeding, trouble breathing, or swelling of the face or lips.
```

### HEPRZIN
Zinc (Galzin and other prescribed zinc) · версия 4 · сверено 2027-01-02: FDA label: Galzin (zinc acetate), DailyMed 2026; AASLD Wilson guidance 2022

```text

What it does: Blocks copper from food, so less copper enters the body.
How to give it: On an empty stomach, at least 1 hour before or 2 to 3 hours after meals. Swallow whole. Zinc taken with breakfast or a snack does not work well, so plan the times with us. If it upsets the stomach, call us before you change the time.
Keep apart from: Trientine or penicillamine by at least 1 hour, as we planned with you.
Do not: Never stop on your own, even if your teen becomes pregnant. If your teen plans to breastfeed, keep giving zinc and tell us. Do not replace it with store-bought zinc. The dose and type are different.
Watch for: Nausea, most often after the first morning dose.
Tests: 24-hour urine copper and zinc, blood count, liver tests. Zinc in the urine shows that the medicine is getting in. The dose may go up as your child grows.
Call us the same day for: Vomiting, strong stomach pain, black stools, or several missed doses.
```

### HEPRVIT
Vitamins A, D, E and K · версия 1 · с первоисточником не сверено

```text

What it does: When bile flow is low, the body cannot absorb these vitamins well. They protect the eyes, bones, nerves and blood clotting.
How to give it: Every day with food or formula. Use only the brand and amount we prescribed. Regular store vitamins are not enough.
Keep apart from: Cholestyramine. Give vitamins at least 1 hour before or 4 to 6 hours after it.
Do not: Do not give extra vitamins on your own. Too much vitamin A or D is harmful.
Watch for: Bad taste, mild stomach upset.
Tests: Vitamin levels and INR.
Call us the same day for: Easy bruising, nosebleeds that do not stop, bone pain, or if you cannot get the vitamins. Go to the emergency room for: Heavy bleeding or a head injury.
```

### HEPRODE
Odevixibat (Bylvay) · версия 1 · с первоисточником не сверено  
_Проверьте актуальную инструкцию: противопоказание при декомпенсации печени._

```text

What it does: Lowers bile acids and eases itching.
How to give it: Once a day in the morning with a meal. Capsules: swallow whole, or open and mix with soft food. Pellets: open the shell and mix all of it with up to 2 tablespoons of soft food, or with a liquid as the instructions show. Do not swallow the pellet shell. Do not crush or chew. Give the mixture right away. Do not use a bottle or sippy cup.
Keep apart from: Cholestyramine, colesevelam or colestipol by 4 hours before and after.
Watch for: Diarrhea and belly pain.
Tests: Liver tests, vitamins A, D and E, and INR.
Call us the same day for: Diarrhea with signs of dehydration, yellow eyes that get worse, dark urine, or bleeding. Itching may take weeks to improve.
```

### HEPRMAR
Maralixibat (Livmarli) · версия 1 · с первоисточником не сверено  
_Проверьте актуальную инструкцию: противопоказание при декомпенсации печени._

```text

What it does: Lowers bile acids and eases itching.
How to give it: 30 minutes before a meal, once or twice a day as prescribed. Measure the liquid only with the syringe from the pharmacy.
Keep apart from: Cholestyramine, colesevelam or colestipol by at least 4 hours.
Missed dose: Once-a-day dosing: give it within 12 hours, or skip it. Twice-a-day dosing: give it within 6 hours, or skip it. Never double.
Watch for: Diarrhea, belly pain, vomiting.
Tests: Liver tests, vitamins A, D and E, and INR.
Call us the same day for: Diarrhea with signs of dehydration, yellow eyes that get worse, dark urine, or bleeding.
```

### HEPRCHO
Cholestyramine (Questran) · версия 1 · с первоисточником не сверено

```text

What it does: Holds bile acids in the bowel so they leave with the stool. This eases itching.
How to give it: Mix the powder with water, juice, formula or soft food. Never give it dry, because your child could choke.
Keep apart from: All other medicines and vitamins. Give them at least 1 hour before or 4 to 6 hours after. Odevixibat and maralixibat need at least 4 hours before and after.
Watch for: Constipation, gas, poor taste.
Tests: Vitamin levels and INR.
Call us for: Severe constipation, a hard swollen belly, vomiting, or bleeding.
```

### HEPRRIF
Rifampin · версия 1 · с первоисточником не сверено

```text

What it does: Eases itching caused by bile problems.
How to give it: On an empty stomach, 1 hour before or 2 hours after food.
Good to know: Urine, tears, sweat and saliva turn orange or red. This is harmless but stains clothes and soft contact lenses.
Do not: It makes many medicines weaker, including tacrolimus, steroids, blood thinners, seizure medicines and birth control pills. Check with us before any new medicine.
Watch for: Stomach upset.
Tests: Liver tests, because it can sometimes irritate the liver. Blood count and INR.
Call us the same day for: Yellow eyes that get worse, vomiting, loss of appetite, fever, rash, or bruising.
```

### HEPRNAL
Naltrexone · версия 1 · с первоисточником не сверено

```text

What it does: Eases itching by blocking certain signals in the brain.
How to give it: With food, at the same time each day. We start low and go up slowly.
Do not: Do not take it with opioid medicines, such as codeine, oxycodone, morphine or some cough and diarrhea medicines. They will not work and can cause a serious reaction.
Before surgery or a painful procedure: Call us several days ahead. This medicine must be stopped first.
Watch for: Belly pain, nausea, tiredness or poor sleep in the first days.
Tests: Liver tests.
Call us the same day for: Yellow eyes that get worse, severe belly pain, or low mood. In an emergency, tell the staff that your child takes naltrexone.
```

### HEPRPRO
Propranolol or nadolol (beta blocker) · версия 2 · сверено 2026-12-30: Hemangeol label (DailyMed, rev. 6/2021); nadolol tablets label (DailyMed, 2026)  
_Неселективные бета-блокаторы при портальной гипертензии у детей: данных мало, решение индивидуальное._

```text

What it does: Lowers pressure in the liver veins to help prevent bleeding.
How to give it: With food or right after a feeding, at the same times each day.
Do not give the dose, and call us the same day, if: Your child is not eating or is vomiting. The medicine can cause dangerously low blood sugar when a child does not eat. Skipping a dose for this reason is safe.
Do not: Do not stop it on your own. Stopping all at once can be harmful. If it needs to stop, we will tell you how. Tell us about asthma, wheezing or heart problems.
Watch for: Tiredness, cold hands, slow heartbeat, dizziness. This medicine can hide some signs of low blood sugar, such as a fast heartbeat or shaking. Sweating or being very sleepy may be the only sign.
Tests: Heart rate and blood pressure.
Go to the emergency room for: Signs of low blood sugar (sweating, shaking, pale, very sleepy, seizure), fainting, trouble breathing, vomiting blood, or black stools.
```

### HEPRLAC
Lactulose · версия 1 · с первоисточником не сверено

```text

What it does: Removes ammonia through the stool to keep the brain clear.
How to give it: By mouth, or by feeding tube if we told you to. You can mix it with water, juice or milk. The goal is 2 to 3 soft stools a day.
Watch for: Gas, bloating, loose stools.
Tests: Salts in the blood if there is diarrhea.
Call us the same day for: Watery diarrhea, no stool for a day, or vomiting. Go to the emergency room for: Confusion, unusual sleepiness, or a big change in behavior.
```

### HEPRRFX
Rifaximin (Xifaxan) · версия 1 · с первоисточником не сверено

```text

What it does: An antibiotic that stays in the bowel and lowers ammonia.
How to give it: With or without food, at the same times each day. Do not stop when your child feels better, unless we say so.
Keep apart from: Cyclosporine raises its level. Tell us about all medicines.
Watch for: Nausea, swelling of the legs, dizziness.
Tests: Routine liver tests.
Call us the same day for: Severe or bloody diarrhea, or fever. Go to the emergency room for: Confusion or unusual sleepiness.
```

### HEPRSPI
Spironolactone (water pill) · версия 1 · с первоисточником не сверено

```text

What it does: Removes extra fluid from the belly and legs.
How to give it: At the same time each day, always with food or always without. Morning is best.
Do not: No salt substitutes or potassium supplements. Avoid ibuprofen and naproxen.
Watch for: More urine, dizziness, breast tenderness or swelling.
Tests: Potassium, sodium and kidney tests. Weigh your child as we showed you.
Call us the same day for: Vomiting or diarrhea (ask before the next dose), less urine, muscle weakness, or fast weight gain. Go to the emergency room for: Fainting, confusion, or fever with belly pain.
```

### HEPRETV
Entecavir (Baraclude) · версия 1 · с первоисточником не сверено

```text

What it does: Stops the hepatitis B virus from growing.
How to give it: Once a day on an empty stomach, at least 2 hours after a meal and 2 hours before the next one. Bedtime works well for many families.
Do not: Never stop or run out. Hepatitis B can come back suddenly and severely.
Watch for: Headache, tiredness, dizziness, nausea.
Tests: Liver tests, virus level, kidneys.
Call us the same day for: Missed doses, yellow eyes, dark urine, or refill problems. Go to the emergency room for: Fast breathing with vomiting and weakness.
```

### HEPRTEN
Tenofovir (Vemlidy, Viread) · версия 1 · с первоисточником не сверено

```text

What it does: Stops the hepatitis B virus from growing.
How to give it: Once a day. Vemlidy (TAF): with food. Viread (TDF) tablets: with or without food. Viread powder: mix with soft food, not with liquid.
Do not: Never stop or run out. Hepatitis B can come back suddenly and severely. Avoid daily ibuprofen or naproxen.
Watch for: Headache, stomach upset.
Tests: Liver tests, virus level, kidneys, urine. Bones when needed.
Call us the same day for: Missed doses, yellow eyes, dark urine, bone pain, less urine, or refill problems.
```

### HEPRSOF
Sofosbuvir and velpatasvir (Epclusa) · версия 1 · с первоисточником не сверено

```text

What it does: Cures hepatitis C. Usual treatment is 12 weeks.
How to give it: Once a day at the same time. Tablets: with or without food. Children under 6 take the pellets with food. Do not chew the pellets.
Keep apart from: Antacids by 4 hours. Ask before any heartburn medicine.
Do not: No St. John's wort. Tell us right away if your child takes amiodarone or another heart medicine, a seizure medicine or rifampin.
Before starting: A hepatitis B blood test, because treatment can wake up hepatitis B.
Watch for: Headache, tiredness.
Call us the same day for: Missed doses, vomiting the dose, or yellow eyes. Go to the emergency room for: Fainting or a very slow heartbeat. Finish every dose, even when your child feels well.
```

### HEPRGLE
Glecaprevir and pibrentasvir (Mavyret) · версия 1 · с первоисточником не сверено

```text

What it does: Cures hepatitis C. Usual treatment is 8 weeks.
How to give it: Once a day with food. Tablets: swallow whole. Pellets: sprinkle on a small amount of thick soft food, such as peanut butter, cream cheese or Greek yogurt, and give within 15 minutes. Do not crush or chew.
Do not: No birth control that contains ethinyl estradiol, no St. John's wort, and no rifampin during treatment. Ask us before any other medicine.
Before starting: A hepatitis B blood test, because treatment can wake up hepatitis B.
Watch for: Headache, tiredness, mild itching.
Call us the same day for: Missed doses, vomiting the dose, yellow eyes, dark urine, or confusion. Finish every dose, even when your child feels well.
```

### HEPRTMP
Trimethoprim-sulfamethoxazole (Bactrim, Septra) · версия 1 · с первоисточником не сверено  
_Проверьте аллергию на сульфаниламиды, G6PD, возраст старше 2 месяцев, калий при приёме такролимуса или спиронолактона._

```text

What it does: Prevents infection.
How to give it: On the days we prescribed, with plenty of fluids. Shake the liquid well.
Do not: Do not give it to a child with a sulfa allergy. Tell us about G6PD deficiency.
Watch for: Stomach upset, sunburn. Use sunscreen.
Tests: Blood count, potassium, kidneys.
Stop it and call us the same day for: Any rash, fever, mouth sores, or bruising. Go to the emergency room for: Blisters, peeling skin, swelling of the face, or trouble breathing.
```

### HEPRVGC
Valganciclovir (Valcyte) · версия 1 · с первоисточником не сверено

```text

What it does: Prevents or treats CMV, a virus that is risky after transplant.
How to give it: With food. Do not crush or break tablets. Wear gloves with the liquid, and wash skin with soap and water if it spills.
Do not: It can cause birth defects and may affect fertility. Pregnant people should not handle it. Teens need reliable birth control. Ask us for details.
Watch for: Diarrhea, nausea, headache.
Tests: Blood count often, kidneys, CMV level.
Call us the same day for: Fever, bruising, bleeding, looking pale, or mouth sores.
```

### HEPRCCA
Cholic acid (Cholbam) · версия 1 · с первоисточником не сверено  
_Показан при дефектах синтеза желчных кислот, не при холестазе вообще._

```text

What it does: Replaces a bile acid the body cannot make.
How to give it: With food, at the same time each day. Capsules can be opened and mixed with breast milk, formula or soft food. Do not crush or chew them.
Keep apart from: Cholestyramine and antacids with aluminum. Give cholic acid at least 1 hour before or 4 to 6 hours after them.
Do not: Never stop on your own. This medicine protects the liver every day.
Watch for: Diarrhea, stomach upset.
Tests: Liver tests, bile acids, growth.
Call us the same day for: Yellow eyes that get worse, itching, pale stools, or missed doses.
```

### HEPRGLP
Semaglutide (Wegovy) weekly injection · версия 1 · с первоисточником не сверено  
_Текст только для еженедельного семаглутида. Проверьте возраст и показание по действующей инструкции, а также признаки расстройства пищевого поведения._

```text

What it does: Helps with weight and blood sugar, which can help a fatty liver.
How to give it: One injection under the skin once a week, on the same day. We raise the dose slowly. Use a new needle site each time.
Do not: Do not use it if anyone in the family has had medullary thyroid cancer or MEN 2. Do not use it during pregnancy. Teens who could become pregnant need birth control and should stop at least 2 months before a planned pregnancy.
Watch for: Nausea, vomiting, constipation, diarrhea. Small, slow meals and fluids help.
Tests: Blood sugar, liver tests, growth and nutrition.
Call us the same day for: Vomiting that lasts, signs of dehydration, low mood, skipping meals on purpose, or a lump in the neck. Go to the emergency room for: Strong belly pain that does not stop. Tell the staff before any surgery or sedation.
```

## SmartLists

### HEP REASON
Причина визита (уровень 1). Один ответ

```text
Abnormal liver blood tests: {HEP LABS}
A finding on a scan or exam: {HEP FINDING}
Checking for a liver condition: {HEP SUSPECTED}
Follow-up of a known liver condition: {HEP DIAGNOSED}
Care after liver transplant: {HEP TRANSPLANT}
Another reason: ***
```

### HEP LABS
Изменения лабораторных показателей. Один ответ

```text
High ALT and AST .HEPLALT
High AST only .HEPLAST
High GGT .HEPLGGT
High alkaline phosphatase (ALP) .HEPLALP
High bilirubin, indirect type .HEPLBIL
Jaundice in a baby with high direct bilirubin .HEPLINF
Slow blood clotting (high INR) .HEPLINR
```

### HEP FINDING
Находка на УЗИ или осмотре. Один ответ

```text
Fatty liver seen on ultrasound .HEPFFAT
Spot or lump in the liver .HEPFMAS
Large spleen or low platelets .HEPFSPL
Gallstones or sludge .HEPFGAL
Wide bile ducts or a bile duct cyst .HEPFCYS
```

### HEP SUSPECTED
Подозреваемая болезнь. Один ответ

```text
Possible Wilson disease .HEPSWIL
Possible autoimmune hepatitis .HEPSAIH
Possible sclerosing cholangitis .HEPSPSC
Possible fatty liver disease (MASLD) .HEPSMAS
Possible alpha-1 antitrypsin deficiency .HEPSA1A
Possible inherited bile flow problem .HEPSGEN
Possible biliary atresia .HEPSBA
Possible liver injury from a medicine or supplement .HEPSDIL
Possible viral hepatitis .HEPSVIR
Possible metabolic or storage condition .HEPSMET
```

### HEP DIAGNOSED
Установленный диагноз. Один ответ

```text
Autoimmune hepatitis .HEPDAIH
Primary sclerosing cholangitis (PSC) .HEPDPSC
Wilson disease .HEPDWIL
Fatty liver disease (MASLD) .HEPDMAS
Alpha-1 antitrypsin deficiency .HEPDA1A
Alagille syndrome .HEPDALG
PFIC (inherited bile flow disease) .HEPDPFI
Biliary atresia after the Kasai procedure .HEPDBA
Hepatitis B .HEPDHBV
Hepatitis C .HEPDHCV
Gilbert syndrome .HEPDGIL
Portal hypertension or cirrhosis .HEPDCIR
Liver injury from a medicine, recovering .HEPDDIL
Liver disease linked to IV nutrition (IFALD) .HEPDIFA
```

### HEP TRANSPLANT
После трансплантации. Один ответ

```text
Routine visit after liver transplant .HEPTXOK
High liver tests after liver transplant .HEPTXHI
```

### HEP RESULTS
Общий вывод по анализам. Один ответ

```text
All liver tests are in the normal range.
The liver tests are better than last time. The plan is working.
The liver tests are about the same as last time. This is stable.
Some liver tests are mildly high. This is not an emergency, but we want to understand why.
The liver tests are higher than last time. We are changing the plan today, as described below.
Some results are not back yet. We will contact you when they are ready. If you have not heard from us in ***, please call.
No new blood tests today. The numbers above are from the last test.
```

### HEP TESTS
Что означает каждый анализ. Multiple Select: включить, Connection Logic: Paragraph

```text
- ALT and AST show irritation of liver cells. AST can also come from muscle.
- GGT shows how the bile ducts are doing.
- Alkaline phosphatase (ALP) comes from bile ducts and from growing bones, so it is higher in children.
- Bilirubin is the yellow substance that causes jaundice. Direct bilirubin goes up when bile does not flow well.
- Albumin and INR show how well the liver makes proteins. A high INR means blood clots more slowly.
- Platelets help stop bleeding. A low number can mean the spleen is large.
- Bile acids go up when bile does not flow well. They are linked to itching.
- IgG shows how active the immune system is.
- The medicine level tells us if the dose is right.
- Copper in the urine tells us if Wilson disease treatment is working.
- The virus level shows how much virus is in the blood.
- AFP is a blood marker we use to watch for liver tumors.
```

### HEP PLAN
План обследования. Multiple Select: включить, Connection Logic: Paragraph

```text
- No new tests now. We will watch and recheck.
- Repeat blood tests to see if the numbers change.
- More blood tests to look for the cause.
- Ultrasound of the liver. We will tell you how long your child should not eat before it. It does not hurt and uses no radiation.
- Liver stiffness scan (elastography). It checks for scarring and does not hurt. Your child should not eat before it. We will tell you for how long.
- MRI of the liver or bile ducts. It uses no radiation. Some young children need sleep medicine.
- Liver biopsy. We take a very small sample with a needle while your child is asleep. We will go over the risks and the preparation with you.
- Genetic test. We will explain what it can and cannot show before you decide.
- Endoscopy to check the veins of the food pipe while your child is asleep.
- Eye exam with a special lamp.
- Visit with our dietitian.
- Visit with another specialist: ***
- Other: ***
```

### HEP MEDSTATUS
Нужны ли лекарства. Один ответ

```text
Your child does not need any medicine for the liver right now. Please do not start vitamins, herbs or supplements for the liver without asking us.
No change today. Please keep giving the same medicines. .HEPMEDS
New medicine today: ***. Please read about it below. .HEPMEDS
Dose change today: ***. Use the new dose starting ***. .HEPMEDS
Stop this medicine today: ***. Keep giving the others. .HEPMEDS
```

### HEP MEDICINES
Информация о лекарствах. Multiple Select: включить, Connection Logic: Paragraph

```text
Ursodiol (Actigall, Urso) .HEPRURS
Prednisone or prednisolone (steroid) .HEPRPRE
Budesonide capsules (steroid that acts mostly in the liver and bowel) .HEPRBUD
Azathioprine (Imuran) .HEPRAZA
Mycophenolate (CellCept, Myfortic) .HEPRMMF
Tacrolimus (Prograf and others) .HEPRTAC
Sirolimus (Rapamune) .HEPRSIR
Trientine (Syprine, Cuvrior) .HEPRTRI
Penicillamine (Cuprimine, Depen) .HEPRPEN
Zinc (Galzin and other prescribed zinc) .HEPRZIN
Vitamins A, D, E and K .HEPRVIT
Odevixibat (Bylvay) .HEPRODE
Maralixibat (Livmarli) .HEPRMAR
Cholestyramine (Questran) .HEPRCHO
Rifampin .HEPRRIF
Naltrexone .HEPRNAL
Propranolol or nadolol (beta blocker) .HEPRPRO
Lactulose .HEPRLAC
Rifaximin (Xifaxan) .HEPRRFX
Spironolactone (water pill) .HEPRSPI
Entecavir (Baraclude) .HEPRETV
Tenofovir (Vemlidy, Viread) .HEPRTEN
Sofosbuvir and velpatasvir (Epclusa) .HEPRSOF
Glecaprevir and pibrentasvir (Mavyret) .HEPRGLE
Trimethoprim-sulfamethoxazole (Bactrim, Septra) .HEPRTMP
Valganciclovir (Valcyte) .HEPRVGC
Cholic acid (Cholbam) .HEPRCCA
Semaglutide (Wegovy) weekly injection .HEPRGLP
```

### HEP NEXT VISIT
Когда следующий визит. Один ответ

```text
We would like to see your child again in 1 to 2 weeks.
We would like to see your child again in 4 to 6 weeks.
We would like to see your child again in 3 months.
We would like to see your child again in 6 months.
We would like to see your child again in 1 year.
We would like to see your child again in ***.
No regular liver visits are needed. Your child's regular doctor can follow from here. We are happy to see you again if anything changes.
```

### HEP NEXT LABS
Когда следующие анализы. Один ответ

```text
none needed before the next visit.
about 1 week before the next visit, so we can go over the results together.
in 1 to 2 weeks.
every month.
every 3 months.
on this date: ***.
```

