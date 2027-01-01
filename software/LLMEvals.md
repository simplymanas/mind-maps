# Evals (Evaluating LLM apps)

## Why evals

- Tests for non-deterministic output
- Catch regressions when the prompt or model changes
- Compare models, prompts, settings
- Turn "feels better" into a number
- Decide when it is good enough to ship

## Types of evals

- By scope
  - Model evals: general ability
  - App evals: your task, your data
- By timing
  - Offline: before release, fixed dataset
  - Online: in production, real traffic
- By check
  - Code-based: exact, regex, schema
  - Model-graded: LLM-as-a-judge
  - Human: experts, users

## Building an eval set

- Start small: 20 to 50 real cases
- Sources
  - Production logs
  - Bug reports and user complaints
  - Expert-written cases
  - Synthetic, then reviewed by a human
- Cover
  - Happy path
  - Edge cases
  - Adversarial inputs
  - Should refuse / say "I don't know"
- Each case: input, expected output or rubric, tags
- Keep a held-out set; version it like code

## Metrics

- Task quality
  - Accuracy, exact match, F1
  - Pass@k for code
  - Rubric score (1 to 5)
  - Pairwise win rate
- Groundedness
  - Faithfulness to sources
  - Hallucination rate
- Safety
  - Refusal rate, harmful output rate
- Operational
  - Latency (p50, p95)
  - Cost per request, tokens

## Grading methods

- Exact / string match
- Regex and keyword checks
- JSON schema validation
- Run it: unit tests for generated code
- Semantic similarity (embeddings)
- LLM-as-a-judge
- Human review

## LLM-as-a-judge

- Give a clear rubric with examples
- Score one thing at a time
- Ask for reasoning before the score
- Pairwise compare beats absolute score
- Known biases
  - Position bias: swap A and B
  - Length bias: prefers long answers
  - Self-preference: likes its own model
- Check agreement with human labels

## Evaluating RAG

- Retrieval
  - Recall@k, precision@k
  - MRR, nDCG
  - Context relevance
- Generation
  - Faithfulness to retrieved context
  - Answer relevance
  - Citation correctness
- Evaluate the two stages separately

## Evaluating agents

- Final outcome: task solved?
- Trajectory: right tools, right order
- Tool call correctness (arguments)
- Steps, cost and time to finish
- Safety: no unwanted actions
- Use sandboxed, resettable environments
- Run many trials: results vary

## Benchmarks

- Knowledge: MMLU, GPQA
- Coding: HumanEval, SWE-bench
- Maths: GSM8K, MATH
- Agents: tau-bench, OSWorld
- Human preference: Chatbot Arena
- Caution
  - Contamination: seen in training
  - Saturation: top scores stop meaning much
  - Your task beats public leaderboards

## Eval workflow

- 1. Define success criteria
- 2. Build the eval set
- 3. Pick graders and metrics
- 4. Get a baseline
- 5. Change one thing, re-run, compare
- 6. Read failures, add new cases
- Run in CI on every prompt/model change
- Eval-driven development: write the eval first

## Online and production

- Tracing and logging
- User feedback: thumbs, edits, retries
- A/B tests
- Sample live traffic and grade it
- Watch for drift
- Guardrails at runtime

## Pitfalls

- Too few cases: noise looks like signal
- Only testing the happy path
- Judge never checked against humans
- Overfitting prompts to the eval set
- Ignoring variance: run several times
- Not reading the actual outputs

## Tools

- Open source: promptfoo, DeepEval, Ragas, OpenAI Evals, lm-eval-harness
- Platforms: LangSmith, Braintrust, Arize Phoenix, Langfuse

## Note By

- @simplymanas
- https://github.com/simplymanas/mind-maps
