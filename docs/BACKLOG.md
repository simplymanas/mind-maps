# Mind map backlog

Maps to build next, in priority order. Priority is based on three things: how much people need the
topic today, how well it fills a gap next to the existing maps, and how well it builds on maps
already in the repo.

How to add a map: see [PROJECT.md](PROJECT.md#how-to-add-a-new-map).

## In progress

Nothing yet. Move the next item here when you start it.

## Next up: AI engineering

These go deeper into the LLM map's own branches.

| # | Map | Why | Main branches | Builds on |
|---|---|---|---|---|
| 2 | **RAG in depth** | The most common way to build LLM features on company data | Chunking strategies, embedding models, vector DB comparison, hybrid search, re-ranking, query rewriting, RAG evaluation (faithfulness, recall), common failures | LLM, Choose a Right Data Store |
| 3 | **AI Agents and MCP** | Agents and tool use are where most LLM development is heading | Agent loop, tool design, MCP (hosts, clients, servers, resources, prompts), memory, planning, multi-agent patterns, guardrails, cost control | LLM |
| 4 | **Prompt engineering** | Cheapest way to improve any LLM output | Prompt structure, system prompts, few-shot, chain of thought, structured output, prompt chaining, testing prompts, anti-patterns | LLM |
| 5 | **Security for LLM apps** | New attack surface that the existing security maps don't cover | OWASP Top 10 for LLMs, prompt injection (direct and indirect), data leakage, tool permissions, supply chain risk from models, red teaming | Security Must Know, LLM |
| 6 | **ML fundamentals** | Background that explains how LLMs work | Supervised, unsupervised and reinforcement learning; features; overfitting; train/validation/test splits; metrics; neural nets; gradient descent | LLM |

## Core engineering

Gaps next to the existing design, web, caching and AWS maps.

| # | Map | Why | Main branches | Builds on |
|---|---|---|---|---|
| 7 | **System design fundamentals** | Top interview topic, and it ties the existing maps together | Scalability, load balancing, CAP and PACELC, sharding, replication, rate limiting, back-of-envelope estimates | Caching, Choose a Right Data Store, How Web Works |
| 8 | **Microservices patterns** | Common architecture style with a well-known set of patterns | API gateway, service discovery, saga, CQRS, event sourcing, circuit breaker, strangler fig, data per service | Software Design Concepts, Spring Framework |
| 9 | **Docker and Kubernetes** | Standard way to package and run services | Images and layers, Pods, Deployments, Services, Ingress, ConfigMaps and Secrets, autoscaling, Helm, troubleshooting | Architecting on AWS |
| 10 | **Messaging and event streaming** | Queues and Kafka appear in most backend systems | Queue vs pub/sub, Kafka (topics, partitions, consumer groups, offsets), delivery guarantees, idempotency, dead-letter queues | System design |
| 11 | **API design** | Every service exposes an API | REST maturity, HTTP verbs and status codes, GraphQL, gRPC, versioning, pagination, idempotency keys, OpenAPI | How Web Works |
| 12 | **Observability** | Needed to run anything in production | Logs, metrics, traces, OpenTelemetry, SLI/SLO/SLA, alerting, dashboards, on-call | Code Quality |
| 13 | **Database internals** | Explains the "why" behind choosing a data store | Indexes (B-tree, LSM), transactions, ACID, isolation levels, locking, MVCC, query plans, normalisation | Choose a Right Data Store |
| 14 | **Distributed systems** | Theory behind system design | Consistency models, consensus (Raft, Paxos), clocks, leader election, partitions, idempotency | System design |

## Craft and practice

| # | Map | Why | Main branches | Builds on |
|---|---|---|---|---|
| 15 | **Design patterns (GoF)** | Natural partner to the SOLID map | Creational, structural and behavioural patterns, each with intent and a when-to-use note | SOLID Principle |
| 16 | **Testing strategy** | Pairs with Code Quality | Test pyramid, unit, integration, contract, end-to-end, TDD, mocks vs fakes, mutation testing, flaky tests | Code Quality |
| 17 | **CI/CD and DevOps** | How code gets to production | Pipelines, trunk-based development, feature flags, blue-green and canary deploys, infrastructure as code, DORA metrics | Code Quality, Docker and Kubernetes |
| 18 | **Git in depth** | Daily tool, often used poorly | Internals (objects, refs), branching models, rebase vs merge, recovering mistakes, hooks | n/a |
| 19 | **Modern Java and the JVM** | Partner to the Spring map | Records, sealed types, virtual threads, streams, garbage collectors, JVM memory model, profiling | Spring Framework |
| 20 | **Cloud cost (FinOps)** | Cost is now a design constraint | Pricing models, rightsizing, reserved and spot capacity, tagging, cost per request, LLM token costs | AWS maps, LLM |

## Housekeeping

| Task | Notes |
|---|---|
| Recreate sources for the older maps | Type each PNG into an outline, then `tools/mindmap.py import` it. This makes old maps editable and searchable. Start with the most viewed (Security, Caching). |
| Remove `software/mindmap.mm` | Empty placeholder file. |
| Add an index table to the README | One line per map, with links to the image, outline and source. |
| Decide on `Software Developer.pdf` | Currently commented out in the README. Publish it or remove it. |

## Done

| Map | Date |
|---|---|
| Large Language Models (LLM), [`software/LargeLanguageModels.mm`](../software/LargeLanguageModels.mm) | 2026-12-26 |
| Evals: evaluating LLM apps, [`software/LLMEvals.mm`](../software/LLMEvals.mm) | 2027-01-01 |
