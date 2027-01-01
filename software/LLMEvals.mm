<map version="1.0.1">
<!-- Open with FreeMind or Freeplane. Render: python3 tools/mindmap.py render <this file> -->
<node TEXT="Evals&#xa;(Evaluating LLM apps)">
  <font NAME="SansSerif" SIZE="22"/>
  <node TEXT="Why evals" POSITION="right" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="Tests for non-deterministic output" COLOR="#079a1c"/>
    <node TEXT="Catch regressions when the&#xa;prompt or model changes" COLOR="#079a1c"/>
    <node TEXT="Compare models, prompts, settings" COLOR="#079a1c"/>
    <node TEXT="Turn &quot;feels better&quot; into a number" COLOR="#079a1c"/>
    <node TEXT="Decide when it is good enough to ship" COLOR="#079a1c"/>
  </node>
  <node TEXT="Types of evals" POSITION="right" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="By scope" COLOR="#079a1c">
      <node TEXT="Model evals: general ability" COLOR="#a10000"/>
      <node TEXT="App evals: your task, your data" COLOR="#a10000"/>
    </node>
    <node TEXT="By timing" COLOR="#079a1c">
      <node TEXT="Offline: before release, fixed dataset" COLOR="#a10000"/>
      <node TEXT="Online: in production, real traffic" COLOR="#a10000"/>
    </node>
    <node TEXT="By check" COLOR="#079a1c">
      <node TEXT="Code-based: exact, regex, schema" COLOR="#a10000"/>
      <node TEXT="Model-graded: LLM-as-a-judge" COLOR="#a10000"/>
      <node TEXT="Human: experts, users" COLOR="#a10000"/>
    </node>
  </node>
  <node TEXT="Building an eval set" POSITION="right" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="Start small: 20 to 50 real cases" COLOR="#079a1c"/>
    <node TEXT="Sources" COLOR="#079a1c">
      <node TEXT="Production logs" COLOR="#a10000"/>
      <node TEXT="Bug reports and user complaints" COLOR="#a10000"/>
      <node TEXT="Expert-written cases" COLOR="#a10000"/>
      <node TEXT="Synthetic, then reviewed by a human" COLOR="#a10000"/>
    </node>
    <node TEXT="Cover" COLOR="#079a1c">
      <node TEXT="Happy path" COLOR="#a10000"/>
      <node TEXT="Edge cases" COLOR="#a10000"/>
      <node TEXT="Adversarial inputs" COLOR="#a10000"/>
      <node TEXT="Should refuse / say &quot;I don't know&quot;" COLOR="#a10000"/>
    </node>
    <node TEXT="Each case: input, expected output&#xa;or rubric, tags" COLOR="#079a1c"/>
    <node TEXT="Keep a held-out set; version it like code" COLOR="#079a1c"/>
  </node>
  <node TEXT="Metrics" POSITION="right" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="Task quality" COLOR="#079a1c">
      <node TEXT="Accuracy, exact match, F1" COLOR="#a10000"/>
      <node TEXT="Pass@k for code" COLOR="#a10000"/>
      <node TEXT="Rubric score (1 to 5)" COLOR="#a10000"/>
      <node TEXT="Pairwise win rate" COLOR="#a10000"/>
    </node>
    <node TEXT="Groundedness" COLOR="#079a1c">
      <node TEXT="Faithfulness to sources" COLOR="#a10000"/>
      <node TEXT="Hallucination rate" COLOR="#a10000"/>
    </node>
    <node TEXT="Safety" COLOR="#079a1c">
      <node TEXT="Refusal rate, harmful output rate" COLOR="#a10000"/>
    </node>
    <node TEXT="Operational" COLOR="#079a1c">
      <node TEXT="Latency (p50, p95)" COLOR="#a10000"/>
      <node TEXT="Cost per request, tokens" COLOR="#a10000"/>
    </node>
  </node>
  <node TEXT="Grading methods" POSITION="right" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="Exact / string match" COLOR="#079a1c"/>
    <node TEXT="Regex and keyword checks" COLOR="#079a1c"/>
    <node TEXT="JSON schema validation" COLOR="#079a1c"/>
    <node TEXT="Run it: unit tests for generated code" COLOR="#079a1c"/>
    <node TEXT="Semantic similarity (embeddings)" COLOR="#079a1c"/>
    <node TEXT="LLM-as-a-judge" COLOR="#079a1c"/>
    <node TEXT="Human review" COLOR="#079a1c"/>
  </node>
  <node TEXT="LLM-as-a-judge" POSITION="left" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="Give a clear rubric with examples" COLOR="#079a1c"/>
    <node TEXT="Score one thing at a time" COLOR="#079a1c"/>
    <node TEXT="Ask for reasoning before the score" COLOR="#079a1c"/>
    <node TEXT="Pairwise compare beats absolute score" COLOR="#079a1c"/>
    <node TEXT="Known biases" COLOR="#079a1c">
      <node TEXT="Position bias: swap A and B" COLOR="#a10000"/>
      <node TEXT="Length bias: prefers long answers" COLOR="#a10000"/>
      <node TEXT="Self-preference: likes its own model" COLOR="#a10000"/>
    </node>
    <node TEXT="Check agreement with human labels" COLOR="#079a1c"/>
  </node>
  <node TEXT="Evaluating RAG" POSITION="left" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="Retrieval" COLOR="#079a1c">
      <node TEXT="Recall@k, precision@k" COLOR="#a10000"/>
      <node TEXT="MRR, nDCG" COLOR="#a10000"/>
      <node TEXT="Context relevance" COLOR="#a10000"/>
    </node>
    <node TEXT="Generation" COLOR="#079a1c">
      <node TEXT="Faithfulness to retrieved context" COLOR="#a10000"/>
      <node TEXT="Answer relevance" COLOR="#a10000"/>
      <node TEXT="Citation correctness" COLOR="#a10000"/>
    </node>
    <node TEXT="Evaluate the two stages separately" COLOR="#079a1c"/>
  </node>
  <node TEXT="Evaluating agents" POSITION="left" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="Final outcome: task solved?" COLOR="#079a1c"/>
    <node TEXT="Trajectory: right tools, right order" COLOR="#079a1c"/>
    <node TEXT="Tool call correctness (arguments)" COLOR="#079a1c"/>
    <node TEXT="Steps, cost and time to finish" COLOR="#079a1c"/>
    <node TEXT="Safety: no unwanted actions" COLOR="#079a1c"/>
    <node TEXT="Use sandboxed, resettable environments" COLOR="#079a1c"/>
    <node TEXT="Run many trials: results vary" COLOR="#079a1c"/>
  </node>
  <node TEXT="Benchmarks" POSITION="left" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="Knowledge: MMLU, GPQA" COLOR="#079a1c"/>
    <node TEXT="Coding: HumanEval, SWE-bench" COLOR="#079a1c"/>
    <node TEXT="Maths: GSM8K, MATH" COLOR="#079a1c"/>
    <node TEXT="Agents: tau-bench, OSWorld" COLOR="#079a1c"/>
    <node TEXT="Human preference: Chatbot Arena" COLOR="#079a1c"/>
    <node TEXT="Caution" COLOR="#079a1c">
      <node TEXT="Contamination: seen in training" COLOR="#a10000"/>
      <node TEXT="Saturation: top scores stop meaning much" COLOR="#a10000"/>
      <node TEXT="Your task beats public leaderboards" COLOR="#a10000"/>
    </node>
  </node>
  <node TEXT="Eval workflow" POSITION="right" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="1. Define success criteria" COLOR="#079a1c"/>
    <node TEXT="2. Build the eval set" COLOR="#079a1c"/>
    <node TEXT="3. Pick graders and metrics" COLOR="#079a1c"/>
    <node TEXT="4. Get a baseline" COLOR="#079a1c"/>
    <node TEXT="5. Change one thing, re-run, compare" COLOR="#079a1c"/>
    <node TEXT="6. Read failures, add new cases" COLOR="#079a1c"/>
    <node TEXT="Run in CI on every prompt/model change" COLOR="#079a1c"/>
    <node TEXT="Eval-driven development:&#xa;write the eval first" COLOR="#079a1c"/>
  </node>
  <node TEXT="Online and production" POSITION="right" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="Tracing and logging" COLOR="#079a1c"/>
    <node TEXT="User feedback: thumbs, edits, retries" COLOR="#079a1c"/>
    <node TEXT="A/B tests" COLOR="#079a1c"/>
    <node TEXT="Sample live traffic and grade it" COLOR="#079a1c"/>
    <node TEXT="Watch for drift" COLOR="#079a1c"/>
    <node TEXT="Guardrails at runtime" COLOR="#079a1c"/>
  </node>
  <node TEXT="Pitfalls" POSITION="left" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="Too few cases: noise looks like signal" COLOR="#079a1c"/>
    <node TEXT="Only testing the happy path" COLOR="#079a1c"/>
    <node TEXT="Judge never checked against humans" COLOR="#079a1c"/>
    <node TEXT="Overfitting prompts to the eval set" COLOR="#079a1c"/>
    <node TEXT="Ignoring variance: run several times" COLOR="#079a1c"/>
    <node TEXT="Not reading the actual outputs" COLOR="#079a1c"/>
  </node>
  <node TEXT="Tools" POSITION="left" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="Open source: promptfoo, DeepEval,&#xa;Ragas, OpenAI Evals, lm-eval-harness" COLOR="#079a1c"/>
    <node TEXT="Platforms: LangSmith, Braintrust,&#xa;Arize Phoenix, Langfuse" COLOR="#079a1c"/>
  </node>
  <node TEXT="Note By" POSITION="left" COLOR="#0b3bdc">
    <font NAME="SansSerif" SIZE="18"/>
    <node TEXT="@simplymanas" COLOR="#079a1c"/>
    <node TEXT="https://github.com/simplymanas/mind-maps" COLOR="#079a1c"/>
  </node>
</node>
</map>
