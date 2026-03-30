# LLMesh

Production-grade LLM serving and observability platform on Kubernetes.

Self-hosted Llama 3 via vLLM with SRE-grade reliability — SLOs, error budgets,
GPU cost tracking, multi-cloud (AWS EKS + GCP GKE), and MLOps pipelines.

> Built by a platform engineer. Documented like a product. Operated like production.

---

## Status

🚧 Active development — see [PLAN.md](PLAN.md) for current phase.

---

## Architecture

_Diagram coming in Phase 1._

---

## What This Demonstrates

- Kubernetes Operators and Helm chart authoring (Go + controller-runtime)
- GPU workload scheduling and NVIDIA device plugin integration
- LLM serving infrastructure: vLLM, KV cache management, continuous batching
- KEDA autoscaling based on LLM-specific metrics (queue depth, KV cache utilization)
- SRE principles applied to AI: SLOs, error budgets, chaos engineering
- MLOps pipeline: model evaluation, canary promotion, MLflow tracking
- Multi-cloud cost engineering: vLLM vs SageMaker vs Vertex AI
- AI agent reliability patterns (LangGraph on Kubernetes)

---

## Quick Start

_Coming in Phase 2._

---

## Architecture Decisions

| ADR | Decision |
|-----|----------|
| [ADR 001](docs/adr/001-multi-cloud-strategy.md) | Multi-cloud strategy |
| [ADR 002](docs/adr/002-model-quantization.md) | Model quantization |
| [ADR 003](docs/adr/003-pipeline-orchestrator.md) | Pipeline orchestrator |
| [ADR 004](docs/adr/004-observability-stack.md) | Observability stack |
| [ADR 005](docs/adr/005-selfhosted-vs-managed.md) | Self-hosted vs managed |

---

## Blog Posts

_Published as each phase completes._

---

## License

Apache 2.0
