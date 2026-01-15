<!-- Logo -->
<div align="center">
  <img src="static/img/logo.svg" width="150" alt="Docusaurus temp logo">

<!-- Menu -->
&ensp;[<kbd> <br> Overview <br> </kbd>](#overview)&ensp;
&ensp;[<kbd> <br> Usage <br> </kbd>](#️-usage)&ensp;
&ensp;[<kbd> <br> Deploy <br> </kbd>](#deploy)&ensp;
<br>
</div>

<!-- Horizontal line -->
---

<!-- Rest of the README content -->

## Overview

**Homelab Docs** is a Docusaurus-powered site that documents services, architecture, and decisions for a self-hosted homelab infrastructure.

## ⚙️ Usage

#### 1. Install dependencies

```bash
pnpm install
````

#### 2. Run locally

```bash
pnpm start
```

#### 3. Build static site

```bash
pnpm build
```

## Deploy

Deployment is handled via GitHub Actions, which builds and deploys a Docker image.

---
