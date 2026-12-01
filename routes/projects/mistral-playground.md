---
title: Mistral Playground
date: 2026-12-01
author: Christian / Nergy101
tags: [ai, mistral, llm, playground, web-app, gen-ui, voxtral, function-calling]
---

# 😼 Mistral Playground — Meet Le Chonk

A playground for demos of Mistral's latest models, live at [mistral.nergy.space](https://mistral.nergy.space). *1T params · 1 very large cat.*

<div style="display:flex; align-items:center; gap:1.25rem; margin-top:1rem;">
  <img src="/assets/project-icons/mistral-playground.svg" alt="Mistral Playground icon" width="56">
  <div>
    <div><strong>Live Site:</strong> <a href="https://mistral.nergy.space">mistral.nergy.space</a></div>
    <div><strong>Source Code:</strong> <a href="https://github.com/Nergy101/mistral-playground">github.com/Nergy101/mistral-playground</a></div>
  </div>
</div>

## Demos

- **🎙️ Voxtral speech-to-text** — Press the button (or upload audio) and talk: speech comes in, a live transcript comes out, and Le Chonk acts on it. Runs on `voxtral-mini-transcribe-3` + `mistral-large-4`, with auto language detection across Dutch, English, and many more.
- **🖼️ Multimodal** — Drop in an image (or pick a sample: receipt, whiteboard, chart) and go image → free text, or image → typed JSON matched against a schema. Same image, same model (`mistral-large-4`) — flip a toggle to see free text become structured data.
- **🛠️ Tools & strict JSON** — Real function calling (mocked `get_weather`, `calculator`, `search_products`): the model genuinely picks the tools, and JSON mode forces every answer to be valid JSON against your schema. Great for piping straight into code.
- **✨ Gen-UI** — Generative UI demos on top of Mistral's API, built with the AG-UI protocol.

## Under the hood

- Every request shows its **token usage and latency** (prompt / completion / total) right in the UI
- Tool results are mocked server-side (fake weather, local calculator eval, fake catalogue) — demo stand-ins, not a live backend
- The mic dictates straight into the chat box: voice → live transcript → tool call, all linked

## Links

- Live at [mistral.nergy.space](https://mistral.nergy.space)
- Source code on [GitHub](https://github.com/Nergy101/mistral-playground)
- Model docs on [Mistral AI](https://docs.mistral.ai)
