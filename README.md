# Naap · नाप — the voice measurement book for tailors

**Bolo naap. Likho mat.** Speak the measurement, don't write it.

A neighbourhood tailor measures with both hands on the tape and the customer, so they can't write at the same time. Numbers get held in their head, scribbled on slips and lost. Naap lets them **say the measurements out loud while measuring**, in Hinglish, Hindi or English. It fills the measurement card, reads it back so mistakes get caught on the spot, saves it on "theek hai", and sends the order to the customer on WhatsApp.

Built for **India Runs on Voice** (Scaler × Wispr Flow), theme: *Livelihoods and small business*.

## The core flow (works end to end)

1. **Choose the garment** on the rail: saree blouse, kurti & salwar, anarkali, lehenga, petticoat, kurta, sherwani, Nehru jacket, shirt or pant. Each one knows which measurements it needs.
2. **Tap the mic once** and speak naturally:
   > "Sunita ji, chest 36, kamar saadhe 28, sleeve 11, delivery Friday"
3. Naap fills the card live. Say **"bas"**, or just pause for a few seconds, and Naap **reads it back aloud**.
4. Correct a single number by voice: **"waist 31"** or **"kamar 30 nahi 31"**. Only that field changes, and only that field is read back.
5. Say **"theek hai"** and the card is saved. Nothing is saved without a spoken or tapped confirmation.
6. Press **Send on WhatsApp** to send the order and delivery date to the customer.
7. On the next visit, say **"Sunita ji ka purana naap batao"** to bring back her last measurements.

## What it understands

| Spoken | Understood as |
|---|---|
| chest / seena / chhati / छाती | chest |
| waist / kamar / कमर | waist |
| baju / aasteen / sleeve | sleeve |
| gala, aage gala, peeche gala | neck, front neck, back neck |
| lambai, gher, mohri, kandha … | length, flare, bottom, shoulder … |
| saadhe 11, sava 14, paune 15, 11½, 11 point 5 | 11.5, 14.25, 14.75, 11.5, 11.5 |
| छत्तीस, ३६, thirty six | 36 |
| delivery Friday / kal / parso / 20 tarikh / 5 din | a delivery date |
| number 98765 43210 | WhatsApp number |
| bas / theek hai / radd karo | read back / save / discard |

**When things go wrong**

- **Sound-alike numbers:** if both readings make sense (for example length 14 or 40), the field turns amber and Naap asks "Length 14 ya 40?". Answering "40" resolves it.
- **Impossible values:** every field has a sensible range. "Chest 360" is flagged red and can't be saved.
- **Unclear speech:** anything Naap doesn't understand goes into Notes, so nothing the tailor said is lost.
- **Noise or no microphone:** every field can be fixed by tapping it. There is also a type box, which works with any dictation keyboard, including **Wispr Flow's** Android keyboard.

## Run it

It is a static site with **no build step, no server and no API keys**.

```bash
# from this folder
python3 -m http.server 8000
# open http://localhost:8000 in Chrome
```

The microphone needs a secure page, which means `localhost` or `https`. Use Chrome (Android or desktop) or Edge for voice. In other browsers, typing still works.

### Put it online (GitHub Pages)

1. Push this folder to a public GitHub repo.
2. Go to **Settings → Pages → Deploy from branch**, choose `main` and `/ (root)`, and save.
3. Open `https://<you>.github.io/<repo>/` on an Android phone in Chrome and allow the microphone.

### Tests

```bash
node --test tests/parser.test.js
```

The 15 tests cover Hinglish, Devanagari, fractions, corrections, sound-alike numbers, phone numbers, delivery dates and commands.

## How it's built

```
index.html          page structure
css/styles.css      ivory studio, gold rail, phone layout, reduced motion
js/garments.js      10 garments: the measurements each needs, plus an SVG drawing
js/parser.js        the "backend": speech text → fields, numbers, dates, commands (pure functions, unit tested)
js/voice.js         browser SpeechRecognition (listen) + speechSynthesis (read back)
js/store.js         Naap book saved on the device (localStorage)
js/app.js           rail physics, measuring studio, voice loop, Naap book, WhatsApp
tests/              node:test unit tests for the parser
```

**What it depends on:** Chrome's built-in speech recognition, which needs internet, plus the browser's text-to-speech voice and WhatsApp's public `wa.me` links. Measurements stay on the phone. There is no account and no cloud database.

**Next steps:** use the Wispr Flow API for better accuracy in noisy shops once access is granted; add more Indian languages (Marathi, Gujarati, Tamil, Bengali); back up the book to the cloud; send delivery-day reminders.

## Built by voice with Wispr Flow

The prompts, README and pitch for this project were dictated with Wispr Flow.
