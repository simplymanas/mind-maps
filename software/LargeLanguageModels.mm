<map version="1.0.1">
<!-- Open with FreeMind or Freeplane. Render: python3 tools/mindmap.py render <this file> -->
<node TEXT="Large Language Models&#xa;(LLM)">
  <font NAME="SansSerif" SIZE="22"/>
  <node TEXT="What is an LLM" POSITION="right" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="A neural network trained on huge amounts of text to predict the next token" COLOR="#079a1c"/>
    <node TEXT="&quot;Large&quot; = billions of parameters, trillions of training tokens" COLOR="#079a1c"/>
    <node TEXT="Foundation model: one model, many tasks" COLOR="#079a1c"/>
    <node TEXT="Writes text &amp; code, answers questions, reads images &amp; documents" COLOR="#079a1c"/>
  </node>
  <node TEXT="Building blocks" POSITION="right" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="Tokens" COLOR="#079a1c">
      <node TEXT="text is split into sub-word tokens (BPE)" COLOR="#a10000"/>
      <node TEXT="~4 characters ≈ 1 token in English" COLOR="#a10000"/>
      <node TEXT="cost and limits are counted in tokens" COLOR="#a10000"/>
    </node>
    <node TEXT="Embeddings" COLOR="#079a1c">
      <node TEXT="token → vector of numbers" COLOR="#a10000"/>
      <node TEXT="similar meaning = nearby vectors" COLOR="#a10000"/>
    </node>
    <node TEXT="Transformer (2017)" COLOR="#079a1c">
      <node TEXT="paper: &quot;Attention Is All You Need&quot;" COLOR="#a10000"/>
      <node TEXT="Self-attention: each token looks at the tokens before it" COLOR="#a10000"/>
      <node TEXT="Multi-head attention: many views in parallel" COLOR="#a10000"/>
      <node TEXT="Positional encoding (RoPE) gives word order" COLOR="#a10000"/>
      <node TEXT="Feed-forward + residual + layer norm, stacked N times" COLOR="#a10000"/>
      <node TEXT="Decoder-only = the GPT-style text generator" COLOR="#a10000"/>
    </node>
    <node TEXT="Mixture of Experts (MoE)" COLOR="#079a1c">
      <node TEXT="a router sends each token to a few experts" COLOR="#a10000"/>
      <node TEXT="huge total size, cheap per token" COLOR="#a10000"/>
    </node>
  </node>
  <node TEXT="Training" POSITION="right" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="Pre-training" COLOR="#079a1c">
      <node TEXT="next-token prediction on web, books, code" COLOR="#a10000"/>
      <node TEXT="self-supervised: no labels needed" COLOR="#a10000"/>
      <node TEXT="thousands of GPUs for weeks or months" COLOR="#a10000"/>
      <node TEXT="Scaling laws: more data + params + compute = lower loss" COLOR="#a10000"/>
    </node>
    <node TEXT="Post-training" COLOR="#079a1c">
      <node TEXT="SFT: learn from instruction / chat examples" COLOR="#a10000"/>
      <node TEXT="RLHF" COLOR="#a10000">
        <node TEXT="humans rank answers" COLOR="#000000"/>
        <node TEXT="train a reward model" COLOR="#000000"/>
        <node TEXT="optimise the LLM with RL (PPO)" COLOR="#000000"/>
      </node>
      <node TEXT="DPO: learn preferences without a reward model" COLOR="#a10000"/>
      <node TEXT="Constitutional AI / RLAIF: AI feedback from principles" COLOR="#a10000"/>
      <node TEXT="RL on verifiable rewards (maths, code tests) → reasoning" COLOR="#a10000"/>
    </node>
    <node TEXT="Your own fine-tuning" COLOR="#079a1c">
      <node TEXT="Full fine-tune: update all weights" COLOR="#a10000"/>
      <node TEXT="PEFT / LoRA / QLoRA: train small adapters" COLOR="#a10000"/>
      <node TEXT="Distillation: big teacher → small student" COLOR="#a10000"/>
      <node TEXT="fine-tune for behaviour &amp; format, not for facts" COLOR="#a10000"/>
    </node>
  </node>
  <node TEXT="Inference" POSITION="right" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="Autoregressive: one token at a time" COLOR="#079a1c"/>
    <node TEXT="Sampling" COLOR="#079a1c">
      <node TEXT="temperature: low = focused, high = creative" COLOR="#a10000"/>
      <node TEXT="top-p / top-k: limit the candidate tokens" COLOR="#a10000"/>
    </node>
    <node TEXT="Context window" COLOR="#079a1c">
      <node TEXT="max tokens of input + output" COLOR="#a10000"/>
      <node TEXT="the model's short-term memory" COLOR="#a10000"/>
    </node>
    <node TEXT="Speed-ups" COLOR="#079a1c">
      <node TEXT="KV cache: reuse attention of past tokens" COLOR="#a10000"/>
      <node TEXT="Prompt caching: reuse a repeated prefix, cheaper" COLOR="#a10000"/>
      <node TEXT="Quantization: FP16 → INT8 / INT4" COLOR="#a10000"/>
      <node TEXT="Speculative decoding: small model drafts, big model checks" COLOR="#a10000"/>
      <node TEXT="Batching many requests on one GPU" COLOR="#a10000"/>
    </node>
    <node TEXT="Metrics" COLOR="#079a1c">
      <node TEXT="TTFT: time to first token" COLOR="#a10000"/>
      <node TEXT="tokens per second" COLOR="#a10000"/>
      <node TEXT="cost per million input / output tokens" COLOR="#a10000"/>
    </node>
  </node>
  <node TEXT="Prompt engineering" POSITION="right" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="Be clear and specific, give context and the why" COLOR="#079a1c"/>
    <node TEXT="System prompt: role, rules, tone" COLOR="#079a1c"/>
    <node TEXT="Few-shot: show examples of good output" COLOR="#079a1c"/>
    <node TEXT="Chain of thought: let it think step by step" COLOR="#079a1c"/>
    <node TEXT="XML tags to separate instructions from data" COLOR="#079a1c"/>
    <node TEXT="Structured output: ask for JSON with a schema" COLOR="#079a1c"/>
    <node TEXT="Prompt chaining: split a big task into steps" COLOR="#079a1c"/>
    <node TEXT="Treat prompts like code: version and test them" COLOR="#079a1c"/>
  </node>
  <node TEXT="Model landscape" POSITION="left" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="Closed / API" COLOR="#079a1c">
      <node TEXT="Claude (Anthropic)" COLOR="#a10000"/>
      <node TEXT="GPT (OpenAI)" COLOR="#a10000"/>
      <node TEXT="Gemini (Google)" COLOR="#a10000"/>
    </node>
    <node TEXT="Open weights" COLOR="#079a1c">
      <node TEXT="Llama, Mistral, Qwen, DeepSeek, Gemma" COLOR="#a10000"/>
      <node TEXT="run locally: Ollama, llama.cpp, vLLM" COLOR="#a10000"/>
    </node>
    <node TEXT="Kinds" COLOR="#079a1c">
      <node TEXT="Chat / instruct models" COLOR="#a10000"/>
      <node TEXT="Reasoning models: think before answering" COLOR="#a10000"/>
      <node TEXT="Multimodal: text + image + audio + video" COLOR="#a10000"/>
      <node TEXT="Small models: fast, cheap, on-device" COLOR="#a10000"/>
      <node TEXT="Embedding models: for search &amp; RAG" COLOR="#a10000"/>
    </node>
  </node>
  <node TEXT="RAG" POSITION="left" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="Retrieval Augmented Generation" COLOR="#079a1c"/>
    <node TEXT="Why" COLOR="#079a1c">
      <node TEXT="private and fresh knowledge" COLOR="#a10000"/>
      <node TEXT="fewer hallucinations" COLOR="#a10000"/>
      <node TEXT="answers with citations" COLOR="#a10000"/>
    </node>
    <node TEXT="Pipeline" COLOR="#079a1c">
      <node TEXT="1. split documents into chunks" COLOR="#a10000"/>
      <node TEXT="2. embed chunks, store in a vector DB" COLOR="#a10000"/>
      <node TEXT="3. embed the question, similarity search top-k" COLOR="#a10000"/>
      <node TEXT="4. re-rank the results" COLOR="#a10000"/>
      <node TEXT="5. put chunks in the prompt, generate the answer" COLOR="#a10000"/>
    </node>
    <node TEXT="Vector DB: pgvector, Pinecone, Weaviate, FAISS" COLOR="#079a1c"/>
    <node TEXT="Hybrid search: keyword (BM25) + vector" COLOR="#079a1c"/>
    <node TEXT="RAG for knowledge, fine-tuning for behaviour" COLOR="#079a1c"/>
  </node>
  <node TEXT="Agents" POSITION="left" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="LLM + tools + a loop until the goal is done" COLOR="#079a1c"/>
    <node TEXT="Tool use / function calling" COLOR="#079a1c">
      <node TEXT="model asks for a tool call with JSON args" COLOR="#a10000"/>
      <node TEXT="the app runs it and returns the result" COLOR="#a10000"/>
    </node>
    <node TEXT="ReAct: reason → act → observe → repeat" COLOR="#079a1c"/>
    <node TEXT="Memory" COLOR="#079a1c">
      <node TEXT="short-term: the context window" COLOR="#a10000"/>
      <node TEXT="long-term: files, DB, vector store" COLOR="#a10000"/>
    </node>
    <node TEXT="MCP: Model Context Protocol" COLOR="#079a1c">
      <node TEXT="open standard to plug tools &amp; data into any model" COLOR="#a10000"/>
      <node TEXT="client ↔ server, &quot;USB-C for AI&quot;" COLOR="#a10000"/>
    </node>
    <node TEXT="Patterns" COLOR="#079a1c">
      <node TEXT="Workflow: fixed steps, predictable" COLOR="#a10000"/>
      <node TEXT="Agent: the model decides the steps" COLOR="#a10000"/>
      <node TEXT="Orchestrator + sub-agents" COLOR="#a10000"/>
      <node TEXT="Evaluator-optimiser: generate, critique, improve" COLOR="#a10000"/>
    </node>
    <node TEXT="Examples: coding agents, computer use, research" COLOR="#079a1c"/>
  </node>
  <node TEXT="Evaluation" POSITION="left" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="Build an eval set from real use cases first" COLOR="#079a1c"/>
    <node TEXT="Benchmarks: MMLU, GPQA, SWE-bench, HumanEval" COLOR="#079a1c"/>
    <node TEXT="LLM-as-a-judge with a clear rubric" COLOR="#079a1c"/>
    <node TEXT="Human review and A/B tests" COLOR="#079a1c"/>
    <node TEXT="Measure: accuracy, faithfulness, latency, cost" COLOR="#079a1c"/>
  </node>
  <node TEXT="Limitations &amp; risks" POSITION="left" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="Hallucination: confident but wrong" COLOR="#079a1c"/>
    <node TEXT="Knowledge cutoff: does not know recent events" COLOR="#079a1c"/>
    <node TEXT="Long context: details can get lost in the middle" COLOR="#079a1c"/>
    <node TEXT="Bias inherited from training data" COLOR="#079a1c"/>
    <node TEXT="Non-deterministic: same prompt, different answers" COLOR="#079a1c"/>
    <node TEXT="Security" COLOR="#079a1c">
      <node TEXT="Prompt injection: instructions hidden in data" COLOR="#a10000"/>
      <node TEXT="Jailbreaks" COLOR="#a10000"/>
      <node TEXT="Data leakage / PII in prompts" COLOR="#a10000"/>
      <node TEXT="Over-permissioned tools &amp; agents" COLOR="#a10000"/>
    </node>
  </node>
  <node TEXT="Building LLM apps" POSITION="left" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="Start with the most capable model, then optimise cost" COLOR="#079a1c"/>
    <node TEXT="Ground answers with RAG, ask for citations" COLOR="#079a1c"/>
    <node TEXT="Guardrails: validate input and output" COLOR="#079a1c"/>
    <node TEXT="Stream responses for better UX" COLOR="#079a1c"/>
    <node TEXT="Cache prompts and results" COLOR="#079a1c"/>
    <node TEXT="Observability: log prompts, tokens, latency, cost" COLOR="#079a1c"/>
    <node TEXT="Human in the loop for risky actions" COLOR="#079a1c"/>
    <node TEXT="Least privilege for tools" COLOR="#079a1c"/>
  </node>
  <node TEXT="Note By" POSITION="left" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="@simplymanas" COLOR="#079a1c"/>
    <node TEXT="https://github.com/simplymanas/mind-maps" COLOR="#079a1c"/>
  </node>
</node>
</map>
