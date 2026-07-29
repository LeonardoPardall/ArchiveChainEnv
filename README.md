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
├── ArchiveChain/
├── ArchiveChainFCCN/
├── ArchiveChainFrontEnd/
├── ArchiveChainUtils/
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

# Setup

Clone the required repositories:

```bash
cd ARCHIVECHAIN-ENV

git clone https://github.com/brunocotrim1/ArchiveChainUtils
git clone https://github.com/brunocotrim1/ArchiveChain
git clone https://github.com/brunocotrim1/ArchiveChainFCCN
git clone https://github.com/brunocotrim1/ArchiveChainFrontEnd
```

Download the Arquivo.pt database used by the FCCN service:

```bash
wget -O data/archive.db "https://www.dropbox.com/scl/fi/176bg3zesbqsgt44e189j/archive.db?rlkey=7s2sowx8nizrd68s6wmiquhvf&e=1&dl=1"
```

---

# Important Notes

Depending on your Docker network configuration, you may need to modify the hostname validation inside:

```
ArchiveChain/src/main/java/fcul/ArchiveMint/service/NetworkService.java
```

(Line **127** at the time of writing.)

The current regular expression expects the hostname to contain a `"."`.

You have two options:

* Relax or modify the regular expression to something like : "^(https?://)([a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?|(?:\\d{1,3}\\.){3}\\d{1,3})(?::\\d{1,5})?(?:/[^\\s]*)?$"
* Configure your container hostnames so they satisfy the expected format.

To be able to see the web files that are stored you need to change the ip in:
```
ArchiveChainFrontEnd/src/app/components/file-viewer.component.ts
```

(Line **248** at the time of writing.)

Change it to localhost:8085 if 8085 is your fccn port so that your browser can reach it.


---

# Building

Once all repositories have been cloned:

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
