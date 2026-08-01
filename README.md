# ArchiveChain Build & Run Environment

This repository contains the Docker environment used to build and run the ArchiveChain ecosystem, developed during the **LASIGE Summer of Research 2026**.

## Prerequisites

Before starting, make sure you have:

* Docker and Docker Compose installed
* A Linux environment (native Linux or WSL2)

---

# Repository Structure

After setup, your directory should look similar to:

```text
ARCHIVECHAIN-ENV/
├── configs/
├── data/
│   └── archive.db
├── docker/
│   └── archivechain/
│       └── DockerFile
│       └── entrypoint.sh
│   └── fccn
│       └── DockerFile
│       └── entrypoint.sh
│   └── frontend
│       └── DockerFile
│       └── entrypoint.sh
├── scripts/
│       └── generate_compose.sh
│       └── generate_configs.sh
│       └── healthcheck.sh
├── archiveConfig.yaml
├── build.sh
├── clean.sh
├── docker-compose.yml
├── start.sh
└── stop.sh
```

---


```bash
cd ARCHIVECHAIN-ENV

---

# Building
git 
```bash
sudo ./build.sh 
```

This script builds all required Docker images.

---

# Configuration

Before starting the network, edit:

```
archiveConfig.yaml
```

to define:

* Number of ArchiveChain nodes
* Ports
* Network topology
* Other deployment parameters

---

# Starting the Network

After configuring `archiveConfig.yaml`:

```bash
sudo ./start.sh
```

This script will:

* Generate the Docker Compose configuration
* Create the Docker network
* Launch all ArchiveChain services
* Start the frontend
* Start the FCCN service

---

# Stopping the Network

To stop and remove all containers:

```bash
sudo ./stop.sh
```

---

# Services

The environment launches:

* ArchiveChain nodes
* FCCN service
* ArchiveChain Frontend

The exposed ports are determined by your `archiveConfig.yaml`.

---

# Notes

* The `data/archive.db` file is required by the FCCN service.
* The frontend communicates with the backend through the internal Docker network.
* If you modify any Dockerfiles, rebuild the corresponding images using `build.sh` before restarting the network.
