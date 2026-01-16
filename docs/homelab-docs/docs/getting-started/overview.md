---
sidebar_position: 1
id: overview
title: Overview
hide_title: true
---
import Media from '@site/src/components/Media';

## The Journey: From VPS to Homelab

This homelab started with a simple goal: **learn by doing**. Rather than jumping directly into complex physical infrastructure, I began with a single Raspberry Pi 4 to understand fundamentals of tunneling and docker containers. Then, I rented a GCP VM for about 1 month to train and learn about ansible and terraform. Eventually, I switched from GCP to RackNerd VPS due to pricing, with the goal to master the fundamentals of infrastructure automation, configuration management, and service deployment—templating single nodes, building reusable patterns, then scaling to physical infrastructure.

<!-- ![Journey Progression](/diagrams/overview/journey-progression.svg) -->

The approach is deliberate and incremental:

1. **Start small** → Master templating a single node
2. **Build foundations** → Create reusable patterns and workflows  
3. **Scale intelligently** → Apply learned patterns to physical infrastructure
4. **Automate everything** → Evolve toward push-button deployments

### What is homelab-seed?

**homelab-seed** is the foundation for my personal homelab infrastructure. It provisions and configures a core host using Infrastructure as Code principles. Currently deployed on a RackNerd VPS, it establishes fundamental services for safe access of my homelab environment in public settings.

<!-- ![System Overview](/diagrams/overview/system-overview.svg) -->

<Media 
  src="/diagrams/overview/system-overview.svg"
  alt="Description"
  caption="Sketch of workflow."
/>

### System Architecture

The infrastructure is organized into three architectural planes that work together to provide a complete system:

<!-- ![System Overview](/diagrams/overview/system-overview.svg) -->

- **Control**: Manages automation, orchestration, and configuration (Ansible, Terraform, GitOps)
- **Monitoring**: Provides monitoring, logging, and alerting capabilities

---

**References:**
