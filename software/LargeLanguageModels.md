# Large Language Models (LLM)

## What is an LLM

- A neural network trained on huge amounts of text to predict the next token
- "Large" = billions of parameters, trillions of training tokens
- Foundation model: one model, many tasks
- Writes text & code, answers questions, reads images & documents

## Building blocks

- Tokens
  - text is split into sub-word tokens (BPE)
  - ~4 characters ≈ 1 token in English
  - cost and limits are counted in tokens
- Embeddings
  - token → vector of numbers
  - similar meaning = nearby vectors
- Transformer (2017)
  - paper: "Attention Is All You Need"
  - Self-attention: each token looks at the tokens before it
  - Multi-head attention: many views in parallel
  - Positional encoding (RoPE) gives word order
  - Feed-forward + residual + layer norm, stacked N times
  - Decoder-only = the GPT-style text generator
- Mixture of Experts (MoE)
  - a router sends each token to a few experts
  - huge total size, cheap per token

## Training

- Pre-training
  - next-token prediction on web, books, code
  - self-supervised: no labels needed
  - thousands of GPUs for weeks or months
  - Scaling laws: more data + params + compute = lower loss
- Post-training
  - SFT: learn from instruction / chat examples
  - RLHF
    - humans rank answers
    - train a reward model
    - optimise the LLM with RL (PPO)
  - DPO: learn preferences without a reward model
  - Constitutional AI / RLAIF: AI feedback from principles
  - RL on verifiable rewards (maths, code tests) → reasoning
- Your own fine-tuning
  - Full fine-tune: update all weights
  - PEFT / LoRA / QLoRA: train small adapters
  - Distillation: big teacher → small student
  - fine-tune for behaviour & format, not for facts

## Inference

- Autoregressive: one token at a time
- Sampling
  - temperature: low = focused, high = creative
  - top-p / top-k: limit the candidate tokens
- Context window
  - max tokens of input + output
  - the model's short-term memory
- Speed-ups
  - KV cache: reuse attention of past tokens
  - Prompt caching: reuse a repeated prefix, cheaper
  - Quantization: FP16 → INT8 / INT4
  - Speculative decoding: small model drafts, big model checks
  - Batching many requests on one GPU
- Metrics
  - TTFT: time to first token
  - tokens per second
  - cost per million input / output tokens

## Prompt engineering

- Be clear and specific, give context and the why
- System prompt: role, rules, tone
- Few-shot: show examples of good output
- Chain of thought: let it think step by step
- XML tags to separate instructions from data
- Structured output: ask for JSON with a schema
- Prompt chaining: split a big task into steps
- Treat prompts like code: version and test them

## Model landscape

- Closed / API
  - Claude (Anthropic)
  - GPT (OpenAI)
  - Gemini (Google)
- Open weights
  - Llama, Mistral, Qwen, DeepSeek, Gemma
  - run locally: Ollama, llama.cpp, vLLM
- Kinds
  - Chat / instruct models
  - Reasoning models: think before answering
  - Multimodal: text + image + audio + video
  - Small models: fast, cheap, on-device
  - Embedding models: for search & RAG

## RAG

- Retrieval Augmented Generation
- Why
  - private and fresh knowledge
  - fewer hallucinations
  - answers with citations
- Pipeline
  - 1. split documents into chunks
  - 2. embed chunks, store in a vector DB
  - 3. embed the question, similarity search top-k
  - 4. re-rank the results
  - 5. put chunks in the prompt, generate the answer
- Vector DB: pgvector, Pinecone, Weaviate, FAISS
- Hybrid search: keyword (BM25) + vector
- RAG for knowledge, fine-tuning for behaviour

## Agents

- LLM + tools + a loop until the goal is done
- Tool use / function calling
  - model asks for a tool call with JSON args
  - the app runs it and returns the result
- ReAct: reason → act → observe → repeat
- Memory
  - short-term: the context window
  - long-term: files, DB, vector store
- MCP: Model Context Protocol
  - open standard to plug tools & data into any model
  - client ↔ server, "USB-C for AI"
- Patterns
  - Workflow: fixed steps, predictable
  - Agent: the model decides the steps
  - Orchestrator + sub-agents
  - Evaluator-optimiser: generate, critique, improve
- Examples: coding agents, computer use, research

## Evaluation

- Build an eval set from real use cases first
- Benchmarks: MMLU, GPQA, SWE-bench, HumanEval
- LLM-as-a-judge with a clear rubric
- Human review and A/B tests
- Measure: accuracy, faithfulness, latency, cost

## Limitations & risks

- Hallucination: confident but wrong
- Knowledge cutoff: does not know recent events
- Long context: details can get lost in the middle
- Bias inherited from training data
- Non-deterministic: same prompt, different answers
- Security
  - Prompt injection: instructions hidden in data
  - Jailbreaks
  - Data leakage / PII in prompts
  - Over-permissioned tools & agents

## Building LLM apps

- Start with the most capable model, then optimise cost
- Ground answers with RAG, ask for citations
- Guardrails: validate input and output
- Stream responses for better UX
- Cache prompts and results
- Observability: log prompts, tokens, latency, cost
- Human in the loop for risky actions
- Least privilege for tools

## Note By

- @simplymanas
- https://github.com/simplymanas/mind-maps
