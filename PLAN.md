# LLMesh — Build Plan

6-month plan. 8 hours/day. Build first, understand what you built, then write about it.

**Tracking:** Update the checkbox when done. Commit every day even if partial.
**Daily log:** Keep a private `journal/` folder (gitignored). One file per week.

---

## Target Roles

| Role | Requirements | Status |
|------|-------------|--------|
| Staff / Principal AI Infra Engineer | Phases 0–4 complete + project live | 🔲 |
| Engineering Manager | Above + Leadership track complete | 🔲 |
| Director of Engineering | Above + public writing + OSS contributions | 🔲 |

---

## Phase 0 — Local Environment (Days 1–2)
**Goal:** Working K8s cluster locally before touching cloud or writing any platform code.

- [ ] Install: kind, kubectl, helm, k9s, stern, kubectx, ollama, go 1.22+, kubebuilder
- [ ] Create Kind cluster (3-node: 1 control-plane + 2 workers)
- [ ] Install kube-prometheus-stack, explore Grafana at localhost:3000
- [ ] Run Ollama with llama3.2:3b — understand what happened under the hood
- [ ] Understand: model size → GPU memory math (parameters × bytes per weight)
- [ ] Write `infra/local/README.md` — setup steps you actually ran

---

## Phase 1 — Cloud Foundation (Week 1–2)
**Goal:** EKS + GKE with GPU nodegroups, IaC CI, first ADR.

- [ ] `infra/aws/` — EKS cluster + GPU nodegroup (g4dn.xlarge, spot, min:0 max:3)
- [ ] `infra/gcp/` — GKE cluster + GPU nodepool (T4, spot, min:0 max:3)
- [ ] `infra/modules/k8s-base/` — shared namespaces, RBAC, network policies
- [ ] `.github/workflows/infra-plan.yml` — terraform fmt + validate + plan on PR
- [ ] `docs/adr/001-multi-cloud-strategy.md`
- [ ] Definition of done: `kubectl get nodes` shows GPU nodes with `nvidia.com/gpu` resource

---

## Phase 2 — LLM Serving (Week 3–4)
**Goal:** Llama 3 serving on K8s, KEDA autoscaling, real metrics in Grafana.

- [ ] `helm/llmmesh-serving/` — full Helm chart (Deployment, Service, HPA, KEDA, ServiceMonitor, PDB)
- [ ] vLLM deployed on Kind (CPU/small model) → test with curl
- [ ] KEDA ScaledObject on `vllm:num_requests_waiting` metric
- [ ] `observability/dashboards/llm-serving.json` — 4 rows: throughput, latency, efficiency, cost
- [ ] `Makefile` targets: serve-test, scale-zero, load-test, serve-logs
- [ ] `docs/adr/002-model-quantization.md`
- [ ] Definition of done: KEDA scales 0→1 on first request, back to 0 after 5min idle

---

## Phase 3 — MLOps Pipeline (Week 5–6)
**Goal:** Model evaluation pipeline, canary promotion, MLflow tracking.

- [ ] MLflow tracking server on K8s (PostgreSQL backend, S3/GCS artifact store)
- [ ] `pipelines/workflows/model-eval-pipeline.yaml` — 5-step Argo Workflow DAG
- [ ] `pipelines/workflows/promote-model.yaml` — canary deploy + health gate + full rollout
- [ ] DVC pipeline for evaluation dataset versioning
- [ ] `helm/llmmesh-pipeline/` — Argo Workflows + MLflow + PostgreSQL
- [ ] `docs/adr/003-pipeline-orchestrator.md`
- [ ] Definition of done: canary auto-rollback fires when injecting a bad model config

---

## Phase 4 — AI Observability + SRE (Week 7–8)
**Goal:** SLOs, error budgets, 6 alert rules, chaos tests, Langfuse tracing.

- [ ] `observability/slos/llmmesh-slos.yaml` — 3 SLOs (availability, latency, quality)
- [ ] `observability/alerts/llmmesh-alerts.yaml` — 6 alert rules with runbook links
- [ ] `observability/runbooks/` — 6 runbooks (serving-down, high-queue, high-latency, gpu-oom, error-budget-burn, cost-anomaly)
- [ ] `observability/dashboards/slo-error-budget.json`
- [ ] `observability/dashboards/cost-engineering.json`
- [ ] Langfuse deployed + tracing 100% of vLLM requests
- [ ] `scripts/chaos/` — 4 chaos scripts, all alerts verified firing
- [ ] `docs/adr/004-observability-stack.md`
- [ ] **Blog post:** "Applying SRE principles to LLM Infrastructure" — publish on Medium/LinkedIn
- [ ] Definition of done: all 6 alerts fire + resolve correctly in chaos tests

---

## Phase 5 — Cloud AI Services + Cost Engineering (Week 9–10)
**Goal:** Real GPU on cloud, managed vs self-hosted comparison with real numbers.

