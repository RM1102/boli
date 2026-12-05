# Boli: live captions and dictation for Indian lectures

Boli turns speech in English, Hindi or a mix of the two (Hinglish) into text on a Mac. It types where your cursor is when you hold a key, and it can show live captions during a lecture. It writes Hinglish in Roman letters, keeps English words in English spelling, and writes spoken maths as maths: "rho bracket open del u by del t…" becomes ρ (∂u/∂t + u·∇u).

**Everything runs on your Mac.** No audio or text leaves it.

## Install (Apple Silicon Mac, M1 or later)

1. From this release, download these four files into one folder, for example Downloads:
   - the Boli `.app.zip`
   - the `.gguf` speech model
   - `glossary.txt`
   - `install-boli.sh`
2. Open Terminal and run:

   ```bash
   bash ~/Downloads/install-boli.sh
   ```

3. When Boli opens:
   - Allow the **Microphone**, and **Accessibility** in System Settings → Privacy & Security.
   - In Settings → Models, choose the model you downloaded.
   - Hold **Option + Space** to dictate.

**Why the Terminal step?** Boli is signed but not notarized by Apple, so macOS blocks a downloaded copy by default. The script clears that flag once (`xattr -dr com.apple.quarantine /Applications/Boli.app`). It also puts the model and the glossary in Boli's data folder, `~/Library/Application Support/app.boli.lectures/`.

## The course glossary

`glossary.txt` lists course terms: fluid and particle mechanics, finance, chemistry, biology, electrical and computing, physics, IIT Delhi campus places, and Indian and international agencies. While you speak, Boli favours these terms, in dictation and in live lecture captions: "Navier-Stokes", "EBITDA" and "Google Colab" come out right more often. A changed file counts from the next time Boli starts listening; there is no need to restart it.

- **Your own words:** add one term per line to `~/Library/Application Support/app.boli.lectures/glossary.txt`. Lines starting with `#` are notes.
- **Switching it off:** delete that file.

## Uninstall

1. Quit Boli from its menu-bar icon.
2. Move `/Applications/Boli.app` to the Trash.
3. To remove its models, history and settings too, delete `~/Library/Application Support/app.boli.lectures/`.

## Licences

- **Boli** is built on Handy (MIT licence, `LICENSE`).
- **Speech engine:** transcribe.cpp (MIT licence, `LICENSE-transcribe-cpp`), with Boli's beam-search and glossary additions.
- **Speech model:** a fine-tune of NVIDIA Nemotron Speech Streaming 3.5 (0.6B), under the base model's licence, OpenMDW-1.1 (https://openmdw.ai/license/1-1/). It was trained only on public speech datasets, each under its own licence: MUCS 2021 (CC BY-SA 4.0), HiACC, IndicVoices, FLEURS, LibriSpeech and Svarah (all CC BY 4.0); see `MODEL_NOTICE.md`.
