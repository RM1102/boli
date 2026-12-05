# Model notice

## Nemotron Streaming 3.5 (0.6B), Hinglish fine-tune, public round 9 (v2)

File: `nemotron-3.5-asr-streaming-0.6b-hinglish-r9-public-v2-Q8_0.gguf`
(751,094,240 bytes, SHA-256 `4e805adc6a9b78f863b3cc1b3223074b79f6e8a913c45d5b56ad2ad454cbe19c`).

**nvidia/nemotron-3.5-asr-streaming-0.6b, fine-tuned.** The base model's licence, OpenMDW-1.1 (https://openmdw.ai/license/1-1/), is kept. It replaces round 2 (`…-hinglish-r2-Q8_0.gguf`) as the model of the public release.

Trained only on public speech. No NPTEL audio, no synthetic (text-to-speech) audio and no personal recordings were used. Every line that shares a five-word run with a test set was dropped before training (14,330 lines).

## What was trained

- The input stage and encoder layers 0 to 11 are frozen and checked bit for bit against the base model after training.
- Encoder layers 12 to 23 learnt low-rank adapters (rank 32), merged into the weights after training.
- The prompt MLP, the prediction network and the joint were fine-tuned.
- Two stages: 3,200 steps, then 6,500 steps, about 122 hours of audio in all.
- The result was averaged with the base model (85% fine-tuned, 15% base), the mix that scored best on the development streams.
- Converted with transcribe.cpp `scripts/convert-parakeet.py` and quantised to Q8_0.

## Training data and licences

| Dataset | Licence | Used for |
|---|---|---|
| MUCS 2021 Hindi-English (OpenSLR 104) | CC BY-SA 4.0 | code-switched tutorial lectures, as continuous 60 to 120 s streams of one speaker |
| HiACC (Zenodo 15551669) | CC BY 4.0 | train splits only, inside stitched examples |
| IndicVoices, Hindi (AI4Bharat) | CC BY 4.0 | inside stitched examples |
| FLEURS hi_in and en_us train (google/fleurs) | CC BY 4.0 | English replay; Hindi inside stitched examples |
| LibriSpeech train-clean-100 (OpenSLR 12) | CC BY 4.0 | English replay |
| Svarah (AI4Bharat), 80% of its speakers | CC BY 4.0 | Indian-accented English; the other 20% of speakers were held out |

Stitched examples join whole clips from different sets (Hindi or mixed with English, up to 20 s), so the model learns to switch language mid-stream. MUCS streams and stitched examples are 48% of the training audio, Svarah 14%; about 26% of the text is Hindi in Devanagari.

## How it scores

Words wrong per 100 on public test speech (12 sessions), through Boli's live path:

| Model | Hindi | English | Mixed | MUCS lectures |
|---|---|---|---|---|
| Round 9 public v2 (this file) | 13.1 | 11.8 | 11.3 | 11.0 |
| Round 2 (the previous release) | 14.7 | 14.0 | 12.5 | 12.3 |

All of it is test splits, and training dropped every line that overlaps them. Both models left 0 Hindi letters in the captions and 0 restarts.

## Use

- Language setting Auto or Hindi (`hi-IN`). The model writes Hindi in Devanagari, and Boli turns it into Roman letters; English stays in English spelling.
- The streaming behaviour and lookahead choices are the base model's (0 / 240 / 480 / 1040 ms).