- [ ] SageMaker endpoint for Llama 3 (AWS)
- [ ] Vertex AI endpoint (GCP)
- [ ] `scripts/cost-compare.py` — real cost numbers at 0/1/10/50 rps
- [ ] Multi-cloud routing layer (single API, weighted round-robin, failover)
- [ ] Spot instance interruption handler (AWS node-termination-handler + GCP equivalent)
- [ ] `docs/adr/005-selfhosted-vs-managed.md` — with real cost numbers
- [ ] `docs/cost-analysis.md` — break-even traffic analysis
- [ ] Definition of done: failover test — kill AWS vLLM pods, 100% traffic routes to GCP

---

## Phase 6 — AI Agents Infrastructure (Week 8–9, parallel to Phase 4)
**Goal:** LangGraph agent running on K8s with full observability.

- [ ] `agents/infra-analyst/` — agent that queries Prometheus + MLflow + K8s events
- [ ] Agent reliability patterns: retry, circuit breaker, structured output validation, idempotency
- [ ] `observability/dashboards/agent-observability.json`
- [ ] All agent runs visible in Langfuse with step-by-step traces
- [ ] Definition of done: agent answers "why is latency high?" with real Prometheus data

---

## Phase 7 — Polish + Interview Ready (Week 11–12)
**Goal:** Repo that speaks for itself. 10-minute live demo. System design answers ready.

- [ ] `docs/architecture.md` — Mermaid diagram + full component walkthrough
- [ ] `docs/rfcs/001-multi-tenancy.md` — Staff-level design RFC
- [ ] `README.md` — production quality, Mermaid diagram renders in GitHub
- [ ] `scripts/demo/demo.sh` — 10-minute live demo script
- [ ] `docs/adr/006-lessons-learned.md` — honest reflection after building everything
- [ ] Repo is public on GitHub with a star-worthy README
- [ ] LinkedIn post published linking to repo + course announcement

---

## Leadership Track (Add-on — runs throughout all phases)

This is what separates Staff from Director targeting.
Do one item per week starting from Phase 2.

### Public Writing
- [ ] Blog 1 (Phase 4): "Applying SRE to LLM Infrastructure" — Medium + LinkedIn
- [ ] Blog 2 (Phase 5): "The real cost of self-hosted LLMs vs SageMaker" — with your actual numbers
- [ ] Blog 3 (Phase 6): "Why we chose blue-green over rolling for LLM model upgrades"
- [ ] Blog 4 (Phase 7): "What 12 weeks of building AI infra taught me about platform engineering"

### Open Source Contributions
- [ ] Pick one: KubeRay, vLLM, or KEDA
- [ ] PR 1: Bug fix or documentation improvement (Month 2)
- [ ] PR 2: Small feature or test coverage (Month 4)
- [ ] PR 3: Meaningful contribution that gets reviewed and merged (Month 5)

### Design Thinking (already in plan — just track it)
- [ ] 6 ADRs written with honest trade-off analysis
- [ ] 1 RFC (multi-tenancy) demonstrating Staff-level system design
- [ ] All runbooks follow a consistent structure a new engineer could follow

### Course Creation (Month 5–6)
- [ ] Outline drafted after Phase 4
- [ ] Recording setup ready (screen + voice, no fancy gear needed)
- [ ] Sections 1–4 recorded (foundations + K8s + vLLM + observability)
- [ ] Sections 5–8 recorded (operator + autoscaling + GitOps + hardening)
- [ ] Published on Udemy with a real price ($85–149)
- [ ] Enrollment milestone: 50 students = credible, 200 students = strong Director signal

---

## Daily Structure (8 hours)

```
09:00–09:15  Review yesterday, set ONE concrete goal for today
09:15–12:00  Build (code, configs, infra) — no distractions
12:00–13:00  Break
13:00–14:30  Read and understand what you built (docs, source code)
14:30–16:30  Continue building OR debug what broke
16:30–17:30  Write — course notes, blog draft, ADR, journal entry
17:30–18:00  Commit code, update this PLAN.md checkbox, plan tomorrow
```

---

## Progress Log

| Date | Phase | What got done |
|------|-------|---------------|
| 2026-03-30 | Setup | Repo created, structure initialized |

_Update this table at end of each day._

---

## Key Resources

- vLLM docs: https://docs.vllm.ai
- KubeRay docs: https://ray-project.github.io/kuberay
- KEDA docs: https://keda.sh/docs
- NVIDIA GPU operator: https://docs.nvidia.com/datacenter/cloud-native/gpu-operator
- Langfuse docs: https://langfuse.com/docs
- controller-runtime: https://pkg.go.dev/sigs.k8s.io/controller-runtime
- LLMesh PRD (full): see ~/Downloads/LLMesh_PRD-2.md
