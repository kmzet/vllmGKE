> **Looking for the logic layer?** See my [ai-agent-reflexion](https://github.com/kmzet/ai-agent-reflexion) repository for the LangGraph agent that runs on this infrastructure.

# Operation AI Architect: Sprint 1 - High-Performance Inference



## 🎯 Goal

Deploy a production-grade Large Language Model (Llama-3-8B) on Google Kubernetes Engine (GKE) using NVIDIA L4 GPUs.



## 🏗 Architecture

* **Infrastructure:** GKE Autopilot/Standard with GPU Node Pools (Terraform).

* **Engine:** vLLM (PagedAttention for 95% GPU memory utilization).

* **Model:** Meta Llama-3-8B (Instruct). But used non gated model due to Llama-3 not being provided yet

* **Orchestration:** Kubernetes Deployment + Services.



## 🚀 Usage



### 1. Provision Infrastructure

```bash

cd sprint-1/terraform

terraform init

terraform apply

```



### 2. Deploy vLLM

```bash

# Ensure you have a Hugging Face secret

kubectl create secret generic hf-secret --from-literal=token=YOUR_TOKEN



kubectl apply -f sprint-1/k8s/vllm-deploy.yaml

```



### 3. Run Inference

```bash

# Port-forward the service

kubectl port-forward svc/llama-3-8b-vllm 8000:8000



# Run the client

python3 sprint-1/scripts/client.py

```

