# Mac Whisperer
High performance local Mac speech-to-keyboard app that uses the highly performance Whisper models from OpenAI. 15 seconds of audio in 1 second! Just press cmd+opt to start/stop recording.

**Optimized for Indian English accents** - Uses multilingual Whisper models with English language specification for superior recognition of Indian accents and regional variations.

## How to use
```bash
brew install portaudio
git clone https://github.com/jeffzwang/mac-whisperer
cd mac-whisper
pip install -r requirements.txt
python whisper-dictation.py
```

On Mac, press cmd+opt to start/stop recording.

## What is it?
Fork of [foges/whisper-dictation](https://github.com/foges/whisper-dictation) that 1) uses whispercpp for better performance on M1 Macs (about 2x) 2) has more ergonomic start/stop abilities 3) is optimized for Indian English accents and regional variations.

**Now using multilingual `small` model by default with English language specification** - This configuration provides superior recognition for Indian accents compared to English-only models. The app automatically uses `-l en` flag to optimize for English with accent support.

## Prerequisites
The PortAudio library is required for this app to work.

```bash
brew install portaudio
```

## Permissions
The app requires accessibility permissions to register global hotkeys and permission to access your microphone for speech recognition.

## Arguments
Can specify model and shortcut like below:
```bash
python whisper-dictation.py -m large -k cmd_r+shift -l en
```

**For Indian English (default configuration):**
```bash
python whisper-dictation.py -m small -l en
```

### Language and Accent Support
The models are multilingual, and you can specify a two-letter language code (e.g., "en" for English, "hi" for Hindi, "no" for Norwegian) with the `-l` or `--language` option.

**IMPORTANT for Indian accents:** Use multilingual models (without `.en` suffix) combined with `-l en` for best results. The English-only models (`.en` suffix) are trained exclusively on native English speakers and perform poorly with Indian accents. The multilingual models handle accented English much better.

Recommended configurations:
- **Indian English:** `-m small -l en` (default)
- **Hindi:** `-m small -l hi`
- **Multilingual (auto-detect):** `-m small` (no language flag)

## Setting the App as a Startup Item
To have the app run automatically when your computer starts, follow these steps:

 1. Open System Preferences.
 2. Go to Users & Groups.
 3. Click on your username, then select the Login Items tab.
 4. Click the + button and add the `run.sh` script from the whisper-dictation folder.
