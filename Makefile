# LLMesh Makefile
# Each target maps to a phase in PLAN.md

.PHONY: help cluster-up cluster-down serve-test scale-zero load-test demo

help:
	@echo "LLMesh development targets:"
	@echo ""
	@echo "  Local cluster:"
	@echo "    cluster-up        Create local Kind cluster"
	@echo "    cluster-down      Delete local Kind cluster"
	@echo ""
	@echo "  Serving:"
	@echo "    serve-test        Send 10 test prompts, print latency stats"
	@echo "    serve-status      Show replica count, queue depth, GPU utilization"
	@echo "    serve-logs        Tail vLLM pod logs"
	@echo "    scale-zero        Force scale to 0 replicas"
	@echo "    load-test         Run concurrent load test"
	@echo ""
	@echo "  Cloud:"
	@echo "    serve-aws         Deploy to EKS"
	@echo "    serve-gcp         Deploy to GKE"
	@echo ""
	@echo "  Chaos:"
	@echo "    chaos-kill-pods   Kill serving pods, verify recovery"
	@echo "    chaos-high-load   Send 50 concurrent requests"
	@echo ""
	@echo "  Demo:"
	@echo "    demo              Run 10-minute interview demo"

cluster-up:
	kind create cluster --name llmmesh --config infra/local/kind-config.yaml
	kubectl apply -f infra/local/

cluster-down:
	kind delete cluster --name llmmesh

serve-test:
	@echo "Running 10 test prompts..."
	@bash scripts/demo/serve-test.sh

scale-zero:
	kubectl scale deployment vllm-server --replicas=0 -n llmmesh-serving

load-test:
	@echo "Starting load test (Ctrl+C to stop)..."
	@bash scripts/demo/load-test.sh

demo:
	@bash scripts/demo/demo.sh
