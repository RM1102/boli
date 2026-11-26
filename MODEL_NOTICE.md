# Model notice

# Nemotron Streaming 3.5 (0.6B), Hinglish fine-tune of the language-dependent head

**nvidia/nemotron-3.5-asr-streaming-0.6b, fine-tuned** (round 2). The base model's licence, OpenMDW-1.1, is kept. Training sets and their licences: MUCS 2021 Hindi-English (OpenSLR 104) CC BY-SA 4.0; HiACC (Zenodo 15551669) CC BY 4.0; FLEURS hi_in and en_us CC BY 4.0; LibriSpeech train-clean-100 (OpenSLR 12) CC BY 4.0. NPTEL was used for testing only, never for training or for choosing training clips.

- What was trained: the prompt MLP after the encoder, the prediction network and the joint (28.86 M parameters). The 24-layer encoder is frozen and bit-identical, so the streaming behaviour and the lookahead menu (0 / 240 / 480 / 1040 ms) are unchanged.
- Use: language setting Auto or Hindi (`hi-IN`); both were trained. Hindi comes out in Devanagari, English in Latin letters. Punctuation follows the base model's habits (copied from its own transcripts of the training clips); English words inside Hindi sentences are lowercase.
- Converted with transcribe.cpp v0.4.2 `scripts/convert-parakeet.py`, quantised with `transcribe-quantize --quant Q8_0` (the documented recipe of the published GGUF).

## Training data and licences

- MUCS 2021 Hindi-English (OpenSLR 104), CC BY-SA 4.0: code-switched tutorial lectures.
- HiACC (Zenodo 15551669), CC BY 4.0: train splits only; the adult test split was never trained on.
- FLEURS hi_in and en_us train (google/fleurs), CC BY 4.0: pure Hindi and pure English replay.
- LibriSpeech train-clean-100 subset (OpenSLR 12), CC BY 4.0: pure English.
- Stitched examples: whole Hindi or mixed clips joined with whole English clips (up to 20 s).

## Hyperparameters

```json
{
 "lr": 0.0001,
 "decoder_lr_scale": 0.2,
 "warmup_steps": 200,
 "final_lr_frac": 0.08,
 "weight_decay": 0.001,
 "betas": [
  0.9,
  0.98
 ],
