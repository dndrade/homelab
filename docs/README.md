<!-- Logo -->
<div align="center">
  <img src="homelab-docs/static/img/logo.svg" width="150" alt="Homelab logo">

<!-- Menu -->
&ensp;[<kbd> <br> Overview <br> </kbd>](#overview)&ensp;
&ensp;[<kbd> <br> Usage <br> </kbd>](#️-usage)&ensp;
&ensp;[<kbd> <br> Deploy <br> </kbd>](#deploy)&ensp;
<br>
<!-- </div> -->

<!-- Horizontal line -->
---
<!-- <div align="center"> -->

<!-- [![ci](https://github.com/dndrade/homelab-seed/actions/workflows/.yml/badge.svg)](https://github.com/dndrade/homelab-seed/actions/workflows/ci.yml) -->
[![Documentation](https://img.shields.io/badge/docs-online-blue)](https://docs.veilgate.com)
[![release](https://img.shields.io/github/v/release/dndrade/homelab-seed)](https://github.com/dndrade/homelab-seed/releases)
[![pnpm version](https://img.shields.io/badge/pnpm-9.0+-yellow)](https://pnpm.io)
[![License](https://img.shields.io/badge/license-MIT-green)](./LICENSE)

</div>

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
